# nvarray full benchmark (aarch64, linux)

**2026-12-16 03:04 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1990/1997**
Median nvarray vs NumPy: **2.21× faster** · Average nvarray vs NumPy: **3.73× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D multiply with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 7,200.0 | 2.32× slower |
| asarray **NumPy wins** | 1,024 elements | 57.6 | 60.6 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 59.1 | 62.1 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 58.1 | 60.6 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 59.6 | 62.1 | 1.04× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.2 | 51.4 | 1.00× slower |
| Arguments: asarray copy | 512 × 3, float64 | 148.8 | 148.8 | same speed |
| Array protocol: len | 3 int64 elements | 51.6 | 51.4 | 1.00× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 82,703.1 | 81,832.5 | 1.01× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 68,071.2 | 66,800.1 | 1.02× faster |
| Array method: tolist | 3 elements | 121.3 | 118.6 | 1.02× faster |
| Arguments: asarray copy | 8 × 3, float64 | 163.7 | 158.7 | 1.03× faster |
| Array method: tolist | 1,024 elements | 15,395.5 | 14,570.7 | 1.06× faster |
| Array method: transpose | 3 elements | 170.0 | 160.5 | 1.06× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 850.0 | 800.0 | 1.06× faster |
| Arguments: array copy | 8 × 3, float64 | 148.8 | 138.8 | 1.07× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 8,599.9 | 8,000.0 | 1.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 2,600.0 | 1.08× faster |
| Arguments: astype dtype | 512 × 3, float64 | 515.8 | 476.1 | 1.08× faster |
| Array method: tobytes | 1,024 elements | 202.2 | 185.4 | 1.09× faster |
| Array method: tobytes | 3 elements | 90.5 | 82.8 | 1.09× faster |
| in-place mod | 1,024 elements | 2,182.5 | 1,984.0 | 1.10× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 67,141.0 | 60,592.3 | 1.11× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,000.0 | 900.0 | 1.11× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 8,400.0 | 7,550.0 | 1.11× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,173.0 | 1,048.4 | 1.12× faster |
| Array protocol: reversed | 3 int64 elements | 256.6 | 229.3 | 1.12× faster |
| Array method: reshape | 1,024 elements | 157.1 | 140.0 | 1.12× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 900.0 | 800.0 | 1.12× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 899.9 | 799.9 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,208.5 | 1,073.6 | 1.13× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 615.1 | 545.6 | 1.13× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 55,316.3 | 48,652.3 | 1.14× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 800.0 | 700.0 | 1.14× faster |
| Arguments: astype copy | 8 × 3, float64 | 158.7 | 138.8 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 197.8 | 170.9 | 1.16× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,100.0 | 950.0 | 1.16× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 144.6 | 124.2 | 1.16× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 700.0 | 600.0 | 1.17× faster |
| in-place power | 3 elements | 695.0 | 595.0 | 1.17× faster |
| Output reuse: isinf | 512 × 3, float64 | 411.7 | 347.2 | 1.19× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 950.0 | 800.0 | 1.19× faster |
| Arguments: astype copy | 512 × 3, float64 | 188.5 | 158.7 | 1.19× faster |
| atleast 1d | 3 elements | 177.7 | 149.0 | 1.19× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 1,000.0 | 1.20× faster |
| Output reuse: logical not | 8 × 3, float64 | 287.7 | 238.1 | 1.21× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,900.0 | 1.21× faster |
| Arguments: array copy | 512 × 3, float64 | 168.7 | 138.9 | 1.21× faster |
| Array method: transpose | 1,024 elements | 190.8 | 157.0 | 1.22× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 900.0 | 1.22× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,100.0 | 900.0 | 1.22× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 900.0 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 899.9 | 1.22× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,700.0 | 1.24× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 800.0 | 1.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 799.9 | 1.25× faster |
| in-place mod | 3 elements | 992.0 | 793.0 | 1.25× faster |
| empty | 1,024 elements | 126.6 | 100.7 | 1.26× faster |
| atleast 1d | 1,024 elements | 184.2 | 146.5 | 1.26× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,400.0 | 2,700.0 | 1.26× faster |
| Output reuse: add | 512 × 3, float64 | 575.3 | 456.3 | 1.26× faster |
| Output reuse: sqrt | 512 × 3, float64 | 813.5 | 644.8 | 1.26× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 950.0 | 1.26× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 950.0 | 1.26× faster |
| Arguments: empty like shape | 8 × 3, float64 | 307.5 | 243.0 | 1.27× faster |
| squeeze | 1 × 3 | 223.4 | 176.3 | 1.27× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,071.3 | 843.2 | 1.27× faster |
| Output reuse: isfinite | 512 × 3, float64 | 466.3 | 367.0 | 1.27× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 694.4 | 545.6 | 1.27× faster |
| Output reuse: subtract | 512 × 3, float64 | 570.4 | 446.4 | 1.28× faster |
| Output reuse: square | 512 × 3, float64 | 431.5 | 337.3 | 1.28× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,200.0 | 2,500.0 | 1.28× faster |
| zeros | 1,024 elements | 183.3 | 143.1 | 1.28× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Array method: ravel | 1,024 elements | 107.5 | 83.6 | 1.29× faster |
| Array method: ravel | 3 elements | 107.9 | 83.9 | 1.29× faster |
| in-place right shift | 3 elements | 893.0 | 694.0 | 1.29× faster |
| float64 | scalar 3 | 106.2 | 82.4 | 1.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,550.0 | 1,200.0 | 1.29× faster |
| in-place power | 1,024 elements | 1,289.0 | 992.0 | 1.30× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,000.0 | 1.30× faster |
| Output reuse: isnan | 512 × 3, float64 | 451.4 | 347.2 | 1.30× faster |
| float64 | scalar 1,024 | 107.2 | 82.4 | 1.30× faster |
| frombuffer.writable | 1,024 elements | 157.0 | 120.3 | 1.31× faster |
| Array method: reshape | 3 elements | 157.7 | 120.8 | 1.31× faster |
| minimum | 1,024 elements | 407.8 | 308.0 | 1.32× faster |
| maximum | 1,024 elements | 407.1 | 307.3 | 1.32× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,138.0 | 858.9 | 1.32× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 750.0 | 1.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 900.0 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 900.0 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 900.0 | 1.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 900.0 | 1.33× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,200.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 800.0 | 600.0 | 1.33× faster |
| nvarray | 3 elements | 121.0 | 90.6 | 1.34× faster |
| Arguments: bincount weights | 8 elements | 347.2 | 257.9 | 1.35× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,350.0 | 1,000.0 | 1.35× faster |
| true divide | 1,024 elements | 432.5 | 320.1 | 1.35× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,400.0 | 6,200.0 | 1.35× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 950.0 | 700.0 | 1.36× faster |
| Output reuse: degrees | 8 × 3, float64 | 337.3 | 248.0 | 1.36× faster |
| divide | 1,024 elements | 426.5 | 313.5 | 1.36× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,140.8 | 838.3 | 1.36× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,100.0 | 1.36× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 12,175.0 | 8,920.0 | 1.36× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 950.0 | 1.37× faster |
| Output reuse: round | 512 × 3, float64 | 843.2 | 615.0 | 1.37× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 3,200.0 | 1.38× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,400.0 | 3,200.0 | 1.38× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,100.0 | 800.0 | 1.38× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 799.9 | 1.38× faster |
| arange | 1,024 elements | 536.0 | 389.3 | 1.38× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 2,250.0 | 1.38× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 12,250.0 | 8,880.0 | 1.38× faster |
| Output reuse: radians | 8 × 3, float64 | 287.7 | 208.3 | 1.38× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 650.0 | 1.38× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 12,375.0 | 8,929.9 | 1.39× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,250.0 | 900.0 | 1.39× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,250.0 | 900.0 | 1.39× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,200.0 | 5,900.0 | 1.39× faster |
| zeros | 3 elements | 117.6 | 84.5 | 1.39× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 416.6 | 297.6 | 1.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,500.0 | 1.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,400.0 | 1,000.0 | 1.40× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 446.4 | 317.4 | 1.41× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 8,300.0 | 5,900.0 | 1.41× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 850.0 | 1.41× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,700.0 | 1.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 1,200.0 | 1.42× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 10,200.0 | 7,200.0 | 1.42× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,700.0 | 1,200.0 | 1.42× faster |
| Output reuse: ceil | 512 × 3, float64 | 436.5 | 307.5 | 1.42× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,410.1 | 5,217.9 | 1.42× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,350.0 | 950.0 | 1.42× faster |
| Output reuse: trunc | 8 × 3, float64 | 267.9 | 188.5 | 1.42× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,645.2 | 1,859.1 | 1.42× faster |
| count nonzero | 1,024 elements | 437.4 | 306.8 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,000.0 | 700.0 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 700.0 | 1.43× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| flip | 1,024 elements | 351.0 | 245.3 | 1.43× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,450.0 | 5,900.0 | 1.43× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,150.0 | 800.0 | 1.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,600.0 | 1.44× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 5,700.0 | 1.44× faster |
| Arguments: bincount weights | 512 elements | 813.5 | 565.4 | 1.44× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 900.0 | 1.44× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 900.0 | 1.44× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 900.0 | 1.44× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 900.0 | 1.44× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 900.0 | 1.44× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,300.0 | 900.0 | 1.44× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| Arguments: transpose axes | 8 × 3, float64 | 386.9 | 267.8 | 1.44× faster |
| flip | 3 elements | 355.5 | 245.8 | 1.45× faster |
| where(condition): 1d | 8 elements | 290.0 | 200.0 | 1.45× faster |
| var | 1,024 elements | 5,155.6 | 3,552.9 | 1.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 2,200.0 | 1.45× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 2,400.0 | 1.46× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,850.0 | 1.46× faster |
| isnan | 1,024 elements | 310.8 | 212.5 | 1.46× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,100.0 | 750.0 | 1.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,500.0 | 1.47× faster |
| Arguments: transpose axes | 512 × 3, float64 | 451.3 | 307.5 | 1.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,350.0 | 1,600.0 | 1.47× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 4,700.0 | 3,200.0 | 1.47× faster |
| Output reuse: less equal | 512 × 3, float64 | 525.7 | 357.1 | 1.47× faster |
| add | 1,024 elements | 427.8 | 290.3 | 1.47× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,900.0 | 1.47× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 950.0 | 1.47× faster |
| integer greater | 1,024 elements, int64 | 376.8 | 255.5 | 1.47× faster |
| nvarray | 1,024 elements | 186.0 | 125.8 | 1.48× faster |
| unique | 1,024 elements | 7,560.2 | 5,103.6 | 1.48× faster |
| square | 3 elements | 208.0 | 140.0 | 1.49× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,670.4 | 2,470.0 | 1.49× faster |
| Output reuse: multiply | 512 × 3, float64 | 575.3 | 386.9 | 1.49× faster |
| var | 3 elements | 4,460.0 | 2,997.8 | 1.49× faster |
| left shift | 1,024 elements | 434.9 | 292.3 | 1.49× faster |
| multiply | 1,024 elements | 415.6 | 279.1 | 1.49× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 694.4 | 466.3 | 1.49× faster |
| floor divide | 1,024 elements | 3,989.5 | 2,666.7 | 1.50× faster |
| isfinite | 1,024 elements | 315.8 | 211.0 | 1.50× faster |
| random.seed | seed value | 1,209.5 | 806.5 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,050.0 | 700.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 900.0 | 600.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,200.0 | 800.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 799.9 | 1.50× faster |
| Output reuse: arctan | 8 × 3, float64 | 327.4 | 218.2 | 1.50× faster |
| in-place left shift | 3 elements | 893.0 | 595.0 | 1.50× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,207.2 | 1,463.2 | 1.51× faster |
| bincount | 3 elements | 242.3 | 160.4 | 1.51× faster |
| array | 3 elements | 204.5 | 134.9 | 1.52× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,700.0 | 3,100.0 | 1.52× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,700.0 | 3,100.0 | 1.52× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,082.7 | 4,662.3 | 1.52× faster |
| remainder | 1,024 elements | 4,223.8 | 2,774.9 | 1.52× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,600.0 | 6,300.0 | 1.52× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,050.0 | 1.52× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 6,100.0 | 4,000.0 | 1.53× faster |
| sqrt | 1,024 elements | 512.5 | 335.8 | 1.53× faster |
| frombuffer.writable | 3 elements | 182.9 | 119.8 | 1.53× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,750.0 | 1,800.0 | 1.53× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 850.0 | 1.53× faster |
| integer floor divide | 1,024 elements, int64 | 1,106.5 | 722.7 | 1.53× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,450.0 | 1,600.0 | 1.53× faster |
| greater | 1,024 elements | 353.7 | 230.9 | 1.53× faster |
| fromiter | 3 elements | 376.2 | 245.0 | 1.54× faster |
| Output reuse: abs | 512 × 3, float64 | 426.6 | 277.7 | 1.54× faster |
| Array method: copy | 3 elements | 163.7 | 106.3 | 1.54× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 565.4 | 367.1 | 1.54× faster |
| Output reuse: signbit | 512 × 3, float64 | 436.5 | 282.7 | 1.54× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 337.2 | 218.2 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 2,200.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 2,200.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 2,200.0 | 1.55× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| empty | 3 elements | 122.1 | 78.9 | 1.55× faster |
| vecdot | 1,024 elements | 714.5 | 461.2 | 1.55× faster |
| integer less equal | 1,024 elements, int64 | 379.6 | 245.0 | 1.55× faster |
| sqrt out | 512 elements | 435.0 | 280.0 | 1.55× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 899.9 | 1.56× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 899.9 | 1.56× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,325.0 | 850.0 | 1.56× faster |
| greater equal | 1,024 elements | 362.8 | 232.7 | 1.56× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,300.0 | 6,600.0 | 1.56× faster |
| iterable | 3 elements | 113.2 | 72.5 | 1.56× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,250.0 | 800.0 | 1.56× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,250.0 | 800.0 | 1.56× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,250.0 | 800.0 | 1.56× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,250.0 | 800.0 | 1.56× faster |
| integer less | 1,024 elements, int64 | 373.2 | 238.8 | 1.56× faster |
| random.rand | 1,024 elements | 3,702.7 | 2,366.4 | 1.56× faster |
| Output reuse: sin | 8 × 3, float64 | 357.1 | 228.2 | 1.56× faster |
| Output reuse: floor divide | 8 × 3, float64 | 466.3 | 297.6 | 1.57× faster |
| power | 3 elements | 245.3 | 156.5 | 1.57× faster |
| pow | 3 elements | 245.6 | 156.6 | 1.57× faster |
| integer equal | 1,024 elements, int64 | 373.2 | 237.9 | 1.57× faster |
| round.decimals | 1,024 elements | 1,972.4 | 1,257.3 | 1.57× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,400.0 | 7,900.0 | 1.57× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 724.1 | 461.3 | 1.57× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 778.7 | 496.0 | 1.57× faster |
| integer greater equal | 1,024 elements, int64 | 367.7 | 234.2 | 1.57× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 700.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,450.0 | 6,650.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| where(condition): 2d | 8 × 2 | 440.0 | 280.0 | 1.57× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 700.0 | 1.57× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 700.0 | 1.57× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| in-place floor divide | 3 elements | 1,091.0 | 694.0 | 1.57× faster |
| in-place bitwise xor | 3 elements | 1,091.0 | 694.0 | 1.57× faster |
| degrees | 3 elements | 208.2 | 132.4 | 1.57× faster |
| Array method: astype | 1,024 elements | 426.7 | 271.3 | 1.57× faster |
| equal | 1,024 elements | 391.8 | 249.1 | 1.57× faster |
| Output reuse: sign | 512 × 3, float64 | 843.1 | 535.7 | 1.57× faster |
| multiply | 3 elements | 224.1 | 142.2 | 1.58× faster |
| deg2rad | 3 elements | 206.9 | 131.2 | 1.58× faster |
| rad2deg | 3 elements | 214.9 | 136.2 | 1.58× faster |
| integer subtract | 1,024 elements, int64 | 443.6 | 281.0 | 1.58× faster |
| operator.floordiv | 1,024 elements | 1,136.9 | 720.1 | 1.58× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,900.0 | 1.58× faster |
| sin out | 8 elements | 300.0 | 190.0 | 1.58× faster |
| Arguments: empty like shape | 512 × 3, float64 | 391.8 | 248.0 | 1.58× faster |
| add | 3 elements | 235.1 | 148.8 | 1.58× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| integer divmod | 1,024 elements, int64 | 1,776.9 | 1,117.8 | 1.59× faster |
| Output reuse: arcsin | 8 × 3, float64 | 347.2 | 218.3 | 1.59× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 2,450.0 | 1.59× faster |
| mod | 3 elements | 238.5 | 149.8 | 1.59× faster |
| less equal | 1,024 elements | 379.6 | 238.2 | 1.59× faster |
| Array method: flatten | 3 elements | 165.9 | 104.1 | 1.59× faster |
| mod | 1,024 elements | 4,268.1 | 2,669.2 | 1.60× faster |
| remainder | 3 elements | 238.7 | 149.2 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 750.0 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 750.0 | 1.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 750.0 | 1.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,500.0 | 1.60× faster |
| Output reuse: square | 8 × 3, float64 | 317.5 | 198.4 | 1.60× faster |
| fmin | 1,024 elements | 443.4 | 277.0 | 1.60× faster |
| iterable | 1,024 elements | 113.7 | 71.0 | 1.60× faster |
| less | 1,024 elements | 374.6 | 233.7 | 1.60× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,850.0 | 2,400.0 | 1.60× faster |
| Array protocol: unpickle | 3 int64 elements | 2,350.6 | 1,463.9 | 1.61× faster |
| operator.divmod | 1,024 elements | 1,819.9 | 1,132.7 | 1.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,700.0 | 2,300.0 | 1.61× faster |
| integer multiply | 1,024 elements, int64 | 571.1 | 354.5 | 1.61× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,800.0 | 1.61× faster |
| Output reuse: trunc | 512 × 3, float64 | 495.9 | 307.6 | 1.61× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,550.0 | 1.61× faster |
| Output reuse: rint | 512 × 3, float64 | 496.0 | 307.5 | 1.61× faster |
| Array method: copy | 1,024 elements | 304.9 | 188.9 | 1.61× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,959.9 | 3,065.2 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,700.0 | 1,050.0 | 1.62× faster |
| Output reuse: log | 8 × 3, float64 | 337.3 | 208.3 | 1.62× faster |
| subtract | 3 elements | 231.7 | 143.0 | 1.62× faster |
| fabs | 3 elements | 221.4 | 136.5 | 1.62× faster |
| signbit | 1,024 elements | 319.7 | 197.1 | 1.62× faster |
| Output reuse: divide | 512 × 3, float64 | 724.1 | 446.4 | 1.62× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 800.0 | 1.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 2,400.0 | 1.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 800.0 | 1.62× faster |
| Output reuse: minimum | 512 × 3, float64 | 754.0 | 461.3 | 1.63× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 446.4 | 272.8 | 1.64× faster |
| take | 1,024 elements | 1,315.7 | 803.8 | 1.64× faster |
| Output reuse: log1p | 8 × 3, float64 | 357.2 | 218.2 | 1.64× faster |
| integer operator.less equal | 1,024 elements, int64 | 398.8 | 243.6 | 1.64× faster |
| isinf | 1,024 elements | 350.5 | 214.0 | 1.64× faster |
| integer operator.greater | 1,024 elements, int64 | 390.6 | 238.3 | 1.64× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,200.0 | 5,000.0 | 1.64× faster |
| Array method: flatten | 1,024 elements | 311.6 | 189.7 | 1.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,150.0 | 700.0 | 1.64× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,400.0 | 1.64× faster |
| Output reuse: logical not | 512 × 3, float64 | 962.2 | 585.3 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,950.0 | 2,400.0 | 1.65× faster |
| Output reuse: divmod | 8 × 3, float64 | 833.2 | 505.9 | 1.65× faster |
| around.decimals | 1,024 elements | 1,993.7 | 1,210.5 | 1.65× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,400.0 | 850.0 | 1.65× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,400.0 | 850.0 | 1.65× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,400.0 | 850.0 | 1.65× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,700.0 | 1.65× faster |
| integer operator.less | 1,024 elements, int64 | 395.6 | 239.5 | 1.65× faster |
| fmax | 3 elements | 247.8 | 149.4 | 1.66× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,450.0 | 6,900.0 | 1.66× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,300.0 | 5,000.0 | 1.66× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,300.0 | 5,000.0 | 1.66× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 5,900.0 | 1.66× faster |
| integer operator.equal | 1,024 elements, int64 | 396.4 | 238.3 | 1.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,000.0 | 1,200.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: exp | 8 × 3, float64 | 347.2 | 208.3 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 899.9 | 1.67× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 446.4 | 267.8 | 1.67× faster |
| logical xor | 1,024 elements | 828.6 | 496.2 | 1.67× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,904.2 | 4,126.7 | 1.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,600.0 | 1,550.0 | 1.68× faster |
| integer operator.greater equal | 1,024 elements, int64 | 402.4 | 239.6 | 1.68× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 2,200.0 | 1.68× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,900.0 | 1.68× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,600.0 | 950.0 | 1.68× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 803.5 | 476.2 | 1.69× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,600.0 | 1.69× faster |
| sqrt out | 8 elements | 270.0 | 160.0 | 1.69× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 450.9 | 267.0 | 1.69× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 922.6 | 545.6 | 1.69× faster |
| log1p | 3 elements | 217.5 | 128.6 | 1.69× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 1,300.0 | 1.69× faster |
| trunc | 3 elements | 241.3 | 142.5 | 1.69× faster |
| Arguments: fromiter count | 8 Python integers | 605.1 | 357.2 | 1.69× faster |
| integer not equal | 1,024 elements, int64 | 402.3 | 237.1 | 1.70× faster |
| integer operator.multiply | 1,024 elements, int64 | 597.9 | 352.1 | 1.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 2,000.0 | 1.70× faster |
| Output reuse: log2 | 8 × 3, float64 | 337.3 | 198.4 | 1.70× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,000.0 | 4,700.0 | 1.70× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 11,150.0 | 6,550.0 | 1.70× faster |
| bitwise and | 1,024 elements | 448.7 | 263.5 | 1.70× faster |
| arctan | 1,024 elements | 3,287.8 | 1,930.4 | 1.70× faster |
| bitwise or | 1,024 elements | 448.7 | 263.4 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,350.0 | 1.70× faster |
| Output reuse: sinh | 8 × 3, float64 | 456.3 | 267.8 | 1.70× faster |
| signbit | 3 elements | 209.0 | 122.6 | 1.70× faster |
| integer maximum | 1,024 elements, int64 | 406.2 | 238.1 | 1.71× faster |
| floor divide | 3 elements | 242.4 | 141.9 | 1.71× faster |
| Output reuse: invert | 8 × 3, int64 | 322.3 | 188.5 | 1.71× faster |
| right shift | 1,024 elements | 516.0 | 301.7 | 1.71× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 458.5 | 268.0 | 1.71× faster |
| in-place bitwise and | 1,024 elements | 1,190.0 | 695.0 | 1.71× faster |
| in-place bitwise xor | 1,024 elements | 1,190.0 | 695.0 | 1.71× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,905.4 | 2,861.9 | 1.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,200.0 | 700.0 | 1.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,200.0 | 700.0 | 1.71× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| in-place right shift | 1,024 elements | 1,190.0 | 694.0 | 1.71× faster |
| pow | 1,024 elements | 6,455.9 | 3,758.6 | 1.72× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,559.9 | 3,230.0 | 1.72× faster |
| power | 1,024 elements | 6,457.0 | 3,749.5 | 1.72× faster |
| bitwise xor | 1,024 elements | 453.0 | 262.5 | 1.73× faster |
| square | 1,024 elements | 390.2 | 225.9 | 1.73× faster |
| not equal | 1,024 elements | 408.0 | 236.2 | 1.73× faster |
| integer operator.subtract | 1,024 elements, int64 | 477.9 | 276.6 | 1.73× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,286.1 | 4,215.9 | 1.73× faster |
| Arguments: tobytes order | 8 × 3, float64 | 317.4 | 183.5 | 1.73× faster |
| indices | 32 × 32 | 2,212.9 | 1,279.0 | 1.73× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,150.0 | 4,700.0 | 1.73× faster |
| Output reuse: concatenate | 8 × 3, float64 | 550.6 | 317.4 | 1.73× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,900.0 | 1.74× faster |
| radians | 3 elements | 205.6 | 118.2 | 1.74× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 500.9 | 287.7 | 1.74× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,550.0 | 1.74× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,550.0 | 1.74× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 222.3 | 127.5 | 1.74× faster |
| Array method: all | 1,024 elements | 732.9 | 419.6 | 1.75× faster |
| 3D vector addition | pre-existing rows | 251.1 | 143.7 | 1.75× faster |
| Output reuse: sqrt | 8 × 3, float64 | 277.7 | 158.8 | 1.75× faster |
| Output reuse: signbit | 8 × 3, float64 | 277.7 | 158.7 | 1.75× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,400.0 | 800.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,400.0 | 800.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,400.0 | 800.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| Output reuse: abs | 8 × 3, float64 | 277.8 | 158.7 | 1.75× faster |
| Output reuse: ceil | 8 × 3, float64 | 277.8 | 158.7 | 1.75× faster |
| Output reuse: rint | 8 × 3, float64 | 277.8 | 158.7 | 1.75× faster |
| Output reuse: isnan | 8 × 3, float64 | 277.8 | 158.7 | 1.75× faster |
| Output reuse: cos | 8 × 3, float64 | 347.2 | 198.3 | 1.75× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 2,050.0 | 1.76× faster |
| 2D vector addition | pre-existing rows | 251.1 | 142.9 | 1.76× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,650.0 | 1.76× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,900.0 | 1,650.0 | 1.76× faster |
| atleast 2d | 3 elements | 370.9 | 211.0 | 1.76× faster |
| Output reuse: negative | 512 × 3, float64 | 471.2 | 267.8 | 1.76× faster |
| fmin.different | 1,024 elements | 426.5 | 242.3 | 1.76× faster |
| operator.xor | 1,024 elements | 471.6 | 267.6 | 1.76× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| Output reuse: sign | 8 × 3, float64 | 297.6 | 168.6 | 1.77× faster |
| 2D vector subtraction | pre-existing rows | 249.6 | 141.4 | 1.77× faster |
| fmin | 3 elements | 265.6 | 150.4 | 1.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,650.0 | 1,500.0 | 1.77× faster |
| 3D vector component-wise multiplication | pre-existing rows | 251.4 | 142.2 | 1.77× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,094.1 | 2,314.9 | 1.77× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 3D vector subtraction | pre-existing rows | 250.1 | 141.3 | 1.77× faster |
| integer add | 3 elements, int64 | 227.1 | 128.2 | 1.77× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,775.0 | 3,260.0 | 1.77× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 2,200.0 | 1.77× faster |
| 2D vector component-wise multiplication | pre-existing rows | 249.5 | 140.7 | 1.77× faster |
| ndim | 1,024 elements | 160.4 | 90.4 | 1.77× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,900.0 | 6,700.0 | 1.78× faster |
| Output reuse: add | 8 × 3, float64 | 396.8 | 223.2 | 1.78× faster |
| Output reuse: equal | 512 × 3, float64 | 634.9 | 357.1 | 1.78× faster |
| diagonal | 1 × 3 | 503.4 | 282.5 | 1.78× faster |
| operator.left shift | 1,024 elements | 508.9 | 285.4 | 1.78× faster |
| arcsin | 1,024 elements | 3,939.7 | 2,208.9 | 1.78× faster |
| Arguments: astype dtype | 8 × 3, float64 | 248.0 | 138.9 | 1.79× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,250.0 | 700.0 | 1.79× faster |
| operator.right shift | 1,024 elements | 538.1 | 301.2 | 1.79× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 8,400.0 | 4,700.0 | 1.79× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 8,400.0 | 4,700.0 | 1.79× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,900.0 | 1.79× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,765.0 | 985.0 | 1.79× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,700.0 | 4,850.0 | 1.79× faster |
| fmin.different | 3 elements | 211.5 | 117.7 | 1.80× faster |
| diagonal | 32 × 32 | 506.9 | 282.0 | 1.80× faster |
| Output reuse: tan | 8 × 3, float64 | 357.1 | 198.4 | 1.80× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,900.0 | 5,500.0 | 1.80× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,350.0 | 750.0 | 1.80× faster |
| sinh | 3 elements | 251.2 | 139.5 | 1.80× faster |
| Output reuse: arccos | 8 × 3, float64 | 411.7 | 228.2 | 1.80× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,500.0 | 4,700.0 | 1.81× faster |
| Output reuse: log10 | 8 × 3, float64 | 376.9 | 208.3 | 1.81× faster |
| arctan | 3 elements | 226.4 | 125.1 | 1.81× faster |
| logical xor | 3 elements | 225.9 | 124.7 | 1.81× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 14,894.7 | 8,218.6 | 1.81× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,600.0 | 6,400.0 | 1.81× faster |
| Output reuse: isfinite | 8 × 3, float64 | 287.7 | 158.7 | 1.81× faster |
| integer minimum | 1,024 elements, int64 | 418.9 | 230.8 | 1.81× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,650.0 | 1.82× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 396.8 | 218.2 | 1.82× faster |
| Output reuse: divide | 8 × 3, float64 | 396.8 | 218.2 | 1.82× faster |
| divide | 3 elements | 220.1 | 120.8 | 1.82× faster |
| arcsinh | 3 elements | 256.2 | 140.5 | 1.82× faster |
| integer subtract | 3 elements, int64 | 228.8 | 125.4 | 1.82× faster |
| integer add | 1,024 elements, int64 | 444.6 | 243.5 | 1.83× faster |
| subtract | 1,024 elements | 417.4 | 228.6 | 1.83× faster |
| true divide | 3 elements | 222.7 | 121.9 | 1.83× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,600.0 | 5,800.0 | 1.83× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,000.0 | 8,200.0 | 1.83× faster |
| trunc | 1,024 elements | 393.7 | 215.0 | 1.83× faster |
| Output reuse: clip | 512 × 3, float64 | 1,835.1 | 1,002.0 | 1.83× faster |
| ndim | 3 elements | 161.9 | 88.4 | 1.83× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,750.0 | 1,500.0 | 1.83× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,800.0 | 4,800.0 | 1.83× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,750.0 | 1,500.0 | 1.83× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise and | 3 elements | 1,091.5 | 595.0 | 1.83× faster |
| in-place bitwise or | 3 elements | 1,091.5 | 595.0 | 1.83× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,180.0 | 3,362.8 | 1.84× faster |
| Output reuse: remainder | 8 × 3, float64 | 456.3 | 248.0 | 1.84× faster |
| arcsin | 3 elements | 239.8 | 130.1 | 1.84× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| arcsinh | 1,024 elements | 6,332.8 | 3,426.8 | 1.85× faster |
| Output reuse: greater equal | 512 × 3, float64 | 550.6 | 297.6 | 1.85× faster |
| Output reuse: fmax | 512 × 3, float64 | 863.0 | 466.2 | 1.85× faster |
| Output reuse: exp | 512 × 3, float64 | 4,602.8 | 2,480.0 | 1.86× faster |
| arange | 3 elements | 245.1 | 132.0 | 1.86× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,300.0 | 699.9 | 1.86× faster |
| integer divmod | 3 elements, int64 | 503.9 | 271.2 | 1.86× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,300.0 | 5,000.0 | 1.86× faster |
| Output reuse: minimum | 8 × 3, float64 | 396.7 | 213.2 | 1.86× faster |
| Output reuse: fmin | 512 × 3, float64 | 868.0 | 466.2 | 1.86× faster |
| greater equal | 3 elements | 211.9 | 113.6 | 1.87× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,400.0 | 750.0 | 1.87× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,500.0 | 1.87× faster |
| operator.divmod | 3 elements | 536.8 | 287.5 | 1.87× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,900.0 | 5,300.0 | 1.87× faster |
| squeeze | 1 × 16 × 64 | 224.4 | 120.1 | 1.87× faster |
| Array method: astype | 3 elements | 211.0 | 112.9 | 1.87× faster |
| exp | 1,024 elements | 3,109.6 | 1,663.8 | 1.87× faster |
| concatenate | 1,024 elements | 669.3 | 358.0 | 1.87× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 2,300.0 | 1.87× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 872.9 | 466.2 | 1.87× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,750.0 | 2,000.0 | 1.88× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,000.0 | 4,800.0 | 1.88× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 800.0 | 1.88× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,061.4 | 565.4 | 1.88× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,547.8 | 5,079.0 | 1.88× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,700.0 | 1.88× faster |
| Output reuse: maximum | 512 × 3, float64 | 877.9 | 466.2 | 1.88× faster |
| Array method: min | 1,024 elements | 433.9 | 230.2 | 1.88× faster |
| log10 | 3 elements | 245.3 | 130.1 | 1.89× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 411.7 | 218.2 | 1.89× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,500.0 | 4,500.0 | 1.89× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,150.0 | 5,900.0 | 1.89× faster |
| integer power | 1,024 elements, int64 | 1,279.1 | 676.3 | 1.89× faster |
| rint | 3 elements | 233.8 | 123.6 | 1.89× faster |
| arctan2 | 3 elements | 246.3 | 130.1 | 1.89× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,750.0 | 1,450.0 | 1.90× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 1,000.0 | 1.90× faster |
| in-place floor divide | 1,024 elements | 1,885.0 | 992.0 | 1.90× faster |
| Output reuse: not equal | 512 × 3, float64 | 669.6 | 352.2 | 1.90× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 6,350.0 | 1.91× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 416.6 | 218.3 | 1.91× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,200.0 | 2,200.0 | 1.91× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,260.0 | 660.0 | 1.91× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,150.0 | 1,650.0 | 1.91× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 416.6 | 218.2 | 1.91× faster |
| expm1 | 3 elements | 243.8 | 127.6 | 1.91× faster |
| fmax | 1,024 elements | 466.2 | 243.8 | 1.91× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 436.5 | 228.2 | 1.91× faster |
| logical or | 3 elements | 229.4 | 119.8 | 1.91× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 18,300.0 | 9,550.0 | 1.92× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 2,400.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 1,200.0 | 1.92× faster |
| integer negative | 1,024 elements, int64 | 350.0 | 182.6 | 1.92× faster |
| empty like | 3 elements | 182.7 | 95.3 | 1.92× faster |
| random.uniform | 1,024 elements | 4,668.7 | 2,431.5 | 1.92× faster |
| integer multiply | 3 elements, int64 | 236.2 | 123.0 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| integer operator.not equal | 1,024 elements, int64 | 443.9 | 230.4 | 1.93× faster |
| Output reuse: expm1 | 8 × 3, float64 | 401.7 | 208.3 | 1.93× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,050.0 | 2,100.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,350.0 | 700.0 | 1.93× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,350.0 | 700.0 | 1.93× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,400.0 | 2,800.0 | 1.93× faster |
| unique: return counts | 512 elements | 6,355.0 | 3,295.0 | 1.93× faster |
| logical and | 1,024 elements | 710.2 | 367.5 | 1.93× faster |
| integer pow | 1,024 elements, int64 | 1,475.1 | 763.1 | 1.93× faster |
| log | 3 elements | 238.8 | 123.1 | 1.94× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,700.0 | 1.94× faster |
| Array method: max | 1,024 elements | 436.0 | 224.5 | 1.94× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 16,900.0 | 8,700.0 | 1.94× faster |
| abs | 1,024 elements | 360.8 | 185.6 | 1.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,700.0 | 1,900.0 | 1.95× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,700.0 | 1,900.0 | 1.95× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 367.1 | 188.5 | 1.95× faster |
| exp | 3 elements | 240.8 | 123.6 | 1.95× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,950.0 | 1,000.0 | 1.95× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,950.0 | 1,000.0 | 1.95× faster |
| Output reuse: invert | 512 × 3, int64 | 600.2 | 307.6 | 1.95× faster |
| bitwise and | 3 elements | 224.2 | 114.9 | 1.95× faster |
| integer power | 3 elements, int64 | 227.1 | 116.2 | 1.95× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,341.8 | 2,727.9 | 1.96× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,350.0 | 1,200.0 | 1.96× faster |
| where(condition): 1d | 512 elements | 1,000.0 | 510.0 | 1.96× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,400.0 | 5,300.0 | 1.96× faster |
| log2 | 3 elements | 240.8 | 122.6 | 1.96× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,000.0 | 5,600.0 | 1.96× faster |
| integer floor divide | 3 elements, int64 | 225.9 | 115.0 | 1.96× faster |
| empty like | 1,024 elements | 194.1 | 98.8 | 1.96× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,400.0 | 5,800.0 | 1.97× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 605.1 | 307.5 | 1.97× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 615.0 | 312.5 | 1.97× faster |
| isscalar | 1,024 elements | 508.4 | 258.2 | 1.97× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,350.0 | 1,700.0 | 1.97× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 319.5 | 162.0 | 1.97× faster |
| minimum | 3 elements | 231.0 | 117.0 | 1.97× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,500.0 | 7,850.0 | 1.97× faster |
| absolute | 1,024 elements | 362.4 | 183.5 | 1.97× faster |
| maximum | 3 elements | 225.6 | 114.2 | 1.98× faster |
| Output reuse: floor | 512 × 3, float64 | 510.9 | 257.9 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,900.0 | 5,500.0 | 1.98× faster |
| integer pow | 3 elements, int64 | 238.6 | 120.3 | 1.98× faster |
| integer greater | 3 elements, int64 | 220.7 | 111.1 | 1.99× faster |
| linalg.norm | 1,024 elements | 1,050.2 | 528.6 | 1.99× faster |
| bitwise or | 3 elements | 221.7 | 111.4 | 1.99× faster |
| right shift | 3 elements | 223.9 | 112.5 | 1.99× faster |
| integer less equal | 3 elements, int64 | 228.8 | 114.9 | 1.99× faster |
| in-place bitwise or | 1,024 elements | 1,389.0 | 695.0 | 2.00× faster |
| isnan | 3 elements | 209.5 | 104.8 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,350.0 | 2.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 950.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 900.0 | 2.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,550.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,550.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,600.0 | 2.00× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 920.0 | 460.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 900.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 750.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,400.0 | 700.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| Output reuse: greater equal | 8 × 3, float64 | 396.8 | 198.4 | 2.00× faster |
| copysign | 3 elements | 262.2 | 131.1 | 2.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 999.9 | 2.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 999.9 | 2.00× faster |
| Output reuse: less | 512 × 3, float64 | 615.1 | 307.5 | 2.00× faster |
| negative | 1,024 elements | 375.7 | 187.8 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,388.5 | 694.0 | 2.00× faster |
| normalize | 1,024 elements | 1,663.8 | 830.8 | 2.00× faster |
| integer less | 3 elements, int64 | 228.9 | 113.9 | 2.01× faster |
| isscalar | 3 elements | 504.9 | 251.2 | 2.01× faster |
| rint | 1,024 elements | 361.5 | 179.7 | 2.01× faster |
| hypot | 3 elements | 222.9 | 110.6 | 2.02× faster |
| logical and | 3 elements | 228.6 | 113.3 | 2.02× faster |
| logical or | 1,024 elements | 701.6 | 347.7 | 2.02× faster |
| copy | 3 elements | 301.9 | 149.4 | 2.02× faster |
| expm1 | 1,024 elements | 3,589.2 | 1,776.0 | 2.02× faster |
| integer equal | 3 elements, int64 | 228.2 | 112.9 | 2.02× faster |
| left shift | 3 elements | 235.4 | 116.4 | 2.02× faster |
| isinf | 3 elements | 214.0 | 105.8 | 2.02× faster |
| bitwise xor | 3 elements | 223.0 | 110.2 | 2.02× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,500.0 | 4,200.0 | 2.02× faster |
| ceil | 1,024 elements | 368.7 | 182.1 | 2.02× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,150.0 | 6,000.0 | 2.02× faster |
| Arguments: tobytes order | 512 × 3, float64 | 724.1 | 357.1 | 2.03× faster |
| log1p | 1,024 elements | 4,665.6 | 2,294.8 | 2.03× faster |
| concatenate | 3 elements | 356.5 | 175.3 | 2.03× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,100.0 | 5,450.0 | 2.04× faster |
| Array protocol: pickle | 3 int64 elements | 3,723.5 | 1,828.1 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,500.0 | 2,700.0 | 2.04× faster |
| sin | 3 elements | 214.0 | 104.9 | 2.04× faster |
| integer operator.power | 3 elements, int64 | 245.9 | 120.5 | 2.04× faster |
| integer mod | 3 elements, int64 | 228.1 | 111.7 | 2.04× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 4,500.0 | 2.04× faster |
| integer operator.add | 3 elements, int64 | 250.9 | 122.6 | 2.05× faster |
| integer operator.add | 1,024 elements, int64 | 475.5 | 232.3 | 2.05× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,600.0 | 4,200.0 | 2.05× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,100.0 | 2,000.0 | 2.05× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 813.5 | 396.8 | 2.05× faster |
| atleast 2d | 1,024 elements | 388.3 | 189.2 | 2.05× faster |
| sign | 1,024 elements | 671.9 | 327.3 | 2.05× faster |
| cos | 3 elements | 209.2 | 101.8 | 2.06× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 1,700.0 | 2.06× faster |
| integer operator.multiply | 3 elements, int64 | 249.2 | 121.0 | 2.06× faster |
| Output reuse: floor | 8 × 3, float64 | 327.3 | 158.7 | 2.06× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,550.0 | 5,600.0 | 2.06× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,650.0 | 800.0 | 2.06× faster |
| Output reuse: negative | 8 × 3, float64 | 327.4 | 158.7 | 2.06× faster |
| Output reuse: positive | 8 × 3, float64 | 327.4 | 158.7 | 2.06× faster |
| Output reuse: isinf | 8 × 3, float64 | 327.4 | 158.7 | 2.06× faster |
| less equal | 3 elements | 229.9 | 111.4 | 2.06× faster |
| Output reuse: greater | 512 × 3, float64 | 615.1 | 297.6 | 2.07× faster |
| integer divide | 1,024 elements, int64 | 1,141.7 | 552.1 | 2.07× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,550.0 | 5,100.0 | 2.07× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,350.0 | 2,100.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,400.0 | 2.07× faster |
| integer true divide | 1,024 elements, int64 | 1,137.6 | 549.0 | 2.07× faster |
| equal | 3 elements | 229.0 | 110.4 | 2.07× faster |
| tan | 3 elements | 213.1 | 102.7 | 2.07× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,150.0 | 2,000.0 | 2.08× faster |
| 3D vector component-wise division | pre-existing rows | 246.4 | 118.7 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D vector component-wise division | pre-existing rows | 245.6 | 118.2 | 2.08× faster |
| Output reuse: power | 8 × 3, float64 | 515.8 | 248.0 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,250.0 | 2.08× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,108.0 | 1,011.8 | 2.08× faster |
| integer operator.negative | 1,024 elements, int64 | 374.3 | 179.6 | 2.08× faster |
| arccos | 3 elements | 212.2 | 101.7 | 2.09× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 940.0 | 450.0 | 2.09× faster |
| integer operator.subtract | 3 elements, int64 | 249.7 | 119.3 | 2.09× faster |
| integer not equal | 3 elements, int64 | 233.2 | 111.4 | 2.09× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,289.6 | 615.1 | 2.10× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 2,000.0 | 2.10× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,150.0 | 1,500.0 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 1,000.0 | 2.10× faster |
| Output reuse: fmin | 8 × 3, float64 | 396.8 | 188.5 | 2.11× faster |
| Output reuse: vecdot | 8 × 3, float64 | 585.3 | 277.8 | 2.11× faster |
| copy | 1,024 elements | 439.4 | 208.5 | 2.11× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,650.0 | 5,050.0 | 2.11× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,517.8 | 719.1 | 2.11× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,800.0 | 1,800.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 900.0 | 2.11× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 900.0 | 2.11× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 900.0 | 2.11× faster |
| frombuffer | 3 elements | 214.2 | 101.4 | 2.11× faster |
| size | 1,024 elements | 197.1 | 93.3 | 2.11× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,300.0 | 4,400.0 | 2.11× faster |
| integer minimum | 3 elements, int64 | 226.5 | 107.1 | 2.11× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,750.0 | 1,300.0 | 2.12× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,150.9 | 543.7 | 2.12× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,700.0 | 2.12× faster |
| not equal | 3 elements | 233.9 | 110.1 | 2.12× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,349.5 | 4,400.0 | 2.12× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,600.0 | 2.12× faster |
| Output reuse: fabs | 8 × 3, float64 | 337.3 | 158.7 | 2.13× faster |
| less | 3 elements | 234.5 | 110.0 | 2.13× faster |
| integer operator.greater | 3 elements, int64 | 246.5 | 115.6 | 2.13× faster |
| size | 3 elements | 200.1 | 93.8 | 2.13× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,500.0 | 2.13× faster |
| Arguments: take clip | 512 × 3, float64 | 1,884.7 | 882.9 | 2.13× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,580.0 | 740.0 | 2.14× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,400.0 | 4,400.0 | 2.14× faster |
| sign | 3 elements | 212.3 | 99.1 | 2.14× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 700.0 | 2.14× faster |
| floor | 1,024 elements | 371.0 | 173.1 | 2.14× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,800.0 | 5,500.0 | 2.15× faster |
| Output reuse: tan | 512 × 3, float64 | 5,783.2 | 2,693.2 | 2.15× faster |
| integer absolute | 3 elements, int64 | 200.8 | 93.5 | 2.15× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,150.0 | 1,000.0 | 2.15× faster |
| integer maximum | 3 elements, int64 | 225.0 | 104.5 | 2.15× faster |
| column stack | 1,024 elements | 1,665.7 | 773.5 | 2.15× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,400.0 | 3,900.0 | 2.15× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| integer remainder | 3 elements, int64 | 237.1 | 110.0 | 2.16× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,700.0 | 4,500.0 | 2.16× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,450.0 | 1,600.0 | 2.16× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 406.7 | 188.5 | 2.16× faster |
| Output reuse: subtract | 8 × 3, float64 | 406.7 | 188.5 | 2.16× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,500.0 | 4,400.0 | 2.16× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,900.0 | 5,499.5 | 2.16× faster |
| logical not | 1,024 elements | 656.9 | 303.2 | 2.17× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 600.0 | 2.17× faster |
| integer positive | 1,024 elements, int64 | 414.5 | 191.3 | 2.17× faster |
| Output reuse: copysign | 8 × 3, float64 | 386.9 | 178.5 | 2.17× faster |
| tan | 1,024 elements | 4,261.7 | 1,963.3 | 2.17× faster |
| logical not | 3 elements | 214.6 | 98.8 | 2.17× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 1,150.0 | 2.17× faster |
| operator.floordiv | 3 elements | 244.9 | 112.6 | 2.17× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,600.0 | 6,250.0 | 2.18× faster |
| integer absolute | 1,024 elements, int64 | 386.4 | 177.4 | 2.18× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,050.0 | 4,150.0 | 2.18× faster |
| positive | 3 elements | 211.4 | 96.8 | 2.18× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,150.0 | 1,900.0 | 2.18× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,938.9 | 3,164.5 | 2.19× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,500.0 | 2.20× faster |
| sum method: out | 8 × 4 × 3, float64 | 905.0 | 410.0 | 2.21× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,200.0 | 1,900.0 | 2.21× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,200.0 | 1,900.0 | 2.21× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,200.0 | 1,900.0 | 2.21× faster |
| interp.periodic | 1,024 elements | 21,387.3 | 9,672.4 | 2.21× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 5,600.0 | 2.21× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,100.0 | 1,400.0 | 2.21× faster |
| integer negative | 3 elements, int64 | 212.8 | 95.8 | 2.22× faster |
| bitwise invert | 3 elements | 214.8 | 96.7 | 2.22× faster |
| Output reuse: fmax | 8 × 3, float64 | 396.8 | 178.6 | 2.22× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,350.0 | 2.22× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,000.0 | 1,800.0 | 2.22× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,000.0 | 900.0 | 2.22× faster |
| integer operator.bitwise and | 3 elements, int64 | 248.1 | 111.6 | 2.22× faster |
| bitwise not | 3 elements | 215.3 | 96.7 | 2.23× faster |
| integer abs | 3 elements, int64 | 193.1 | 86.7 | 2.23× faster |
| integer operator.bitwise or | 3 elements, int64 | 252.8 | 113.4 | 2.23× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| invert | 3 elements | 214.7 | 96.2 | 2.23× faster |
| integer positive | 3 elements, int64 | 212.5 | 95.1 | 2.23× faster |
| operator.right shift | 3 elements | 249.2 | 111.5 | 2.23× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 850.0 | 2.24× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 850.0 | 2.24× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 850.0 | 2.24× faster |
| frombuffer | 1,024 elements | 225.1 | 100.4 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,000.0 | 4,900.0 | 2.24× faster |
| operator.xor | 3 elements | 249.7 | 111.2 | 2.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| integer abs | 1,024 elements, int64 | 378.2 | 167.8 | 2.25× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,400.0 | 5,500.0 | 2.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,550.0 | 2.26× faster |
| integer operator.less | 3 elements, int64 | 251.7 | 111.4 | 2.26× faster |
| sqrt | 3 elements | 205.5 | 90.9 | 2.26× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,000.0 | 5,300.0 | 2.26× faster |
| integer operator.less equal | 3 elements, int64 | 253.3 | 111.7 | 2.27× faster |
| integer operator.remainder | 3 elements, int64 | 247.6 | 109.1 | 2.27× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,750.0 | 1,650.0 | 2.27× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,500.0 | 1,100.0 | 2.27× faster |
| integer operator.equal | 3 elements, int64 | 253.2 | 111.4 | 2.27× faster |
| isfinite | 3 elements | 251.7 | 110.7 | 2.27× faster |
| 2D vector absolute value | pre-existing rows | 207.6 | 91.2 | 2.28× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,400.0 | 5,000.0 | 2.28× faster |
| operator.left shift | 3 elements | 252.7 | 110.7 | 2.28× faster |
| Array method: prod | 3 elements | 419.9 | 183.9 | 2.28× faster |
| integer operator.not equal | 3 elements, int64 | 266.5 | 116.7 | 2.28× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 1,050.0 | 2.29× faster |
| integer greater equal | 3 elements, int64 | 242.8 | 106.1 | 2.29× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,100.0 | 3,100.0 | 2.29× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,750.0 | 1,200.0 | 2.29× faster |
| integer operator.power | 1,024 elements, int64 | 1,493.9 | 651.3 | 2.29× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,100.0 | 1,350.0 | 2.30× faster |
| integer operator.greater equal | 3 elements, int64 | 254.3 | 110.7 | 2.30× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,300.0 | 999.9 | 2.30× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 999.9 | 2.30× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| Output reuse: round | 8 × 3, float64 | 664.6 | 287.7 | 2.31× faster |
| greater | 3 elements | 228.6 | 98.9 | 2.31× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,250.0 | 2,700.0 | 2.31× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,800.0 | 3,800.0 | 2.32× faster |
| negative | 3 elements | 212.6 | 91.7 | 2.32× faster |
| 3D vector absolute value | pre-existing rows | 209.8 | 90.4 | 2.32× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,500.0 | 2,800.0 | 2.32× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,900.0 | 9,000.0 | 2.32× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 530.7 | 228.1 | 2.33× faster |
| vstack | 1,024 elements | 1,528.7 | 656.9 | 2.33× faster |
| absolute | 3 elements | 211.2 | 90.7 | 2.33× faster |
| shape | 3 elements | 166.8 | 71.5 | 2.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 16,600.0 | 7,100.0 | 2.34× faster |
| integer operator.absolute | 1,024 elements, int64 | 416.8 | 178.0 | 2.34× faster |
| ceil | 3 elements | 209.6 | 89.5 | 2.34× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,050.0 | 1,300.0 | 2.35× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,400.0 | 2,300.0 | 2.35× faster |
| Output reuse: less | 8 × 3, float64 | 466.2 | 198.4 | 2.35× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,350.0 | 1,000.0 | 2.35× faster |
| arccos | 1,024 elements | 4,112.2 | 1,748.9 | 2.35× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,925.2 | 2,093.1 | 2.35× faster |
| Output reuse: equal | 8 × 3, float64 | 396.8 | 168.6 | 2.35× faster |
| Output reuse: not equal | 8 × 3, float64 | 396.8 | 168.6 | 2.35× faster |
| abs | 3 elements | 211.6 | 89.8 | 2.36× faster |
| Array method: min | 3 elements | 345.6 | 146.6 | 2.36× faster |
| Output reuse: right shift | 512 × 3, int64 | 748.9 | 317.5 | 2.36× faster |
| result type | 1,024 elements | 156.4 | 66.3 | 2.36× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,100.0 | 4,700.0 | 2.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,100.0 | 2.36× faster |
| result type | 3 elements | 157.1 | 66.3 | 2.37× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 1,350.0 | 2.37× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,900.0 | 800.0 | 2.38× faster |
| copysign | 1,024 elements | 700.6 | 294.4 | 2.38× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,500.0 | 1,050.0 | 2.38× faster |
| Output reuse: greater | 8 × 3, float64 | 401.7 | 168.6 | 2.38× faster |
| 2D vector unary plus | pre-existing rows | 227.9 | 95.6 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| invert | 1,024 elements | 426.8 | 178.9 | 2.39× faster |
| 3D vector unary plus | pre-existing rows | 227.0 | 95.1 | 2.39× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,300.0 | 1,800.0 | 2.39× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,300.0 | 1,800.0 | 2.39× faster |
| floor | 3 elements | 210.0 | 87.9 | 2.39× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 980.0 | 410.0 | 2.39× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| bitwise invert | 1,024 elements | 428.7 | 178.0 | 2.41× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,650.0 | 1,100.0 | 2.41× faster |
| Output reuse: hypot | 8 × 3, float64 | 525.8 | 218.2 | 2.41× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,735.0 | 720.0 | 2.41× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,050.0 | 850.0 | 2.41× faster |
| divmod | 1,024 elements | 4,639.4 | 1,922.7 | 2.41× faster |
| bitwise not | 1,024 elements | 428.2 | 177.4 | 2.41× faster |
| reshape | 1,024 elements | 514.4 | 213.0 | 2.42× faster |
| repeat | 1,024 elements | 1,712.9 | 709.0 | 2.42× faster |
| Output reuse: multiply | 8 × 3, float64 | 456.3 | 188.5 | 2.42× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,900.0 | 4,500.0 | 2.42× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,300.0 | 2.42× faster |
| Output reuse: power | 512 × 3, float64 | 9,929.8 | 4,096.9 | 2.42× faster |
| hypot | 1,024 elements | 3,774.0 | 1,554.7 | 2.43× faster |
| integer operator.positive | 1,024 elements, int64 | 434.3 | 178.7 | 2.43× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,950.0 | 800.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,950.0 | 800.0 | 2.44× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,950.0 | 800.0 | 2.44× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 1,600.0 | 2.44× faster |
| transpose | 1 × 3 | 286.0 | 117.2 | 2.44× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| integer operator.positive | 3 elements, int64 | 230.5 | 94.2 | 2.45× faster |
| integer operator.invert | 3 elements, int64 | 229.8 | 93.9 | 2.45× faster |
| integer operator.absolute | 3 elements, int64 | 230.1 | 94.0 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| log | 1,024 elements | 3,399.5 | 1,384.7 | 2.46× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 1,500.0 | 2.47× faster |
| around.decimals | 3 elements | 1,466.0 | 594.3 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,200.0 | 1,700.0 | 2.47× faster |
| variable-count repeat | 512 elements, int64, contiguous | 8,900.0 | 3,600.0 | 2.47× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,423.5 | 575.4 | 2.47× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,500.0 | 5,050.0 | 2.48× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,561.2 | 1,438.3 | 2.48× faster |
| nonzero | 3 elements | 413.1 | 166.8 | 2.48× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,090.0 | 440.0 | 2.48× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,300.0 | 3,750.0 | 2.48× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 664.6 | 267.9 | 2.48× faster |
| Output reuse: log | 512 × 3, float64 | 5,262.4 | 2,112.9 | 2.49× faster |
| count nonzero | 3 elements | 193.1 | 77.5 | 2.49× faster |
| diag | 32 elements | 943.8 | 377.8 | 2.50× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,000.0 | 3,600.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,000.0 | 2,400.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,750.0 | 1,500.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,000.0 | 3,999.5 | 2.50× faster |
| integer operator.negative | 3 elements, int64 | 230.1 | 92.0 | 2.50× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,856.9 | 1,140.8 | 2.50× faster |
| round.decimals | 3 elements | 1,497.3 | 596.8 | 2.51× faster |
| bool | scalar 3 | 188.2 | 75.0 | 2.51× faster |
| integer operator.invert | 1,024 elements, int64 | 437.6 | 174.3 | 2.51× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,050.0 | 2,800.0 | 2.52× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,300.0 | 2,500.0 | 2.52× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,400.0 | 950.0 | 2.53× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,300.0 | 1,700.0 | 2.53× faster |
| shape | 1,024 elements | 183.7 | 72.5 | 2.53× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,050.0 | 1,200.0 | 2.54× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,500.0 | 5,300.0 | 2.55× faster |
| unravel index | 1,024 elements | 1,766.5 | 692.6 | 2.55× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,291.1 | 2,856.8 | 2.55× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,000.0 | 4,700.0 | 2.55× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 2,350.0 | 2.55× faster |
| log2 | 1,024 elements | 3,506.3 | 1,372.8 | 2.55× faster |
| bool | scalar 1,024 | 191.6 | 75.0 | 2.55× faster |
| array equiv | 1,024 elements | 1,217.9 | 476.6 | 2.56× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,300.0 | 900.0 | 2.56× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,300.0 | 899.9 | 2.56× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,050.0 | 800.0 | 2.56× faster |
| full | 1,024 elements | 608.2 | 237.3 | 2.56× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,900.0 | 2,300.0 | 2.57× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,145.7 | 446.4 | 2.57× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,650.0 | 2,200.0 | 2.57× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,400.0 | 2,100.0 | 2.57× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,450.0 | 2,500.0 | 2.58× faster |
| 3D vector negation | pre-existing rows | 228.9 | 88.7 | 2.58× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,200.0 | 2.58× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,640.6 | 1,408.6 | 2.58× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,750.0 | 1,450.0 | 2.59× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,915.0 | 740.0 | 2.59× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,200.0 | 5,100.0 | 2.59× faster |
| Output reuse: left shift | 512 × 3, int64 | 694.4 | 267.9 | 2.59× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,435.6 | 4,017.6 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D vector negation | pre-existing rows | 227.6 | 87.5 | 2.60× faster |
| Arguments: full like shape | 512 × 3, float64 | 982.1 | 377.0 | 2.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,650.0 | 1,400.0 | 2.61× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,950.0 | 4,200.0 | 2.61× faster |
| Output reuse: maximum | 8 × 3, float64 | 466.2 | 178.6 | 2.61× faster |
| diag | 3 elements | 706.5 | 270.6 | 2.61× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,011.8 | 386.9 | 2.62× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,300.0 | 2.62× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 1,910.0 | 730.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,150.0 | 1,200.0 | 2.62× faster |
| Output reuse: cos | 512 × 3, float64 | 5,495.6 | 2,093.1 | 2.63× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,105.0 | 420.0 | 2.63× faster |
| column stack | 3 elements | 1,127.5 | 428.5 | 2.63× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 950.0 | 2.63× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,000.0 | 3,800.0 | 2.63× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,517.8 | 575.3 | 2.64× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 1,400.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,700.0 | 1,400.0 | 2.64× faster |
| array equal | 1,024 elements | 1,033.2 | 390.7 | 2.64× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,076.3 | 406.7 | 2.65× faster |
| Arguments: index range | 512 × 3, float64 | 16,744.8 | 6,323.8 | 2.65× faster |
| Array method: max | 3 elements | 364.0 | 137.1 | 2.65× faster |
| sin out | 512 elements | 1,940.0 | 730.0 | 2.66× faster |
| arctan2 | 1,024 elements | 7,446.3 | 2,801.3 | 2.66× faster |
| vstack | 3 elements | 1,212.5 | 455.8 | 2.66× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,250.0 | 4,600.0 | 2.66× faster |
| cos | 1,024 elements | 4,143.3 | 1,554.7 | 2.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,200.0 | 2.67× faster |
| eye | 2 × 2 | 663.3 | 248.7 | 2.67× faster |
| Arguments: reshape copy | 8 × 3, float64 | 768.8 | 287.7 | 2.67× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,750.0 | 1,400.0 | 2.68× faster |
| Output reuse: positive | 512 × 3, float64 | 853.1 | 317.5 | 2.69× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,150.0 | 800.0 | 2.69× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,750.0 | 4,000.0 | 2.69× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,200.0 | 2,300.0 | 2.70× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,200.0 | 2,300.0 | 2.70× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,250.0 | 3,800.0 | 2.70× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,370.9 | 877.9 | 2.70× faster |
| unravel index | 3 elements | 486.1 | 179.7 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,300.0 | 850.0 | 2.71× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 1,100.0 | 2.73× faster |
| Arguments: take clip | 8 × 3, float64 | 704.3 | 258.0 | 2.73× faster |
| Output reuse: left shift | 8 × 3, int64 | 461.2 | 168.6 | 2.74× faster |
| array equiv | 3 elements | 999.0 | 364.9 | 2.74× faster |
| Arguments: unique equal nan | 512 elements | 6,343.7 | 2,316.3 | 2.74× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,400.0 | 2,700.0 | 2.74× faster |
| divmod | 3 elements | 499.6 | 182.1 | 2.74× faster |
| searchsorted | 1,024 elements | 8,616.2 | 3,135.4 | 2.75× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,750.0 | 5,000.0 | 2.75× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,200.0 | 800.0 | 2.75× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,200.0 | 800.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,800.0 | 6,100.0 | 2.75× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,800.0 | 2,100.0 | 2.76× faster |
| sin | 1,024 elements | 3,880.5 | 1,404.0 | 2.76× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,418.1 | 2,321.3 | 2.76× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,800.0 | 650.0 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,300.0 | 4,800.0 | 2.77× faster |
| full like | 1,024 elements | 735.3 | 265.1 | 2.77× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 900.0 | 2.78× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 900.0 | 2.78× faster |
| Output reuse: sin | 512 × 3, float64 | 5,842.7 | 2,103.0 | 2.78× faster |
| sinh | 1,024 elements | 6,030.5 | 2,167.7 | 2.78× faster |
| Arguments: ones like shape | 8 × 3, float64 | 773.8 | 277.8 | 2.79× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,400.0 | 2.79× faster |
| Output reuse: clip | 8 × 3, float64 | 1,245.0 | 446.4 | 2.79× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,350.0 | 1,200.0 | 2.79× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,698.2 | 962.2 | 2.80× faster |
| Arguments: take wrap | 8 × 3, float64 | 724.1 | 257.9 | 2.81× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,715.0 | 610.0 | 2.81× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,250.0 | 800.0 | 2.81× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| Output reuse: less equal | 8 × 3, float64 | 476.1 | 168.6 | 2.82× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,500.0 | 2,300.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| Output reuse: right shift | 8 × 3, int64 | 535.7 | 188.5 | 2.84× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,071.4 | 377.0 | 2.84× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 950.0 | 2.84× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,215.1 | 426.5 | 2.85× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,400.0 | 4,700.0 | 2.85× faster |
| trace | 32 × 32 | 718.9 | 251.7 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,050.0 | 2.86× faster |
| Arguments: interp period | 512 elements | 9,041.9 | 3,164.4 | 2.86× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,150.0 | 1,100.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,150.0 | 2.87× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,600.0 | 2,300.0 | 2.87× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,155.0 | 750.0 | 2.87× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 714.2 | 248.0 | 2.88× faster |
| eye | 32 × 32 | 959.7 | 333.2 | 2.88× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| stack | 1,024 elements | 1,694.1 | 584.3 | 2.90× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 999.9 | 2.90× faster |
| intp | scalar 3 | 207.5 | 71.5 | 2.90× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 333.0 | 114.6 | 2.91× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| sort | 3 elements, non-monotonic | 552.6 | 189.7 | 2.91× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,000.0 | 2,050.0 | 2.93× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,000.0 | 2,050.0 | 2.93× faster |
| where(condition): 2d | 512 × 2 | 4,110.0 | 1,400.0 | 2.94× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,350.0 | 800.0 | 2.94× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,350.0 | 800.0 | 2.94× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,350.0 | 800.0 | 2.94× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 850.0 | 2.94× faster |
| nanmin | 1,024 elements, finite/NaN | 1,691.6 | 574.4 | 2.94× faster |
| Array method: any | 3 elements | 682.3 | 231.1 | 2.95× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,200.0 | 2.95× faster |
| trace | 1 × 3 | 720.9 | 241.8 | 2.98× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,750.0 | 4,600.0 | 2.99× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,800.0 | 1,600.0 | 3.00× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,142.7 | 714.2 | 3.00× faster |
| Array protocol: iter | 3 int64 elements | 417.3 | 138.3 | 3.02× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,304.8 | 3,075.2 | 3.03× faster |
| random.randint | 1,024 elements | 8,147.8 | 2,690.9 | 3.03× faster |
| ones | 1,024 elements | 717.1 | 236.8 | 3.03× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 439.6 | 145.1 | 3.03× faster |
| Output reuse: std | 512 × 3, float64 | 14,289.5 | 4,707.0 | 3.04× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 282.3 | 92.9 | 3.04× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,840.1 | 605.1 | 3.04× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,405.0 | 790.0 | 3.04× faster |
| integer mod | 1,024 elements, int64 | 1,500.9 | 492.4 | 3.05× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,450.0 | 800.0 | 3.06× faster |
| reshape | 3 elements | 507.9 | 165.8 | 3.06× faster |
| intp | scalar 1,024 | 213.0 | 69.5 | 3.06× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,750.0 | 2,200.0 | 3.07× faster |
| Arguments: searchsorted right | 8 elements | 669.6 | 218.2 | 3.07× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,690.0 | 550.0 | 3.07× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,250.0 | 4,300.0 | 3.08× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,550.0 | 1,800.0 | 3.08× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,100.0 | 2,300.0 | 3.09× faster |
| Arguments: std correction | 512 × 3, float64 | 14,160.6 | 4,583.1 | 3.09× faster |
| fliplr | 3 elements | 271.6 | 87.9 | 3.09× faster |
| positive | 1,024 elements | 571.7 | 185.0 | 3.09× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,870.0 | 605.0 | 3.09× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,700.0 | 550.0 | 3.09× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,400.0 | 1,100.0 | 3.09× faster |
| array equal | 3 elements | 832.1 | 269.1 | 3.09× faster |
| int64 | scalar 3 | 215.0 | 69.5 | 3.09× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,300.0 | 2,350.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,350.0 | 1,400.0 | 3.11× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,948.1 | 1,269.8 | 3.11× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,599.5 | 1,800.0 | 3.11× faster |
| matmul | 3 elements | 425.2 | 136.5 | 3.12× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,527.7 | 4,657.3 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 800.0 | 3.12× faster |
| Arguments: index tuple | 8 × 3, float64 | 932.4 | 297.6 | 3.13× faster |
| Array method: sum | 1,024 elements | 507.4 | 161.8 | 3.14× faster |
| random.rand | 3 elements | 421.4 | 134.2 | 3.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 700.0 | 3.14× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,200.0 | 700.0 | 3.14× faster |
| fliplr | 1,024 elements | 275.1 | 87.4 | 3.15× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,300.0 | 2,000.0 | 3.15× faster |
| transpose | 16 × 64 | 313.3 | 99.3 | 3.16× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,001.9 | 317.4 | 3.16× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 950.0 | 3.16× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,850.0 | 4,700.0 | 3.16× faster |
| int64 | scalar 1,024 | 213.5 | 67.5 | 3.16× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,200.0 | 3.17× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,810.0 | 570.0 | 3.18× faster |
| stack | 3 elements | 1,224.8 | 385.1 | 3.18× faster |
| nanmax | 1,024 elements, finite/NaN | 1,654.8 | 520.3 | 3.18× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| Output reuse: sum | 512 × 3, float64 | 4,726.8 | 1,478.0 | 3.20× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,111.1 | 347.2 | 3.20× faster |
| outer | 1,024 elements | 6,240.5 | 1,949.2 | 3.20× faster |
| Arguments: full like shape | 8 × 3, float64 | 763.8 | 238.0 | 3.21× faster |
| linspace: dtype=float64 | 512 samples | 2,860.0 | 890.0 | 3.21× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 10,300.0 | 3,200.0 | 3.22× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,900.0 | 590.0 | 3.22× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 863.0 | 267.9 | 3.22× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,900.0 | 900.0 | 3.22× faster |
| flatnonzero | 3 elements | 627.1 | 194.6 | 3.22× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 484.8 | 149.9 | 3.23× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,800.0 | 2,100.0 | 3.24× faster |
| Output reuse: argmin | 8 × 3, float64 | 803.5 | 248.0 | 3.24× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,270.0 | 700.0 | 3.24× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,046.6 | 322.4 | 3.25× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,200.0 | 3.25× faster |
| all | 1,024 elements | 1,214.6 | 372.9 | 3.26× faster |
| ravel multi index | 3 elements | 556.6 | 170.8 | 3.26× faster |
| Array protocol: repr | 1,024 int64 elements | 16,539.0 | 5,073.6 | 3.26× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,450.0 | 750.0 | 3.27× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 471.8 | 144.4 | 3.27× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,048.5 | 624.9 | 3.28× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 700.0 | 3.29× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 700.0 | 3.29× faster |
| argmax | 1,024 elements | 1,021.8 | 310.8 | 3.29× faster |
| Array method: prod | 1,024 elements | 1,421.7 | 430.3 | 3.30× faster |
| Output reuse: stack | 8 × 3, float64 | 1,706.2 | 515.8 | 3.31× faster |
| 2D vector subtraction | existing row, tuple as left operand | 358.8 | 108.4 | 3.31× faster |
| moveaxis | 1 × 3 | 1,906.1 | 574.9 | 3.32× faster |
| 2D vector addition | indexed row, tuple as right operand | 470.2 | 141.8 | 3.32× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 481.6 | 145.1 | 3.32× faster |
| Output reuse: argmax | 8 × 3, float64 | 823.3 | 248.0 | 3.32× faster |
| 2D vector addition | indexed row, tuple as left operand | 479.2 | 144.2 | 3.32× faster |
| Array method: any | 1,024 elements | 830.9 | 250.0 | 3.32× faster |
| ix  | 1,024 elements | 1,569.9 | 472.2 | 3.32× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 1,050.0 | 3.33× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 900.0 | 3.33× faster |
| frombuffer.offset | 3 elements | 416.4 | 124.7 | 3.34× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 504.8 | 150.8 | 3.35× faster |
| cumprod | 1,024 elements | 3,674.8 | 1,095.9 | 3.35× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,539.0 | 2,246.9 | 3.36× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,350.0 | 700.0 | 3.36× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,736.0 | 515.8 | 3.37× faster |
| integer remainder | 1,024 elements, int64 | 1,503.2 | 445.6 | 3.37× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,142.7 | 634.9 | 3.37× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 495.2 | 146.6 | 3.38× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,785.5 | 4,374.7 | 3.38× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 1,300.0 | 3.38× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 1,300.0 | 3.38× faster |
| 3D vector addition | indexed row, tuple as left operand | 499.2 | 147.0 | 3.40× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,150.0 | 2,100.0 | 3.40× faster |
| isneginf | 1,024 elements | 1,043.1 | 306.3 | 3.41× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 498.7 | 146.1 | 3.41× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 495.0 | 145.0 | 3.41× faster |
| moveaxis | 16 × 64 | 1,882.2 | 550.6 | 3.42× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 4,800.0 | 1,400.0 | 3.43× faster |
| ix  | 3 elements | 1,564.1 | 456.1 | 3.43× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,538.6 | 448.0 | 3.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,950.0 | 1,150.0 | 3.43× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,550.0 | 1,900.0 | 3.45× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,600.0 | 4,800.0 | 3.46× faster |
| frombuffer.offset | 1,024 elements | 381.7 | 110.3 | 3.46× faster |
| nonzero | 1,024 elements | 2,262.5 | 652.4 | 3.47× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,900.0 | 1,700.0 | 3.47× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,775.0 | 510.0 | 3.48× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,830.2 | 525.8 | 3.48× faster |
| diff | 3 elements | 1,321.2 | 379.3 | 3.48× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 507.7 | 145.6 | 3.49× faster |
| Arguments: index range | 8 × 3, float64 | 1,453.3 | 416.6 | 3.49× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,680.0 | 480.0 | 3.50× faster |
| Arguments: fromiter count | 512 Python integers | 6,924.0 | 1,974.0 | 3.51× faster |
| Array method: sum | 3 elements | 349.5 | 99.5 | 3.51× faster |
| integer operator.matmul | 3 elements, int64 | 433.6 | 123.3 | 3.52× faster |
| rollaxis | 1 × 3 | 482.1 | 137.0 | 3.52× faster |
| matmul | 1,024 elements | 757.2 | 214.8 | 3.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,950.0 | 1,400.0 | 3.54× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,800.0 | 2,200.0 | 3.55× faster |
| where | 3 elements | 455.7 | 128.1 | 3.56× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,710.0 | 480.0 | 3.56× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 517.2 | 144.7 | 3.57× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 522.9 | 146.1 | 3.58× faster |
| ones like | 1,024 elements | 870.9 | 243.3 | 3.58× faster |
| linspace: dtype=int64 | 512 samples | 3,445.0 | 960.0 | 3.59× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,605.8 | 1,001.9 | 3.60× faster |
| meshgrid | two 32-element vectors | 7,445.0 | 2,066.9 | 3.60× faster |
| broadcast arrays | 1,024 elements | 900.1 | 249.7 | 3.60× faster |
| log10 | 1,024 elements | 5,123.9 | 1,420.5 | 3.61× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,700.0 | 1,300.0 | 3.62× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,700.0 | 1,300.0 | 3.62× faster |
| Output reuse: radians | 512 × 3, float64 | 1,458.2 | 401.7 | 3.63× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| rollaxis | 16 × 64 | 496.5 | 136.5 | 3.64× faster |
| squared distance | 1,024 elements | 1,152.1 | 316.0 | 3.65× faster |
| linspace: retstep=True | 512 samples | 2,670.0 | 730.0 | 3.66× faster |
| where | 1,024 elements | 1,020.1 | 278.9 | 3.66× faster |
| deg2rad | 1,024 elements | 1,041.0 | 284.6 | 3.66× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,458.2 | 396.8 | 3.67× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 1,915.0 | 520.0 | 3.68× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 392.2 | 106.3 | 3.69× faster |
| vecdot | 3 elements | 353.5 | 95.8 | 3.69× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,515.0 | 410.0 | 3.70× faster |
| 2D vector subtraction | existing row, tuple as right operand | 403.0 | 108.8 | 3.70× faster |
| 2D vector addition | existing row, tuple as left operand | 398.6 | 107.6 | 3.70× faster |
| fromiter | 1,024 elements | 13,187.3 | 3,553.1 | 3.71× faster |
| broadcast shapes | 1,024 elements | 892.2 | 239.8 | 3.72× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,350.0 | 900.0 | 3.72× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 519.2 | 138.9 | 3.74× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,835.0 | 490.0 | 3.74× faster |
| Output reuse: remainder | 512 × 3, float64 | 6,874.4 | 1,825.2 | 3.77× faster |
| linspace: dtype=bool | 512 samples | 3,215.0 | 850.0 | 3.78× faster |
| flatnonzero | 1,024 elements | 2,292.8 | 605.2 | 3.79× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 902.7 | 238.1 | 3.79× faster |
| radians | 1,024 elements | 1,006.4 | 265.4 | 3.79× faster |
| broadcast arrays | 3 elements | 890.2 | 233.8 | 3.81× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,819.2 | 1,001.9 | 3.81× faster |
| hstack | 1,024 elements | 1,259.2 | 330.1 | 3.81× faster |
| integer true divide | 3 elements, int64 | 492.8 | 128.9 | 3.82× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,250.0 | 850.0 | 3.82× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,644.4 | 1,473.1 | 3.83× faster |
| identity | 32 × 32 | 1,328.1 | 346.6 | 3.83× faster |
| identity | 2 × 2 | 1,031.7 | 269.1 | 3.83× faster |
| 3D vector subtraction | existing row, tuple as right operand | 420.9 | 109.7 | 3.84× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 418.4 | 108.6 | 3.85× faster |
| integer divide | 3 elements, int64 | 495.3 | 128.4 | 3.86× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,600.0 | 1,450.0 | 3.86× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,450.0 | 3,200.0 | 3.89× faster |
| diff | 1,024 elements | 1,592.8 | 409.1 | 3.89× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,480.0 | 380.0 | 3.89× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,180.4 | 302.6 | 3.90× faster |
| Arguments: searchsorted right | 512 elements | 813.4 | 208.3 | 3.90× faster |
| 3D vector addition | existing row, tuple as left operand | 424.0 | 108.4 | 3.91× faster |
| Output reuse: var | 512 × 3, float64 | 13,848.2 | 3,531.5 | 3.92× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 424.7 | 108.2 | 3.93× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,550.0 | 900.0 | 3.94× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,014.5 | 1,269.8 | 3.95× faster |
| zeros like: dtype=int | 8 elements | 830.0 | 210.0 | 3.95× faster |
| Output reuse: mean | 512 × 3, float64 | 5,877.6 | 1,478.0 | 3.98× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 414.7 | 104.1 | 3.98× faster |
| Output reuse: take | 512 × 3, float64 | 1,820.3 | 456.3 | 3.99× faster |
| expand dims | 1,024 elements | 1,145.9 | 287.0 | 3.99× faster |
| bincount | 1,024 elements | 1,142.4 | 286.0 | 3.99× faster |
| Array method: all | 3 elements | 579.9 | 145.1 | 4.00× faster |
| broadcast to | 3 elements | 1,536.7 | 384.3 | 4.00× faster |
| zeros like: dtype=float | 8 elements | 720.0 | 180.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 1,400.0 | 4.00× faster |
| expand dims | 3 elements | 1,147.4 | 286.5 | 4.00× faster |
| ptp | 1,024 elements | 1,435.9 | 358.0 | 4.01× faster |
| integer operator.true divide | 3 elements, int64 | 502.2 | 124.4 | 4.04× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,083.2 | 515.9 | 4.04× faster |
| 3D vector subtraction | existing row, tuple as left operand | 443.7 | 109.3 | 4.06× faster |
| 2D vector addition | existing row, tuple as right operand | 434.2 | 106.2 | 4.09× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 441.2 | 107.9 | 4.09× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,555.0 | 380.0 | 4.09× faster |
| full like | 3 elements | 512.9 | 124.6 | 4.12× faster |
| unique: return index | 512 elements | 7,335.0 | 1,780.0 | 4.12× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,069.0 | 1,230.0 | 4.12× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,980.0 | 480.0 | 4.12× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 443.7 | 107.4 | 4.13× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,200.0 | 1,500.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 440.3 | 105.9 | 4.16× faster |
| zeros like: dtype=bool | 512 elements | 790.0 | 190.0 | 4.16× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,495.0 | 600.0 | 4.16× faster |
| Array protocol: reversed | 1,024 int64 elements | 20,819.5 | 4,978.1 | 4.18× faster |
| 3D vector addition | existing row, tuple as right operand | 448.6 | 107.2 | 4.18× faster |
| 3D vector addition | indexed row, tuple as right operand | 600.0 | 143.2 | 4.19× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 436.3 | 103.6 | 4.21× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,378.9 | 327.4 | 4.21× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,378.8 | 327.3 | 4.21× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,682.1 | 1,111.0 | 4.21× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,374.6 | 1,036.6 | 4.22× faster |
| operator.matmul | 3 elements | 385.8 | 91.4 | 4.22× faster |
| full | 3 elements | 407.6 | 96.3 | 4.23× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,667.3 | 1,101.1 | 4.24× faster |
| rad2deg | 1,024 elements | 1,045.8 | 246.5 | 4.24× faster |
| broadcast to | 1,024 elements | 1,547.1 | 364.4 | 4.25× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,244.9 | 3,347.9 | 4.25× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,800.0 | 2,300.0 | 4.26× faster |
| take | 3 elements | 639.0 | 149.9 | 4.26× faster |
| degrees | 1,024 elements | 1,043.7 | 244.2 | 4.27× faster |
| Array protocol: iter | 1,024 int64 elements | 20,926.5 | 4,879.3 | 4.29× faster |
| around | 1,024 elements | 788.6 | 183.4 | 4.30× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,692.1 | 1,091.2 | 4.30× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,720.0 | 400.0 | 4.30× faster |
| cumsum | 1,024 elements | 3,715.3 | 858.9 | 4.33× faster |
| broadcast shapes | 3 elements | 878.8 | 203.1 | 4.33× faster |
| dot | 1,024 elements | 664.2 | 152.7 | 4.35× faster |
| linspace: endpoint=False | 512 samples | 2,485.0 | 570.0 | 4.36× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,537.5 | 352.2 | 4.37× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,674.9 | 1,984.0 | 4.37× faster |
| Arguments: var correction | 512 × 3, float64 | 13,858.0 | 3,154.5 | 4.39× faster |
| interp | 1,024 elements | 3,037.1 | 691.1 | 4.39× faster |
| isposinf | 1,024 elements | 1,346.5 | 305.8 | 4.40× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 28,675.0 | 6,505.0 | 4.41× faster |
| zeros like: dtype=bool | 8 elements | 840.0 | 190.0 | 4.42× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,365.0 | 6,415.0 | 4.42× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 930.0 | 210.0 | 4.43× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,887.8 | 3,134.6 | 4.43× faster |
| split | 1,024 elements | 4,656.7 | 1,048.1 | 4.44× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,000.0 | 2,700.0 | 4.44× faster |
| interp | 3 elements | 515.9 | 115.7 | 4.46× faster |
| meshgrid | two 3-element vectors | 6,660.0 | 1,488.5 | 4.47× faster |
| clip | 1,024 elements | 1,546.3 | 345.2 | 4.48× faster |
| distance | 1,024 elements | 1,563.8 | 349.0 | 4.48× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,900.0 | 2,200.0 | 4.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,300.0 | 1,400.0 | 4.50× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 22,930.0 | 5,085.0 | 4.51× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,200.0 | 2,700.0 | 4.52× faster |
| 2D vector cross product | pre-existing rows | 316.2 | 69.7 | 4.54× faster |
| round | 1,024 elements | 828.0 | 182.1 | 4.55× faster |
| array split | 3 elements | 3,605.6 | 792.9 | 4.55× faster |
| 3D vector dot product | pre-existing rows | 335.8 | 73.6 | 4.56× faster |
| array split | 1,024 elements | 4,173.1 | 912.6 | 4.57× faster |
| zeros like: dtype=float | 512 elements | 870.0 | 190.0 | 4.58× faster |
| interp.unordered | 3 elements | 461.7 | 100.8 | 4.58× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,001.9 | 218.3 | 4.59× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,119.9 | 460.0 | 4.61× faster |
| Output reuse: logical and | 8 × 3, float64 | 872.9 | 188.5 | 4.63× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 1,400.0 | 4.64× faster |
| split | 3 elements | 4,103.5 | 883.3 | 4.65× faster |
| zeros like: dtype=int | 512 elements | 885.0 | 190.0 | 4.66× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,005.0 | 430.0 | 4.66× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,953.8 | 1,478.1 | 4.70× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,030.0 | 430.0 | 4.72× faster |
| squared length | 1,024 elements | 699.5 | 147.6 | 4.74× faster |
| Output reuse: amax | 512 × 3, float64 | 8,193.7 | 1,726.0 | 4.75× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,468.2 | 307.5 | 4.77× faster |
| inner | 3 elements | 439.9 | 91.9 | 4.79× faster |
| inner | 1,024 elements | 751.7 | 156.4 | 4.81× faster |
| dot | 3 elements | 331.3 | 68.9 | 4.81× faster |
| array | 1,024 elements | 17,454.5 | 3,628.0 | 4.81× faster |
| Output reuse: isneginf | 8 × 3, float64 | 768.8 | 158.8 | 4.84× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 26,670.0 | 5,445.0 | 4.90× faster |
| prod | 1,024 elements | 1,898.1 | 386.3 | 4.91× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,121.0 | 228.1 | 4.91× faster |
| Output reuse: logical or | 8 × 3, float64 | 882.9 | 178.6 | 4.94× faster |
| operator.matmul | 1,024 elements | 759.1 | 153.4 | 4.95× faster |
| argwhere | 1,024 elements | 3,154.0 | 632.0 | 4.99× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,686.4 | 337.3 | 5.00× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 2,850.0 | 570.0 | 5.00× faster |
| Output reuse: stack | 512 × 3, float64 | 4,736.8 | 937.5 | 5.05× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,821.1 | 947.3 | 5.09× faster |
| Output reuse: prod | 512 × 3, float64 | 4,305.2 | 843.2 | 5.11× faster |
| Array method: mean | 1,024 elements | 1,524.1 | 298.2 | 5.11× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,300.0 | 450.0 | 5.11× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,650.0 | 1,300.0 | 5.12× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,626.8 | 317.4 | 5.13× faster |
| Output reuse: sum | 8 × 3, float64 | 1,175.5 | 228.2 | 5.15× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,646.7 | 317.5 | 5.19× faster |
| Output reuse: take | 8 × 3, float64 | 1,135.8 | 218.2 | 5.21× faster |
| amax | 1,024 elements | 958.6 | 182.8 | 5.24× faster |
| Array method: mean | 3 elements | 1,345.7 | 255.4 | 5.27× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,800.0 | 1,100.0 | 5.27× faster |
| std | 1,024 elements | 5,510.6 | 1,033.7 | 5.33× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,178.2 | 967.2 | 5.35× faster |
| repeat | 3 elements | 623.1 | 116.2 | 5.36× faster |
| 2D vector dot product | pre-existing rows | 335.5 | 62.0 | 5.41× faster |
| Arguments: index memoryview | 8 × 3, float64 | 912.7 | 168.6 | 5.41× faster |
| vector norm: ord=1, axis=0 | 8 elements | 975.0 | 180.0 | 5.42× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,906.4 | 535.7 | 5.43× faster |
| squared length | 3 elements | 365.2 | 67.2 | 5.43× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,000.0 | 1,100.0 | 5.45× faster |
| amin | 1,024 elements | 973.3 | 177.8 | 5.47× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,706.9 | 853.1 | 5.52× faster |
| hstack | 3 elements | 850.1 | 153.5 | 5.54× faster |
| Output reuse: amin | 8 × 3, float64 | 1,210.2 | 218.2 | 5.55× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,479.9 | 446.4 | 5.56× faster |
| Output reuse: all | 8 × 3, float64 | 1,160.7 | 208.3 | 5.57× faster |
| 3D vector squared length | pre-existing rows | 365.7 | 65.4 | 5.59× faster |
| argmin | 3 elements | 709.0 | 126.1 | 5.62× faster |
| determinant | 32 × 32 | 5,636.3 | 1,002.2 | 5.62× faster |
| diagflat | 32 elements | 2,441.8 | 433.4 | 5.63× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,200.0 | 1,100.0 | 5.64× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,200.0 | 1,100.0 | 5.64× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,200.0 | 1,100.0 | 5.64× faster |
| linalg.det | 32 × 32 | 5,637.5 | 996.2 | 5.66× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,909.5 | 337.3 | 5.66× faster |
| around | 3 elements | 670.4 | 117.3 | 5.72× faster |
| Arguments: unique options | 512 elements | 14,205.2 | 2,485.0 | 5.72× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,537.6 | 267.8 | 5.74× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,355.0 | 410.0 | 5.74× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,355.0 | 410.0 | 5.74× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,470.0 | 430.0 | 5.74× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,150.0 | 200.0 | 5.75× faster |
| 2D vector squared length | pre-existing rows | 373.2 | 64.9 | 5.75× faster |
| unique: return index, return counts, return inverse | 512 elements | 14,655.0 | 2,530.0 | 5.79× faster |
| ones | 3 elements | 510.9 | 87.7 | 5.83× faster |
| unique: return index | 8 elements | 2,410.0 | 410.0 | 5.88× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 6,705.8 | 1,140.8 | 5.88× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 950.0 | 5.89× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,500.0 | 1,100.0 | 5.91× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,950.0 | 1,000.0 | 5.95× faster |
| Output reuse: nanmin | 512 × 3, float64 | 8,803.9 | 1,478.0 | 5.96× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,630.0 | 440.0 | 5.98× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,000.0 | 999.9 | 6.00× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 8,950.0 | 1,490.0 | 6.01× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,800.4 | 297.6 | 6.05× faster |
| diagflat | 3 elements | 2,088.3 | 344.6 | 6.06× faster |
| Output reuse: prod | 8 × 3, float64 | 1,264.7 | 208.3 | 6.07× faster |
| argmin | 1,024 elements | 999.4 | 164.3 | 6.08× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 9,010.0 | 1,480.0 | 6.09× faster |
| Output reuse: amax | 8 × 3, float64 | 1,393.6 | 228.2 | 6.11× faster |
| Array protocol: contains | 1,024 int64 elements | 1,093.6 | 178.8 | 6.12× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 9,430.0 | 1,540.0 | 6.12× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,874.5 | 1,096.1 | 6.27× faster |
| searchsorted | 3 elements | 614.7 | 97.8 | 6.29× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,300.0 | 1,000.0 | 6.30× faster |
| linspace: dtype=float64 | 8 samples | 2,535.0 | 400.0 | 6.34× faster |
| unique with inverse indices | 512 elements, float64, reversed | 10,800.0 | 1,700.0 | 6.35× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,140.8 | 178.5 | 6.39× faster |
| isclose | 1,024 elements | 9,574.9 | 1,494.0 | 6.41× faster |
| ones like | 3 elements | 640.5 | 99.8 | 6.42× faster |
| Output reuse: amin | 512 × 3, float64 | 8,089.6 | 1,249.9 | 6.47× faster |
| tile | 1,024 elements | 2,105.6 | 324.2 | 6.49× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,850.0 | 900.0 | 6.50× faster |
| Output reuse: any | 8 × 3, float64 | 1,359.0 | 208.3 | 6.52× faster |
| zeros like | 1,024 elements | 867.2 | 132.3 | 6.55× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,250.0 | 1,100.0 | 6.59× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,300.0 | 950.0 | 6.63× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 12,900.0 | 1,940.0 | 6.65× faster |
| ravel multi index | 1,024 elements | 3,643.8 | 546.6 | 6.67× faster |
| isneginf | 3 elements | 808.3 | 121.1 | 6.67× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,005.0 | 300.0 | 6.68× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 10,700.0 | 1,600.0 | 6.69× faster |
| Arguments: interp period | 8 elements | 5,480.7 | 818.4 | 6.70× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,400.0 | 1,100.0 | 6.73× faster |
| argmax | 3 elements | 745.2 | 110.7 | 6.73× faster |
| random.uniform | 3 elements | 1,017.2 | 151.1 | 6.73× faster |
| linspace: endpoint=False | 8 samples | 2,130.0 | 315.0 | 6.76× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,745.9 | 257.9 | 6.77× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,076.3 | 158.7 | 6.78× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,626.8 | 238.1 | 6.83× faster |
| any | 3 elements | 1,124.1 | 164.3 | 6.84× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,225.1 | 178.6 | 6.86× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 2,890.0 | 420.0 | 6.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,600.0 | 1,100.0 | 6.91× faster |
| sum | 1,024 elements | 1,123.3 | 162.0 | 6.93× faster |
| ptp | 3 elements | 1,241.2 | 178.7 | 6.95× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,320.0 | 190.0 | 6.95× faster |
| round | 3 elements | 642.3 | 92.3 | 6.96× faster |
| linspace | 1,024 elements | 2,879.8 | 412.5 | 6.98× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,600.0 | 800.0 | 7.00× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,700.0 | 800.0 | 7.12× faster |
| zeros like | 3 elements | 641.6 | 89.9 | 7.14× faster |
| argsort | 3 elements, non-monotonic | 809.8 | 113.2 | 7.15× faster |
| outer | 3 elements | 1,112.2 | 154.4 | 7.20× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,800.0 | 800.0 | 7.25× faster |
| cumsum | 3 elements | 973.1 | 134.1 | 7.26× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,900.0 | 800.0 | 7.38× faster |
| linspace: dtype=int64 | 8 samples | 3,320.0 | 450.0 | 7.38× faster |
| linspace: dtype=bool | 8 samples | 3,005.0 | 400.0 | 7.51× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,889.7 | 248.0 | 7.62× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,100.0 | 800.0 | 7.62× faster |
| allclose | 1,024 elements | 10,712.9 | 1,395.7 | 7.68× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,780.6 | 228.1 | 7.81× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,805.0 | 230.0 | 7.85× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,700.0 | 1,490.0 | 7.85× faster |
| linspace: retstep=True | 8 samples | 2,690.0 | 340.0 | 7.91× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,630.0 | 3,480.0 | 7.94× faster |
| cumprod | 3 elements | 889.4 | 111.6 | 7.97× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,400.0 | 800.0 | 8.00× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 27,745.0 | 3,460.0 | 8.02× faster |
| isposinf | 3 elements | 985.0 | 122.1 | 8.07× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,845.1 | 228.2 | 8.09× faster |
| interp.periodic | 3 elements | 4,996.7 | 613.7 | 8.14× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,600.0 | 800.0 | 8.25× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,495.0 | 180.0 | 8.31× faster |
| indices | 2 × 2 | 1,608.6 | 193.6 | 8.31× faster |
| prod | 3 elements | 895.7 | 107.7 | 8.32× faster |
| amax | 3 elements | 859.1 | 102.8 | 8.36× faster |
| amin | 3 elements | 870.2 | 103.8 | 8.38× faster |
| 2D vector squared distance | pre-existing rows | 581.5 | 69.2 | 8.40× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,100.0 | 2,985.0 | 8.41× faster |
| fabs | 1,024 elements | 1,799.8 | 214.0 | 8.41× faster |
| interp.unordered | 1,024 elements | 39,735.3 | 4,716.0 | 8.43× faster |
| 3D vector squared distance | pre-existing rows | 581.6 | 68.9 | 8.44× faster |
| nansum | 1,024 elements, finite/NaN | 4,025.6 | 475.6 | 8.46× faster |
| squared distance | 3 elements | 587.1 | 69.1 | 8.50× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,235.0 | 2,970.0 | 8.50× faster |
| sum | 3 elements | 907.7 | 105.0 | 8.64× faster |
| clip | 3 elements | 1,232.0 | 142.5 | 8.65× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,279.9 | 3,010.0 | 8.73× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,505.0 | 2,990.0 | 8.86× faster |
| 2D vector length (norm) | pre-existing rows | 713.0 | 79.3 | 8.99× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,909.9 | 2,980.0 | 9.03× faster |
| 3D vector length (norm) | pre-existing rows | 710.1 | 78.6 | 9.03× faster |
| any | 1,024 elements | 1,266.1 | 139.0 | 9.11× faster |
| mean | 1,024 elements | 1,736.8 | 190.2 | 9.13× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,169.9 | 2,960.0 | 9.18× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,315.0 | 250.0 | 9.26× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 16,619.2 | 1,765.5 | 9.41× faster |
| 2D vector distance | pre-existing rows | 977.0 | 103.6 | 9.43× faster |
| linalg.norm | 3 elements | 711.9 | 74.8 | 9.52× faster |
| cross | 1,024 × 3 | 15,278.4 | 1,595.3 | 9.58× faster |
| roll | 1,024 elements | 4,257.5 | 438.4 | 9.71× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,618.9 | 267.9 | 9.78× faster |
| distance | 3 elements | 976.1 | 99.4 | 9.82× faster |
| all | 3 elements | 1,053.3 | 106.5 | 9.89× faster |
| Output reuse: all | 512 × 3, float64 | 5,014.5 | 505.9 | 9.91× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,635.0 | 740.0 | 10.32× faster |
| Output reuse: mean | 8 × 3, float64 | 2,355.9 | 228.1 | 10.33× faster |
| Output reuse: any | 512 × 3, float64 | 4,860.7 | 466.2 | 10.43× faster |
| sort | 1,024 elements, non-monotonic, repeated | 15,801.0 | 1,475.6 | 10.71× faster |
| 3D vector distance | pre-existing rows | 971.9 | 88.7 | 10.96× faster |
| random.randint | 3 elements | 2,489.2 | 226.6 | 10.98× faster |
| nansum | 3 elements, finite/NaN | 2,163.2 | 194.6 | 11.12× faster |
| Output reuse: std | 8 × 3, float64 | 5,441.0 | 486.1 | 11.19× faster |
| determinant | 3 × 3 | 1,378.9 | 120.4 | 11.45× faster |
| linalg.det | 3 × 3 | 1,393.3 | 120.6 | 11.55× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,200.0 | 1,300.0 | 11.69× faster |
| unique: return counts | 8 elements | 4,405.0 | 370.0 | 11.91× faster |
| mean | 3 elements | 1,606.2 | 132.6 | 12.11× faster |
| linspace | 3 elements | 2,258.4 | 185.8 | 12.16× faster |
| roll | 3 elements | 4,001.3 | 323.2 | 12.38× faster |
| normalize | 3 elements | 1,085.2 | 87.4 | 12.42× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 27,470.0 | 2,200.0 | 12.49× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,742.8 | 218.3 | 12.56× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,242.7 | 406.7 | 12.89× faster |
| argwhere | 3 elements | 1,421.9 | 109.5 | 12.99× faster |
| 3D vector normalization | pre-existing rows | 1,109.3 | 85.4 | 12.99× faster |
| Output reuse: var | 8 × 3, float64 | 5,029.3 | 386.8 | 13.00× faster |
| Arguments: unique options | 8 elements | 8,015.3 | 605.1 | 13.25× faster |
| Arguments: unique equal nan | 8 elements | 4,736.7 | 357.1 | 13.26× faster |
| tile | 3 elements | 1,886.7 | 140.5 | 13.43× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,990.0 | 520.0 | 13.44× faster |
| nanmin | 3 elements, finite/NaN | 1,605.2 | 118.7 | 13.52× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,600.0 | 560.0 | 13.57× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,720.0 | 2,110.0 | 13.61× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,708.9 | 416.6 | 13.70× faster |
| 2D vector normalization | pre-existing rows | 1,111.2 | 80.9 | 13.74× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,150.0 | 2,190.0 | 13.77× faster |
| Arguments: std correction | 8 × 3, float64 | 5,391.5 | 386.9 | 13.94× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,425.0 | 2,169.9 | 14.02× faster |
| nanmax | 3 elements, finite/NaN | 1,586.8 | 109.7 | 14.46× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,133.5 | 352.2 | 14.58× faster |
| Arguments: var correction | 8 × 3, float64 | 5,188.0 | 352.2 | 14.73× faster |
| Array protocol: contains | 3 int64 elements | 923.0 | 62.1 | 14.86× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,775.0 | 1,700.0 | 15.75× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,355.0 | 1,670.0 | 16.38× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,924.9 | 1,700.0 | 16.43× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,335.0 | 1,660.0 | 16.47× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,100.0 | 1,490.0 | 16.85× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,381.5 | 317.5 | 16.95× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,320.0 | 1,465.0 | 17.97× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,245.0 | 1,450.0 | 18.10× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,049.9 | 1,370.0 | 18.28× faster |
| unique | 3 elements | 4,320.5 | 205.5 | 21.02× faster |
| std | 3 elements | 4,834.9 | 224.9 | 21.50× faster |
| Output reuse: ptp | 512 × 3, float64 | 15,489.8 | 714.2 | 21.69× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 18,014.4 | 595.2 | 30.27× faster |
| unique: axis=0, return index | 8 × 2 | 14,710.0 | 470.0 | 31.30× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,885.0 | 620.0 | 32.07× faster |
| isclose | 3 elements | 7,728.5 | 234.3 | 32.99× faster |
| unique: axis=0, return counts | 8 × 2 | 16,635.0 | 475.0 | 35.02× faster |
| unique: axis=0, return counts | 512 × 2 | 130,555.0 | 3,690.0 | 35.38× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 143,164.9 | 3,955.0 | 36.20× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 182,396.2 | 4,865.7 | 37.49× faster |
| unique: axis=0, return index | 512 × 2 | 135,514.9 | 3,340.0 | 40.57× faster |
| allclose | 3 elements | 8,928.5 | 139.5 | 64.00× faster |
| 3D vector cross product | pre-existing rows | 10,370.1 | 92.1 | 112.60× faster |
| cross | 3 elements | 10,329.1 | 89.7 | 115.15× faster |
| Array protocol: repr | 3 int64 elements | 12,237.0 | 102.1 | 119.85× faster |
| coplanar | 4 points | 12,393.2 | 50.7 | 244.44× faster |
| coplanar | 1,024 points | 638,258.4 | 965.3 | 661.20× faster |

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

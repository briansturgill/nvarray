# nvarray common-path full benchmark (aarch64, linux)

**Run started** 2026-12-16 21:38 MST on **fluffy**

**4462 benchmark measurements** · **2231 NumPy comparisons**

nvarray faster than NumPy: **2203/2231**
Median nvarray vs NumPy: **2.31× faster** · Average nvarray vs NumPy: **3.86× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: negative **NumPy wins** | 4 × 4 × 8, reversed float64 input and stepped output | 467.5 | 636.0 | 1.36× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,839.0 | 5,211.0 | 1.36× slower |
| Output reuse: invert **NumPy wins** | 4 × 4 × 8, reversed bool input and stepped output | 513.5 | 658.5 | 1.28× slower |
| Output reuse: absolute **NumPy wins** | 4 × 4 × 8, reversed int64 input and stepped output | 515.5 | 651.5 | 1.26× slower |
| Output reuse: positive **NumPy wins** | 4 × 4 × 8, reversed float64 input and stepped output | 529.0 | 654.0 | 1.24× slower |
| Output reuse: invert **NumPy wins** | 4 × 4 × 8, reversed int64 input and stepped output | 543.5 | 669.0 | 1.23× slower |
| Output reuse: argmax **NumPy wins** | 512 × 3, float64 | 2,155.0 | 2,640.0 | 1.23× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,832.0 | 4,526.5 | 1.18× slower |
| Output reuse: sqrt **NumPy wins** | 4 × 4 × 8, stepped int64 input and float64 output | 540.5 | 628.5 | 1.16× slower |
| Column-major output: sqrt **NumPy wins** | 128 × 256, float64, transposed | 10,726.5 | 12,399.5 | 1.16× slower |
| Column-major output: logical and **NumPy wins** | 128 × 256, float64, transposed | 16,249.5 | 17,556.0 | 1.08× slower |
| Overlapping slice assignment **NumPy wins** | 128 × 31, stepped int64 | 3,146.0 | 3,350.5 | 1.07× slower |
| Column-major output: square **NumPy wins** | 128 × 256, float64, transposed | 5,712.0 | 6,067.0 | 1.06× slower |
| Strided predicates: signbit **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,859.0 | 4,077.5 | 1.06× slower |
| Output reuse: sin **NumPy wins** | 4 × 512 × 8, stepped int64 input and float64 output | 231,334.0 | 243,208.5 | 1.05× slower |
| Overlapping slice assignment **NumPy wins** | 8 × 31, stepped int64 | 415.0 | 436.0 | 1.05× slower |
| Output reuse: sin **NumPy wins** | 4 × 4 × 8, stepped int64 input and float64 output | 1,207.5 | 1,264.5 | 1.05× slower |
| arcsin **NumPy wins** | 1,024 elements | 4,409.5 | 4,608.0 | 1.05× slower |
| log1p **NumPy wins** | 1,024 elements | 5,266.0 | 5,473.0 | 1.04× slower |
| Strided predicates: isnan **NumPy wins** | 256 × 128, float64, fully reversed | 5,343.0 | 5,477.0 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 70.5 | 72.0 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 70.5 | 72.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 70.5 | 72.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 70.5 | 71.5 | 1.01× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 9,400.0 | 9,500.0 | 1.01× slower |
| Column-major output: bitwise or **NumPy wins** | 128 × 256, int64, transposed | 8,490.0 | 8,527.5 | 1.00× slower |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,900.0 | 11,900.0 | same speed |
| Arguments: array copy | 512 × 3, float64 | 160.0 | 160.0 | same speed |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,524.5 | 8,507.5 | 1.00× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,524.5 | 8,499.5 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 53.6 | 53.4 | 1.00× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 9,054.5 | 9,020.5 | 1.00× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 9,042.0 | 8,979.0 | 1.01× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 11,445.5 | 11,359.0 | 1.01× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,547.5 | 8,481.0 | 1.01× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,417.0 | 5,365.5 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,800.0 | 21,550.0 | 1.01× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 17,100.0 | 16,900.0 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 15,300.0 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 13,900.0 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,100.0 | 19,800.0 | 1.02× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,600.0 | 12,400.0 | 1.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 11,900.0 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,200.0 | 21,800.0 | 1.02× faster |
| Array method: tolist | 1,024 elements | 16,085.0 | 15,775.0 | 1.02× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 8,502.0 | 8,336.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,350.0 | 19,900.0 | 1.02× faster |
| maximum | 1,024 elements | 463.2 | 452.9 | 1.02× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,010.0 | 7,830.0 | 1.02× faster |
| minimum | 1,024 elements | 462.2 | 451.7 | 1.02× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 6,664.5 | 6,512.5 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,800.0 | 12,500.0 | 1.02× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,750.0 | 7,560.0 | 1.03× faster |
| Column-major output: less | 128 × 256, float64, transposed | 6,319.0 | 6,160.5 | 1.03× faster |
| arctan2 | 1,024 elements | 8,420.7 | 8,208.6 | 1.03× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,350.0 | 16,900.0 | 1.03× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 6,312.5 | 6,147.0 | 1.03× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 10,800.0 | 1.03× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,580.0 | 6,390.0 | 1.03× faster |
| arcsinh | 1,024 elements | 7,310.0 | 7,094.0 | 1.03× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 6,018.5 | 5,836.0 | 1.03× faster |
| Output reuse: expm1 | 512 × 3, float64 | 6,190.0 | 6,000.0 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,000.0 | 12,600.0 | 1.03× faster |
| sinh | 1,024 elements | 6,845.0 | 6,633.0 | 1.03× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 5,720.0 | 5,541.5 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 16,000.0 | 15,500.0 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,250.0 | 13,800.0 | 1.03× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 6,689.5 | 6,478.0 | 1.03× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,830.0 | 6,610.0 | 1.03× faster |
| Output reuse: cos | 512 × 3, float64 | 5,550.0 | 5,370.0 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,300.0 | 11,900.0 | 1.03× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 6,700.5 | 6,479.5 | 1.03× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,900.0 | 1.03× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 6,713.5 | 6,474.5 | 1.04× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,800.0 | 12,300.0 | 1.04× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,000.0 | 9,600.0 | 1.04× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,600.0 | 9,200.0 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,800.0 | 11,300.0 | 1.04× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 10,900.0 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 77,166.5 | 73,775.5 | 1.05× faster |
| Array protocol: len | 1,024 int64 elements | 56.2 | 53.7 | 1.05× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,886.5 | 3,712.5 | 1.05× faster |
| sin | 1,024 elements | 4,150.5 | 3,957.8 | 1.05× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,300.0 | 9,800.0 | 1.05× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,300.0 | 11,700.0 | 1.05× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 5,825.0 | 5,540.0 | 1.05× faster |
| Output reuse: sin | 512 × 3, float64 | 5,890.0 | 5,590.0 | 1.05× faster |
| Output reuse: tan | 512 × 3, float64 | 5,850.0 | 5,540.0 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,050.0 | 11,400.0 | 1.06× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 5,909.0 | 5,581.0 | 1.06× faster |
| Column-major output: add | 128 × 256, float64, transposed | 9,050.5 | 8,547.0 | 1.06× faster |
| Arguments: array copy | 8 × 3, float64 | 170.0 | 160.0 | 1.06× faster |
| Arguments: asarray copy | 8 × 3, float64 | 170.0 | 160.0 | 1.06× faster |
| cos | 1,024 elements | 4,446.3 | 4,183.9 | 1.06× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 93,296.5 | 87,712.0 | 1.06× faster |
| Arguments: asarray copy | 512 × 3, float64 | 160.0 | 150.0 | 1.07× faster |
| arctan | 1,024 elements | 3,642.0 | 3,403.0 | 1.07× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,800.0 | 1.07× faster |
| log10 | 1,024 elements | 5,586.5 | 5,214.0 | 1.07× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 890.0 | 830.0 | 1.07× faster |
| Output reuse: sinh | 512 × 3, float64 | 10,310.0 | 9,590.0 | 1.08× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 9,300.0 | 1.08× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 11,140.0 | 10,355.0 | 1.08× faster |
| tan | 1,024 elements | 4,415.3 | 4,082.9 | 1.08× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 890.0 | 820.0 | 1.09× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,297.1 | 1,192.9 | 1.09× faster |
| divide | 1,024 elements | 476.2 | 437.6 | 1.09× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,250.0 | 8,500.0 | 1.09× faster |
| sin out | 512 elements | 2,280.0 | 2,090.0 | 1.09× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,260.0 | 4,820.0 | 1.09× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 72,555.5 | 66,264.5 | 1.09× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,500.0 | 11,400.0 | 1.10× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,400.0 | 11,300.0 | 1.10× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,700.0 | 10,660.0 | 1.10× faster |
| Array method: tobytes | 1,024 elements | 215.9 | 196.5 | 1.10× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,700.0 | 8,800.0 | 1.10× faster |
| Array protocol: reversed | 3 int64 elements | 281.5 | 254.6 | 1.11× faster |
| Array method: max | 1,024 elements | 503.8 | 454.5 | 1.11× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| arccos | 1,024 elements | 4,564.5 | 4,107.0 | 1.11× faster |
| Array method: tolist | 3 elements | 140.9 | 126.7 | 1.11× faster |
| Array method: tolist.rows | 3 × 3 float64 | 241.0 | 216.5 | 1.11× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,800.0 | 8,800.0 | 1.11× faster |
| Array method: tobytes | 3 elements | 101.5 | 91.1 | 1.11× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 2,600.0 | 1.12× faster |
| power | 1,024 elements | 6,937.5 | 6,178.1 | 1.12× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,715.0 | 3,296.0 | 1.13× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 10,000.0 | 8,850.0 | 1.13× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,950.0 | 8,800.0 | 1.13× faster |
| sqrt out | 512 elements | 510.0 | 450.0 | 1.13× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 2,700.0 | 1.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 2,700.0 | 1.15× faster |
| Array method: min | 1,024 elements | 529.5 | 460.3 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,600.0 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,600.0 | 1.15× faster |
| Array method: transpose | 3 elements | 199.0 | 172.0 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 2,500.0 | 1.16× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,100.0 | 8,700.0 | 1.16× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 18,800.0 | 16,141.5 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 59,970.5 | 51,485.5 | 1.16× faster |
| Output reuse: sqrt | 512 × 3, float64 | 840.0 | 720.0 | 1.17× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,410.5 | 2,918.5 | 1.17× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 2,650.0 | 1.17× faster |
| true divide | 1,024 elements | 505.8 | 432.0 | 1.17× faster |
| bincount | 1,024 elements | 1,319.0 | 1,126.5 | 1.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,100.0 | 8,600.0 | 1.17× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 151.0 | 128.5 | 1.18× faster |
| Array method: transpose | 1,024 elements | 204.5 | 173.5 | 1.18× faster |
| expm1 | 1,024 elements | 4,629.0 | 3,921.5 | 1.18× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 8,600.0 | 1.19× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 8,600.0 | 1.19× faster |
| log2 | 1,024 elements | 3,816.5 | 3,210.5 | 1.19× faster |
| Array method: reshape | 1,024 elements | 176.9 | 148.8 | 1.19× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,345.0 | 6,170.0 | 1.19× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,750.0 | 2,300.0 | 1.20× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 4,000.0 | 1.20× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 750.0 | 1.20× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Arguments: astype copy | 512 × 3, float64 | 180.0 | 150.0 | 1.20× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,432.2 | 1,190.3 | 1.20× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 9,200.0 | 1.21× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 2,400.0 | 1.21× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,900.0 | 2,400.0 | 1.21× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 15,530.0 | 12,823.0 | 1.21× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 2,800.0 | 1.21× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 2,800.0 | 1.21× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 4,200.0 | 1.21× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 850.0 | 700.0 | 1.21× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 850.0 | 700.0 | 1.21× faster |
| Output reuse: abs | 512 × 3, float64 | 510.0 | 420.0 | 1.21× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,610.0 | 4,620.0 | 1.21× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,300.0 | 9,300.0 | 1.22× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,300.0 | 1.22× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 14,185.5 | 11,639.0 | 1.22× faster |
| Array method: ravel | 3 elements | 115.8 | 94.9 | 1.22× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 2,700.0 | 1.22× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,300.0 | 2,700.0 | 1.22× faster |
| pow | 1,024 elements | 7,194.6 | 5,863.3 | 1.23× faster |
| fmin | 1,024 elements | 503.5 | 409.5 | 1.23× faster |
| Output reuse: square | 512 × 3, float64 | 530.0 | 430.0 | 1.23× faster |
| Output reuse: power | 512 × 3, float64 | 10,725.0 | 8,680.0 | 1.24× faster |
| fmax | 1,024 elements | 506.0 | 409.0 | 1.24× faster |
| Output reuse: negative | 512 × 3, float64 | 520.0 | 420.0 | 1.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,350.0 | 2,700.0 | 1.24× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,615.0 | 21,345.0 | 1.25× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 8,900.0 | 1.25× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,799.5 | 7,051.5 | 1.25× faster |
| fmin.different | 1,024 elements | 470.5 | 376.5 | 1.25× faster |
| ptp | 1,024 elements | 1,596.5 | 1,277.5 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 999.9 | 800.0 | 1.25× faster |
| log | 1,024 elements | 3,633.0 | 2,894.0 | 1.26× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 9,000.0 | 1.26× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 490.0 | 390.0 | 1.26× faster |
| Output reuse: log | 512 × 3, float64 | 5,610.0 | 4,460.0 | 1.26× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 2,700.0 | 1.26× faster |
| Output reuse: trunc | 512 × 3, float64 | 530.0 | 420.0 | 1.26× faster |
| logical and | 1,024 elements | 818.6 | 647.6 | 1.26× faster |
| Arguments: astype copy | 8 × 3, float64 | 190.0 | 150.0 | 1.27× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 4,896.0 | 3,864.0 | 1.27× faster |
| sqrt | 1,024 elements | 597.0 | 470.7 | 1.27× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 371.5 | 292.5 | 1.27× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 2,200.0 | 1.27× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,100.0 | 1.27× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 2,900.0 | 1.28× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| in-place power | 1,024 elements | 900.0 | 700.0 | 1.29× faster |
| Array method: ravel | 1,024 elements | 116.7 | 90.6 | 1.29× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,350.0 | 2,600.0 | 1.29× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 7,600.0 | 1.29× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 338.0 | 262.0 | 1.29× faster |
| Output reuse: floor | 512 × 3, float64 | 530.0 | 410.0 | 1.29× faster |
| Output reuse: ceil | 512 × 3, float64 | 530.0 | 410.0 | 1.29× faster |
| Output reuse: rint | 512 × 3, float64 | 530.0 | 410.0 | 1.29× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,700.0 | 1.29× faster |
| Output reuse: log10 | 8 × 3, float64 | 440.0 | 340.0 | 1.29× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 48,588.5 | 37,445.0 | 1.30× faster |
| zeros | 1,024 elements | 214.6 | 165.3 | 1.30× faster |
| Arguments: bincount weights | 512 elements | 1,040.0 | 800.0 | 1.30× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 4,300.0 | 1.30× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 2,450.0 | 1.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,600.0 | 1.31× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 28,015.0 | 21,320.0 | 1.31× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,965.0 | 21,280.0 | 1.31× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,565.0 | 20,190.0 | 1.32× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,000.0 | 7,600.0 | 1.32× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 2,500.0 | 1.32× faster |
| exp | 1,024 elements | 3,417.5 | 2,563.5 | 1.33× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,600.0 | 2,700.0 | 1.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,550.0 | 1.33× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,800.0 | 2,100.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,200.0 | 1.33× faster |
| ceil | 1,024 elements | 383.2 | 286.8 | 1.34× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,185.0 | 21,025.0 | 1.34× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,639.9 | 21,360.0 | 1.34× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 338,444.1 | 252,018.0 | 1.34× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 5,079.5 | 3,780.0 | 1.34× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,340.0 | 995.0 | 1.35× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 2,300.0 | 1.35× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 12,051.5 | 8,935.5 | 1.35× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,820.0 | 21,365.0 | 1.35× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 7,452.0 | 5,510.5 | 1.35× faster |
| unique | 1,024 elements | 8,365.5 | 6,182.9 | 1.35× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 369.5 | 272.5 | 1.36× faster |
| trunc | 1,024 elements | 435.0 | 320.5 | 1.36× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 11,326.0 | 8,337.5 | 1.36× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,446.7 | 1,064.1 | 1.36× faster |
| operator.floordiv | 1,024 elements | 1,232.4 | 905.6 | 1.36× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,200.0 | 1.36× faster |
| Output reuse: exp | 512 × 3, float64 | 4,890.0 | 3,580.0 | 1.37× faster |
| Output reuse: expm1 | 8 × 3, float64 | 410.0 | 300.0 | 1.37× faster |
| hypot | 1,024 elements | 4,341.2 | 3,170.7 | 1.37× faster |
| isnan | 1,024 elements | 381.5 | 278.5 | 1.37× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,650.0 | 8,500.0 | 1.37× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 417.0 | 304.0 | 1.37× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 353.5 | 257.5 | 1.37× faster |
| Array method: reshape | 3 elements | 185.2 | 134.8 | 1.37× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 5,222.0 | 3,799.5 | 1.37× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,450.0 | 2,500.0 | 1.38× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,885.0 | 10,035.0 | 1.38× faster |
| Output reuse: log1p | 8 × 3, float64 | 430.0 | 310.0 | 1.39× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 28,060.0 | 20,220.0 | 1.39× faster |
| right shift | 1,024 elements | 605.6 | 436.1 | 1.39× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,250.0 | 900.0 | 1.39× faster |
| operator.right shift | 1,024 elements | 627.4 | 451.3 | 1.39× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,460.0 | 1,050.0 | 1.39× faster |
| integer negative | 1,024 elements, int64 | 392.5 | 282.2 | 1.39× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,150.0 | 1.40× faster |
| Column-major output: add | 16 × 8, float64, transposed | 379.0 | 271.5 | 1.40× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| Output reuse: arcsin | 8 × 3, float64 | 420.0 | 300.0 | 1.40× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,990.0 | 9,990.0 | 1.40× faster |
| integer floor divide | 1,024 elements, int64 | 1,202.5 | 858.0 | 1.40× faster |
| nvarray | 3 elements | 142.4 | 101.6 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,950.0 | 2,100.0 | 1.40× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 3,700.0 | 1.41× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 14,160.0 | 10,065.0 | 1.41× faster |
| logical xor | 1,024 elements | 874.7 | 621.4 | 1.41× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 2,200.0 | 1.41× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 403.0 | 286.0 | 1.41× faster |
| isinf | 1,024 elements | 380.0 | 269.0 | 1.41× faster |
| count nonzero | 1,024 elements | 511.5 | 362.0 | 1.41× faster |
| Column-major output: square | 16 × 8, float64, transposed | 334.5 | 236.5 | 1.41× faster |
| square | 1,024 elements | 417.0 | 294.5 | 1.42× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,044.5 | 1,441.0 | 1.42× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 10,820.5 | 7,603.0 | 1.42× faster |
| nvarray | 1,024 elements | 241.4 | 169.1 | 1.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 2,450.0 | 1.43× faster |
| Output reuse: clip | 512 × 3, float64 | 1,900.0 | 1,330.0 | 1.43× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 360.0 | 252.0 | 1.43× faster |
| floor | 1,024 elements | 393.2 | 275.1 | 1.43× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,325.5 | 1,618.0 | 1.44× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,254.5 | 3,653.0 | 1.44× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,360.0 | 1,640.0 | 1.44× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,110.0 | 770.0 | 1.44× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,700.0 | 8,100.0 | 1.44× faster |
| Output reuse: sinh | 8 × 3, float64 | 520.0 | 360.0 | 1.44× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 363.5 | 251.0 | 1.45× faster |
| Output reuse: arccos | 8 × 3, float64 | 420.0 | 290.0 | 1.45× faster |
| random.seed | seed value | 1,378.0 | 951.0 | 1.45× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,600.0 | 8,000.0 | 1.45× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 120,264.0 | 82,872.0 | 1.45× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 550.0 | 1.45× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 458,353.9 | 314,891.5 | 1.46× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,800.0 | 8,100.0 | 1.46× faster |
| Column-major output: less | 16 × 8, float64, transposed | 349.0 | 239.5 | 1.46× faster |
| Column-major output: add | 16 × 8, int64, transposed | 358.0 | 245.5 | 1.46× faster |
| negative | 1,024 elements | 414.6 | 283.2 | 1.46× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 2,800.0 | 1.46× faster |
| Output reuse: tan | 8 × 3, float64 | 410.0 | 280.0 | 1.46× faster |
| empty | 1,024 elements | 171.2 | 116.9 | 1.46× faster |
| abs | 1,024 elements | 386.2 | 263.7 | 1.46× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,500.0 | 1.47× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 367.0 | 249.5 | 1.47× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 354.5 | 240.5 | 1.47× faster |
| integer operator.negative | 1,024 elements, int64 | 395.7 | 268.4 | 1.47× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,912.9 | 1,973.9 | 1.48× faster |
| Output reuse: arctan | 8 × 3, float64 | 400.0 | 270.0 | 1.48× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,086.0 | 3,433.0 | 1.48× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 352.5 | 237.5 | 1.48× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,500.0 | 3,700.0 | 1.49× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 7,618.0 | 5,124.0 | 1.49× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 2,350.0 | 1.49× faster |
| round.decimals | 1,024 elements | 2,273.0 | 1,526.0 | 1.49× faster |
| Output reuse: log | 8 × 3, float64 | 395.0 | 265.0 | 1.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,800.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,050.0 | 700.0 | 1.50× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 390.0 | 260.0 | 1.50× faster |
| Output reuse: radians | 8 × 3, float64 | 360.0 | 240.0 | 1.50× faster |
| Output reuse: sign | 512 × 3, float64 | 1,050.0 | 700.0 | 1.50× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,020.0 | 680.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 399.9 | 1.50× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,994.0 | 3,327.5 | 1.50× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 364.5 | 242.5 | 1.50× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 379,205.1 | 252,201.5 | 1.50× faster |
| rint | 1,024 elements | 432.5 | 287.5 | 1.50× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,190.0 | 790.0 | 1.51× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 325.0 | 215.5 | 1.51× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,645.0 | 1,090.5 | 1.51× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 740.0 | 490.0 | 1.51× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 389.0 | 257.5 | 1.51× faster |
| Output reuse: negative | 4 × 512 × 8, reversed float64 input and stepped output | 11,999.0 | 7,928.5 | 1.51× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,905.0 | 5,210.0 | 1.52× faster |
| Output reuse: sin | 8 × 3, float64 | 410.0 | 270.0 | 1.52× faster |
| Output reuse: cos | 8 × 3, float64 | 410.0 | 270.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 2,500.0 | 1.52× faster |
| float64 | scalar 3 | 130.0 | 85.5 | 1.52× faster |
| float64 | scalar 1,024 | 131.0 | 86.0 | 1.52× faster |
| Output reuse: invert | 512 × 3, int64 | 640.0 | 420.0 | 1.52× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 243.4 | 159.6 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,500.0 | 3,600.0 | 1.53× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 366.5 | 239.5 | 1.53× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 417.0 | 272.5 | 1.53× faster |
| logical not | 1,024 elements | 719.7 | 469.1 | 1.53× faster |
| integer mod | 1,024 elements, int64 | 1,655.0 | 1,077.6 | 1.54× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,360.0 | 4,140.0 | 1.54× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 332.0 | 216.0 | 1.54× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,000.0 | 3,250.0 | 1.54× faster |
| integer divmod | 1,024 elements, int64 | 2,043.8 | 1,326.7 | 1.54× faster |
| multiply | 1,024 elements | 455.3 | 295.5 | 1.54× faster |
| around.decimals | 1,024 elements | 2,328.5 | 1,510.5 | 1.54× faster |
| add | 1,024 elements | 476.4 | 308.8 | 1.54× faster |
| Output reuse: isfinite | 512 × 3, float64 | 495.0 | 320.0 | 1.55× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,550.0 | 1,000.0 | 1.55× faster |
| Arguments: empty like shape | 8 × 3, float64 | 380.0 | 245.0 | 1.55× faster |
| Arguments: astype dtype | 512 × 3, float64 | 590.0 | 380.0 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,576.0 | 3,584.5 | 1.56× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 352.5 | 226.5 | 1.56× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,335.0 | 4,070.0 | 1.56× faster |
| absolute | 1,024 elements | 411.7 | 264.5 | 1.56× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 338.0 | 217.0 | 1.56× faster |
| Output reuse: log2 | 8 × 3, float64 | 405.0 | 260.0 | 1.56× faster |
| integer remainder | 1,024 elements, int64 | 1,745.7 | 1,119.2 | 1.56× faster |
| divmod | 1,024 elements | 5,514.1 | 3,535.0 | 1.56× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,730.0 | 1,750.0 | 1.56× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 903.5 | 579.0 | 1.56× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,500.0 | 8,000.0 | 1.56× faster |
| random.uniform | 1,024 elements | 4,767.0 | 3,049.5 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| Output reuse: degrees | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| squared length | 16,384 values, stepped bool | 5,098.0 | 3,254.0 | 1.57× faster |
| integer greater equal | 1,024 elements, int64 | 428.6 | 273.5 | 1.57× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 400.0 | 255.0 | 1.57× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,752.9 | 1,117.3 | 1.57× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,100.0 | 700.0 | 1.57× faster |
| iterable | 1,024 elements | 112.5 | 71.5 | 1.57× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,300.0 | 7,800.0 | 1.58× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,300.0 | 7,800.0 | 1.58× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 410.0 | 260.0 | 1.58× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 15,118.0 | 9,580.5 | 1.58× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,050.0 | 3,200.0 | 1.58× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,360.0 | 860.0 | 1.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 950.0 | 600.0 | 1.58× faster |
| empty | 3 elements | 143.8 | 90.8 | 1.58× faster |
| pow | 3 elements | 277.6 | 174.7 | 1.59× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 396.5 | 249.5 | 1.59× faster |
| operator.divmod | 1,024 elements | 2,047.3 | 1,287.9 | 1.59× faster |
| zeros | 3 elements | 149.5 | 94.0 | 1.59× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,330.0 | 3,350.0 | 1.59× faster |
| integer less | 1,024 elements, int64 | 438.1 | 275.3 | 1.59× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 2,450.0 | 1.59× faster |
| iterable | 3 elements | 115.0 | 72.0 | 1.60× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,800.0 | 3,000.0 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 750.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| Output reuse: sqrt | 8 × 3, float64 | 320.0 | 200.0 | 1.60× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,970.0 | 2,480.0 | 1.60× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,100.0 | 6,300.0 | 1.60× faster |
| Output reuse: divmod | 8 × 3, float64 | 850.0 | 530.0 | 1.60× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,600.0 | 6,600.1 | 1.61× faster |
| integer subtract | 1,024 elements, int64 | 502.5 | 312.8 | 1.61× faster |
| less equal | 1,024 elements | 425.4 | 264.8 | 1.61× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,990.0 | 1,860.0 | 1.61× faster |
| Array method: astype | 1,024 elements | 470.5 | 292.5 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,700.0 | 2,300.0 | 1.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,300.0 | 1.61× faster |
| subtract | 1,024 elements | 489.2 | 303.2 | 1.61× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 420.0 | 260.0 | 1.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,850.0 | 3,000.0 | 1.62× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 507,144.4 | 313,603.9 | 1.62× faster |
| Output reuse: right shift | 512 × 3, int64 | 890.0 | 550.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 2,100.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 2,100.0 | 1.62× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,200.0 | 6,300.0 | 1.62× faster |
| Output reuse: square | 8 × 3, float64 | 340.0 | 210.0 | 1.62× faster |
| Output reuse: minimum | 512 × 3, float64 | 940.0 | 580.0 | 1.62× faster |
| Output reuse: fmin | 512 × 3, float64 | 940.0 | 580.0 | 1.62× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,585.0 | 4,680.0 | 1.62× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,048.5 | 3,730.5 | 1.62× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,650.0 | 7,800.0 | 1.62× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 253.0 | 156.0 | 1.62× faster |
| Output reuse: subtract | 512 × 3, float64 | 730.0 | 450.0 | 1.62× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,200.0 | 6,900.0 | 1.62× faster |
| equal | 1,024 elements | 422.3 | 260.0 | 1.62× faster |
| Output reuse: exp | 8 × 3, float64 | 390.0 | 240.0 | 1.62× faster |
| greater equal | 1,024 elements | 423.1 | 260.2 | 1.63× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 821.5 | 505.0 | 1.63× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,400.0 | 7,000.0 | 1.63× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,300.0 | 6,300.0 | 1.63× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,200.0 | 6,850.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 550.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 550.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 550.0 | 1.64× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 900.0 | 550.0 | 1.64× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 900.0 | 550.0 | 1.64× faster |
| Array method: copy | 3 elements | 178.0 | 108.7 | 1.64× faster |
| remainder | 1,024 elements | 4,911.6 | 2,995.8 | 1.64× faster |
| greater | 1,024 elements | 432.7 | 263.9 | 1.64× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,215.0 | 740.0 | 1.64× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| Output reuse: signbit | 512 × 3, float64 | 460.0 | 280.0 | 1.64× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,150.0 | 699.9 | 1.64× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 905.0 | 550.0 | 1.65× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,700.0 | 1.65× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,730.0 | 1,050.0 | 1.65× faster |
| floor divide | 1,024 elements | 4,922.9 | 2,987.7 | 1.65× faster |
| Array protocol: unpickle | 3 int64 elements | 2,956.9 | 1,794.2 | 1.65× faster |
| Output reuse: maximum | 512 × 3, float64 | 940.0 | 570.0 | 1.65× faster |
| Output reuse: fmax | 512 × 3, float64 | 940.0 | 570.0 | 1.65× faster |
| less | 1,024 elements | 452.0 | 274.0 | 1.65× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 2,300.0 | 1.65× faster |
| array | 3 elements | 234.4 | 141.7 | 1.65× faster |
| integer operator.less | 1,024 elements, int64 | 465.2 | 281.2 | 1.65× faster |
| Output reuse: add | 512 × 3, float64 | 730.0 | 440.0 | 1.66× faster |
| integer multiply | 1,024 elements, int64 | 659.6 | 396.2 | 1.66× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 999.9 | 600.0 | 1.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,000.0 | 600.0 | 1.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,000.0 | 600.0 | 1.67× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,500.0 | 6,900.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| sin out | 8 elements | 350.0 | 210.0 | 1.67× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 508.5 | 304.8 | 1.67× faster |
| integer less equal | 1,024 elements, int64 | 437.5 | 261.9 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,150.0 | 1.67× faster |
| Output reuse: multiply | 512 × 3, float64 | 720.0 | 430.0 | 1.67× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,485.0 | 4,470.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,200.0 | 1.68× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 3,272.0 | 1,944.0 | 1.68× faster |
| mod | 1,024 elements | 5,006.9 | 2,972.2 | 1.68× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 503,549.9 | 298,793.4 | 1.69× faster |
| left shift | 1,024 elements | 533.8 | 316.6 | 1.69× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 2,900.0 | 1.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,550.0 | 2,100.0 | 1.69× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 650.0 | 1.69× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 610.0 | 360.0 | 1.69× faster |
| sign | 1,024 elements | 819.3 | 483.2 | 1.70× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 2,300.0 | 1.70× faster |
| bitwise xor | 1,024 elements | 513.9 | 302.7 | 1.70× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 850.0 | 500.0 | 1.70× faster |
| Output reuse: trunc | 8 × 3, float64 | 340.0 | 200.0 | 1.70× faster |
| isfinite | 1,024 elements | 377.5 | 222.0 | 1.70× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 13,203.0 | 7,762.5 | 1.70× faster |
| integer greater | 1,024 elements, int64 | 443.6 | 260.8 | 1.70× faster |
| fromiter | 3 elements | 435.0 | 255.5 | 1.70× faster |
| invert | 1,024 elements | 458.4 | 269.1 | 1.70× faster |
| bitwise invert | 1,024 elements | 462.8 | 271.6 | 1.70× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 22,493.5 | 13,194.5 | 1.70× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 3,050.0 | 1.70× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,700.0 | 1.71× faster |
| remainder | 3 elements | 275.0 | 161.2 | 1.71× faster |
| deg2rad | 3 elements | 234.4 | 137.4 | 1.71× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 14,382.5 | 8,414.5 | 1.71× faster |
| integer equal | 1,024 elements, int64 | 452.1 | 264.5 | 1.71× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 770.0 | 450.0 | 1.71× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 507.0 | 296.0 | 1.71× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 259.5 | 151.5 | 1.71× faster |
| take | 1,024 elements | 1,470.5 | 858.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 256.5 | 149.5 | 1.72× faster |
| radians | 3 elements | 231.0 | 134.6 | 1.72× faster |
| integer not equal | 1,024 elements, int64 | 471.3 | 274.6 | 1.72× faster |
| Arguments: bincount weights | 8 elements | 430.0 | 250.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 2,150.0 | 1.72× faster |
| integer absolute | 1,024 elements, int64 | 487.0 | 282.9 | 1.72× faster |
| add | 3 elements | 261.2 | 151.7 | 1.72× faster |
| vecdot | 1,024 elements | 901.5 | 523.5 | 1.72× faster |
| Output reuse: concatenate | 8 × 3, float64 | 620.0 | 360.0 | 1.72× faster |
| trunc | 3 elements | 258.5 | 150.0 | 1.72× faster |
| integer operator.less equal | 1,024 elements, int64 | 468.5 | 271.8 | 1.72× faster |
| integer abs | 1,024 elements, int64 | 462.9 | 268.0 | 1.73× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 950.0 | 550.0 | 1.73× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,800.0 | 2,200.0 | 1.73× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 710.0 | 411.0 | 1.73× faster |
| sqrt out | 8 elements | 320.0 | 185.0 | 1.73× faster |
| Output reuse: left shift | 512 × 3, int64 | 900.0 | 520.0 | 1.73× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 750.0 | 1.73× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 750.0 | 1.73× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,500.0 | 1.73× faster |
| Output reuse: isnan | 512 × 3, float64 | 520.0 | 300.0 | 1.73× faster |
| Output reuse: isinf | 512 × 3, float64 | 520.0 | 300.0 | 1.73× faster |
| fabs | 3 elements | 237.0 | 136.5 | 1.74× faster |
| Array method: all | 1,024 elements | 839.9 | 483.6 | 1.74× faster |
| mod | 3 elements | 282.7 | 162.7 | 1.74× faster |
| Array method: flatten | 1,024 elements | 342.8 | 197.2 | 1.74× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 2,300.0 | 1.74× faster |
| power | 3 elements | 289.2 | 166.1 | 1.74× faster |
| integer add | 1,024 elements, int64 | 518.0 | 297.5 | 1.74× faster |
| not equal | 1,024 elements | 462.8 | 265.6 | 1.74× faster |
| bitwise or | 1,024 elements | 531.2 | 304.5 | 1.74× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 11,648.5 | 6,676.5 | 1.74× faster |
| Array method: copy | 1,024 elements | 339.4 | 194.4 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,750.0 | 1,000.0 | 1.75× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,600.0 | 3,200.0 | 1.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,050.0 | 600.0 | 1.75× faster |
| subtract | 3 elements | 275.5 | 157.4 | 1.75× faster |
| integer operator.greater | 1,024 elements, int64 | 464.0 | 264.4 | 1.75× faster |
| integer operator.equal | 1,024 elements, int64 | 477.4 | 271.7 | 1.76× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,460.0 | 1,400.0 | 1.76× faster |
| fmax | 3 elements | 280.5 | 159.5 | 1.76× faster |
| integer operator.add | 1,024 elements, int64 | 518.3 | 294.3 | 1.76× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 2,100.0 | 1.76× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,340.0 | 760.0 | 1.76× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 1,700.0 | 1.76× faster |
| Arguments: tobytes order | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 3,000.0 | 1.77× faster |
| count nonzero | 16,384 values, packed bool | 811.0 | 459.0 | 1.77× faster |
| operator.left shift | 1,024 elements | 561.2 | 317.5 | 1.77× faster |
| bitwise and | 1,024 elements | 536.8 | 303.6 | 1.77× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,700.0 | 6,050.0 | 1.77× faster |
| ndim | 1,024 elements | 161.0 | 91.0 | 1.77× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,540.5 | 2,564.0 | 1.77× faster |
| integer operator.greater equal | 1,024 elements, int64 | 471.3 | 265.8 | 1.77× faster |
| ndim | 3 elements | 160.5 | 90.5 | 1.77× faster |
| Array method: flatten | 3 elements | 186.6 | 105.1 | 1.78× faster |
| multiply | 3 elements | 268.6 | 151.2 | 1.78× faster |
| bitwise not | 1,024 elements | 473.6 | 266.5 | 1.78× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,350.0 | 1.78× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 450.0 | 1.78× faster |
| concatenate | 1,024 elements | 756.5 | 425.5 | 1.78× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 11,696.5 | 6,578.0 | 1.78× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,600.0 | 1.78× faster |
| operator.xor | 1,024 elements | 538.3 | 302.1 | 1.78× faster |
| integer operator.not equal | 1,024 elements, int64 | 480.6 | 269.7 | 1.78× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,100.0 | 2,300.0 | 1.78× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 242.5 | 136.0 | 1.78× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,140.0 | 1,200.0 | 1.78× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,250.0 | 700.0 | 1.79× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,250.0 | 700.0 | 1.79× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,250.0 | 700.0 | 1.79× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| fmin | 3 elements | 282.5 | 158.0 | 1.79× faster |
| Output reuse: ceil | 8 × 3, float64 | 340.0 | 190.0 | 1.79× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 555.0 | 310.0 | 1.79× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 2,400.0 | 1.79× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,300.0 | 2,400.0 | 1.79× faster |
| Arguments: empty like shape | 512 × 3, float64 | 430.0 | 240.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| in-place floor divide | 3 elements | 900.0 | 500.0 | 1.80× faster |
| logical or | 1,024 elements | 811.8 | 450.0 | 1.80× faster |
| Arguments: fromiter count | 8 Python integers | 615.0 | 340.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 2,100.0 | 1.81× faster |
| integer operator.multiply | 1,024 elements, int64 | 687.7 | 379.6 | 1.81× faster |
| arcsinh | 3 elements | 264.0 | 145.5 | 1.81× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,714.5 | 2,045.5 | 1.82× faster |
| sinh | 3 elements | 261.5 | 144.0 | 1.82× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| random.rand | 1,024 elements | 5,203.5 | 2,853.5 | 1.82× faster |
| integer maximum | 1,024 elements, int64 | 465.1 | 254.6 | 1.83× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 2,900.0 | 1.83× faster |
| integer operator.invert | 1,024 elements, int64 | 481.9 | 263.2 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 660.0 | 360.0 | 1.83× faster |
| Output reuse: abs | 8 × 3, float64 | 330.0 | 180.0 | 1.83× faster |
| Output reuse: negative | 8 × 3, float64 | 330.0 | 180.0 | 1.83× faster |
| Output reuse: positive | 8 × 3, float64 | 330.0 | 180.0 | 1.83× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 599.9 | 1.83× faster |
| Output reuse: divide | 512 × 3, float64 | 790.0 | 430.0 | 1.84× faster |
| integer operator.subtract | 1,024 elements, int64 | 548.6 | 298.6 | 1.84× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,500.0 | 6,800.0 | 1.84× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,500.0 | 6,800.0 | 1.84× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| log10 | 3 elements | 245.0 | 132.5 | 1.85× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 700.0 | 1.86× faster |
| empty like | 3 elements | 219.5 | 118.0 | 1.86× faster |
| integer minimum | 1,024 elements, int64 | 448.7 | 240.7 | 1.86× faster |
| signbit | 1,024 elements | 359.0 | 192.5 | 1.86× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 536.8 | 287.6 | 1.87× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 3,000.0 | 1.87× faster |
| Arguments: astype dtype | 8 × 3, float64 | 280.0 | 150.0 | 1.87× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,400.0 | 6,100.0 | 1.87× faster |
| allclose | 128 × 128, strided float64, broadcast column | 48,882.5 | 26,111.5 | 1.87× faster |
| Output reuse: vecdot | 8 × 3, float64 | 600.0 | 320.0 | 1.88× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,950.0 | 6,900.0 | 1.88× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,950.0 | 6,900.0 | 1.88× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,900.0 | 5,800.0 | 1.88× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,900.0 | 5,800.0 | 1.88× faster |
| Arguments: transpose axes | 8 × 3, float64 | 470.0 | 250.0 | 1.88× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,700.0 | 1.88× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 8,077.0 | 4,290.5 | 1.88× faster |
| Arguments: take clip | 512 × 3, float64 | 1,940.0 | 1,030.0 | 1.88× faster |
| concatenate | 3 elements | 414.5 | 220.0 | 1.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,450.0 | 1,300.0 | 1.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,800.0 | 1.89× faster |
| Output reuse: rint | 8 × 3, float64 | 340.0 | 180.0 | 1.89× faster |
| Output reuse: invert | 8 × 3, int64 | 340.0 | 180.0 | 1.89× faster |
| Output reuse: greater | 512 × 3, float64 | 680.0 | 360.0 | 1.89× faster |
| Output reuse: logical not | 8 × 3, float64 | 350.0 | 185.0 | 1.89× faster |
| isclose | 128 × 128, strided float64, broadcast column | 48,559.5 | 25,662.5 | 1.89× faster |
| integer operator.absolute | 1,024 elements, int64 | 500.4 | 264.4 | 1.89× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 930.0 | 490.0 | 1.90× faster |
| integer add | 3 elements, int64 | 259.3 | 136.4 | 1.90× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 590.0 | 310.0 | 1.90× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 590.0 | 310.0 | 1.90× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 399.0 | 209.5 | 1.90× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,000.0 | 2,100.0 | 1.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 3,200.0 | 1.91× faster |
| degrees | 3 elements | 241.5 | 126.6 | 1.91× faster |
| arcsin | 3 elements | 258.0 | 135.0 | 1.91× faster |
| frombuffer.writable | 3 elements | 196.0 | 102.5 | 1.91× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,450.0 | 1,800.0 | 1.92× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 600.0 | 1.92× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 600.0 | 1.92× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,150.0 | 600.0 | 1.92× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,150.0 | 600.0 | 1.92× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| isinf | 3 elements | 241.5 | 125.5 | 1.92× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,850.0 | 2,000.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 2,700.0 | 1.93× faster |
| frombuffer.writable | 1,024 elements | 187.0 | 97.0 | 1.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,600.0 | 3,400.0 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,700.0 | 1.94× faster |
| 3D vector subtraction | pre-existing rows | 302.7 | 155.9 | 1.94× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,340.0 | 690.0 | 1.94× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 680.0 | 350.0 | 1.94× faster |
| log1p | 3 elements | 259.5 | 133.5 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 1,800.0 | 1.94× faster |
| where(condition): 1d | 8 elements | 350.0 | 180.0 | 1.94× faster |
| Output reuse: floor | 8 × 3, float64 | 350.0 | 180.0 | 1.94× faster |
| 3D vector addition | pre-existing rows | 304.2 | 156.3 | 1.95× faster |
| arctan2 | 3 elements | 276.1 | 141.8 | 1.95× faster |
| isfinite | 3 elements | 243.5 | 125.0 | 1.95× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,650.0 | 2,900.0 | 1.95× faster |
| expm1 | 3 elements | 257.5 | 132.0 | 1.95× faster |
| arctan | 3 elements | 256.0 | 131.0 | 1.95× faster |
| square | 3 elements | 258.0 | 132.0 | 1.95× faster |
| signbit | 3 elements | 240.5 | 123.0 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,350.0 | 1,200.0 | 1.96× faster |
| Arguments: transpose axes | 512 × 3, float64 | 470.0 | 240.0 | 1.96× faster |
| Array protocol: pickle | 3 int64 elements | 4,138.3 | 2,112.0 | 1.96× faster |
| 2D vector subtraction | pre-existing rows | 303.8 | 155.0 | 1.96× faster |
| floor divide | 3 elements | 283.3 | 144.5 | 1.96× faster |
| integer pow | 1,024 elements, int64 | 1,597.5 | 814.2 | 1.96× faster |
| integer power | 1,024 elements, int64 | 1,520.3 | 774.1 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 2,850.0 | 1.96× faster |
| operator.divmod | 3 elements | 616.5 | 313.7 | 1.97× faster |
| 2D vector addition | pre-existing rows | 304.3 | 153.9 | 1.98× faster |
| divide | 3 elements | 269.9 | 136.5 | 1.98× faster |
| log2 | 3 elements | 240.5 | 121.5 | 1.98× faster |
| log | 3 elements | 248.5 | 125.5 | 1.98× faster |
| integer operator.power | 1,024 elements, int64 | 1,536.0 | 774.9 | 1.98× faster |
| Output reuse: less | 512 × 3, float64 | 675.0 | 340.0 | 1.99× faster |
| 2D vector component-wise multiplication | pre-existing rows | 306.3 | 154.2 | 1.99× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,490.0 | 750.0 | 1.99× faster |
| 3D vector component-wise multiplication | pre-existing rows | 311.1 | 156.5 | 1.99× faster |
| isnan | 3 elements | 246.5 | 124.0 | 1.99× faster |
| exp | 3 elements | 253.5 | 127.5 | 1.99× faster |
| integer divide | 1,024 elements, int64 | 1,328.8 | 667.5 | 1.99× faster |
| squeeze | 1 × 16 × 64 | 233.5 | 117.0 | 2.00× faster |
| bitwise or | 3 elements | 256.9 | 128.6 | 2.00× faster |
| integer multiply | 3 elements, int64 | 259.3 | 129.7 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 999.9 | 500.0 | 2.00× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,600.0 | 5,800.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,550.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 550.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 450.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 550.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 550.0 | 2.00× faster |
| Output reuse: sign | 8 × 3, float64 | 360.0 | 180.0 | 2.00× faster |
| Output reuse: isinf | 8 × 3, float64 | 350.0 | 175.0 | 2.00× faster |
| Output reuse: signbit | 8 × 3, float64 | 340.0 | 170.0 | 2.00× faster |
| Output reuse: power | 8 × 3, float64 | 640.0 | 320.0 | 2.00× faster |
| Output reuse: right shift | 8 × 3, int64 | 560.0 | 280.0 | 2.00× faster |
| Output reuse: greater equal | 512 × 3, float64 | 680.0 | 340.0 | 2.00× faster |
| true divide | 3 elements | 272.4 | 135.9 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,250.0 | 5,600.0 | 2.01× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 53,236.5 | 26,440.0 | 2.01× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,300.0 | 6,100.0 | 2.02× faster |
| Output reuse: left shift | 8 × 3, int64 | 565.0 | 280.0 | 2.02× faster |
| column stack | 1,024 elements | 1,698.0 | 840.0 | 2.02× faster |
| linalg.norm | 1,024 elements | 1,234.3 | 610.4 | 2.02× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 3,489.0 | 1,723.0 | 2.02× faster |
| Output reuse: isnan | 8 × 3, float64 | 345.0 | 170.0 | 2.03× faster |
| Output reuse: less equal | 512 × 3, float64 | 690.0 | 340.0 | 2.03× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,355.0 | 1,160.0 | 2.03× faster |
| rad2deg | 3 elements | 242.1 | 119.1 | 2.03× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 32,665.0 | 16,060.0 | 2.03× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,140.0 | 14,320.0 | 2.03× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,140.0 | 560.0 | 2.04× faster |
| where(condition): 2d | 8 × 2 | 530.0 | 260.0 | 2.04× faster |
| fmin.different | 3 elements | 253.0 | 124.0 | 2.04× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,915.0 | 15,120.0 | 2.04× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,900.0 | 1,900.0 | 2.05× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,400.0 | 7,500.0 | 2.05× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,400.0 | 3,600.0 | 2.06× faster |
| copy | 1,024 elements | 479.5 | 233.0 | 2.06× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 700.0 | 340.0 | 2.06× faster |
| Output reuse: isfinite | 8 × 3, float64 | 350.0 | 170.0 | 2.06× faster |
| Output reuse: equal | 512 × 3, float64 | 700.0 | 340.0 | 2.06× faster |
| normalize | 1,024 elements | 2,033.7 | 987.3 | 2.06× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,950.0 | 5,800.0 | 2.06× faster |
| logical xor | 3 elements | 275.5 | 133.7 | 2.06× faster |
| unique: return counts | 512 elements | 7,720.0 | 3,745.0 | 2.06× faster |
| integer true divide | 1,024 elements, int64 | 1,328.2 | 643.5 | 2.06× faster |
| size | 1,024 elements | 197.5 | 95.5 | 2.07× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,900.0 | 1,400.0 | 2.07× faster |
| Output reuse: floor divide | 8 × 3, float64 | 580.0 | 280.0 | 2.07× faster |
| logical or | 3 elements | 287.1 | 138.6 | 2.07× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,461.0 | 704.5 | 2.07× faster |
| integer less | 3 elements, int64 | 269.3 | 129.7 | 2.08× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| Array method: astype | 3 elements | 253.1 | 121.8 | 2.08× faster |
| size | 3 elements | 197.5 | 95.0 | 2.08× faster |
| not equal | 3 elements | 265.1 | 127.1 | 2.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,800.0 | 2,300.0 | 2.09× faster |
| integer less equal | 3 elements, int64 | 262.1 | 125.3 | 2.09× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,346.7 | 639.7 | 2.11× faster |
| integer pow | 3 elements, int64 | 259.1 | 122.8 | 2.11× faster |
| integer subtract | 3 elements, int64 | 271.8 | 128.8 | 2.11× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,600.0 | 3,600.0 | 2.11× faster |
| copy | 3 elements | 308.5 | 146.0 | 2.11× faster |
| nanmax | 1,024 elements, finite/NaN | 1,900.5 | 899.0 | 2.11× faster |
| integer power | 3 elements, int64 | 259.8 | 122.7 | 2.12× faster |
| Output reuse: fabs | 8 × 3, float64 | 360.0 | 170.0 | 2.12× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,610.0 | 760.0 | 2.12× faster |
| integer equal | 3 elements, int64 | 273.1 | 128.9 | 2.12× faster |
| bitwise and | 3 elements | 262.0 | 123.6 | 2.12× faster |
| where | 1,024 elements | 1,109.0 | 522.4 | 2.12× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 850.0 | 400.0 | 2.12× faster |
| integer greater equal | 3 elements, int64 | 260.6 | 122.5 | 2.13× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,900.0 | 2,300.0 | 2.13× faster |
| squared length | 16,384 values, packed bool | 846.5 | 397.0 | 2.13× faster |
| isscalar | 1,024 elements | 559.0 | 262.0 | 2.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 2,200.0 | 2.14× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,200.0 | 2,900.0 | 2.14× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| integer remainder | 3 elements, int64 | 259.6 | 120.6 | 2.15× faster |
| integer floor divide | 3 elements, int64 | 257.9 | 119.8 | 2.15× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,500.0 | 7,200.0 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| Output reuse: remainder | 8 × 3, float64 | 560.0 | 260.0 | 2.15× faster |
| integer divmod | 3 elements, int64 | 614.0 | 284.8 | 2.16× faster |
| integer greater | 3 elements, int64 | 266.1 | 123.4 | 2.16× faster |
| bitwise xor | 3 elements | 263.2 | 122.0 | 2.16× faster |
| greater | 3 elements | 278.2 | 128.8 | 2.16× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 32,745.0 | 15,105.0 | 2.17× faster |
| empty like | 1,024 elements | 257.0 | 118.5 | 2.17× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,020.0 | 470.0 | 2.17× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 697.0 | 321.0 | 2.17× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,375.0 | 3,390.0 | 2.18× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,700.0 | 1,700.0 | 2.18× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,032.5 | 474.0 | 2.18× faster |
| 2D vector component-wise division | pre-existing rows | 283.7 | 130.2 | 2.18× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 550.0 | 2.18× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,950.0 | 7,300.0 | 2.18× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,950.0 | 1,350.0 | 2.19× faster |
| isclose | 128 × 128, strided int64, broadcast column | 47,068.0 | 21,528.0 | 2.19× faster |
| Output reuse: not equal | 512 × 3, float64 | 745.0 | 340.0 | 2.19× faster |
| logical and | 3 elements | 271.3 | 123.6 | 2.19× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 16,516.5 | 7,521.0 | 2.20× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,486.0 | 1,131.0 | 2.20× faster |
| right shift | 3 elements | 265.1 | 120.6 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| integer not equal | 3 elements, int64 | 275.4 | 125.0 | 2.20× faster |
| integer maximum | 3 elements, int64 | 257.2 | 116.5 | 2.21× faster |
| less | 3 elements | 274.1 | 124.0 | 2.21× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,200.0 | 1,900.0 | 2.21× faster |
| less equal | 3 elements | 279.2 | 126.3 | 2.21× faster |
| integer operator.add | 3 elements, int64 | 289.0 | 130.6 | 2.21× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,950.0 | 7,200.0 | 2.22× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 731.0 | 329.5 | 2.22× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,100.0 | 5,900.0 | 2.22× faster |
| rint | 3 elements | 251.5 | 113.0 | 2.23× faster |
| ceil | 3 elements | 234.3 | 105.2 | 2.23× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 490.0 | 220.0 | 2.23× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,750.0 | 2.23× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 3D vector component-wise division | pre-existing rows | 281.8 | 126.2 | 2.23× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,200.0 | 5,900.0 | 2.24× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,135.5 | 954.5 | 2.24× faster |
| integer operator.greater equal | 3 elements, int64 | 290.2 | 129.7 | 2.24× faster |
| integer mod | 3 elements, int64 | 271.9 | 121.4 | 2.24× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,600.0 | 5,600.0 | 2.25× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,600.0 | 5,600.0 | 2.25× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,350.0 | 600.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 800.0 | 2.25× faster |
| floor | 3 elements | 247.2 | 109.8 | 2.25× faster |
| hypot | 3 elements | 279.4 | 124.0 | 2.25× faster |
| logical not | 3 elements | 233.8 | 103.7 | 2.25× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,195.0 | 530.0 | 2.25× faster |
| sin | 3 elements | 251.0 | 111.1 | 2.26× faster |
| greater equal | 3 elements | 277.0 | 122.4 | 2.26× faster |
| integer operator.subtract | 3 elements, int64 | 286.2 | 126.4 | 2.26× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,950.0 | 1,300.0 | 2.27× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,950.0 | 1,300.0 | 2.27× faster |
| atleast 1d | 3 elements | 214.5 | 94.5 | 2.27× faster |
| vstack | 1,024 elements | 1,725.0 | 759.5 | 2.27× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,250.0 | 550.0 | 2.27× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 1,100.0 | 2.27× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 490.0 | 215.0 | 2.28× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,915.0 | 840.0 | 2.28× faster |
| equal | 3 elements | 279.1 | 122.4 | 2.28× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| cos | 3 elements | 249.5 | 109.1 | 2.29× faster |
| integer operator.power | 3 elements, int64 | 285.1 | 124.4 | 2.29× faster |
| sqrt | 3 elements | 237.1 | 103.4 | 2.29× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 2,000.0 | 2.30× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,150.0 | 500.0 | 2.30× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,150.0 | 500.0 | 2.30× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,150.0 | 500.0 | 2.30× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 460.0 | 200.0 | 2.30× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,650.0 | 2.30× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 4,875.0 | 2,106.0 | 2.31× faster |
| integer minimum | 3 elements, int64 | 271.1 | 116.9 | 2.32× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,250.0 | 2.32× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,250.0 | 1,400.0 | 2.32× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,250.0 | 1,400.0 | 2.32× faster |
| arccos | 3 elements | 238.4 | 102.6 | 2.32× faster |
| copysign | 1,024 elements | 771.5 | 332.0 | 2.32× faster |
| left shift | 3 elements | 273.4 | 117.5 | 2.33× faster |
| integer positive | 3 elements, int64 | 238.4 | 102.4 | 2.33× faster |
| argmax | 1,024 elements | 1,055.5 | 453.0 | 2.33× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,900.0 | 2,100.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,050.0 | 450.0 | 2.33× faster |
| bitwise not | 3 elements | 233.2 | 99.9 | 2.33× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,992.5 | 3,419.5 | 2.34× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 15,847.0 | 6,776.5 | 2.34× faster |
| copysign | 3 elements | 274.0 | 117.0 | 2.34× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,665.0 | 710.0 | 2.35× faster |
| integer operator.less | 3 elements, int64 | 282.1 | 120.2 | 2.35× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,150.0 | 2.35× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,785.0 | 760.0 | 2.35× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,436.0 | 1,461.0 | 2.35× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 15,955.0 | 6,783.5 | 2.35× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 563.0 | 239.0 | 2.36× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,300.0 | 1,400.0 | 2.36× faster |
| integer operator.less equal | 3 elements, int64 | 286.6 | 121.5 | 2.36× faster |
| Arguments: tobytes order | 512 × 3, float64 | 850.0 | 360.0 | 2.36× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 432.0 | 182.9 | 2.36× faster |
| tan | 3 elements | 248.1 | 105.0 | 2.36× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,300.0 | 550.0 | 2.36× faster |
| invert | 3 elements | 234.2 | 99.0 | 2.37× faster |
| searchsorted | 1,024 elements | 9,372.0 | 3,960.0 | 2.37× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 1,900.0 | 2.37× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,250.0 | 950.0 | 2.37× faster |
| integer operator.multiply | 3 elements, int64 | 301.7 | 127.2 | 2.37× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 983.5 | 414.5 | 2.37× faster |
| bincount | 3 elements | 244.5 | 103.0 | 2.37× faster |
| Output reuse: fmin | 8 × 3, float64 | 500.0 | 210.0 | 2.38× faster |
| integer operator.remainder | 3 elements, int64 | 286.2 | 120.2 | 2.38× faster |
| integer operator.greater | 3 elements, int64 | 299.6 | 125.8 | 2.38× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| unravel index | 3 elements | 538.5 | 225.5 | 2.39× faster |
| Output reuse: hypot | 8 × 3, float64 | 550.0 | 230.0 | 2.39× faster |
| reshape | 1,024 elements | 512.5 | 214.0 | 2.39× faster |
| sign | 3 elements | 250.3 | 104.5 | 2.40× faster |
| column stack | 3 elements | 1,168.0 | 487.5 | 2.40× faster |
| minimum | 3 elements | 276.1 | 115.2 | 2.40× faster |
| integer operator.bitwise and | 3 elements, int64 | 292.9 | 122.2 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| Output reuse: divide | 8 × 3, float64 | 480.0 | 200.0 | 2.40× faster |
| Output reuse: maximum | 8 × 3, float64 | 480.0 | 200.0 | 2.40× faster |
| Output reuse: minimum | 8 × 3, float64 | 480.0 | 200.0 | 2.40× faster |
| Output reuse: copysign | 8 × 3, float64 | 480.0 | 200.0 | 2.40× faster |
| positive | 3 elements | 244.4 | 101.8 | 2.40× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,850.0 | 1,600.0 | 2.41× faster |
| atleast 2d | 1,024 elements | 405.5 | 168.5 | 2.41× faster |
| atleast 1d | 1,024 elements | 226.5 | 94.0 | 2.41× faster |
| integer negative | 3 elements, int64 | 243.3 | 100.9 | 2.41× faster |
| atleast 2d | 3 elements | 406.5 | 168.5 | 2.41× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 9,513.0 | 3,937.0 | 2.42× faster |
| integer operator.bitwise or | 3 elements, int64 | 290.2 | 120.1 | 2.42× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 950.0 | 2.42× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 950.0 | 2.42× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 765.0 | 315.0 | 2.43× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,170.0 | 480.0 | 2.44× faster |
| operator.right shift | 3 elements | 305.3 | 125.2 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 4,100.0 | 2.44× faster |
| integer abs | 3 elements, int64 | 237.0 | 97.1 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,750.0 | 4,400.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,100.0 | 450.0 | 2.44× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 440.0 | 180.0 | 2.44× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,325.0 | 950.0 | 2.45× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 26,007.0 | 10,619.5 | 2.45× faster |
| Output reuse: less equal | 8 × 3, float64 | 490.0 | 200.0 | 2.45× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,250.0 | 510.0 | 2.45× faster |
| Output reuse: round | 512 × 3, float64 | 1,005.0 | 410.0 | 2.45× faster |
| diag | 32 elements | 959.5 | 390.5 | 2.46× faster |
| frombuffer | 1,024 elements | 230.0 | 93.5 | 2.46× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 906.5 | 368.5 | 2.46× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,950.0 | 1,600.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,200.0 | 1,700.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,200.0 | 1,700.0 | 2.47× faster |
| integer operator.not equal | 3 elements, int64 | 300.9 | 121.7 | 2.47× faster |
| 3D vector absolute value | pre-existing rows | 247.8 | 100.2 | 2.47× faster |
| Output reuse: fmax | 8 × 3, float64 | 520.0 | 210.0 | 2.48× faster |
| operator.xor | 3 elements | 294.6 | 118.9 | 2.48× faster |
| bitwise invert | 3 elements | 246.1 | 99.0 | 2.49× faster |
| frombuffer | 3 elements | 229.0 | 92.0 | 2.49× faster |
| operator.floordiv | 3 elements | 299.5 | 120.2 | 2.49× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 15,214.0 | 6,104.5 | 2.49× faster |
| integer operator.equal | 3 elements, int64 | 301.5 | 120.8 | 2.50× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 503.0 | 201.5 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,750.0 | 1,100.0 | 2.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,000.0 | 2.50× faster |
| Output reuse: subtract | 8 × 3, float64 | 500.0 | 200.0 | 2.50× faster |
| bool | scalar 3 | 195.0 | 78.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 999.9 | 2.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 999.9 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 799.9 | 2.50× faster |
| integer absolute | 3 elements, int64 | 242.5 | 96.9 | 2.50× faster |
| maximum | 3 elements | 274.6 | 109.5 | 2.51× faster |
| array equiv | 1,024 elements | 1,295.5 | 516.5 | 2.51× faster |
| negative | 3 elements | 247.5 | 98.5 | 2.51× faster |
| vstack | 3 elements | 1,346.0 | 534.0 | 2.52× faster |
| result type | 3 elements | 172.7 | 68.5 | 2.52× faster |
| bool | scalar 1,024 | 194.5 | 77.0 | 2.53× faster |
| result type | 1,024 elements | 173.6 | 68.5 | 2.53× faster |
| integer positive | 1,024 elements, int64 | 484.1 | 190.9 | 2.54× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| amin | 1,024 elements | 1,067.0 | 420.1 | 2.54× faster |
| Array method: prod | 3 elements | 473.0 | 186.0 | 2.54× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,400.0 | 550.0 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,450.0 | 4,100.0 | 2.55× faster |
| 2D vector absolute value | pre-existing rows | 248.0 | 97.3 | 2.55× faster |
| Output reuse: add | 8 × 3, float64 | 510.0 | 200.0 | 2.55× faster |
| absolute | 3 elements | 248.3 | 97.2 | 2.55× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| round.decimals | 3 elements | 1,791.5 | 700.0 | 2.56× faster |
| Output reuse: multiply | 8 × 3, float64 | 500.0 | 195.0 | 2.56× faster |
| diag | 3 elements | 747.0 | 291.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| nanmin | 1,024 elements, finite/NaN | 1,985.5 | 771.0 | 2.58× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,360.0 | 3,240.0 | 2.58× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,120.0 | 820.0 | 2.59× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,360.0 | 910.0 | 2.59× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 306.5 | 118.0 | 2.60× faster |
| integer operator.negative | 3 elements, int64 | 253.0 | 97.4 | 2.60× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,000.0 | 2.60× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,690.0 | 650.0 | 2.60× faster |
| unravel index | 1,024 elements | 1,996.5 | 766.0 | 2.61× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,830.0 | 700.0 | 2.61× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,661.5 | 6,372.5 | 2.61× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| where(condition): 1d | 512 elements | 1,230.0 | 470.0 | 2.62× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,710.0 | 1,035.0 | 2.62× faster |
| amax | 1,024 elements | 1,123.2 | 428.9 | 2.62× faster |
| integer operator.invert | 3 elements, int64 | 255.4 | 97.3 | 2.62× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| shape | 1,024 elements | 182.5 | 69.5 | 2.63× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 10,297.5 | 3,918.0 | 2.63× faster |
| reshape | 3 elements | 510.0 | 194.0 | 2.63× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,000.0 | 1,900.0 | 2.63× faster |
| Arguments: unique equal nan | 512 elements | 7,160.0 | 2,720.0 | 2.63× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,160.0 | 440.0 | 2.64× faster |
| array equal | 1,024 elements | 1,095.5 | 415.0 | 2.64× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,300.0 | 3,900.0 | 2.64× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,810.0 | 1,440.0 | 2.65× faster |
| Array method: max | 3 elements | 399.3 | 150.8 | 2.65× faster |
| where(condition): 2d | 512 × 2 | 4,400.0 | 1,660.0 | 2.65× faster |
| operator.left shift | 3 elements | 317.3 | 119.4 | 2.66× faster |
| 3D vector unary plus | pre-existing rows | 265.7 | 99.8 | 2.66× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,050.0 | 2.67× faster |
| Output reuse: equal | 8 × 3, float64 | 480.0 | 180.0 | 2.67× faster |
| Output reuse: not equal | 8 × 3, float64 | 480.0 | 180.0 | 2.67× faster |
| Output reuse: less | 8 × 3, float64 | 480.0 | 180.0 | 2.67× faster |
| Output reuse: greater | 8 × 3, float64 | 480.0 | 180.0 | 2.67× faster |
| abs | 3 elements | 249.1 | 93.4 | 2.67× faster |
| shape | 3 elements | 183.0 | 68.5 | 2.67× faster |
| integer operator.absolute | 3 elements, int64 | 266.1 | 99.3 | 2.68× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,385.0 | 890.0 | 2.68× faster |
| 2D vector unary plus | pre-existing rows | 265.3 | 98.9 | 2.68× faster |
| integer operator.positive | 1,024 elements, int64 | 493.4 | 183.9 | 2.68× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,400.0 | 520.0 | 2.69× faster |
| full | 1,024 elements | 788.5 | 292.5 | 2.70× faster |
| integer operator.positive | 3 elements, int64 | 254.8 | 94.5 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,250.0 | 4,900.0 | 2.70× faster |
| nonzero | 3 elements | 414.0 | 153.0 | 2.71× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 840.0 | 310.0 | 2.71× faster |
| diagonal | 1 × 3 | 500.0 | 184.5 | 2.71× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,035.0 | 750.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 699.9 | 2.71× faster |
| array equiv | 3 elements | 1,040.5 | 382.5 | 2.72× faster |
| interp.periodic | 1,024 elements | 26,448.5 | 9,720.5 | 2.72× faster |
| Output reuse: greater equal | 8 × 3, float64 | 490.0 | 180.0 | 2.72× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 3,358.5 | 1,232.0 | 2.73× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,000.0 | 1,100.0 | 2.73× faster |
| Arguments: reshape copy | 8 × 3, float64 | 900.0 | 330.0 | 2.73× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,020.0 | 740.0 | 2.73× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 950.0 | 2.74× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 106,958.0 | 39,045.0 | 2.74× faster |
| diagonal | 32 × 32 | 505.5 | 184.5 | 2.74× faster |
| Output reuse: positive | 512 × 3, float64 | 850.0 | 310.0 | 2.74× faster |
| Array method: any | 3 elements | 771.0 | 280.5 | 2.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,910.0 | 1,420.0 | 2.75× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,480.0 | 900.0 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,700.0 | 4,600.0 | 2.76× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,050.0 | 2.76× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 650.0 | 2.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| transpose | 1 × 3 | 332.5 | 120.0 | 2.77× faster |
| 3D vector negation | pre-existing rows | 267.7 | 96.5 | 2.77× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,840.0 | 1,020.0 | 2.78× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,950.0 | 700.0 | 2.79× faster |
| count nonzero | 3 elements | 230.5 | 82.5 | 2.79× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 750.0 | 2.80× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 750.0 | 2.80× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,400.0 | 500.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,400.0 | 500.0 | 2.80× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,260.0 | 450.0 | 2.80× faster |
| Array method: min | 3 elements | 416.5 | 148.6 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,900.0 | 4,600.0 | 2.80× faster |
| transpose | 16 × 64 | 320.0 | 114.0 | 2.81× faster |
| divmod | 3 elements | 583.4 | 207.8 | 2.81× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,280.0 | 455.0 | 2.81× faster |
| arange | 3 elements | 327.8 | 116.5 | 2.81× faster |
| eye | 2 × 2 | 802.5 | 285.0 | 2.82× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D vector negation | pre-existing rows | 266.9 | 94.7 | 2.82× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 415.0 | 147.0 | 2.82× faster |
| Arguments: take clip | 8 × 3, float64 | 850.0 | 300.0 | 2.83× faster |
| Arguments: index range | 512 × 3, float64 | 18,040.0 | 6,365.0 | 2.83× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,250.0 | 440.0 | 2.84× faster |
| outer | 1,024 elements | 6,524.5 | 2,296.5 | 2.84× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 950.0 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,100.0 | 4,600.0 | 2.85× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 17,353.0 | 6,089.0 | 2.85× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,190.0 | 1,470.0 | 2.85× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 781.5 | 274.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| full like | 1,024 elements | 915.0 | 319.5 | 2.86× faster |
| Arguments: take wrap | 8 × 3, float64 | 860.0 | 300.0 | 2.87× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,450.0 | 1,200.0 | 2.88× faster |
| clip | 1,024 elements | 1,682.7 | 584.6 | 2.88× faster |
| eye | 32 × 32 | 1,094.5 | 379.5 | 2.88× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 56,582.5 | 19,541.5 | 2.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,100.0 | 2,100.0 | 2.90× faster |
| all | 1,024 elements | 1,363.8 | 469.5 | 2.90× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 2,449.0 | 842.5 | 2.91× faster |
| Output reuse: sum | 512 × 3, float64 | 5,060.0 | 1,740.0 | 2.91× faster |
| flip | 1,024 elements | 349.0 | 120.0 | 2.91× faster |
| random.randint | 1,024 elements | 8,700.5 | 2,989.5 | 2.91× faster |
| flip | 3 elements | 351.0 | 120.5 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,700.0 | 2,300.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,700.0 | 2,300.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 7,000.0 | 2,400.0 | 2.92× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,300.0 | 2,500.0 | 2.92× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,190.0 | 750.0 | 2.92× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 12,447.0 | 4,260.5 | 2.92× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| int64 | scalar 3 | 224.0 | 76.5 | 2.93× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 12,519.0 | 4,274.5 | 2.93× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,200.0 | 750.0 | 2.93× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,350.0 | 800.0 | 2.94× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,050.0 | 2,400.0 | 2.94× faster |
| arange | 1,024 elements | 662.3 | 225.4 | 2.94× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,500.0 | 2,550.0 | 2.94× faster |
| Output reuse: clip | 8 × 3, float64 | 1,500.0 | 510.0 | 2.94× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 950.0 | 2.95× faster |
| Output reuse: stack | 8 × 3, float64 | 1,740.0 | 590.0 | 2.95× faster |
| stack | 1,024 elements | 1,812.7 | 614.2 | 2.95× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,480.0 | 840.0 | 2.95× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,500.0 | 2,200.0 | 2.95× faster |
| ones | 1,024 elements | 840.7 | 284.5 | 2.96× faster |
| squared distance | 1,024 elements | 1,377.3 | 466.0 | 2.96× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 417.0 | 141.0 | 2.96× faster |
| int64 | scalar 1,024 | 226.5 | 76.0 | 2.98× faster |
| intp | scalar 3 | 226.5 | 76.0 | 2.98× faster |
| trace | 32 × 32 | 759.5 | 254.0 | 2.99× faster |
| intp | scalar 1,024 | 227.5 | 76.0 | 2.99× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,950.0 | 650.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,500.0 | 2,500.0 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,100.0 | 700.0 | 3.00× faster |
| Output reuse: argmax | 8 × 3, float64 | 810.0 | 270.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 999.9 | 3.00× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,170.0 | 720.0 | 3.01× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,250.0 | 3,400.0 | 3.01× faster |
| frombuffer.offset | 3 elements | 410.5 | 136.0 | 3.02× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 3,500.0 | 3.03× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 3,500.0 | 3.03× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,300.0 | 3,400.0 | 3.03× faster |
| array equal | 3 elements | 841.5 | 277.0 | 3.04× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,300.0 | 2,400.0 | 3.04× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,700.0 | 2,200.0 | 3.05× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,050.0 | 3.05× faster |
| Output reuse: std | 512 × 3, float64 | 15,065.0 | 4,940.0 | 3.05× faster |
| squeeze | 1 × 3 | 229.0 | 75.0 | 3.05× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,000.0 | 655.0 | 3.05× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,752.0 | 573.0 | 3.06× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,150.0 | 700.0 | 3.07× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,550.0 | 830.0 | 3.07× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 12,413.5 | 4,033.0 | 3.08× faster |
| sort | 3 elements, non-monotonic | 626.5 | 203.5 | 3.08× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,100.0 | 2,300.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,800.0 | 2,200.0 | 3.09× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 422.0 | 136.5 | 3.09× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,000.0 | 3.10× faster |
| diff | 1,024 elements | 1,666.5 | 536.5 | 3.11× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,020.0 | 650.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,500.0 | 5,300.0 | 3.11× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,500.0 | 2,400.0 | 3.12× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,500.0 | 2,400.0 | 3.12× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,451.0 | 1,103.5 | 3.13× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,200.0 | 2,300.0 | 3.13× faster |
| trace | 1 × 3 | 753.5 | 240.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,980.0 | 630.0 | 3.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,200.0 | 700.0 | 3.14× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,550.0 | 2,400.0 | 3.15× faster |
| fliplr | 1,024 elements | 273.0 | 86.5 | 3.16× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,600.0 | 2,400.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| linspace: dtype=float64 | 512 samples | 3,485.0 | 1,100.0 | 3.17× faster |
| frombuffer.offset | 1,024 elements | 423.5 | 133.5 | 3.17× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,300.0 | 2,300.0 | 3.17× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,499.5 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,700.0 | 2,100.0 | 3.19× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,700.0 | 2,100.0 | 3.19× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,700.0 | 2,100.0 | 3.19× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,350.0 | 2,300.0 | 3.20× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 20,930.5 | 6,541.0 | 3.20× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,750.0 | 2,100.0 | 3.21× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 900.0 | 3.22× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 900.0 | 3.22× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 900.0 | 3.22× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,150.0 | 5,000.0 | 3.23× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| clip | 16 × 16, int64, broadcast array bounds | 2,034.0 | 629.0 | 3.23× faster |
| ix  | 1,024 elements | 1,722.9 | 532.4 | 3.24× faster |
| Array protocol: iter | 3 int64 elements | 474.8 | 146.7 | 3.24× faster |
| Output reuse: argmin | 8 × 3, float64 | 810.0 | 250.0 | 3.24× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,655.0 | 510.0 | 3.25× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| fliplr | 3 elements | 278.0 | 85.5 | 3.25× faster |
| squared length | 128 values, stepped bool | 232.5 | 71.5 | 3.25× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 408.5 | 125.5 | 3.25× faster |
| Arguments: index range | 8 × 3, float64 | 1,500.0 | 460.0 | 3.26× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,250.0 | 1,300.0 | 3.27× faster |
| Arguments: interp period | 512 elements | 10,010.0 | 3,060.0 | 3.27× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| broadcast arrays | 1,024 elements | 914.0 | 278.5 | 3.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,300.0 | 700.0 | 3.29× faster |
| Array protocol: repr | 1,024 int64 elements | 18,811.0 | 5,721.5 | 3.29× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,270.0 | 690.0 | 3.29× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 13,512.5 | 4,095.5 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,500.0 | 5,000.0 | 3.30× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,600.0 | 2,300.0 | 3.30× faster |
| Arguments: std correction | 512 × 3, float64 | 15,930.0 | 4,820.0 | 3.30× faster |
| Arguments: std dtype | 512 × 3, float64 | 16,015.0 | 4,840.0 | 3.31× faster |
| random.rand | 3 elements | 443.5 | 133.5 | 3.32× faster |
| Array method: sum | 1,024 elements | 591.0 | 177.7 | 3.33× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,650.0 | 2,300.0 | 3.33× faster |
| stack | 3 elements | 1,339.2 | 401.9 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,050.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| around | 1,024 elements | 934.5 | 280.0 | 3.34× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,370.0 | 710.0 | 3.34× faster |
| ravel multi index | 3 elements | 667.0 | 199.5 | 3.34× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,700.0 | 2,300.0 | 3.35× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 7,200.0 | 2,150.0 | 3.35× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,350.0 | 1,000.0 | 3.35× faster |
| linspace: dtype=int64 | 512 samples | 4,190.0 | 1,250.0 | 3.35× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,980.0 | 590.0 | 3.36× faster |
| matmul | 1,024 elements | 919.7 | 274.0 | 3.36× faster |
| cumprod | 1,024 elements | 4,429.0 | 1,319.0 | 3.36× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,720.0 | 810.0 | 3.36× faster |
| round | 1,024 elements | 933.1 | 277.5 | 3.36× faster |
| broadcast arrays | 3 elements | 924.5 | 274.5 | 3.37× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 950.0 | 3.37× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 950.0 | 3.37× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,850.0 | 5,000.0 | 3.37× faster |
| flatnonzero | 3 elements | 746.5 | 221.5 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| Arguments: full like shape | 8 × 3, float64 | 945.0 | 280.0 | 3.38× faster |
| Array method: any | 1,024 elements | 959.0 | 284.0 | 3.38× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,600.0 | 2,250.0 | 3.38× faster |
| Arguments: std ddof | 512 × 3, float64 | 16,095.0 | 4,760.0 | 3.38× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 920.0 | 270.0 | 3.41× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,240.0 | 655.0 | 3.42× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,820.0 | 530.0 | 3.43× faster |
| Arguments: searchsorted right | 8 elements | 790.0 | 230.0 | 3.43× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,700.0 | 1,950.0 | 3.44× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,100.0 | 320.0 | 3.44× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 15,423.0 | 4,483.5 | 3.44× faster |
| diff | 3 elements | 1,376.0 | 400.0 | 3.44× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 900.0 | 3.44× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,000.0 | 580.0 | 3.45× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,450.0 | 1,000.0 | 3.45× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| diagflat | 32 elements | 2,531.5 | 731.5 | 3.46× faster |
| moveaxis | 16 × 64 | 2,089.5 | 603.0 | 3.47× faster |
| Arguments: searchsorted right | 512 elements | 850.0 | 245.0 | 3.47× faster |
| moveaxis | 1 × 3 | 2,027.5 | 584.0 | 3.47× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 950.0 | 3.47× faster |
| positive | 1,024 elements | 653.4 | 187.9 | 3.48× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 15,437.0 | 4,431.5 | 3.48× faster |
| matmul | 3 elements | 514.1 | 147.3 | 3.49× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,150.0 | 900.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,150.0 | 900.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,100.0 | 600.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,050.0 | 300.0 | 3.50× faster |
| ix  | 3 elements | 1,710.5 | 488.6 | 3.50× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 5,007.0 | 1,429.5 | 3.50× faster |
| around.decimals | 3 elements | 2,477.5 | 704.0 | 3.52× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,700.0 | 1,900.0 | 3.53× faster |
| count nonzero | 128 values, packed bool | 194.0 | 55.0 | 3.53× faster |
| argmin | 1,024 elements | 1,067.0 | 301.0 | 3.54× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,950.0 | 550.0 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 48,749.5 | 13,717.0 | 3.55× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 640.0 | 180.0 | 3.56× faster |
| Array method: prod | 1,024 elements | 1,863.5 | 524.0 | 3.56× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 950.0 | 3.58× faster |
| squared length | 128 values, packed bool | 203.0 | 56.5 | 3.59× faster |
| identity | 32 × 32 | 1,481.5 | 412.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 564.7 | 156.6 | 3.61× faster |
| meshgrid | two 32-element vectors | 8,489.5 | 2,350.0 | 3.61× faster |
| Array method: sum | 3 elements | 402.2 | 111.1 | 3.62× faster |
| Output reuse: mean | 512 × 3, float64 | 6,340.0 | 1,750.0 | 3.62× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,160.0 | 320.0 | 3.62× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,090.0 | 2,500.0 | 3.64× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 550.0 | 3.64× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 180,603.0 | 49,296.0 | 3.66× faster |
| nonzero | 1,024 elements | 2,306.5 | 629.5 | 3.66× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,200.0 | 3.67× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,200.0 | 3.67× faster |
| Arguments: ones like shape | 8 × 3, float64 | 990.0 | 270.0 | 3.67× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,720.0 | 1,560.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,300.0 | 899.9 | 3.67× faster |
| ones like | 1,024 elements | 1,093.0 | 297.5 | 3.67× faster |
| Arguments: prod dtype | 512 × 3, float64 | 5,000.0 | 1,360.0 | 3.68× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,360.0 | 640.0 | 3.69× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,180.0 | 860.0 | 3.70× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 586.9 | 157.7 | 3.72× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 579.6 | 155.6 | 3.72× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,965.0 | 795.0 | 3.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,150.0 | 3.74× faster |
| fromiter | 1,024 elements | 13,490.0 | 3,607.0 | 3.74× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,500.0 | 1,200.0 | 3.75× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,200.0 | 3.75× faster |
| identity | 2 × 2 | 1,170.0 | 311.0 | 3.76× faster |
| vecdot | 3 elements | 440.0 | 116.5 | 3.78× faster |
| 2D vector addition | indexed row, tuple as right operand | 585.1 | 154.8 | 3.78× faster |
| integer operator.matmul | 3 elements, int64 | 488.5 | 129.1 | 3.78× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,970.0 | 520.0 | 3.79× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,635.0 | 1,220.5 | 3.80× faster |
| Arguments: fromiter count | 512 Python integers | 7,520.0 | 1,980.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,900.0 | 500.0 | 3.80× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 956.5 | 251.5 | 3.80× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 602.7 | 158.0 | 3.81× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 569.4 | 149.1 | 3.82× faster |
| operator.matmul | 1,024 elements | 915.5 | 239.5 | 3.82× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 578.4 | 151.3 | 3.82× faster |
| flatnonzero | 1,024 elements | 2,648.5 | 692.5 | 3.82× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 582.2 | 152.0 | 3.83× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 590.3 | 153.8 | 3.84× faster |
| sort | 16 × 64, bool, strided axis 0 | 12,584.5 | 3,266.5 | 3.85× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,700.0 | 700.0 | 3.86× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,100.0 | 285.0 | 3.86× faster |
| linspace: retstep=True | 512 samples | 3,470.0 | 890.0 | 3.90× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,950.0 | 500.0 | 3.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 1,050.0 | 3.90× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,100.0 | 3.91× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,330.0 | 340.0 | 3.91× faster |
| 2D vector addition | indexed row, tuple as left operand | 589.2 | 150.6 | 3.91× faster |
| distance | 1,024 elements | 1,959.4 | 500.3 | 3.92× faster |
| broadcast shapes | 1,024 elements | 914.5 | 233.5 | 3.92× faster |
| broadcast shapes | 3 elements | 919.0 | 234.5 | 3.92× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,450.5 | 5,725.0 | 3.92× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 582.7 | 148.5 | 3.92× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,455.0 | 1,390.0 | 3.92× faster |
| 3D vector addition | indexed row, tuple as right operand | 591.5 | 150.4 | 3.93× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,430.0 | 1,380.0 | 3.93× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 583.9 | 148.3 | 3.94× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,758.5 | 446.0 | 3.94× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 23,421.0 | 5,939.5 | 3.94× faster |
| Output reuse: radians | 512 × 3, float64 | 1,815.0 | 460.0 | 3.95× faster |
| deg2rad | 1,024 elements | 1,227.3 | 310.9 | 3.95× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 185,641.0 | 47,000.5 | 3.95× faster |
| radians | 1,024 elements | 1,202.9 | 303.8 | 3.96× faster |
| rollaxis | 16 × 64 | 499.5 | 126.0 | 3.96× faster |
| Output reuse: amax | 512 × 3, float64 | 8,650.0 | 2,180.0 | 3.97× faster |
| dot | 1,024 elements | 820.9 | 206.0 | 3.98× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 51,604.0 | 12,917.5 | 3.99× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,200.0 | 550.0 | 4.00× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,058.0 | 3,011.5 | 4.00× faster |
| 3D vector addition | indexed row, tuple as left operand | 604.3 | 150.9 | 4.00× faster |
| rollaxis | 1 × 3 | 505.5 | 126.0 | 4.01× faster |
| inner | 1,024 elements | 973.0 | 242.0 | 4.02× faster |
| where | 3 elements | 535.3 | 133.0 | 4.02× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 871.0 | 216.0 | 4.03× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 484.0 | 120.0 | 4.03× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,155.0 | 1,030.0 | 4.03× faster |
| integer divide | 3 elements, int64 | 585.4 | 145.0 | 4.04× faster |
| linspace: dtype=bool | 512 samples | 3,960.0 | 980.0 | 4.04× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 910.0 | 225.0 | 4.04× faster |
| hstack | 1,024 elements | 1,475.7 | 364.5 | 4.05× faster |
| expand dims | 1,024 elements | 1,179.0 | 290.5 | 4.06× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 601.7 | 148.2 | 4.06× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,700.0 | 1,650.0 | 4.06× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 604.3 | 148.6 | 4.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,900.0 | 1,200.0 | 4.08× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,785.0 | 1,170.0 | 4.09× faster |
| isscalar | 3 elements | 1,068.5 | 261.0 | 4.09× faster |
| Output reuse: var | 512 × 3, float64 | 14,540.0 | 3,550.0 | 4.10× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,100.0 | 1,000.0 | 4.10× faster |
| integer true divide | 3 elements, int64 | 568.3 | 138.6 | 4.10× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 17,362.0 | 4,229.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| zeros like: dtype=bool | 8 elements | 910.0 | 220.0 | 4.14× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 61,014.5 | 14,730.5 | 4.14× faster |
| squared length | 1,024 elements | 893.4 | 214.7 | 4.16× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,477.0 | 1,075.5 | 4.16× faster |
| integer operator.true divide | 3 elements, int64 | 577.1 | 138.3 | 4.17× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 486.6 | 116.6 | 4.17× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,100.0 | 4.18× faster |
| zeros like: dtype=float | 8 elements | 920.0 | 220.0 | 4.18× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 3,075.0 | 735.0 | 4.18× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,780.0 | 1,140.0 | 4.19× faster |
| 2D vector addition | existing row, tuple as left operand | 490.9 | 116.8 | 4.20× faster |
| broadcast to | 3 elements | 1,624.0 | 385.0 | 4.22× faster |
| broadcast to | 1,024 elements | 1,620.5 | 384.0 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| expand dims | 3 elements | 1,191.5 | 282.0 | 4.23× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,410.0 | 1,040.0 | 4.24× faster |
| 2D vector subtraction | existing row, tuple as left operand | 497.2 | 116.9 | 4.25× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 496.5 | 116.6 | 4.26× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,555.0 | 600.0 | 4.26× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 109,921.0 | 25,706.0 | 4.28× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,540.0 | 360.0 | 4.28× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,755.5 | 6,239.0 | 4.29× faster |
| full | 3 elements | 502.5 | 117.0 | 4.29× faster |
| interp.unordered | 3 elements | 593.0 | 138.0 | 4.30× faster |
| 3D vector subtraction | existing row, tuple as left operand | 505.4 | 117.6 | 4.30× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,140.0 | 730.0 | 4.30× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,450.0 | 800.0 | 4.31× faster |
| zeros like: dtype=bool | 512 elements | 950.0 | 220.0 | 4.32× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 501.5 | 116.0 | 4.32× faster |
| zeros like: dtype=int | 8 elements | 910.0 | 210.0 | 4.33× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 508.8 | 117.2 | 4.34× faster |
| indices | 32 × 32 | 2,474.0 | 569.5 | 4.34× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,390.0 | 780.0 | 4.35× faster |
| full like | 3 elements | 648.0 | 149.0 | 4.35× faster |
| Array method: all | 3 elements | 670.5 | 154.0 | 4.35× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,440.0 | 6,280.0 | 4.37× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,530.0 | 1,720.0 | 4.38× faster |
| interp | 3 elements | 589.0 | 134.5 | 4.38× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,585.0 | 590.0 | 4.38× faster |
| 3D vector addition | existing row, tuple as left operand | 516.7 | 117.9 | 4.38× faster |
| argsort | 16 × 64, bool, strided axis 0 | 14,436.0 | 3,288.5 | 4.39× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,200.0 | 500.0 | 4.40× faster |
| 3D vector addition | existing row, tuple as right operand | 510.7 | 116.0 | 4.40× faster |
| split | 1,024 elements | 4,910.5 | 1,114.0 | 4.41× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 511.6 | 116.0 | 4.41× faster |
| 3D vector subtraction | existing row, tuple as right operand | 515.0 | 116.4 | 4.42× faster |
| Arguments: var correction | 512 × 3, float64 | 15,375.0 | 3,470.0 | 4.43× faster |
| Output reuse: stack | 512 × 3, float64 | 4,855.0 | 1,090.0 | 4.45× faster |
| argsort | 64 × 64, bool, strided axis 0 | 27,513.0 | 6,148.5 | 4.47× faster |
| operator.matmul | 3 elements | 461.0 | 102.5 | 4.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,700.0 | 600.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,700.0 | 600.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,700.0 | 600.0 | 4.50× faster |
| 2D vector addition | existing row, tuple as right operand | 494.6 | 109.9 | 4.50× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,380.0 | 970.0 | 4.52× faster |
| Arguments: var dtype | 512 × 3, float64 | 15,435.0 | 3,415.0 | 4.52× faster |
| 2D vector subtraction | existing row, tuple as right operand | 500.3 | 110.4 | 4.53× faster |
| Arguments: var ddof | 512 × 3, float64 | 15,560.0 | 3,425.0 | 4.54× faster |
| array split | 3 elements | 3,852.0 | 847.5 | 4.55× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 13,894.0 | 3,054.5 | 4.55× faster |
| repeat | 3 elements | 645.5 | 141.5 | 4.56× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,435.0 | 6,000.0 | 4.57× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 382.0 | 83.5 | 4.57× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,766.5 | 386.0 | 4.58× faster |
| array split | 1,024 elements | 4,630.0 | 1,011.5 | 4.58× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 382.5 | 83.5 | 4.58× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,550.0 | 6,650.0 | 4.59× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,425.0 | 310.0 | 4.60× faster |
| linspace: endpoint=False | 512 samples | 3,220.0 | 700.0 | 4.60× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,790.0 | 388.0 | 4.61× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| zeros like: dtype=float | 512 elements | 1,110.0 | 240.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 799.9 | 4.63× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 517.3 | 111.6 | 4.64× faster |
| Output reuse: prod | 512 × 3, float64 | 4,590.0 | 990.0 | 4.64× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,779.5 | 383.0 | 4.65× faster |
| Output reuse: round | 8 × 3, float64 | 790.0 | 170.0 | 4.65× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,300.0 | 1,140.0 | 4.65× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 491.7 | 105.7 | 4.65× faster |
| split | 3 elements | 4,560.0 | 976.0 | 4.67× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,355.0 | 290.0 | 4.67× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,569.5 | 334.5 | 4.69× faster |
| unique: return index | 512 elements | 9,205.0 | 1,960.0 | 4.70× faster |
| meshgrid | two 3-element vectors | 7,994.5 | 1,702.0 | 4.70× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,530.0 | 6,240.0 | 4.73× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,820.5 | 384.0 | 4.74× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,400.0 | 2,400.0 | 4.75× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 47,927.0 | 10,030.5 | 4.78× faster |
| cumsum | 1,024 elements | 4,860.0 | 1,015.5 | 4.79× faster |
| argwhere | 1,024 elements | 3,537.4 | 738.9 | 4.79× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,400.0 | 500.0 | 4.80× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 509.5 | 106.0 | 4.81× faster |
| array | 1,024 elements | 18,500.5 | 3,848.4 | 4.81× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,840.0 | 1,000.0 | 4.84× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,801.0 | 371.5 | 4.85× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,670.0 | 550.0 | 4.85× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 217,365.5 | 44,640.0 | 4.87× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,370.0 | 690.0 | 4.88× faster |
| zeros like: dtype=int | 512 elements | 1,130.0 | 230.0 | 4.91× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,180.0 | 240.0 | 4.92× faster |
| isneginf | 1,024 elements | 1,152.0 | 233.5 | 4.93× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,350.0 | 2,300.0 | 4.93× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,110.0 | 630.0 | 4.94× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,775.5 | 359.5 | 4.94× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,810.0 | 365.0 | 4.96× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 27,562.5 | 5,548.5 | 4.97× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,505.0 | 1,510.0 | 4.97× faster |
| prod | 1,024 elements | 2,222.5 | 446.5 | 4.98× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,845.0 | 370.0 | 4.99× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 800.0 | 5.00× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,050.0 | 210.0 | 5.00× faster |
| Output reuse: sum | 8 × 3, float64 | 1,350.0 | 270.0 | 5.00× faster |
| Array method: mean | 1,024 elements | 1,688.5 | 337.5 | 5.00× faster |
| Array protocol: reversed | 1,024 int64 elements | 27,033.0 | 5,400.5 | 5.01× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 32,917.5 | 6,568.0 | 5.01× faster |
| Output reuse: take | 512 × 3, float64 | 2,260.0 | 450.0 | 5.02× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,860.0 | 370.0 | 5.03× faster |
| take | 3 elements | 714.0 | 141.5 | 5.05× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,100.0 | 800.0 | 5.12× faster |
| repeat | 1,024 elements | 2,335.5 | 455.5 | 5.13× faster |
| Array protocol: iter | 1,024 int64 elements | 26,279.0 | 5,115.1 | 5.14× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,985.0 | 5,640.0 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| degrees | 1,024 elements | 1,273.4 | 247.6 | 5.14× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 27,565.0 | 5,350.0 | 5.15× faster |
| Output reuse: isneginf | 8 × 3, float64 | 930.0 | 180.0 | 5.17× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 29,050.0 | 5,620.0 | 5.17× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,870.0 | 550.0 | 5.22× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,080.0 | 1,740.0 | 5.22× faster |
| inner | 3 elements | 498.5 | 95.5 | 5.22× faster |
| cross | 1,024 × 3 | 16,483.5 | 3,150.6 | 5.23× faster |
| Output reuse: prod | 8 × 3, float64 | 1,310.0 | 250.0 | 5.24× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 5,000.0 | 950.0 | 5.26× faster |
| rad2deg | 1,024 elements | 1,255.1 | 237.5 | 5.28× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| interp | 1,024 elements | 3,570.5 | 674.5 | 5.29× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,800.0 | 340.0 | 5.29× faster |
| 2D vector cross product | pre-existing rows | 403.1 | 76.1 | 5.30× faster |
| mean function: out | 8 × 4 × 3, float64 | 3,025.0 | 570.0 | 5.31× faster |
| dot | 3 elements | 391.2 | 73.5 | 5.32× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 28,245.0 | 5,295.0 | 5.33× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,070.0 | 200.0 | 5.35× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,375.0 | 5,280.0 | 5.37× faster |
| determinant | 32 × 32 | 6,476.7 | 1,198.9 | 5.40× faster |
| mean function: out | 512 × 4 × 3, float64 | 29,980.0 | 5,535.0 | 5.42× faster |
| sum method: out | 512 × 4 × 3, float64 | 28,930.0 | 5,330.0 | 5.43× faster |
| Array method: mean | 3 elements | 1,467.5 | 270.0 | 5.44× faster |
| Output reuse: amax | 8 × 3, float64 | 1,420.0 | 260.0 | 5.46× faster |
| linalg.det | 32 × 32 | 6,599.3 | 1,205.1 | 5.48× faster |
| 3D vector dot product | pre-existing rows | 409.1 | 74.4 | 5.50× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 35,026.5 | 6,346.5 | 5.52× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,080.0 | 195.0 | 5.54× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,440.0 | 260.0 | 5.54× faster |
| sum function: out | 512 × 4 × 3, float64 | 27,945.0 | 5,045.0 | 5.54× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,940.0 | 350.0 | 5.54× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 6,710.5 | 1,209.5 | 5.55× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 210,254.0 | 37,872.0 | 5.55× faster |
| Output reuse: amin | 512 × 3, float64 | 8,830.0 | 1,580.0 | 5.59× faster |
| 2D vector dot product | pre-existing rows | 409.1 | 73.2 | 5.59× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| Output reuse: any | 8 × 3, float64 | 1,360.0 | 240.0 | 5.67× faster |
| hstack | 3 elements | 949.0 | 167.1 | 5.68× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,820.0 | 320.0 | 5.69× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,734.0 | 1,183.0 | 5.69× faster |
| Output reuse: amin | 8 × 3, float64 | 1,425.0 | 250.0 | 5.70× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,720.0 | 300.0 | 5.73× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 879.5 | 153.0 | 5.75× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,210.0 | 210.0 | 5.76× faster |
| Output reuse: take | 8 × 3, float64 | 1,155.0 | 200.0 | 5.78× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,455.0 | 250.0 | 5.82× faster |
| Output reuse: all | 8 × 3, float64 | 1,340.0 | 230.0 | 5.83× faster |
| 2D vector squared length | pre-existing rows | 441.5 | 75.7 | 5.83× faster |
| squared length | 3 elements | 412.6 | 70.5 | 5.85× faster |
| 3D vector squared length | pre-existing rows | 442.0 | 75.4 | 5.86× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 11,035.0 | 1,870.0 | 5.90× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,965.0 | 330.0 | 5.95× faster |
| ravel multi index | 1,024 elements | 3,999.5 | 671.0 | 5.96× faster |
| isclose | 1,024 elements | 11,092.5 | 1,854.5 | 5.98× faster |
| argmin | 3 elements | 785.5 | 131.0 | 6.00× faster |
| unique: return index, return counts, return inverse | 512 elements | 18,150.0 | 3,010.0 | 6.03× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,800.0 | 1,790.0 | 6.03× faster |
| argmax | 3 elements | 776.5 | 128.5 | 6.04× faster |
| Arguments: unique options | 512 elements | 17,085.0 | 2,820.0 | 6.06× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 30,896.0 | 5,084.0 | 6.08× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,930.0 | 1,790.0 | 6.11× faster |
| linspace: dtype=int64 | 8 samples | 3,550.0 | 580.0 | 6.12× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,256.0 | 204.5 | 6.14× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,425.0 | 230.0 | 6.20× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| Array protocol: contains | 1,024 int64 elements | 1,272.4 | 203.9 | 6.24× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,315.0 | 210.0 | 6.26× faster |
| sort | 64 × 64, bool, strided axis 0 | 27,072.5 | 4,282.5 | 6.32× faster |
| diagflat | 3 elements | 2,258.5 | 356.5 | 6.34× faster |
| sum | 1,024 elements | 1,168.6 | 182.9 | 6.39× faster |
| outer | 3 elements | 1,069.0 | 166.5 | 6.42× faster |
| allclose | 1,024 elements | 11,800.0 | 1,837.5 | 6.42× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,100.0 | 1,100.0 | 6.45× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 7,542.5 | 1,167.0 | 6.46× faster |
| random.uniform | 3 elements | 1,171.0 | 181.0 | 6.47× faster |
| around | 3 elements | 758.5 | 117.0 | 6.48× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,178.0 | 181.5 | 6.49× faster |
| zeros like | 1,024 elements | 959.5 | 147.8 | 6.49× faster |
| ones | 3 elements | 601.7 | 91.9 | 6.55× faster |
| isposinf | 1,024 elements | 1,507.0 | 229.0 | 6.58× faster |
| linspace: dtype=float64 | 8 samples | 3,080.0 | 460.0 | 6.70× faster |
| ones like | 3 elements | 817.0 | 122.0 | 6.70× faster |
| isneginf | 3 elements | 820.5 | 122.5 | 6.70× faster |
| argsort | 3 elements, non-monotonic | 964.5 | 143.5 | 6.72× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,400.0 | 1,100.0 | 6.73× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,400.0 | 1,100.0 | 6.73× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,150.0 | 170.0 | 6.76× faster |
| searchsorted | 3 elements | 651.5 | 96.0 | 6.79× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,500.0 | 1,100.0 | 6.82× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 507.0 | 74.0 | 6.85× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,530.0 | 2,410.0 | 6.86× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,170.0 | 170.0 | 6.88× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,600.0 | 1,100.0 | 6.91× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,870.0 | 270.0 | 6.93× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,455.0 | 210.0 | 6.93× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,055.5 | 151.0 | 6.99× faster |
| ptp | 3 elements | 1,391.5 | 199.0 | 6.99× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,700.0 | 1,100.0 | 7.00× faster |
| unique: return index | 8 elements | 3,170.0 | 450.0 | 7.04× faster |
| linspace | 1,024 elements | 3,323.9 | 470.2 | 7.07× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,800.0 | 1,100.0 | 7.09× faster |
| round | 3 elements | 709.3 | 99.0 | 7.16× faster |
| tile | 1,024 elements | 2,288.5 | 319.0 | 7.17× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,200.0 | 1,700.0 | 7.18× faster |
| linspace: retstep=True | 8 samples | 3,020.0 | 420.0 | 7.19× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,250.0 | 1,700.0 | 7.21× faster |
| linspace: dtype=bool | 8 samples | 3,460.0 | 480.0 | 7.21× faster |
| fabs | 1,024 elements | 2,204.0 | 305.0 | 7.23× faster |
| Arguments: interp period | 8 elements | 6,160.0 | 850.0 | 7.25× faster |
| any | 3 elements | 1,204.0 | 166.0 | 7.25× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 8,050.0 | 1,100.0 | 7.32× faster |
| cumsum | 3 elements | 1,028.5 | 140.5 | 7.32× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,910.0 | 260.0 | 7.35× faster |
| linspace: endpoint=False | 8 samples | 2,810.0 | 380.0 | 7.39× faster |
| cumprod | 3 elements | 977.1 | 131.9 | 7.41× faster |
| prod | 3 elements | 946.0 | 125.0 | 7.57× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,445.0 | 190.0 | 7.61× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 900.0 | 7.67× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,425.0 | 1,870.0 | 7.71× faster |
| zeros like | 3 elements | 734.1 | 93.5 | 7.85× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,100.0 | 900.0 | 7.89× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,512.0 | 190.5 | 7.94× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,270.0 | 410.0 | 7.98× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,200.0 | 900.0 | 8.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 900.0 | 8.00× faster |
| Output reuse: ptp | 8 × 3, float64 | 2,080.0 | 260.0 | 8.00× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,000.0 | 250.0 | 8.00× faster |
| isposinf | 3 elements | 1,006.0 | 123.5 | 8.15× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,769.5 | 216.0 | 8.19× faster |
| nansum | 1,024 elements, finite/NaN | 4,568.0 | 557.5 | 8.19× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,600.0 | 800.0 | 8.25× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 466.5 | 56.5 | 8.26× faster |
| sum | 3 elements | 966.8 | 116.8 | 8.28× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,500.0 | 900.0 | 8.33× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,100.0 | 850.0 | 8.35× faster |
| any | 1,024 elements | 1,379.5 | 165.0 | 8.36× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,600.0 | 900.0 | 8.44× faster |
| mean | 1,024 elements | 1,885.5 | 220.5 | 8.55× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,700.0 | 900.0 | 8.56× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 476.5 | 55.0 | 8.66× faster |
| Output reuse: mean | 8 × 3, float64 | 2,440.0 | 280.0 | 8.71× faster |
| interp.periodic | 3 elements | 5,958.0 | 681.0 | 8.75× faster |
| squared distance | 3 elements | 665.6 | 75.8 | 8.78× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,485.5 | 169.0 | 8.79× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,239.5 | 140.5 | 8.82× faster |
| amin | 3 elements | 948.2 | 106.9 | 8.87× faster |
| 3D vector squared distance | pre-existing rows | 687.5 | 77.2 | 8.91× faster |
| 2D vector squared distance | pre-existing rows | 701.0 | 78.1 | 8.98× faster |
| amax | 3 elements | 985.7 | 109.8 | 8.98× faster |
| Output reuse: any | 512 × 3, float64 | 4,940.0 | 550.0 | 8.98× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,640.0 | 290.0 | 9.10× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,640.0 | 290.0 | 9.10× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,880.0 | 205.0 | 9.17× faster |
| roll | 1,024 elements | 4,772.0 | 514.5 | 9.28× faster |
| var | 1,024 elements | 6,022.0 | 649.0 | 9.28× faster |
| std | 1,024 elements | 6,499.5 | 699.0 | 9.30× faster |
| indices | 2 × 2 | 2,065.0 | 222.0 | 9.30× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,280.0 | 1,740.0 | 9.36× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,619.5 | 170.5 | 9.50× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,000.0 | 210.0 | 9.52× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 700.0 | 9.57× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 700.0 | 9.57× faster |
| interp.unordered | 1,024 elements | 50,215.0 | 5,143.0 | 9.76× faster |
| linalg.norm | 3 elements | 784.9 | 79.6 | 9.86× faster |
| clip | 3 elements | 1,363.5 | 137.4 | 9.92× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 9,190.0 | 920.0 | 9.99× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 7,000.0 | 700.0 | 10.00× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,446.5 | 142.5 | 10.15× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 6,270.5 | 604.0 | 10.38× faster |
| 2D vector length (norm) | pre-existing rows | 832.4 | 80.1 | 10.39× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,448.5 | 235.0 | 10.42× faster |
| distance | 3 elements | 1,085.9 | 103.8 | 10.46× faster |
| 3D vector length (norm) | pre-existing rows | 845.2 | 80.4 | 10.51× faster |
| 2D vector distance | pre-existing rows | 1,103.1 | 104.0 | 10.61× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 21,333.0 | 2,007.5 | 10.63× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,400.0 | 600.0 | 10.67× faster |
| 3D vector distance | pre-existing rows | 1,166.3 | 109.0 | 10.70× faster |
| mean | 3 elements | 1,665.0 | 155.5 | 10.71× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,717.0 | 159.5 | 10.76× faster |
| all | 3 elements | 1,235.1 | 114.1 | 10.82× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,285.0 | 210.0 | 10.88× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,650.0 | 600.0 | 11.08× faster |
| linalg.det | 3 × 3 | 1,595.3 | 139.1 | 11.47× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,870.0 | 250.0 | 11.48× faster |
| determinant | 3 × 3 | 1,539.1 | 132.0 | 11.66× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,000.0 | 600.0 | 11.67× faster |
| random.randint | 3 elements | 2,747.5 | 233.0 | 11.79× faster |
| Output reuse: var | 8 × 3, float64 | 5,545.0 | 470.0 | 11.80× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,100.0 | 600.0 | 11.83× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,497.0 | 1,728.5 | 11.86× faster |
| Output reuse: std | 8 × 3, float64 | 5,825.0 | 490.0 | 11.89× faster |
| Output reuse: all | 512 × 3, float64 | 6,105.0 | 500.0 | 12.21× faster |
| unique: axis=0, return counts | 512 × 2 | 146,749.9 | 11,590.0 | 12.66× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 119,665.0 | 9,356.5 | 12.79× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,195.0 | 1,030.0 | 12.81× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,680.0 | 440.0 | 12.91× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,033.0 | 156.5 | 12.99× faster |
| roll | 3 elements | 4,451.5 | 337.5 | 13.19× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 158,170.0 | 11,930.0 | 13.26× faster |
| linspace | 3 elements | 2,633.5 | 197.1 | 13.36× faster |
| 3D vector normalization | pre-existing rows | 1,309.5 | 97.7 | 13.40× faster |
| unique: axis=0, return index | 512 × 2 | 150,945.0 | 11,225.0 | 13.45× faster |
| normalize | 3 elements | 1,212.5 | 89.5 | 13.55× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,950.0 | 585.0 | 13.59× faster |
| unique: return counts | 8 elements | 5,600.0 | 410.0 | 13.66× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,500.0 | 620.0 | 13.71× faster |
| sum | 128 values, packed bool | 1,337.0 | 97.0 | 13.78× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,985.0 | 430.0 | 13.92× faster |
| argwhere | 3 elements | 1,689.4 | 117.9 | 14.33× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 2,096.5 | 144.0 | 14.56× faster |
| Arguments: unique equal nan | 8 elements | 5,460.0 | 370.0 | 14.76× faster |
| Arguments: var correction | 8 × 3, float64 | 5,610.0 | 380.0 | 14.76× faster |
| tile | 3 elements | 2,018.0 | 136.0 | 14.84× faster |
| 2D vector normalization | pre-existing rows | 1,325.6 | 89.0 | 14.89× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,570.0 | 635.0 | 15.07× faster |
| Arguments: unique options | 8 elements | 9,115.0 | 600.0 | 15.19× faster |
| nanmax | 3 elements, finite/NaN | 1,783.5 | 116.0 | 15.37× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 193,415.0 | 12,535.0 | 15.43× faster |
| allclose | 16 × 16, strided float64, broadcast column | 12,691.5 | 811.0 | 15.65× faster |
| Arguments: std correction | 8 × 3, float64 | 5,960.0 | 380.0 | 15.68× faster |
| nanmin | 3 elements, finite/NaN | 1,808.5 | 114.0 | 15.86× faster |
| Array protocol: contains | 3 int64 elements | 1,147.8 | 68.3 | 16.81× faster |
| Arguments: std dtype | 8 × 3, float64 | 6,230.0 | 370.0 | 16.84× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,925.0 | 350.0 | 16.93× faster |
| isclose | 16 × 16, strided float64, broadcast column | 11,993.5 | 697.5 | 17.19× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 3,037.5 | 172.5 | 17.61× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,722.5 | 203.0 | 18.34× faster |
| sum | 16,384 values, packed bool | 8,463.0 | 447.5 | 18.91× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,716.5 | 187.0 | 19.87× faster |
| nansum | 3 elements, finite/NaN | 2,292.0 | 112.5 | 20.37× faster |
| isclose | 16 × 16, strided int64, broadcast column | 12,028.5 | 573.5 | 20.97× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 22,367.5 | 951.5 | 23.51× faster |
| unique | 3 elements | 5,200.0 | 194.1 | 26.79× faster |
| unique: axis=0, return index | 8 × 2 | 17,385.0 | 550.0 | 31.61× faster |
| std | 3 elements | 5,448.5 | 167.5 | 32.53× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 24,240.0 | 740.0 | 32.76× faster |
| isclose | 3 elements | 8,608.5 | 262.5 | 32.79× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 21,060.0 | 635.0 | 33.17× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 73,890.0 | 2,158.5 | 34.23× faster |
| unique: axis=0, return counts | 8 × 2 | 19,500.0 | 560.0 | 34.82× faster |
| var | 3 elements | 5,312.5 | 122.5 | 43.37× faster |
| allclose | 3 elements | 10,230.0 | 147.0 | 69.59× faster |
| Array protocol: repr | 3 int64 elements | 13,710.0 | 116.2 | 117.99× faster |
| 3D vector cross product | pre-existing rows | 11,694.0 | 97.8 | 119.57× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 21,515.5 | 169.0 | 127.31× faster |
| cross | 3 elements | 11,848.0 | 92.4 | 128.23× faster |
| coplanar | 4 points | 13,758.5 | 50.0 | 275.17× faster |
| coplanar | 1,024 points | 759,245.9 | 1,025.5 | 740.37× faster |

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

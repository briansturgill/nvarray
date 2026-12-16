# nvarray full benchmark (aarch64, linux)

**2026-12-16 01:59 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1990/1997**
Median nvarray vs NumPy: **2.18× faster** · Average nvarray vs NumPy: **3.77× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 58.8 | 60.8 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.8 | 60.8 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 58.8 | 60.3 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 59.3 | 60.8 | 1.03× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 49.9 | 50.2 | 1.01× slower |
| Array method: tolist.rows.int **NumPy wins** | 3 × 3 int64 | 121.3 | 121.8 | 1.00× slower |
| Array protocol: len | 3 int64 elements | 50.2 | 50.2 | same speed |
| Arguments: asarray copy | 512 × 3, float64 | 167.8 | 162.9 | 1.03× faster |
| Array method: tolist | 3 elements | 118.6 | 113.6 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 80,484.8 | 76,593.9 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 193.2 | 183.8 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 67,999.2 | 64,073.7 | 1.06× faster |
| Arguments: array copy | 512 × 3, float64 | 167.9 | 158.0 | 1.06× faster |
| Array method: transpose | 1,024 elements | 163.2 | 153.3 | 1.06× faster |
| Arguments: array copy | 8 × 3, float64 | 148.1 | 138.3 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 148.1 | 138.2 | 1.07× faster |
| Array method: tolist | 1,024 elements | 14,819.2 | 13,818.4 | 1.07× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,827.2 | 60,310.2 | 1.09× faster |
| Array method: tobytes | 3 elements | 87.6 | 79.8 | 1.10× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,900.0 | 5,300.0 | 1.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 2,500.0 | 1.12× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,172.9 | 1,042.9 | 1.12× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,700.0 | 2,400.0 | 1.12× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 52,808.4 | 46,717.9 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,031.3 | 910.9 | 1.13× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 800.0 | 700.0 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 186.4 | 160.7 | 1.16× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,105.8 | 952.9 | 1.16× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,200.0 | 1.17× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 700.0 | 600.0 | 1.17× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 700.0 | 600.0 | 1.17× faster |
| Array protocol: reversed | 3 int64 elements | 247.1 | 211.0 | 1.17× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 1,000.0 | 1.20× faster |
| Arguments: astype copy | 8 × 3, float64 | 167.8 | 138.3 | 1.21× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 850.0 | 699.9 | 1.21× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| in-place power | 1,024 elements | 1,086.0 | 888.0 | 1.22× faster |
| Array method: prod | 1,024 elements | 1,390.6 | 1,130.5 | 1.23× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,700.0 | 1.24× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,700.0 | 1.24× faster |
| in-place floor divide | 3 elements | 987.0 | 790.0 | 1.25× faster |
| Arguments: astype copy | 512 × 3, float64 | 197.4 | 158.0 | 1.25× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,000.0 | 8,001.0 | 1.25× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,200.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 750.0 | 600.0 | 1.25× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 11,165.2 | 8,920.2 | 1.25× faster |
| Output reuse: sqrt | 512 × 3, float64 | 691.2 | 548.0 | 1.26× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,900.0 | 1.26× faster |
| Output reuse: isfinite | 512 × 3, float64 | 464.1 | 365.3 | 1.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 1,100.0 | 1.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 1,100.0 | 1.27× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 700.0 | 1.29× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 700.0 | 1.29× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 2,100.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 900.0 | 700.0 | 1.29× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 11,385.2 | 8,855.1 | 1.29× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 11,230.2 | 8,730.2 | 1.29× faster |
| Array method: reshape | 1,024 elements | 151.6 | 117.8 | 1.29× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 701.0 | 543.1 | 1.29× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 612.2 | 474.0 | 1.29× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,100.0 | 850.0 | 1.29× faster |
| in-place mod | 1,024 elements | 2,172.0 | 1,678.0 | 1.29× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,076.3 | 829.4 | 1.30× faster |
| Array method: transpose | 3 elements | 189.4 | 145.9 | 1.30× faster |
| iterable | 3 elements | 96.4 | 74.2 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,000.0 | 1.30× faster |
| Array method: ravel | 1,024 elements | 103.6 | 78.7 | 1.32× faster |
| Array method: ravel | 3 elements | 103.9 | 78.9 | 1.32× faster |
| atleast 1d | 3 elements | 177.5 | 134.5 | 1.32× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,300.0 | 2,500.0 | 1.32× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,126.1 | 850.6 | 1.32× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 799.7 | 602.3 | 1.33× faster |
| in-place power | 3 elements | 789.0 | 592.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,800.0 | 1.33× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 750.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 600.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 1,050.0 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 899.9 | 1.33× faster |
| Output reuse: logical not | 8 × 3, float64 | 276.5 | 207.3 | 1.33× faster |
| in-place bitwise xor | 1,024 elements | 1,185.0 | 888.0 | 1.33× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,350.0 | 1,000.0 | 1.35× faster |
| true divide | 1,024 elements | 442.0 | 327.2 | 1.35× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,700.0 | 1.35× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 12,800.0 | 9,450.0 | 1.35× faster |
| minimum | 1,024 elements | 412.6 | 303.5 | 1.36× faster |
| atleast 1d | 1,024 elements | 183.0 | 134.5 | 1.36× faster |
| Output reuse: isinf | 512 × 3, float64 | 483.8 | 355.5 | 1.36× faster |
| maximum | 1,024 elements | 411.5 | 301.8 | 1.36× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,300.0 | 950.0 | 1.37× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 10,700.0 | 7,800.0 | 1.37× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,100.0 | 800.0 | 1.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,300.0 | 2,400.0 | 1.38× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,100.0 | 800.0 | 1.38× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 799.9 | 1.38× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.5 | 799.9 | 1.38× faster |
| arange | 1,024 elements | 535.0 | 387.8 | 1.38× faster |
| Arguments: transpose axes | 512 × 3, float64 | 395.0 | 286.3 | 1.38× faster |
| concatenate | 3 elements | 369.9 | 268.0 | 1.38× faster |
| Output reuse: radians | 8 × 3, float64 | 286.3 | 207.4 | 1.38× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,150.5 | 5,900.0 | 1.38× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 900.0 | 650.0 | 1.38× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 900.0 | 650.0 | 1.38× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 900.0 | 650.0 | 1.38× faster |
| zeros | 1,024 elements | 177.3 | 127.9 | 1.39× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,200.0 | 5,900.0 | 1.39× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,200.0 | 2,300.5 | 1.39× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 10,300.0 | 7,400.0 | 1.39× faster |
| random.seed | seed value | 1,120.6 | 804.2 | 1.39× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,350.0 | 2,400.0 | 1.40× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,223.1 | 5,164.3 | 1.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 1,000.0 | 1.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,400.0 | 1,000.0 | 1.40× faster |
| multiply | 1,024 elements | 420.8 | 299.7 | 1.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,250.0 | 1,600.0 | 1.41× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 8,300.0 | 5,900.0 | 1.41× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,487.9 | 1,054.9 | 1.41× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,350.5 | 5,900.0 | 1.42× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,550.0 | 1,800.0 | 1.42× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,250.5 | 6,500.0 | 1.42× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,400.5 | 6,600.0 | 1.42× faster |
| add | 1,024 elements | 412.0 | 289.1 | 1.43× faster |
| integer remainder | 1,024 elements, int64 | 1,470.7 | 1,031.1 | 1.43× faster |
| Output reuse: degrees | 8 × 3, float64 | 296.2 | 207.4 | 1.43× faster |
| in-place mod | 3 elements | 987.0 | 691.0 | 1.43× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 999.9 | 700.0 | 1.43× faster |
| divide | 1,024 elements | 438.0 | 306.6 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,000.0 | 700.0 | 1.43× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: abs | 8 × 3, float64 | 276.5 | 192.6 | 1.44× faster |
| Output reuse: positive | 8 × 3, float64 | 276.5 | 192.6 | 1.44× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 800.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,600.0 | 1.44× faster |
| fromiter | 1,024 elements | 12,960.9 | 9,013.2 | 1.44× faster |
| unique | 1,024 elements | 7,161.8 | 4,973.4 | 1.44× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 612.2 | 424.6 | 1.44× faster |
| count nonzero | 1,024 elements | 442.1 | 306.6 | 1.44× faster |
| Arguments: fromiter count | 512 Python integers | 6,901.7 | 4,779.2 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| squeeze | 1 × 3 | 220.5 | 152.3 | 1.45× faster |
| Output reuse: divmod | 8 × 3, float64 | 701.1 | 483.8 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 2,200.0 | 1.45× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,200.0 | 2,200.0 | 1.45× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,100.0 | 1.45× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,500.3 | 1,717.0 | 1.46× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,445.9 | 2,364.9 | 1.46× faster |
| subtract | 1,024 elements | 423.4 | 290.4 | 1.46× faster |
| Output reuse: tan | 8 × 3, float64 | 345.6 | 237.0 | 1.46× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 2,400.0 | 1.46× faster |
| Output reuse: cos | 8 × 3, float64 | 345.6 | 236.9 | 1.46× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 2,600.0 | 1.46× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,500.0 | 1.47× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,350.5 | 1,600.0 | 1.47× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,400.0 | 950.0 | 1.47× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 950.0 | 1.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 1,900.0 | 1.47× faster |
| Output reuse: negative | 8 × 3, float64 | 276.5 | 187.6 | 1.47× faster |
| Arguments: astype dtype | 512 × 3, float64 | 582.6 | 394.9 | 1.48× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 2,100.0 | 1.48× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 10,200.0 | 6,901.0 | 1.48× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 335.7 | 227.1 | 1.48× faster |
| Array method: reshape | 3 elements | 152.4 | 102.6 | 1.49× faster |
| frombuffer.writable | 3 elements | 155.8 | 104.8 | 1.49× faster |
| where(condition): 1d | 8 elements | 290.1 | 195.0 | 1.49× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 809.7 | 543.1 | 1.49× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,200.5 | 5,500.0 | 1.49× faster |
| float64 | scalar 3 | 104.8 | 70.2 | 1.49× faster |
| nvarray | 3 elements | 116.6 | 78.1 | 1.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,200.0 | 800.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,800.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,550.0 | 1,700.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 900.0 | 600.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 600.0 | 1.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 900.0 | 600.0 | 1.50× faster |
| in-place left shift | 1,024 elements | 1,185.0 | 790.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.5 | 2,600.0 | 1.50× faster |
| in-place bitwise xor | 3 elements | 889.0 | 592.0 | 1.50× faster |
| in-place left shift | 3 elements | 889.0 | 592.0 | 1.50× faster |
| in-place bitwise and | 1,024 elements | 1,185.0 | 789.0 | 1.50× faster |
| empty | 1,024 elements | 135.5 | 89.9 | 1.51× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 2,650.5 | 1.51× faster |
| Output reuse: multiply | 512 × 3, float64 | 671.5 | 444.3 | 1.51× faster |
| integer subtract | 1,024 elements, int64 | 413.3 | 271.9 | 1.52× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,200.0 | 2,100.0 | 1.52× faster |
| Arguments: empty like shape | 8 × 3, float64 | 315.9 | 207.3 | 1.52× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,075.1 | 4,641.0 | 1.52× faster |
| var | 3 elements | 4,310.7 | 2,827.1 | 1.52× faster |
| frombuffer.writable | 1,024 elements | 157.3 | 102.9 | 1.53× faster |
| Arguments: fromiter count | 8 Python integers | 513.4 | 335.7 | 1.53× faster |
| operator.floordiv | 1,024 elements | 1,075.6 | 703.3 | 1.53× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 850.0 | 1.53× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 6,400.0 | 1.53× faster |
| isnan | 1,024 elements | 310.6 | 202.8 | 1.53× faster |
| concatenate | 1,024 elements | 633.5 | 413.4 | 1.53× faster |
| nvarray | 1,024 elements | 179.0 | 116.6 | 1.54× faster |
| Output reuse: abs | 512 × 3, float64 | 424.6 | 276.5 | 1.54× faster |
| ndim | 3 elements | 136.0 | 88.5 | 1.54× faster |
| Arguments: take clip | 512 × 3, float64 | 1,609.5 | 1,046.7 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,000.0 | 2,600.0 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 2,600.0 | 1.54× faster |
| zeros | 3 elements | 117.2 | 76.1 | 1.54× faster |
| isinf | 1,024 elements | 312.5 | 202.8 | 1.54× faster |
| Arguments: bincount weights | 8 elements | 365.3 | 237.0 | 1.54× faster |
| flip | 1,024 elements | 356.1 | 230.9 | 1.54× faster |
| Output reuse: ceil | 512 × 3, float64 | 503.6 | 325.9 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 1,100.0 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 1,100.0 | 1.55× faster |
| Output reuse: round | 512 × 3, float64 | 962.7 | 622.1 | 1.55× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,550.5 | 1.55× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,130.1 | 3,310.1 | 1.55× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 2,000.0 | 1.55× faster |
| Output reuse: log1p | 8 × 3, float64 | 360.4 | 232.1 | 1.55× faster |
| less | 1,024 elements | 388.3 | 249.8 | 1.55× faster |
| Output reuse: square | 8 × 3, float64 | 276.5 | 177.8 | 1.56× faster |
| Output reuse: arcsin | 8 × 3, float64 | 345.6 | 222.2 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,800.0 | 6,300.0 | 1.56× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.5 | 900.0 | 1.56× faster |
| var | 1,024 elements | 5,079.6 | 3,260.8 | 1.56× faster |
| Output reuse: trunc | 512 × 3, float64 | 493.7 | 316.0 | 1.56× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,250.0 | 800.0 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,250.0 | 800.0 | 1.56× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.5 | 1,600.0 | 1.56× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,250.5 | 800.0 | 1.56× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,250.5 | 800.0 | 1.56× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,150.1 | 3,290.1 | 1.57× faster |
| Output reuse: sin | 8 × 3, float64 | 355.5 | 227.1 | 1.57× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,401.0 | 6,000.0 | 1.57× faster |
| Output reuse: arctan | 8 × 3, float64 | 340.7 | 217.3 | 1.57× faster |
| Output reuse: log | 8 × 3, float64 | 340.7 | 217.2 | 1.57× faster |
| signbit | 1,024 elements | 295.7 | 188.4 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| sqrt out | 512 elements | 440.0 | 280.0 | 1.57× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| Output reuse: exp | 8 × 3, float64 | 325.9 | 207.3 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.5 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.5 | 700.0 | 1.57× faster |
| take | 1,024 elements | 1,257.5 | 798.6 | 1.57× faster |
| Arguments: bincount weights | 512 elements | 809.7 | 513.5 | 1.58× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,900.0 | 1.58× faster |
| sin out | 8 elements | 300.0 | 190.0 | 1.58× faster |
| 3D vector addition | pre-existing rows | 226.8 | 143.6 | 1.58× faster |
| Output reuse: isnan | 512 × 3, float64 | 483.9 | 306.1 | 1.58× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 10,200.0 | 6,450.5 | 1.58× faster |
| floor divide | 1,024 elements | 4,299.4 | 2,718.3 | 1.58× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,650.5 | 6,100.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,800.0 | 2,400.0 | 1.58× faster |
| integer floor divide | 1,024 elements, int64 | 1,077.8 | 680.7 | 1.58× faster |
| in-place right shift | 3 elements | 938.0 | 592.0 | 1.58× faster |
| random.rand | 1,024 elements | 3,680.8 | 2,322.0 | 1.59× faster |
| Output reuse: divide | 512 × 3, float64 | 720.9 | 454.2 | 1.59× faster |
| Output reuse: square | 512 × 3, float64 | 503.6 | 316.0 | 1.59× faster |
| Arguments: round decimals | 512 × 3, float64 | 1,964.9 | 1,229.4 | 1.60× faster |
| mod | 1,024 elements | 4,251.8 | 2,658.7 | 1.60× faster |
| Arguments: transpose axes | 8 × 3, float64 | 394.9 | 246.9 | 1.60× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 750.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 750.0 | 1.60× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 750.0 | 1.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 750.0 | 1.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 750.0 | 1.60× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,200.0 | 750.0 | 1.60× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,200.0 | 750.0 | 1.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 750.0 | 1.60× faster |
| Output reuse: sqrt | 8 × 3, float64 | 316.0 | 197.5 | 1.60× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,155.0 | 720.0 | 1.60× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 414.7 | 256.8 | 1.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 750.5 | 464.1 | 1.62× faster |
| integer mod | 1,024 elements, int64 | 1,472.0 | 909.4 | 1.62× faster |
| remainder | 1,024 elements | 4,296.1 | 2,652.3 | 1.62× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,400.0 | 5,800.0 | 1.62× faster |
| integer equal | 1,024 elements, int64 | 362.7 | 223.5 | 1.62× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 2,400.0 | 1.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 1,600.0 | 1.62× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,300.0 | 800.0 | 1.62× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,600.0 | 5,900.0 | 1.63× faster |
| fromiter | 3 elements | 383.8 | 235.7 | 1.63× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 2,700.0 | 1.63× faster |
| less equal | 1,024 elements | 359.9 | 220.8 | 1.63× faster |
| Output reuse: clip | 512 × 3, float64 | 1,579.9 | 967.7 | 1.63× faster |
| integer less | 1,024 elements, int64 | 364.6 | 223.2 | 1.63× faster |
| empty | 3 elements | 118.8 | 72.7 | 1.63× faster |
| iterable | 1,024 elements | 101.9 | 62.3 | 1.64× faster |
| integer greater | 1,024 elements, int64 | 366.5 | 224.0 | 1.64× faster |
| Output reuse: expm1 | 8 × 3, float64 | 355.4 | 217.2 | 1.64× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,600.5 | 2,200.0 | 1.64× faster |
| log10 | 3 elements | 203.2 | 124.1 | 1.64× faster |
| power | 3 elements | 242.5 | 148.0 | 1.64× faster |
| multiply | 3 elements | 223.4 | 136.3 | 1.64× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 404.9 | 246.9 | 1.64× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,200.5 | 5,000.0 | 1.64× faster |
| array | 3 elements | 216.5 | 131.8 | 1.64× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 700.0 | 1.64× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 700.0 | 1.64× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 4,600.0 | 2,800.0 | 1.64× faster |
| Array method: astype | 1,024 elements | 413.2 | 251.5 | 1.64× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.5 | 700.0 | 1.64× faster |
| greater equal | 1,024 elements | 378.2 | 230.1 | 1.64× faster |
| logical xor | 1,024 elements | 824.3 | 501.5 | 1.64× faster |
| vecdot | 1,024 elements | 710.6 | 432.2 | 1.64× faster |
| Array method: copy | 1,024 elements | 306.8 | 186.6 | 1.64× faster |
| 3D vector component-wise multiplication | pre-existing rows | 226.9 | 138.0 | 1.64× faster |
| Arguments: take wrap | 8 × 3, float64 | 730.7 | 444.4 | 1.64× faster |
| pow | 1,024 elements | 6,457.5 | 3,927.2 | 1.64× faster |
| equal | 1,024 elements | 395.8 | 240.6 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,950.0 | 2,400.0 | 1.65× faster |
| integer less equal | 1,024 elements, int64 | 366.4 | 222.5 | 1.65× faster |
| Output reuse: rint | 8 × 3, float64 | 276.4 | 167.8 | 1.65× faster |
| Output reuse: trunc | 8 × 3, float64 | 276.5 | 167.8 | 1.65× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 2,000.0 | 1.65× faster |
| integer greater equal | 1,024 elements, int64 | 369.8 | 224.1 | 1.65× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 10,900.0 | 6,600.0 | 1.65× faster |
| left shift | 1,024 elements | 475.3 | 287.6 | 1.65× faster |
| operator.divmod | 1,024 elements | 1,743.1 | 1,053.8 | 1.65× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,450.0 | 1.66× faster |
| radians | 3 elements | 201.8 | 121.6 | 1.66× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,300.0 | 5,000.0 | 1.66× faster |
| integer divmod | 1,024 elements, int64 | 1,754.2 | 1,056.6 | 1.66× faster |
| Array protocol: unpickle | 3 int64 elements | 2,349.1 | 1,411.1 | 1.66× faster |
| round.decimals | 1,024 elements | 1,932.1 | 1,160.6 | 1.66× faster |
| copysign | 3 elements | 238.8 | 143.4 | 1.67× faster |
| bitwise and | 1,024 elements | 448.7 | 269.3 | 1.67× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 345.6 | 207.4 | 1.67× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,000.0 | 600.0 | 1.67× faster |
| Array method: flatten | 1,024 elements | 297.7 | 178.6 | 1.67× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.5 | 1,500.0 | 1.67× faster |
| in-place bitwise and | 3 elements | 987.0 | 592.0 | 1.67× faster |
| Array method: copy | 3 elements | 156.1 | 93.6 | 1.67× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,080.4 | 3,046.2 | 1.67× faster |
| integer operator.greater | 1,024 elements, int64 | 411.9 | 246.9 | 1.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,700.0 | 5,800.0 | 1.67× faster |
| Output reuse: isfinite | 8 × 3, float64 | 281.4 | 167.8 | 1.68× faster |
| degrees | 3 elements | 202.9 | 120.9 | 1.68× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,862.3 | 4,088.1 | 1.68× faster |
| subtract | 3 elements | 228.2 | 135.8 | 1.68× faster |
| bitwise or | 1,024 elements | 422.7 | 251.4 | 1.68× faster |
| deg2rad | 3 elements | 204.5 | 121.6 | 1.68× faster |
| add | 3 elements | 226.1 | 134.4 | 1.68× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,200.0 | 1,900.0 | 1.68× faster |
| Arguments: tobytes order | 8 × 3, float64 | 266.6 | 158.0 | 1.69× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 533.2 | 316.0 | 1.69× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,600.0 | 1.69× faster |
| integer operator.less | 1,024 elements, int64 | 382.4 | 226.6 | 1.69× faster |
| arctan | 1,024 elements | 3,151.5 | 1,867.3 | 1.69× faster |
| around.decimals | 1,024 elements | 1,965.2 | 1,163.6 | 1.69× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 1,300.0 | 1.69× faster |
| Output reuse: rint | 512 × 3, float64 | 493.8 | 291.3 | 1.70× faster |
| Array method: flatten | 3 elements | 159.5 | 94.0 | 1.70× faster |
| arctan | 3 elements | 203.2 | 119.7 | 1.70× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 454.2 | 266.6 | 1.70× faster |
| Output reuse: negative | 512 × 3, float64 | 454.2 | 266.6 | 1.70× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,380.0 | 810.0 | 1.70× faster |
| Output reuse: floor | 512 × 3, float64 | 513.5 | 301.2 | 1.70× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 17,901.0 | 10,500.0 | 1.70× faster |
| Output reuse: sign | 8 × 3, float64 | 286.4 | 167.9 | 1.71× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,600.0 | 6,200.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,250.0 | 1,900.0 | 1.71× faster |
| in-place bitwise or | 1,024 elements | 1,185.0 | 692.0 | 1.71× faster |
| power | 1,024 elements | 6,460.3 | 3,772.1 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 700.5 | 1.71× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 355.5 | 207.4 | 1.71× faster |
| fmin.different | 1,024 elements | 403.5 | 235.4 | 1.71× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| Arguments: take clip | 8 × 3, float64 | 711.0 | 414.7 | 1.71× faster |
| rint | 1,024 elements | 363.0 | 211.7 | 1.71× faster |
| in-place right shift | 1,024 elements | 1,185.0 | 691.0 | 1.71× faster |
| rad2deg | 3 elements | 208.3 | 121.4 | 1.72× faster |
| Output reuse: subtract | 512 × 3, float64 | 661.6 | 385.1 | 1.72× faster |
| fmax | 1,024 elements | 422.3 | 245.8 | 1.72× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,750.0 | 1,600.0 | 1.72× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,750.0 | 1,600.0 | 1.72× faster |
| sqrt | 1,024 elements | 577.5 | 336.0 | 1.72× faster |
| fabs | 3 elements | 229.5 | 133.5 | 1.72× faster |
| log | 1,024 elements | 3,322.1 | 1,930.1 | 1.72× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,100.0 | 4,700.0 | 1.72× faster |
| rint | 3 elements | 213.1 | 123.6 | 1.72× faster |
| integer operator.less equal | 1,024 elements, int64 | 386.3 | 223.8 | 1.73× faster |
| Output reuse: log10 | 8 × 3, float64 | 375.2 | 217.2 | 1.73× faster |
| integer operator.greater equal | 1,024 elements, int64 | 384.9 | 222.8 | 1.73× faster |
| indices | 32 × 32 | 2,113.5 | 1,221.9 | 1.73× faster |
| prod | 1,024 elements | 1,893.0 | 1,093.9 | 1.73× faster |
| pow | 3 elements | 253.2 | 146.3 | 1.73× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,300.0 | 5,950.5 | 1.73× faster |
| sinh | 3 elements | 232.9 | 134.5 | 1.73× faster |
| greater | 1,024 elements | 404.4 | 233.4 | 1.73× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 513.4 | 296.2 | 1.73× faster |
| Output reuse: concatenate | 8 × 3, float64 | 513.5 | 296.2 | 1.73× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 789.9 | 454.2 | 1.74× faster |
| Output reuse: sinh | 8 × 3, float64 | 395.0 | 227.1 | 1.74× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,400.5 | 5,400.0 | 1.74× faster |
| float64 | scalar 1,024 | 123.1 | 70.7 | 1.74× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,550.5 | 1.74× faster |
| Output reuse: add | 512 × 3, float64 | 671.4 | 385.1 | 1.74× faster |
| remainder | 3 elements | 241.3 | 138.4 | 1.74× faster |
| Arguments: empty like shape | 512 × 3, float64 | 404.8 | 232.1 | 1.74× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,966.9 | 2,843.8 | 1.75× faster |
| trunc | 3 elements | 236.9 | 135.5 | 1.75× faster |
| Output reuse: equal | 512 × 3, float64 | 622.1 | 355.5 | 1.75× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,200.0 | 2,400.0 | 1.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| sqrt out | 8 elements | 280.0 | 160.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,400.0 | 800.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,400.0 | 800.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,400.0 | 800.0 | 1.75× faster |
| Output reuse: floor | 8 × 3, float64 | 276.5 | 158.0 | 1.75× faster |
| Output reuse: ceil | 8 × 3, float64 | 276.5 | 158.0 | 1.75× faster |
| Output reuse: isnan | 8 × 3, float64 | 276.5 | 158.0 | 1.75× faster |
| Output reuse: isinf | 8 × 3, float64 | 276.5 | 158.0 | 1.75× faster |
| Output reuse: signbit | 8 × 3, float64 | 276.5 | 158.0 | 1.75× faster |
| Output reuse: invert | 8 × 3, int64 | 276.5 | 158.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 799.9 | 1.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.5 | 1,200.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,400.5 | 800.0 | 1.75× faster |
| log | 3 elements | 205.7 | 117.2 | 1.76× faster |
| Output reuse: less | 512 × 3, float64 | 641.8 | 365.4 | 1.76× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,650.5 | 1.76× faster |
| isfinite | 3 elements | 214.1 | 121.6 | 1.76× faster |
| Output reuse: log | 512 × 3, float64 | 5,243.3 | 2,977.2 | 1.76× faster |
| operator.xor | 1,024 elements | 439.6 | 249.6 | 1.76× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 8,887.0 | 5,045.9 | 1.76× faster |
| integer operator.multiply | 1,024 elements, int64 | 575.9 | 326.8 | 1.76× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 850.5 | 1.76× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,000.0 | 1,700.0 | 1.76× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 454.7 | 257.5 | 1.77× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 819.6 | 464.1 | 1.77× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,650.5 | 1,500.0 | 1.77× faster |
| Arguments: stack dtype | 512 × 3, float64 | 1,955.0 | 1,105.9 | 1.77× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,900.0 | 5,600.0 | 1.77× faster |
| integer not equal | 1,024 elements, int64 | 399.2 | 225.7 | 1.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 455.0 | 256.6 | 1.77× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,876.8 | 2,185.9 | 1.77× faster |
| signbit | 3 elements | 209.7 | 118.2 | 1.77× faster |
| bitwise xor | 1,024 elements | 451.4 | 254.3 | 1.78× faster |
| mod | 3 elements | 243.1 | 136.9 | 1.78× faster |
| Output reuse: greater | 512 × 3, float64 | 632.0 | 355.5 | 1.78× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,450.5 | 5,301.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,850.0 | 1.78× faster |
| Arguments: astype dtype | 8 × 3, float64 | 246.8 | 138.2 | 1.79× faster |
| 3D vector subtraction | pre-existing rows | 235.6 | 131.9 | 1.79× faster |
| log2 | 1,024 elements | 3,412.1 | 1,909.3 | 1.79× faster |
| integer operator.subtract | 1,024 elements, int64 | 447.5 | 250.4 | 1.79× faster |
| right shift | 1,024 elements | 521.7 | 291.6 | 1.79× faster |
| not equal | 1,024 elements | 406.5 | 227.2 | 1.79× faster |
| copy | 1,024 elements | 418.4 | 233.4 | 1.79× faster |
| Array method: all | 1,024 elements | 708.5 | 395.2 | 1.79× faster |
| size | 1,024 elements | 168.6 | 94.0 | 1.79× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,700.0 | 5,400.0 | 1.80× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,690.0 | 940.0 | 1.80× faster |
| 2D vector subtraction | pre-existing rows | 234.4 | 130.3 | 1.80× faster |
| arcsin | 1,024 elements | 3,858.7 | 2,144.7 | 1.80× faster |
| Output reuse: signbit | 512 × 3, float64 | 444.3 | 246.9 | 1.80× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,900.0 | 5,500.0 | 1.80× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,500.0 | 1.80× faster |
| where(condition): 2d | 8 × 2 | 450.0 | 250.0 | 1.80× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| Output reuse: arccos | 8 × 3, float64 | 355.5 | 197.5 | 1.80× faster |
| in-place floor divide | 1,024 elements | 1,777.5 | 987.0 | 1.80× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,534.3 | 4,181.8 | 1.80× faster |
| flip | 3 elements | 346.7 | 192.4 | 1.80× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,550.0 | 1.81× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 333.8 | 184.7 | 1.81× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,700.0 | 2,600.0 | 1.81× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,350.0 | 1,300.0 | 1.81× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 8,500.0 | 4,700.0 | 1.81× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,500.0 | 4,700.0 | 1.81× faster |
| fmin | 1,024 elements | 442.6 | 244.3 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,900.5 | 1,600.0 | 1.81× faster |
| 2D vector addition | pre-existing rows | 238.7 | 131.6 | 1.81× faster |
| operator.left shift | 1,024 elements | 488.9 | 269.2 | 1.82× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,650.0 | 1.82× faster |
| Output reuse: log2 | 8 × 3, float64 | 395.0 | 217.2 | 1.82× faster |
| arcsinh | 1,024 elements | 6,153.7 | 3,378.5 | 1.82× faster |
| Output reuse: vecdot | 8 × 3, float64 | 503.6 | 276.4 | 1.82× faster |
| fmin | 3 elements | 264.1 | 144.9 | 1.82× faster |
| square | 1,024 elements | 397.1 | 217.6 | 1.82× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,600.0 | 5,800.0 | 1.83× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,700.0 | 6,400.0 | 1.83× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,700.0 | 5,300.0 | 1.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| frombuffer | 3 elements | 185.9 | 101.4 | 1.83× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.5 | 1,800.0 | 1.83× faster |
| in-place bitwise or | 3 elements | 1,086.0 | 592.0 | 1.83× faster |
| isfinite | 1,024 elements | 320.9 | 174.6 | 1.84× faster |
| log2 | 3 elements | 215.6 | 117.2 | 1.84× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 4,600.0 | 2,500.0 | 1.84× faster |
| ceil | 1,024 elements | 355.4 | 193.0 | 1.84× faster |
| Output reuse: floor divide | 8 × 3, float64 | 464.1 | 251.8 | 1.84× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 214.3 | 116.2 | 1.84× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,500.5 | 4,600.0 | 1.85× faster |
| integer minimum | 1,024 elements, int64 | 417.4 | 225.7 | 1.85× faster |
| floor | 1,024 elements | 356.6 | 192.7 | 1.85× faster |
| ndim | 1,024 elements | 160.2 | 86.5 | 1.85× faster |
| integer operator.not equal | 1,024 elements, int64 | 415.3 | 224.1 | 1.85× faster |
| frombuffer | 1,024 elements | 188.9 | 101.9 | 1.85× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,901.0 | 4,800.0 | 1.85× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 700.0 | 1.86× faster |
| integer multiply | 1,024 elements, int64 | 549.4 | 295.8 | 1.86× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 513.5 | 276.4 | 1.86× faster |
| bitwise or | 3 elements | 210.5 | 113.3 | 1.86× faster |
| operator.right shift | 1,024 elements | 531.2 | 285.6 | 1.86× faster |
| size | 3 elements | 174.1 | 93.5 | 1.86× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,700.5 | 5,200.0 | 1.87× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,500.0 | 1.87× faster |
| integer operator.equal | 1,024 elements, int64 | 411.9 | 220.6 | 1.87× faster |
| integer maximum | 1,024 elements, int64 | 422.6 | 226.0 | 1.87× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,858.3 | 2,597.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,900.0 | 1,550.0 | 1.87× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,800.5 | 4,700.5 | 1.87× faster |
| Output reuse: minimum | 512 × 3, float64 | 869.0 | 464.1 | 1.87× faster |
| Output reuse: fmin | 512 × 3, float64 | 869.0 | 464.1 | 1.87× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,600.0 | 1.88× faster |
| unique: return counts | 512 elements | 6,150.2 | 3,275.0 | 1.88× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,700.0 | 2,500.0 | 1.88× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,244.2 | 661.5 | 1.88× faster |
| Output reuse: fmax | 512 × 3, float64 | 878.8 | 464.1 | 1.89× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,150.0 | 8,000.0 | 1.89× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 355.5 | 187.6 | 1.89× faster |
| Output reuse: take | 8 × 3, float64 | 992.4 | 523.4 | 1.90× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 18,300.0 | 9,650.5 | 1.90× faster |
| Output reuse: exp | 512 × 3, float64 | 4,571.9 | 2,409.4 | 1.90× faster |
| integer add | 1,024 elements, int64 | 382.1 | 201.2 | 1.90× faster |
| divide | 3 elements | 219.5 | 115.5 | 1.90× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,050.0 | 1,600.0 | 1.91× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 1,100.0 | 1.91× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 14,639.0 | 7,667.6 | 1.91× faster |
| Output reuse: maximum | 512 × 3, float64 | 869.0 | 454.3 | 1.91× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,400.0 | 5,950.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 1,200.0 | 1.92× faster |
| Arguments: tobytes order | 512 × 3, float64 | 701.1 | 365.4 | 1.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,650.0 | 1,900.0 | 1.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,650.0 | 1,900.0 | 1.92× faster |
| Output reuse: logical not | 512 × 3, float64 | 967.7 | 503.6 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.5 | 1,300.0 | 1.92× faster |
| arctan2 | 3 elements | 238.0 | 123.7 | 1.92× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,600.0 | 5,500.0 | 1.93× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,401.0 | 2,800.0 | 1.93× faster |
| bincount | 3 elements | 240.8 | 124.6 | 1.93× faster |
| random.uniform | 1,024 elements | 4,614.3 | 2,385.4 | 1.93× faster |
| Output reuse: invert | 512 × 3, int64 | 592.5 | 306.1 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,600.5 | 1.94× faster |
| diagonal | 32 × 32 | 500.0 | 258.1 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,100.0 | 1,600.0 | 1.94× faster |
| integer power | 1,024 elements, int64 | 1,239.7 | 639.8 | 1.94× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,100.5 | 1,600.0 | 1.94× faster |
| expm1 | 3 elements | 236.4 | 121.7 | 1.94× faster |
| isscalar | 1,024 elements | 463.4 | 238.4 | 1.94× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 518.4 | 266.6 | 1.94× faster |
| Array method: astype | 3 elements | 198.6 | 102.1 | 1.95× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 903.5 | 464.1 | 1.95× faster |
| integer pow | 1,024 elements, int64 | 1,241.4 | 637.2 | 1.95× faster |
| diagonal | 1 × 3 | 490.6 | 251.7 | 1.95× faster |
| isscalar | 3 elements | 477.2 | 244.8 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,300.0 | 2,200.0 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,300.0 | 2,200.0 | 1.95× faster |
| Output reuse: remainder | 8 × 3, float64 | 464.1 | 237.0 | 1.96× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 2,400.0 | 1.96× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,550.5 | 1,300.0 | 1.96× faster |
| Output reuse: take | 512 × 3, float64 | 1,851.5 | 943.0 | 1.96× faster |
| integer operator.power | 1,024 elements, int64 | 1,264.2 | 643.6 | 1.96× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,750.5 | 1,400.0 | 1.96× faster |
| logical xor | 3 elements | 227.4 | 115.7 | 1.97× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,350.0 | 1,700.0 | 1.97× faster |
| abs | 1,024 elements | 350.0 | 177.6 | 1.97× faster |
| operator.divmod | 3 elements | 517.7 | 260.8 | 1.99× faster |
| trunc | 1,024 elements | 389.7 | 195.8 | 1.99× faster |
| logical or | 3 elements | 227.8 | 114.4 | 1.99× faster |
| logical or | 1,024 elements | 696.9 | 349.7 | 1.99× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 2,400.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,200.0 | 2,100.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 900.0 | 2.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 950.0 | 2.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 950.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,350.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,350.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,700.0 | 2.00× faster |
| where(condition): 1d | 512 elements | 1,000.0 | 500.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 900.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| logical and | 1,024 elements | 710.4 | 355.2 | 2.00× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 533.2 | 266.6 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.5 | 1,300.0 | 2.00× faster |
| Output reuse: fabs | 8 × 3, float64 | 335.8 | 167.8 | 2.00× faster |
| true divide | 3 elements | 232.6 | 116.0 | 2.01× faster |
| fmax | 3 elements | 254.7 | 126.6 | 2.01× faster |
| absolute | 1,024 elements | 358.0 | 177.9 | 2.01× faster |
| isnan | 3 elements | 204.2 | 101.4 | 2.01× faster |
| arcsin | 3 elements | 242.3 | 120.2 | 2.02× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,092.5 | 3,021.6 | 2.02× faster |
| isinf | 3 elements | 203.7 | 100.9 | 2.02× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,070.0 | 530.0 | 2.02× faster |
| Arguments: reshape copy | 512 × 3, float64 | 928.1 | 459.2 | 2.02× faster |
| Array protocol: pickle | 3 int64 elements | 3,542.6 | 1,748.8 | 2.03× faster |
| Output reuse: less equal | 512 × 3, float64 | 622.1 | 306.1 | 2.03× faster |
| Output reuse: greater equal | 512 × 3, float64 | 622.1 | 306.1 | 2.03× faster |
| linalg.norm | 1,024 elements | 1,005.9 | 494.9 | 2.03× faster |
| arange | 3 elements | 249.7 | 122.6 | 2.04× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,650.0 | 1,300.0 | 2.04× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,650.5 | 1,300.0 | 2.04× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,400.0 | 5,100.0 | 2.04× faster |
| atleast 2d | 1,024 elements | 358.0 | 175.5 | 2.04× faster |
| maximum | 3 elements | 227.3 | 111.2 | 2.04× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,250.0 | 1,100.0 | 2.05× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,800.0 | 4,300.0 | 2.05× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,300.0 | 2,100.0 | 2.05× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,050.0 | 999.9 | 2.05× faster |
| fmin.different | 3 elements | 238.8 | 116.2 | 2.06× faster |
| integer divmod | 3 elements, int64 | 510.6 | 248.1 | 2.06× faster |
| left shift | 3 elements | 213.3 | 103.6 | 2.06× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,800.0 | 6,700.0 | 2.06× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,300.0 | 5,000.0 | 2.06× faster |
| ceil | 3 elements | 204.8 | 99.4 | 2.06× faster |
| 2D vector component-wise multiplication | pre-existing rows | 264.6 | 128.4 | 2.06× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,450.5 | 4,100.0 | 2.06× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,500.0 | 2.07× faster |
| copy | 3 elements | 299.7 | 144.9 | 2.07× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,900.0 | 1,400.0 | 2.07× faster |
| floor | 3 elements | 203.9 | 98.4 | 2.07× faster |
| exp | 3 elements | 238.8 | 115.2 | 2.07× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,500.0 | 4,100.0 | 2.07× faster |
| integer floor divide | 3 elements, int64 | 222.1 | 107.1 | 2.07× faster |
| negative | 1,024 elements | 365.0 | 176.0 | 2.07× faster |
| log1p | 1,024 elements | 4,549.0 | 2,193.2 | 2.07× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,450.5 | 6,000.5 | 2.07× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,300.5 | 2.08× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,250.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,250.0 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 1,250.0 | 2.08× faster |
| empty like | 3 elements | 195.8 | 94.0 | 2.08× faster |
| floor divide | 3 elements | 255.8 | 122.8 | 2.08× faster |
| sign | 1,024 elements | 653.7 | 313.8 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| integer operator.add | 1,024 elements, int64 | 450.5 | 216.1 | 2.08× faster |
| Output reuse: left shift | 512 × 3, int64 | 701.1 | 335.7 | 2.09× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 920.0 | 440.0 | 2.09× faster |
| Array method: max | 1,024 elements | 436.4 | 208.7 | 2.09× faster |
| Output reuse: hypot | 8 × 3, float64 | 454.2 | 217.2 | 2.09× faster |
| minimum | 3 elements | 229.0 | 109.4 | 2.09× faster |
| 2D vector component-wise division | pre-existing rows | 231.9 | 110.7 | 2.09× faster |
| 3D vector component-wise division | pre-existing rows | 230.7 | 110.1 | 2.10× faster |
| hypot | 1,024 elements | 3,836.0 | 1,830.3 | 2.10× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,850.5 | 4,700.0 | 2.10× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,600.0 | 5,050.0 | 2.10× faster |
| Output reuse: power | 8 × 3, float64 | 518.4 | 246.9 | 2.10× faster |
| normalize | 1,024 elements | 1,614.2 | 768.8 | 2.10× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,200.0 | 2,000.0 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 1,000.0 | 2.10× faster |
| right shift | 3 elements | 224.3 | 106.8 | 2.10× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,150.5 | 1,500.0 | 2.10× faster |
| expm1 | 1,024 elements | 3,500.7 | 1,663.5 | 2.10× faster |
| Output reuse: add | 8 × 3, float64 | 395.0 | 187.6 | 2.11× faster |
| Output reuse: subtract | 8 × 3, float64 | 395.0 | 187.6 | 2.11× faster |
| Output reuse: multiply | 8 × 3, float64 | 395.0 | 187.6 | 2.11× faster |
| Output reuse: fmin | 8 × 3, float64 | 395.0 | 187.6 | 2.11× faster |
| bitwise xor | 3 elements | 221.3 | 104.9 | 2.11× faster |
| integer divide | 1,024 elements, int64 | 1,097.5 | 519.9 | 2.11× faster |
| Array method: min | 1,024 elements | 435.5 | 206.2 | 2.11× faster |
| tan | 3 elements | 200.7 | 95.0 | 2.11× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 365.3 | 172.8 | 2.11× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,750.0 | 1,300.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| integer true divide | 1,024 elements, int64 | 1,103.5 | 520.0 | 2.12× faster |
| bitwise and | 3 elements | 225.3 | 106.1 | 2.12× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,600.5 | 2.12× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,550.0 | 1,200.0 | 2.12× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,700.0 | 800.0 | 2.12× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 4,700.0 | 2.13× faster |
| Output reuse: sign | 512 × 3, float64 | 987.5 | 464.1 | 2.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,900.0 | 2,300.0 | 2.13× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,900.0 | 2,300.0 | 2.13× faster |
| integer pow | 3 elements, int64 | 219.3 | 102.9 | 2.13× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,550.5 | 4,950.0 | 2.13× faster |
| hypot | 3 elements | 229.6 | 107.7 | 2.13× faster |
| bool | scalar 1,024 | 158.2 | 74.2 | 2.13× faster |
| integer operator.negative | 1,024 elements, int64 | 363.2 | 170.1 | 2.14× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,200.0 | 4,300.0 | 2.14× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 16,600.0 | 7,750.0 | 2.14× faster |
| square | 3 elements | 237.4 | 110.8 | 2.14× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,700.0 | 4,050.0 | 2.15× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 636.9 | 296.2 | 2.15× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,950.5 | 2,300.0 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| integer power | 3 elements, int64 | 221.7 | 102.8 | 2.16× faster |
| integer negative | 1,024 elements, int64 | 372.0 | 172.4 | 2.16× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 404.8 | 187.6 | 2.16× faster |
| Output reuse: divide | 8 × 3, float64 | 404.8 | 187.6 | 2.16× faster |
| logical and | 3 elements | 229.9 | 106.5 | 2.16× faster |
| shape | 1,024 elements | 154.8 | 71.7 | 2.16× faster |
| cos | 3 elements | 207.8 | 96.2 | 2.16× faster |
| Output reuse: tan | 512 × 3, float64 | 5,766.7 | 2,666.1 | 2.16× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,600.0 | 4,900.0 | 2.16× faster |
| Output reuse: minimum | 8 × 3, float64 | 385.1 | 177.8 | 2.17× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,500.0 | 3,000.0 | 2.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,950.0 | 900.0 | 2.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,400.0 | 4,800.0 | 2.17× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.5 | 1,200.0 | 2.17× faster |
| Output reuse: copysign | 8 × 3, float64 | 385.1 | 177.7 | 2.17× faster |
| integer remainder | 3 elements, int64 | 219.6 | 101.3 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,900.0 | 4,100.0 | 2.17× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,308.3 | 602.4 | 2.17× faster |
| sin | 3 elements | 208.5 | 96.0 | 2.17× faster |
| empty like | 1,024 elements | 198.8 | 91.5 | 2.17× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,000.0 | 4,600.0 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,700.0 | 4,000.0 | 2.17× faster |
| atleast 2d | 3 elements | 372.4 | 171.1 | 2.18× faster |
| exp | 1,024 elements | 3,105.0 | 1,422.2 | 2.18× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,133.6 | 518.9 | 2.18× faster |
| integer not equal | 3 elements, int64 | 222.6 | 101.8 | 2.19× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 5,350.5 | 2.19× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,857.8 | 3,130.2 | 2.19× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,300.0 | 4,700.0 | 2.19× faster |
| logical not | 1,024 elements | 631.9 | 288.2 | 2.19× faster |
| Output reuse: not equal | 512 × 3, float64 | 671.5 | 306.1 | 2.19× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,500.0 | 2,500.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| column stack | 1,024 elements | 1,545.8 | 700.7 | 2.21× faster |
| interp.periodic | 1,024 elements | 20,733.4 | 9,391.8 | 2.21× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,650.0 | 1,200.0 | 2.21× faster |
| tan | 1,024 elements | 4,129.4 | 1,866.6 | 2.21× faster |
| integer less | 3 elements, int64 | 223.5 | 101.0 | 2.21× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.5 | 1,400.0 | 2.21× faster |
| integer equal | 3 elements, int64 | 221.4 | 99.8 | 2.22× faster |
| Output reuse: maximum | 8 × 3, float64 | 394.9 | 177.8 | 2.22× faster |
| Output reuse: fmax | 8 × 3, float64 | 395.0 | 177.8 | 2.22× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| invert | 3 elements | 200.8 | 90.3 | 2.22× faster |
| arccos | 3 elements | 212.4 | 95.4 | 2.23× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,900.0 | 1,300.0 | 2.23× faster |
| integer less equal | 3 elements, int64 | 223.9 | 100.3 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,500.0 | 3,800.0 | 2.24× faster |
| bitwise not | 3 elements | 201.1 | 89.9 | 2.24× faster |
| sign | 3 elements | 206.1 | 92.1 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,400.0 | 4,200.0 | 2.24× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 940.0 | 420.0 | 2.24× faster |
| integer operator.power | 3 elements, int64 | 228.1 | 101.9 | 2.24× faster |
| arcsinh | 3 elements | 259.6 | 115.7 | 2.24× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,297.7 | 2,359.9 | 2.24× faster |
| integer mod | 3 elements, int64 | 227.3 | 101.1 | 2.25× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,498.1 | 1,110.9 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 800.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 800.0 | 2.25× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 800.0 | 2.25× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,900.0 | 4,400.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 800.0 | 2.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 800.0 | 2.25× faster |
| not equal | 3 elements | 233.1 | 103.6 | 2.25× faster |
| bitwise invert | 3 elements | 203.0 | 90.1 | 2.25× faster |
| operator.floordiv | 3 elements | 233.9 | 103.7 | 2.26× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,350.0 | 6,800.0 | 2.26× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,150.0 | 2.26× faster |
| integer greater equal | 3 elements, int64 | 224.7 | 99.3 | 2.26× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,400.0 | 1,500.0 | 2.27× faster |
| Output reuse: stack | 512 × 3, float64 | 4,700.2 | 2,073.6 | 2.27× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,367.5 | 602.4 | 2.27× faster |
| integer minimum | 3 elements, int64 | 222.1 | 97.8 | 2.27× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,400.0 | 5,900.0 | 2.27× faster |
| Array method: prod | 3 elements | 412.4 | 181.5 | 2.27× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,500.5 | 1,100.0 | 2.27× faster |
| integer greater | 3 elements, int64 | 230.6 | 101.2 | 2.28× faster |
| integer maximum | 3 elements, int64 | 226.4 | 99.1 | 2.28× faster |
| Output reuse: not equal | 8 × 3, float64 | 395.0 | 172.8 | 2.29× faster |
| positive | 3 elements | 205.7 | 89.9 | 2.29× faster |
| integer absolute | 3 elements, int64 | 200.7 | 87.7 | 2.29× faster |
| integer abs | 3 elements, int64 | 200.5 | 87.6 | 2.29× faster |
| log1p | 3 elements | 244.8 | 106.8 | 2.29× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 1,700.0 | 2.29× faster |
| Arguments: ones like shape | 512 × 3, float64 | 997.3 | 434.5 | 2.30× faster |
| logical not | 3 elements | 205.7 | 89.5 | 2.30× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,405.9 | 3,219.1 | 2.30× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,600.0 | 4,600.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,000.0 | 1,300.0 | 2.31× faster |
| greater | 3 elements | 234.6 | 101.6 | 2.31× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,850.0 | 800.0 | 2.31× faster |
| Output reuse: less equal | 8 × 3, float64 | 399.9 | 172.8 | 2.31× faster |
| integer add | 3 elements, int64 | 262.0 | 113.2 | 2.31× faster |
| integer operator.bitwise and | 3 elements, int64 | 244.2 | 105.5 | 2.31× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 950.0 | 2.32× faster |
| sum method: out | 8 × 4 × 3, float64 | 905.0 | 390.0 | 2.32× faster |
| result type | 1,024 elements | 149.7 | 64.5 | 2.32× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,856.4 | 799.8 | 2.32× faster |
| integer operator.bitwise or | 3 elements, int64 | 244.6 | 104.9 | 2.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| sqrt | 3 elements | 198.9 | 85.2 | 2.33× faster |
| integer absolute | 1,024 elements, int64 | 401.4 | 171.9 | 2.34× faster |
| integer abs | 1,024 elements, int64 | 398.2 | 170.5 | 2.34× faster |
| 3D vector absolute value | pre-existing rows | 198.2 | 84.7 | 2.34× faster |
| Output reuse: greater equal | 8 × 3, float64 | 404.8 | 172.8 | 2.34× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,450.0 | 2.34× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,050.5 | 1,300.0 | 2.35× faster |
| integer negative | 3 elements, int64 | 210.5 | 89.7 | 2.35× faster |
| integer positive | 3 elements, int64 | 209.9 | 89.3 | 2.35× faster |
| equal | 3 elements | 242.2 | 103.0 | 2.35× faster |
| Output reuse: equal | 8 × 3, float64 | 395.0 | 167.9 | 2.35× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,369.7 | 1,007.2 | 2.35× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 850.0 | 2.35× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 17,200.5 | 7,300.0 | 2.36× faster |
| arccos | 1,024 elements | 3,999.5 | 1,697.3 | 2.36× faster |
| operator.right shift | 3 elements | 242.5 | 102.9 | 2.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,600.5 | 1,100.0 | 2.36× faster |
| vstack | 1,024 elements | 1,473.6 | 622.6 | 2.37× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,350.0 | 2.37× faster |
| invert | 1,024 elements | 408.9 | 172.5 | 2.37× faster |
| integer positive | 1,024 elements, int64 | 407.4 | 171.8 | 2.37× faster |
| result type | 3 elements | 152.1 | 64.1 | 2.37× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,650.0 | 2,800.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,300.0 | 5,600.0 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 800.0 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 800.0 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 800.0 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.5 | 800.0 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,800.0 | 3,700.0 | 2.38× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 1,050.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,100.5 | 5,500.0 | 2.38× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.5 | 1,300.0 | 2.39× faster |
| integer operator.greater equal | 3 elements, int64 | 235.9 | 98.9 | 2.39× faster |
| operator.xor | 3 elements | 240.4 | 100.7 | 2.39× faster |
| around.decimals | 3 elements | 1,430.6 | 598.9 | 2.39× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,300.0 | 1,800.0 | 2.39× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,080.1 | 870.0 | 2.39× faster |
| greater equal | 3 elements | 244.2 | 102.1 | 2.39× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,770.0 | 740.0 | 2.39× faster |
| Output reuse: round | 8 × 3, float64 | 661.6 | 276.5 | 2.39× faster |
| negative | 3 elements | 205.3 | 85.8 | 2.39× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,350.5 | 1,400.0 | 2.39× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,400.0 | 2,250.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,250.0 | 2.40× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.5 | 750.0 | 2.40× faster |
| copysign | 1,024 elements | 668.6 | 278.4 | 2.40× faster |
| count nonzero | 3 elements | 193.8 | 80.6 | 2.40× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,850.5 | 4,500.0 | 2.41× faster |
| Output reuse: less | 8 × 3, float64 | 404.9 | 167.9 | 2.41× faster |
| operator.left shift | 3 elements | 244.2 | 101.1 | 2.42× faster |
| integer operator.less | 3 elements, int64 | 243.0 | 100.4 | 2.42× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,300.0 | 2.42× faster |
| nonzero | 3 elements | 377.8 | 155.8 | 2.42× faster |
| integer operator.multiply | 3 elements, int64 | 243.4 | 100.2 | 2.43× faster |
| absolute | 3 elements | 207.8 | 85.4 | 2.43× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,950.0 | 800.0 | 2.44× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,950.0 | 800.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,950.0 | 800.0 | 2.44× faster |
| 3D vector unary plus | pre-existing rows | 209.9 | 86.1 | 2.44× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,950.5 | 800.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,950.5 | 800.0 | 2.44× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,335.3 | 957.8 | 2.44× faster |
| integer operator.remainder | 3 elements, int64 | 245.4 | 100.5 | 2.44× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,200.5 | 900.0 | 2.44× faster |
| abs | 3 elements | 205.9 | 84.1 | 2.45× faster |
| integer operator.not equal | 3 elements, int64 | 247.0 | 100.8 | 2.45× faster |
| bitwise not | 1,024 elements | 409.4 | 166.9 | 2.45× faster |
| bitwise invert | 1,024 elements | 409.4 | 166.8 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| integer operator.absolute | 1,024 elements, int64 | 415.0 | 169.0 | 2.46× faster |
| integer operator.less equal | 3 elements, int64 | 247.0 | 100.5 | 2.46× faster |
| Output reuse: power | 512 × 3, float64 | 10,032.4 | 4,078.1 | 2.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| integer operator.greater | 3 elements, int64 | 259.5 | 105.4 | 2.46× faster |
| divmod | 1,024 elements | 4,662.9 | 1,887.9 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,900.5 | 4,400.5 | 2.48× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,900.0 | 4,800.0 | 2.48× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,200.0 | 2,500.0 | 2.48× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,535.1 | 1,422.0 | 2.49× faster |
| reshape | 1,024 elements | 456.4 | 183.5 | 2.49× faster |
| squeeze | 1 × 16 × 64 | 226.5 | 91.0 | 2.49× faster |
| integer operator.equal | 3 elements, int64 | 249.4 | 100.2 | 2.49× faster |
| integer operator.add | 3 elements, int64 | 244.7 | 98.2 | 2.49× faster |
| integer operator.positive | 1,024 elements, int64 | 420.9 | 168.6 | 2.50× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,000.0 | 3,600.0 | 2.50× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,000.0 | 3,600.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,250.0 | 900.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,500.0 | 2,200.0 | 2.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 1,000.0 | 2.50× faster |
| integer operator.subtract | 3 elements, int64 | 246.5 | 98.6 | 2.50× faster |
| diag | 32 elements | 855.5 | 342.2 | 2.50× faster |
| shape | 3 elements | 181.0 | 72.2 | 2.51× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,300.0 | 3,700.0 | 2.51× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,400.0 | 1,750.0 | 2.51× faster |
| integer operator.invert | 3 elements, int64 | 219.9 | 87.4 | 2.52× faster |
| Array method: min | 3 elements | 330.1 | 130.9 | 2.52× faster |
| Array method: max | 3 elements | 335.2 | 132.7 | 2.53× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 474.0 | 187.6 | 2.53× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,350.0 | 3,700.0 | 2.53× faster |
| integer multiply | 3 elements, int64 | 244.8 | 96.8 | 2.53× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| integer operator.negative | 3 elements, int64 | 222.4 | 87.7 | 2.54× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,300.0 | 2.54× faster |
| log10 | 1,024 elements | 4,997.5 | 1,968.2 | 2.54× faster |
| 2D vector absolute value | pre-existing rows | 213.6 | 83.9 | 2.55× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| array equiv | 1,024 elements | 1,155.7 | 451.5 | 2.56× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,050.0 | 800.0 | 2.56× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,544.7 | 1,382.5 | 2.56× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| bool | scalar 3 | 188.4 | 73.2 | 2.57× faster |
| integer operator.invert | 1,024 elements, int64 | 423.6 | 164.3 | 2.58× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 980.1 | 380.0 | 2.58× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,200.0 | 2.58× faster |
| Arguments: reshape copy | 8 × 3, float64 | 691.1 | 266.6 | 2.59× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,600.5 | 1,000.0 | 2.60× faster |
| integer operator.absolute | 3 elements, int64 | 221.3 | 85.0 | 2.60× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,550.5 | 5,200.0 | 2.61× faster |
| integer subtract | 3 elements, int64 | 235.5 | 90.2 | 2.61× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,936.4 | 2,656.2 | 2.61× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 671.5 | 256.7 | 2.62× faster |
| integer operator.positive | 3 elements, int64 | 226.8 | 86.5 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 2,400.0 | 2.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,300.0 | 2,400.0 | 2.62× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,100.0 | 800.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.5 | 800.0 | 2.63× faster |
| arctan2 | 1,024 elements | 7,367.8 | 2,804.9 | 2.63× faster |
| int64 | scalar 3 | 191.4 | 72.7 | 2.63× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,800.5 | 4,100.0 | 2.63× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,145.4 | 434.5 | 2.64× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,900.5 | 1,100.0 | 2.64× faster |
| column stack | 3 elements | 1,087.9 | 412.4 | 2.64× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,600.0 | 2,501.0 | 2.64× faster |
| Output reuse: left shift | 8 × 3, int64 | 444.4 | 167.9 | 2.65× faster |
| searchsorted | 1,024 elements | 8,459.6 | 3,196.0 | 2.65× faster |
| less equal | 3 elements | 247.9 | 93.4 | 2.65× faster |
| sin out | 512 elements | 1,940.1 | 730.0 | 2.66× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,400.5 | 900.0 | 2.67× faster |
| Output reuse: cos | 512 × 3, float64 | 5,480.3 | 2,053.9 | 2.67× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,600.5 | 3,950.5 | 2.68× faster |
| repeat | 1,024 elements | 1,707.5 | 635.9 | 2.69× faster |
| full | 1,024 elements | 607.3 | 226.0 | 2.69× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,150.0 | 800.0 | 2.69× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,885.0 | 700.0 | 2.69× faster |
| less | 3 elements | 250.0 | 92.8 | 2.69× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,590.0 | 590.1 | 2.69× faster |
| Arguments: unique equal nan | 512 elements | 6,013.2 | 2,231.6 | 2.69× faster |
| cos | 1,024 elements | 4,092.7 | 1,518.1 | 2.70× faster |
| round.decimals | 3 elements | 1,451.9 | 538.5 | 2.70× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 247.6 | 91.6 | 2.70× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,300.0 | 850.0 | 2.71× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,265.4 | 2,310.6 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,921.1 | 4,009.0 | 2.72× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 1,880.0 | 690.0 | 2.72× faster |
| Arguments: index range | 512 × 3, float64 | 16,391.6 | 6,013.5 | 2.73× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,610.0 | 590.0 | 2.73× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 997.3 | 365.4 | 2.73× faster |
| eye | 2 × 2 | 632.0 | 231.4 | 2.73× faster |
| Output reuse: right shift | 8 × 3, int64 | 459.2 | 167.9 | 2.73× faster |
| Array method: any | 3 elements | 695.8 | 254.2 | 2.74× faster |
| 2D vector unary plus | pre-existing rows | 235.6 | 86.0 | 2.74× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 1,350.0 | 2.74× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,056.5 | 385.1 | 2.74× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,200.0 | 2.75× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,100.0 | 400.0 | 2.75× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,980.1 | 720.0 | 2.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 799.9 | 2.75× faster |
| Output reuse: positive | 512 × 3, float64 | 735.7 | 266.7 | 2.76× faster |
| Output reuse: greater | 8 × 3, float64 | 464.1 | 167.9 | 2.76× faster |
| transpose | 16 × 64 | 291.3 | 105.3 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 1,300.5 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,050.5 | 4,700.0 | 2.78× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 900.0 | 2.78× faster |
| unravel index | 3 elements | 466.3 | 167.6 | 2.78× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,850.5 | 2,100.0 | 2.79× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.5 | 1,400.0 | 2.79× faster |
| 2D vector negation | pre-existing rows | 218.4 | 78.3 | 2.79× faster |
| Arguments: interp period | 512 elements | 8,061.9 | 2,888.2 | 2.79× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,750.5 | 6,000.0 | 2.79× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,480.8 | 1,244.1 | 2.80× faster |
| where(condition): 2d | 512 × 2 | 3,820.1 | 1,365.1 | 2.80× faster |
| unravel index | 1,024 elements | 1,757.5 | 628.0 | 2.80× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,250.0 | 800.0 | 2.81× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,200.0 | 2,200.0 | 2.82× faster |
| diag | 3 elements | 727.4 | 258.1 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.5 | 1,100.0 | 2.82× faster |
| array equiv | 3 elements | 955.9 | 338.7 | 2.82× faster |
| sinh | 1,024 elements | 5,855.5 | 2,070.5 | 2.83× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,076.3 | 380.3 | 2.83× faster |
| Output reuse: sinh | 512 × 3, float64 | 8,556.2 | 3,021.6 | 2.83× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,800.0 | 2,400.0 | 2.83× faster |
| Output reuse: sin | 512 × 3, float64 | 5,816.1 | 2,049.0 | 2.84× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,300.0 | 2.85× faster |
| Arguments: ones like shape | 8 × 3, float64 | 760.3 | 266.6 | 2.85× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,466.2 | 513.5 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 538.2 | 187.6 | 2.87× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,450.5 | 1,200.0 | 2.88× faster |
| full like | 1,024 elements | 729.9 | 253.2 | 2.88× faster |
| array equal | 1,024 elements | 965.8 | 334.8 | 2.88× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,000.5 | 4,500.0 | 2.89× faster |
| all | 1,024 elements | 1,112.3 | 383.6 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,800.0 | 2,000.0 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,800.0 | 2,000.0 | 2.90× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,700.5 | 1,600.0 | 2.94× faster |
| random.randint | 1,024 elements | 7,956.4 | 2,706.3 | 2.94× faster |
| vstack | 3 elements | 1,143.3 | 388.2 | 2.95× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,600.0 | 1,900.0 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,900.0 | 2,000.0 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,900.0 | 2,000.0 | 2.95× faster |
| 3D vector negation | pre-existing rows | 239.6 | 81.2 | 2.95× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,200.0 | 2,100.0 | 2.95× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,200.5 | 2,100.0 | 2.95× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,250.0 | 1,100.0 | 2.95× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,550.0 | 1,200.0 | 2.96× faster |
| eye | 32 × 32 | 854.5 | 288.8 | 2.96× faster |
| Output reuse: right shift | 512 × 3, int64 | 819.5 | 276.5 | 2.96× faster |
| squared distance | 1,024 elements | 1,096.6 | 367.9 | 2.98× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,300.0 | 4,450.0 | 2.99× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 1,975.0 | 660.0 | 2.99× faster |
| fliplr | 1,024 elements | 244.3 | 81.6 | 2.99× faster |
| Arguments: searchsorted right | 8 elements | 651.6 | 217.3 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,000.0 | 2,000.5 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,450.0 | 2,150.5 | 3.00× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,925.3 | 641.9 | 3.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,600.0 | 2,200.0 | 3.00× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,066.5 | 355.5 | 3.00× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,807.1 | 602.3 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,600.0 | 1,850.5 | 3.03× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,750.0 | 1,900.0 | 3.03× faster |
| divmod | 3 elements | 506.5 | 167.3 | 3.03× faster |
| trace | 1 × 3 | 674.5 | 222.5 | 3.03× faster |
| trace | 32 × 32 | 704.7 | 232.4 | 3.03× faster |
| Output reuse: stack | 8 × 3, float64 | 1,471.3 | 483.9 | 3.04× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,150.0 | 3.04× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,050.5 | 1,000.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,500.0 | 1,800.0 | 3.06× faster |
| sort | 3 elements, non-monotonic | 507.9 | 166.2 | 3.06× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,584.8 | 518.4 | 3.06× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,450.0 | 800.0 | 3.06× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 4,900.0 | 1,600.0 | 3.06× faster |
| ones | 1,024 elements | 691.3 | 225.7 | 3.06× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 938.1 | 306.1 | 3.06× faster |
| fliplr | 3 elements | 249.2 | 81.1 | 3.07× faster |
| Output reuse: clip | 8 × 3, float64 | 1,244.2 | 404.9 | 3.07× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,850.0 | 1,900.0 | 3.08× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,250.0 | 4,300.0 | 3.08× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,550.5 | 1,800.5 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,700.5 | 1,200.0 | 3.08× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| Array method: sum | 1,024 elements | 485.1 | 156.9 | 3.09× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,050.5 | 1,950.0 | 3.10× faster |
| reshape | 3 elements | 494.0 | 159.2 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,600.0 | 1,800.0 | 3.11× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,590.0 | 510.0 | 3.12× faster |
| stack | 1,024 elements | 1,584.5 | 507.8 | 3.12× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 356.7 | 114.3 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 800.0 | 3.12× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,450.5 | 1,100.0 | 3.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 700.0 | 3.14× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,600.0 | 2,100.0 | 3.14× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,100.1 | 350.0 | 3.14× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,300.0 | 2,000.0 | 3.15× faster |
| positive | 1,024 elements | 550.6 | 174.7 | 3.15× faster |
| nanmin | 1,024 elements, finite/NaN | 1,631.4 | 515.8 | 3.16× faster |
| random.rand | 3 elements | 340.2 | 107.5 | 3.16× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| nanmax | 1,024 elements, finite/NaN | 1,647.7 | 517.8 | 3.18× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,856.3 | 582.6 | 3.19× faster |
| diff | 1,024 elements | 1,487.5 | 466.3 | 3.19× faster |
| outer | 1,024 elements | 6,138.4 | 1,910.8 | 3.21× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 10,300.0 | 3,200.0 | 3.22× faster |
| Output reuse: sum | 512 × 3, float64 | 4,720.0 | 1,466.4 | 3.22× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| matmul | 3 elements | 401.3 | 124.3 | 3.23× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,400.0 | 1,050.0 | 3.24× faster |
| Array protocol: repr | 1,024 int64 elements | 17,575.1 | 5,419.8 | 3.24× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,200.0 | 3.25× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 868.9 | 266.6 | 3.26× faster |
| broadcast arrays | 3 elements | 837.7 | 256.6 | 3.26× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| Output reuse: std | 512 × 3, float64 | 13,868.7 | 4,226.3 | 3.28× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,950.5 | 1,200.0 | 3.29× faster |
| Array protocol: iter | 3 int64 elements | 409.6 | 124.4 | 3.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,600.0 | 1,700.0 | 3.29× faster |
| sin | 1,024 elements | 4,502.6 | 1,365.2 | 3.30× faster |
| array equal | 3 elements | 762.0 | 230.4 | 3.31× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,790.1 | 540.0 | 3.31× faster |
| Arguments: searchsorted right | 512 elements | 691.2 | 207.4 | 3.33× faster |
| Output reuse: argmin | 8 × 3, float64 | 691.2 | 207.4 | 3.33× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 1,050.0 | 3.33× faster |
| Output reuse: argmax | 8 × 3, float64 | 691.2 | 207.3 | 3.33× faster |
| Arguments: index tuple | 8 × 3, float64 | 923.2 | 276.5 | 3.34× faster |
| linspace: dtype=float64 | 512 samples | 2,860.1 | 855.0 | 3.35× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 760.2 | 227.1 | 3.35× faster |
| Arguments: full like shape | 8 × 3, float64 | 760.3 | 227.1 | 3.35× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,350.0 | 1,000.0 | 3.35× faster |
| int64 | scalar 1,024 | 207.2 | 61.8 | 3.35× faster |
| cumprod | 1,024 elements | 3,623.9 | 1,080.8 | 3.35× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,727.9 | 513.5 | 3.36× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.5 | 1,300.0 | 3.38× faster |
| flatnonzero | 3 elements | 708.6 | 209.2 | 3.39× faster |
| argmax | 1,024 elements | 923.8 | 272.0 | 3.40× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 1,500.0 | 3.40× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,670.1 | 490.0 | 3.41× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,570.0 | 460.0 | 3.41× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,880.0 | 550.0 | 3.42× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 4,800.0 | 1,400.0 | 3.43× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,218.3 | 4,142.3 | 3.43× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,580.0 | 460.1 | 3.43× faster |
| transpose | 1 × 3 | 309.1 | 89.5 | 3.45× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 720.8 | 207.4 | 3.48× faster |
| intp | scalar 3 | 215.6 | 61.8 | 3.49× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,780.0 | 510.0 | 3.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| isneginf | 1,024 elements | 1,040.5 | 297.2 | 3.50× faster |
| stack | 3 elements | 1,148.1 | 326.4 | 3.52× faster |
| Array method: sum | 3 elements | 335.0 | 94.9 | 3.53× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,600.0 | 1,300.0 | 3.54× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 465.7 | 131.4 | 3.54× faster |
| ravel multi index | 3 elements | 568.2 | 160.2 | 3.55× faster |
| intp | scalar 1,024 | 220.6 | 61.8 | 3.57× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 476.9 | 133.6 | 3.57× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,000.0 | 1,400.0 | 3.57× faster |
| vecdot | 3 elements | 341.2 | 95.4 | 3.58× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 950.0 | 3.58× faster |
| Output reuse: radians | 512 × 3, float64 | 1,698.4 | 474.0 | 3.58× faster |
| 2D vector addition | indexed row, tuple as left operand | 474.9 | 132.5 | 3.58× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,510.0 | 420.0 | 3.60× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 463.6 | 128.9 | 3.60× faster |
| 3D vector addition | indexed row, tuple as right operand | 488.3 | 135.7 | 3.60× faster |
| matmul | 1,024 elements | 728.1 | 202.3 | 3.60× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,539.1 | 4,033.7 | 3.60× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,700.0 | 1,300.0 | 3.62× faster |
| integer true divide | 3 elements, int64 | 428.8 | 118.5 | 3.62× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,588.5 | 2,093.4 | 3.62× faster |
| linspace: dtype=int64 | 512 samples | 3,445.0 | 950.0 | 3.63× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 478.3 | 131.8 | 3.63× faster |
| diff | 3 elements | 1,285.7 | 353.1 | 3.64× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,100.0 | 1,400.0 | 3.64× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 481.8 | 131.9 | 3.65× faster |
| distance | 1,024 elements | 1,426.4 | 390.4 | 3.65× faster |
| nonzero | 1,024 elements | 2,053.2 | 561.8 | 3.65× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 489.5 | 133.9 | 3.66× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 480.7 | 131.4 | 3.66× faster |
| 3D vector addition | indexed row, tuple as left operand | 489.3 | 133.7 | 3.66× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 489.6 | 133.7 | 3.66× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,489.8 | 1,496.0 | 3.67× faster |
| 2D vector addition | indexed row, tuple as right operand | 476.9 | 129.9 | 3.67× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,350.5 | 2,000.0 | 3.68× faster |
| Arguments: std correction | 512 × 3, float64 | 14,708.0 | 3,984.4 | 3.69× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 479.7 | 129.9 | 3.69× faster |
| moveaxis | 1 × 3 | 1,865.3 | 504.9 | 3.69× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 475.5 | 128.6 | 3.70× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,431.8 | 385.1 | 3.72× faster |
| ones like | 1,024 elements | 876.3 | 234.9 | 3.73× faster |
| deg2rad | 1,024 elements | 1,007.7 | 270.1 | 3.73× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 492.0 | 131.5 | 3.74× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,310.0 | 350.0 | 3.74× faster |
| broadcast shapes | 3 elements | 849.1 | 226.5 | 3.75× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,000.0 | 3,200.0 | 3.75× faster |
| Array method: any | 1,024 elements | 789.2 | 210.2 | 3.75× faster |
| radians | 1,024 elements | 1,011.4 | 269.0 | 3.76× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 495.9 | 131.4 | 3.77× faster |
| 2D vector subtraction | existing row, tuple as left operand | 400.8 | 106.2 | 3.77× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 1,850.0 | 490.0 | 3.78× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| linspace: retstep=True | 512 samples | 2,650.1 | 700.1 | 3.79× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,460.8 | 913.3 | 3.79× faster |
| Arguments: index range | 8 × 3, float64 | 1,461.3 | 385.1 | 3.79× faster |
| identity | 32 × 32 | 1,287.7 | 338.7 | 3.80× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,058.4 | 1,066.5 | 3.81× faster |
| ix  | 1,024 elements | 1,523.0 | 399.6 | 3.81× faster |
| where | 3 elements | 438.3 | 114.5 | 3.83× faster |
| linspace: dtype=bool | 512 samples | 3,145.1 | 820.0 | 3.84× faster |
| broadcast arrays | 1,024 elements | 850.1 | 221.5 | 3.84× faster |
| meshgrid | two 32-element vectors | 7,126.4 | 1,852.9 | 3.85× faster |
| where | 1,024 elements | 975.6 | 253.2 | 3.85× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,010.9 | 1,816.9 | 3.86× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 384.9 | 99.5 | 3.87× faster |
| rollaxis | 16 × 64 | 476.2 | 123.1 | 3.87× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,076.3 | 276.5 | 3.89× faster |
| expand dims | 3 elements | 1,107.2 | 284.3 | 3.89× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| around | 1,024 elements | 781.3 | 199.3 | 3.92× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,530.0 | 390.0 | 3.92× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,278.6 | 325.9 | 3.92× faster |
| moveaxis | 16 × 64 | 1,873.7 | 476.2 | 3.93× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,162.1 | 1,056.6 | 3.94× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 392.6 | 99.3 | 3.95× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 399.7 | 101.0 | 3.96× faster |
| 2D vector addition | existing row, tuple as left operand | 392.2 | 99.0 | 3.96× faster |
| flatnonzero | 1,024 elements | 2,357.3 | 593.9 | 3.97× faster |
| frombuffer.offset | 1,024 elements | 386.2 | 96.9 | 3.99× faster |
| ix  | 3 elements | 1,514.9 | 378.9 | 4.00× faster |
| zeros like: dtype=bool | 8 elements | 720.0 | 180.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,200.0 | 1,300.0 | 4.00× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,093.4 | 523.3 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.5 | 900.0 | 4.00× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 389.3 | 96.8 | 4.02× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,194.8 | 296.2 | 4.03× faster |
| frombuffer.offset | 3 elements | 389.2 | 96.4 | 4.04× faster |
| 2D vector addition | existing row, tuple as right operand | 394.4 | 97.6 | 4.04× faster |
| 3D vector addition | existing row, tuple as left operand | 409.5 | 101.0 | 4.05× faster |
| hstack | 1,024 elements | 1,259.7 | 310.2 | 4.06× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 405.3 | 99.3 | 4.08× faster |
| Array method: all | 3 elements | 556.1 | 136.1 | 4.09× faster |
| Array protocol: reversed | 1,024 int64 elements | 20,184.4 | 4,929.9 | 4.09× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,063.7 | 503.6 | 4.10× faster |
| integer divide | 3 elements, int64 | 458.2 | 111.8 | 4.10× faster |
| 2D vector subtraction | existing row, tuple as right operand | 401.8 | 98.0 | 4.10× faster |
| Output reuse: logical xor | 8 × 3, float64 | 809.8 | 197.5 | 4.10× faster |
| zeros like: dtype=bool | 512 elements | 760.0 | 185.0 | 4.11× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 401.2 | 97.6 | 4.11× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,480.0 | 360.0 | 4.11× faster |
| Output reuse: var | 512 × 3, float64 | 12,673.9 | 3,070.9 | 4.13× faster |
| Output reuse: mean | 512 × 3, float64 | 6,087.6 | 1,471.3 | 4.14× faster |
| integer operator.matmul | 3 elements, int64 | 451.4 | 109.0 | 4.14× faster |
| take | 3 elements | 632.5 | 152.3 | 4.15× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 415.6 | 100.0 | 4.16× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 416.1 | 100.0 | 4.16× faster |
| zeros like: dtype=float | 8 elements | 710.1 | 170.0 | 4.18× faster |
| inner | 1,024 elements | 746.7 | 178.5 | 4.18× faster |
| 3D vector subtraction | existing row, tuple as left operand | 410.7 | 98.0 | 4.19× faster |
| interp | 3 elements | 458.4 | 109.3 | 4.19× faster |
| Output reuse: amax | 512 × 3, float64 | 7,168.9 | 1,708.3 | 4.20× faster |
| zeros like: dtype=int | 8 elements | 715.0 | 170.0 | 4.21× faster |
| Array protocol: iter | 1,024 int64 elements | 20,400.9 | 4,848.2 | 4.21× faster |
| 3D vector addition | existing row, tuple as right operand | 417.8 | 99.2 | 4.21× faster |
| identity | 2 × 2 | 1,061.2 | 251.2 | 4.22× faster |
| unique: return index | 512 elements | 7,315.1 | 1,730.0 | 4.23× faster |
| 3D vector subtraction | existing row, tuple as right operand | 417.4 | 98.7 | 4.23× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,629.3 | 385.2 | 4.23× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 4,892.8 | 1,155.3 | 4.24× faster |
| inner | 3 elements | 397.6 | 93.5 | 4.25× faster |
| bincount | 1,024 elements | 1,136.9 | 266.0 | 4.27× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,520.0 | 819.5 | 4.30× faster |
| ptp | 1,024 elements | 1,342.1 | 312.0 | 4.30× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,900.0 | 2,300.0 | 4.30× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,980.0 | 460.0 | 4.30× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,328.1 | 306.1 | 4.34× faster |
| repeat | 3 elements | 567.7 | 130.6 | 4.35× faster |
| cumsum | 1,024 elements | 3,706.4 | 852.5 | 4.35× faster |
| Arguments: var correction | 512 × 3, float64 | 13,913.1 | 3,194.4 | 4.36× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 4,996.4 | 1,145.4 | 4.36× faster |
| broadcast shapes | 1,024 elements | 893.6 | 204.7 | 4.37× faster |
| interp | 1,024 elements | 2,974.5 | 680.9 | 4.37× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,450.0 | 560.0 | 4.38× faster |
| isposinf | 1,024 elements | 1,308.0 | 297.7 | 4.39× faster |
| operator.matmul | 3 elements | 371.9 | 84.6 | 4.40× faster |
| zeros like: dtype=int | 512 elements | 880.0 | 200.0 | 4.40× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,981.3 | 3,150.0 | 4.44× faster |
| rad2deg | 1,024 elements | 1,009.8 | 227.2 | 4.44× faster |
| Output reuse: prod | 512 × 3, float64 | 3,742.4 | 839.3 | 4.46× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 650.0 | 4.46× faster |
| degrees | 1,024 elements | 1,005.6 | 225.0 | 4.47× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,700.0 | 380.0 | 4.47× faster |
| expand dims | 1,024 elements | 1,090.4 | 243.3 | 4.48× faster |
| linspace: endpoint=False | 512 samples | 2,465.0 | 550.0 | 4.48× faster |
| full like | 3 elements | 521.2 | 116.2 | 4.49× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,570.0 | 350.0 | 4.49× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,001.0 | 3,115.4 | 4.49× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,900.0 | 2,200.0 | 4.50× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,200.0 | 2,700.0 | 4.52× faster |
| 2D vector cross product | pre-existing rows | 302.4 | 66.9 | 4.52× faster |
| integer operator.true divide | 3 elements, int64 | 502.5 | 111.1 | 4.52× faster |
| dot | 1,024 elements | 650.9 | 142.8 | 4.56× faster |
| zeros like: dtype=float | 512 elements | 870.0 | 190.0 | 4.58× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,400.0 | 2,700.0 | 4.59× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 920.0 | 200.0 | 4.60× faster |
| round | 1,024 elements | 802.9 | 174.5 | 4.60× faster |
| clip | 1,024 elements | 1,482.2 | 320.8 | 4.62× faster |
| broadcast to | 1,024 elements | 1,510.7 | 326.9 | 4.62× faster |
| rollaxis | 1 × 3 | 486.1 | 104.8 | 4.64× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,492.9 | 967.8 | 4.64× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,382.4 | 296.3 | 4.67× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,205.5 | 6,010.2 | 4.69× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,344.5 | 923.3 | 4.71× faster |
| 2D vector dot product | pre-existing rows | 314.9 | 66.5 | 4.74× faster |
| array split | 1,024 elements | 4,071.8 | 859.0 | 4.74× faster |
| Output reuse: logical or | 8 × 3, float64 | 869.0 | 182.7 | 4.76× faster |
| interp.unordered | 3 elements | 463.4 | 97.4 | 4.76× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 28,410.5 | 5,970.1 | 4.76× faster |
| 3D vector dot product | pre-existing rows | 320.9 | 67.4 | 4.76× faster |
| full | 3 elements | 416.9 | 87.5 | 4.76× faster |
| squared length | 1,024 elements | 709.4 | 148.5 | 4.78× faster |
| operator.matmul | 1,024 elements | 734.8 | 153.8 | 4.78× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,699.9 | 1,402.2 | 4.78× faster |
| array | 1,024 elements | 16,288.9 | 3,392.7 | 4.80× faster |
| split | 3 elements | 3,946.2 | 821.9 | 4.80× faster |
| dot | 3 elements | 317.4 | 66.1 | 4.80× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 25,690.4 | 5,320.1 | 4.83× faster |
| split | 1,024 elements | 4,512.9 | 931.7 | 4.84× faster |
| Array method: mean | 1,024 elements | 1,450.9 | 295.7 | 4.91× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,110.0 | 430.0 | 4.91× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,015.0 | 410.0 | 4.91× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,708.3 | 345.6 | 4.94× faster |
| Output reuse: logical and | 8 × 3, float64 | 952.9 | 192.6 | 4.95× faster |
| meshgrid | two 3-element vectors | 6,522.1 | 1,314.4 | 4.96× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 1,985.0 | 400.0 | 4.96× faster |
| argwhere | 1,024 elements | 3,123.9 | 627.6 | 4.98× faster |
| Output reuse: amin | 512 × 3, float64 | 7,159.0 | 1,421.9 | 5.03× faster |
| array split | 3 elements | 3,525.9 | 699.2 | 5.04× faster |
| Output reuse: sum | 8 × 3, float64 | 1,150.3 | 227.1 | 5.07× faster |
| Output reuse: isneginf | 8 × 3, float64 | 804.8 | 158.0 | 5.09× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,466.2 | 286.4 | 5.12× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 26,400.5 | 5,110.1 | 5.17× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,603.3 | 1,461.4 | 5.20× faster |
| squared length | 3 elements | 348.8 | 67.0 | 5.21× faster |
| random.uniform | 3 elements | 933.0 | 178.8 | 5.22× faster |
| Output reuse: prod | 8 × 3, float64 | 1,086.2 | 207.4 | 5.24× faster |
| amin | 1,024 elements | 926.2 | 176.4 | 5.25× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 2,785.0 | 530.1 | 5.25× faster |
| vector norm: ord=1, axis=0 | 8 elements | 950.0 | 180.0 | 5.28× faster |
| Array method: mean | 3 elements | 1,313.4 | 248.7 | 5.28× faster |
| broadcast to | 3 elements | 1,533.0 | 288.8 | 5.31× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,155.3 | 217.2 | 5.32× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,290.0 | 430.0 | 5.33× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,586.9 | 483.9 | 5.35× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,561.7 | 849.2 | 5.37× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,159.1 | 957.8 | 5.39× faster |
| amax | 1,024 elements | 958.0 | 176.0 | 5.44× faster |
| std | 1,024 elements | 5,365.5 | 984.6 | 5.45× faster |
| determinant | 32 × 32 | 5,295.2 | 969.4 | 5.46× faster |
| argmin | 1,024 elements | 967.3 | 177.0 | 5.46× faster |
| linalg.det | 32 × 32 | 6,112.0 | 1,118.3 | 5.47× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,428.7 | 809.7 | 5.47× faster |
| Arguments: index memoryview | 8 × 3, float64 | 918.2 | 167.8 | 5.47× faster |
| Output reuse: nansum | 512 × 3, float64 | 5,964.2 | 1,086.2 | 5.49× faster |
| Output reuse: all | 8 × 3, float64 | 1,145.4 | 207.3 | 5.53× faster |
| 3D vector squared length | pre-existing rows | 356.7 | 64.5 | 5.53× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,100.0 | 1,100.0 | 5.55× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,200.0 | 1,100.0 | 5.64× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,200.0 | 1,100.0 | 5.64× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,200.0 | 1,100.0 | 5.64× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,673.7 | 296.3 | 5.65× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,130.1 | 200.0 | 5.65× faster |
| 2D vector squared length | pre-existing rows | 359.6 | 63.6 | 5.65× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,698.3 | 296.2 | 5.73× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,276.0 | 395.0 | 5.76× faster |
| around | 3 elements | 671.1 | 115.7 | 5.80× faster |
| Output reuse: any | 8 × 3, float64 | 1,160.2 | 197.5 | 5.87× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,900.0 | 1,000.0 | 5.90× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,500.0 | 1,100.0 | 5.91× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 1,100.0 | 5.91× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 8,720.1 | 1,475.0 | 5.91× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,425.1 | 410.0 | 5.91× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 6,492.0 | 1,096.1 | 5.92× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 8,920.1 | 1,500.0 | 5.95× faster |
| Arguments: unique options | 512 elements | 14,094.9 | 2,369.9 | 5.95× faster |
| Array protocol: contains | 1,024 int64 elements | 1,035.8 | 173.6 | 5.97× faster |
| unique: return index, return counts, return inverse | 512 elements | 14,485.3 | 2,420.0 | 5.99× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 8,680.1 | 1,450.0 | 5.99× faster |
| searchsorted | 3 elements | 559.8 | 93.5 | 5.99× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,600.0 | 1,100.0 | 6.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.0 | 1,100.0 | 6.00× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,140.0 | 190.0 | 6.00× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,125.7 | 187.6 | 6.00× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,693.4 | 281.4 | 6.02× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,300.1 | 380.0 | 6.05× faster |
| diagflat | 32 elements | 2,308.4 | 379.3 | 6.09× faster |
| hstack | 3 elements | 820.9 | 134.6 | 6.10× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,340.0 | 380.0 | 6.16× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,600.0 | 900.0 | 6.22× faster |
| isneginf | 3 elements | 739.8 | 118.7 | 6.23× faster |
| unique with inverse indices | 512 elements, float64, reversed | 10,650.0 | 1,700.0 | 6.26× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,300.0 | 1,000.0 | 6.30× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,535.1 | 400.0 | 6.34× faster |
| ones | 3 elements | 498.2 | 78.4 | 6.35× faster |
| unique: return index | 8 elements | 2,415.1 | 380.0 | 6.36× faster |
| sum | 1,024 elements | 990.9 | 155.6 | 6.37× faster |
| Output reuse: amin | 8 × 3, float64 | 1,387.3 | 217.2 | 6.39× faster |
| isclose | 1,024 elements | 9,469.4 | 1,482.5 | 6.39× faster |
| Output reuse: amax | 8 × 3, float64 | 1,397.2 | 217.3 | 6.43× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,800.5 | 900.0 | 6.45× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,900.0 | 900.0 | 6.56× faster |
| argmax | 3 elements | 793.7 | 120.7 | 6.58× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,624.2 | 246.8 | 6.58× faster |
| linspace: dtype=int64 | 8 samples | 2,840.1 | 430.0 | 6.60× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 12,010.3 | 1,815.0 | 6.62× faster |
| argmin | 3 elements | 682.9 | 102.9 | 6.64× faster |
| ravel multi index | 1,024 elements | 3,563.5 | 535.1 | 6.66× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 10,700.0 | 1,600.0 | 6.69× faster |
| linspace: dtype=float64 | 8 samples | 2,495.0 | 370.0 | 6.74× faster |
| zeros like | 1,024 elements | 806.9 | 119.5 | 6.75× faster |
| ones like | 3 elements | 649.3 | 95.9 | 6.77× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,100.0 | 900.0 | 6.78× faster |
| diagflat | 3 elements | 2,084.9 | 307.1 | 6.79× faster |
| outer | 3 elements | 1,055.8 | 154.3 | 6.84× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,086.2 | 158.0 | 6.87× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 800.0 | 6.88× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,200.0 | 900.0 | 6.89× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,300.0 | 900.0 | 7.00× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,387.3 | 197.5 | 7.02× faster |
| linspace: dtype=bool | 8 samples | 2,670.0 | 380.1 | 7.02× faster |
| linspace: retstep=True | 8 samples | 2,290.0 | 325.0 | 7.05× faster |
| argsort | 3 elements, non-monotonic | 780.8 | 109.8 | 7.11× faster |
| tile | 1,024 elements | 2,041.8 | 285.3 | 7.16× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,555.3 | 217.3 | 7.16× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,750.0 | 800.0 | 7.19× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,750.0 | 800.0 | 7.19× faster |
| linspace | 1,024 elements | 2,749.9 | 382.0 | 7.20× faster |
| round | 3 elements | 634.2 | 87.8 | 7.22× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,800.0 | 800.0 | 7.25× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,800.0 | 800.0 | 7.25× faster |
| linspace: array endpoints, axis=1 | 512 samples | 10,565.1 | 1,450.0 | 7.29× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,663.9 | 227.1 | 7.33× faster |
| ptp | 3 elements | 1,163.6 | 158.7 | 7.33× faster |
| linspace: endpoint=False | 8 samples | 2,130.0 | 290.0 | 7.34× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 2,865.1 | 380.0 | 7.54× faster |
| allclose | 1,024 elements | 10,553.9 | 1,383.1 | 7.63× faster |
| zeros like | 3 elements | 606.0 | 78.6 | 7.71× faster |
| any | 1,024 elements | 1,210.6 | 156.3 | 7.75× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,200.0 | 800.0 | 7.75× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 22,705.5 | 2,920.1 | 7.78× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,846.5 | 237.0 | 7.79× faster |
| interp.unordered | 1,024 elements | 34,972.9 | 4,424.9 | 7.90× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,649.0 | 207.3 | 7.95× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,400.0 | 800.0 | 8.00× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,000.0 | 250.0 | 8.00× faster |
| mean | 1,024 elements | 1,701.1 | 212.6 | 8.00× faster |
| Arguments: interp period | 8 elements | 5,001.1 | 622.1 | 8.04× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,668.7 | 207.3 | 8.05× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,300.5 | 900.0 | 8.11× faster |
| any | 3 elements | 1,088.4 | 133.5 | 8.15× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,465.5 | 2,970.0 | 8.24× faster |
| 2D vector squared distance | pre-existing rows | 560.9 | 68.0 | 8.25× faster |
| 3D vector squared distance | pre-existing rows | 564.4 | 67.8 | 8.32× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,000.0 | 240.0 | 8.33× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 24,635.4 | 2,955.1 | 8.34× faster |
| squared distance | 3 elements | 557.4 | 66.5 | 8.38× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,775.5 | 2,940.0 | 8.43× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,440.0 | 170.0 | 8.47× faster |
| nansum | 1,024 elements, finite/NaN | 3,909.6 | 461.4 | 8.47× faster |
| amax | 3 elements | 842.1 | 99.0 | 8.51× faster |
| cumprod | 3 elements | 855.1 | 100.4 | 8.52× faster |
| indices | 2 × 2 | 1,549.8 | 181.5 | 8.54× faster |
| amin | 3 elements | 845.5 | 99.0 | 8.54× faster |
| cumsum | 3 elements | 957.4 | 111.8 | 8.56× faster |
| isposinf | 3 elements | 970.2 | 112.7 | 8.61× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,870.5 | 2,990.1 | 8.65× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,280.5 | 2,960.1 | 8.88× faster |
| prod | 3 elements | 931.2 | 104.8 | 8.89× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,400.5 | 2,960.1 | 8.92× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 26,415.4 | 2,940.0 | 8.98× faster |
| sum | 3 elements | 921.8 | 102.2 | 9.02× faster |
| interp.periodic | 3 elements | 4,855.6 | 537.0 | 9.04× faster |
| Output reuse: mean | 8 × 3, float64 | 2,053.9 | 227.1 | 9.04× faster |
| Output reuse: any | 512 × 3, float64 | 4,157.2 | 454.3 | 9.15× faster |
| clip | 3 elements | 1,183.5 | 128.5 | 9.21× faster |
| fabs | 1,024 elements | 1,800.5 | 193.9 | 9.29× faster |
| cross | 1,024 × 3 | 13,779.1 | 1,471.1 | 9.37× faster |
| linalg.norm | 3 elements | 681.2 | 72.0 | 9.46× faster |
| 2D vector length (norm) | pre-existing rows | 698.5 | 73.4 | 9.52× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,730.1 | 180.0 | 9.61× faster |
| 3D vector length (norm) | pre-existing rows | 701.4 | 72.6 | 9.66× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 16,601.3 | 1,706.6 | 9.73× faster |
| 2D vector distance | pre-existing rows | 959.7 | 95.9 | 10.01× faster |
| Output reuse: all | 512 × 3, float64 | 4,255.9 | 424.6 | 10.02× faster |
| distance | 3 elements | 942.7 | 93.7 | 10.06× faster |
| roll | 1,024 elements | 4,042.6 | 399.1 | 10.13× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,071.0 | 296.2 | 10.37× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,250.2 | 690.1 | 10.51× faster |
| 3D vector distance | pre-existing rows | 1,031.5 | 95.8 | 10.77× faster |
| all | 3 elements | 1,022.7 | 93.9 | 10.89× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,389.6 | 217.2 | 11.00× faster |
| sort | 1,024 elements, non-monotonic, repeated | 15,807.1 | 1,386.1 | 11.40× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 56,751.0 | 4,950.5 | 11.46× faster |
| nansum | 3 elements, finite/NaN | 2,093.3 | 182.5 | 11.47× faster |
| random.randint | 3 elements | 2,331.4 | 201.6 | 11.56× faster |
| Output reuse: std | 8 × 3, float64 | 4,695.3 | 404.8 | 11.60× faster |
| linalg.det | 3 × 3 | 1,347.5 | 110.9 | 12.15× faster |
| mean | 3 elements | 1,555.2 | 127.6 | 12.19× faster |
| normalize | 3 elements | 1,041.4 | 83.8 | 12.43× faster |
| determinant | 3 × 3 | 1,308.3 | 104.7 | 12.50× faster |
| 3D vector normalization | pre-existing rows | 1,085.0 | 85.8 | 12.65× faster |
| unique: return counts | 8 elements | 4,390.1 | 340.0 | 12.91× faster |
| 2D vector normalization | pre-existing rows | 1,093.4 | 84.1 | 13.00× faster |
| linspace | 3 elements | 2,155.9 | 165.3 | 13.04× faster |
| Arguments: unique equal nan | 8 elements | 4,265.5 | 325.8 | 13.09× faster |
| Output reuse: var | 8 × 3, float64 | 5,011.3 | 375.3 | 13.35× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 27,480.5 | 2,050.1 | 13.40× faster |
| Arguments: unique options | 8 elements | 7,578.2 | 553.0 | 13.70× faster |
| nanmax | 3 elements, finite/NaN | 1,552.8 | 113.2 | 13.72× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 29,615.5 | 2,155.1 | 13.74× faster |
| argwhere | 3 elements | 1,428.7 | 101.9 | 14.02× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,730.2 | 480.0 | 14.02× faster |
| roll | 3 elements | 3,763.2 | 267.5 | 14.07× faster |
| tile | 3 elements | 1,819.8 | 127.1 | 14.32× faster |
| Array protocol: contains | 3 int64 elements | 859.0 | 59.1 | 14.53× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 29,975.5 | 2,060.1 | 14.55× faster |
| Arguments: var ddof | 8 × 3, float64 | 4,769.1 | 325.8 | 14.64× faster |
| Arguments: std ddof | 8 × 3, float64 | 4,917.2 | 325.8 | 15.09× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,560.2 | 500.0 | 15.12× faster |
| Arguments: var correction | 8 × 3, float64 | 4,665.4 | 306.1 | 15.24× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,075.5 | 1,825.1 | 15.38× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,215.4 | 1,680.0 | 15.60× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,445.5 | 1,680.1 | 15.74× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,581.4 | 286.4 | 16.00× faster |
| mean function: out | 512 × 4 × 3, float64 | 26,690.5 | 1,660.1 | 16.08× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,129.4 | 316.0 | 16.23× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 26,840.5 | 1,650.0 | 16.27× faster |
| nanmin | 3 elements, finite/NaN | 1,569.6 | 95.4 | 16.45× faster |
| Arguments: std correction | 8 × 3, float64 | 5,228.1 | 306.1 | 17.08× faster |
| Output reuse: ptp | 512 × 3, float64 | 13,641.6 | 710.9 | 19.19× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,795.4 | 1,250.0 | 19.84× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 24,940.4 | 1,240.0 | 20.11× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,500.4 | 1,220.0 | 20.90× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,595.4 | 1,220.0 | 20.98× faster |
| std | 3 elements | 4,675.6 | 220.1 | 21.24× faster |
| unique | 3 elements | 4,161.5 | 181.2 | 22.97× faster |
| unique: axis=0, return counts | 512 × 2 | 126,837.3 | 4,250.0 | 29.84× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,249.5 | 553.0 | 31.19× faster |
| unique: axis=0, return index | 8 × 2 | 13,630.3 | 430.0 | 31.70× faster |
| isclose | 3 elements | 7,674.3 | 227.5 | 33.73× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,455.4 | 650.0 | 34.55× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 136,252.5 | 3,890.1 | 35.03× faster |
| unique: axis=0, return counts | 8 × 2 | 15,470.3 | 440.0 | 35.16× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 178,221.9 | 4,581.8 | 38.90× faster |
| unique: axis=0, return index | 512 × 2 | 133,027.4 | 3,300.0 | 40.31× faster |
| allclose | 3 elements | 8,767.2 | 121.6 | 72.10× faster |
| cross | 3 elements | 9,852.8 | 87.8 | 112.22× faster |
| 3D vector cross product | pre-existing rows | 9,986.5 | 86.6 | 115.32× faster |
| Array protocol: repr | 3 int64 elements | 11,881.7 | 95.6 | 124.29× faster |
| coplanar | 4 points | 12,048.8 | 45.1 | 267.16× faster |
| coplanar | 1,024 points | 625,046.6 | 924.7 | 675.95× faster |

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

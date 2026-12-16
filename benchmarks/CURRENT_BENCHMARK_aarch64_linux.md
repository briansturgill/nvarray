# nvarray full benchmark (aarch64, linux)

**2026-12-16 01:41 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **2.29× faster** · Average nvarray vs NumPy: **3.91× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 3 elements | 66.5 | 68.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 67.0 | 69.0 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 66.5 | 68.0 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 67.0 | 68.0 | 1.01× slower |
| Array protocol: len | 3 int64 elements | 53.4 | 53.4 | same speed |
| Array protocol: len | 1,024 int64 elements | 53.5 | 53.5 | same speed |
| Array method: tolist | 3 elements | 127.9 | 126.3 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 220.7 | 213.9 | 1.03× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 86,710.5 | 83,753.0 | 1.04× faster |
| Array method: tolist | 1,024 elements | 16,428.0 | 15,497.0 | 1.06× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 76,361.5 | 71,083.5 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 70,766.5 | 64,260.5 | 1.10× faster |
| Array protocol: reversed | 3 int64 elements | 268.4 | 239.6 | 1.12× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,212.5 | 50,626.0 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 220.5 | 193.5 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,404.9 | 1,232.3 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,240.8 | 1,075.7 | 1.15× faster |
| Array method: tobytes | 3 elements | 103.5 | 89.3 | 1.16× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 146.0 | 124.0 | 1.18× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 750.0 | 1.20× faster |
| zeros | 1,024 elements | 211.5 | 174.9 | 1.21× faster |
| Array method: ravel | 1,024 elements | 111.6 | 92.0 | 1.21× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.0 | 140.0 | 1.21× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,100.0 | 10,720.0 | 1.22× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 800.0 | 650.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Array method: transpose | 1,024 elements | 193.0 | 156.5 | 1.23× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,050.0 | 10,565.0 | 1.24× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 800.0 | 1.25× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 800.0 | 1.25× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 800.0 | 1.25× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 400.0 | 1.25× faster |
| Array method: prod | 1,024 elements | 1,677.5 | 1,340.5 | 1.25× faster |
| Array method: transpose | 3 elements | 199.0 | 158.5 | 1.26× faster |
| add | 1,024 elements | 433.8 | 344.6 | 1.26× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 7,700.0 | 1.26× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,400.0 | 10,485.0 | 1.28× faster |
| Array method: ravel | 3 elements | 111.9 | 87.3 | 1.28× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Array method: reshape | 1,024 elements | 171.8 | 133.0 | 1.29× faster |
| Arguments: fromiter count | 512 Python integers | 7,330.0 | 5,670.0 | 1.29× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 850.0 | 1.29× faster |
| arange | 1,024 elements | 628.5 | 482.8 | 1.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,600.0 | 1.31× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 800.0 | 1.31× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 800.0 | 1.31× faster |
| Output reuse: isfinite | 512 × 3, float64 | 460.0 | 350.0 | 1.31× faster |
| nvarray | 3 elements | 129.2 | 98.2 | 1.32× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,200.0 | 1.32× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,500.0 | 7,200.0 | 1.32× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 7,200.0 | 1.32× faster |
| subtract | 1,024 elements | 430.9 | 326.2 | 1.32× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 720.0 | 545.0 | 1.32× faster |
| true divide | 1,024 elements | 481.1 | 362.7 | 1.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 750.0 | 1.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 750.0 | 1.33× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| Output reuse: divmod | 8 × 3, float64 | 800.0 | 600.0 | 1.33× faster |
| minimum | 1,024 elements | 441.8 | 331.0 | 1.33× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,280.0 | 955.0 | 1.34× faster |
| Output reuse: sqrt | 512 × 3, float64 | 845.0 | 630.0 | 1.34× faster |
| maximum | 1,024 elements | 439.8 | 326.6 | 1.35× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,440.0 | 5,520.0 | 1.35× faster |
| unique | 1,024 elements | 8,206.5 | 6,086.7 | 1.35× faster |
| hypot | 1,024 elements | 4,253.4 | 3,146.7 | 1.35× faster |
| in-place mod | 1,024 elements | 2,300.0 | 1,700.0 | 1.35× faster |
| nvarray | 1,024 elements | 201.7 | 148.8 | 1.36× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| empty | 1,024 elements | 151.6 | 111.7 | 1.36× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,500.0 | 1.36× faster |
| Output reuse: degrees | 8 × 3, float64 | 320.0 | 235.0 | 1.36× faster |
| multiply | 1,024 elements | 448.7 | 327.7 | 1.37× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,471.9 | 1,068.6 | 1.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,100.0 | 1.38× faster |
| Output reuse: logical not | 8 × 3, float64 | 305.0 | 220.0 | 1.39× faster |
| divide | 1,024 elements | 480.8 | 346.7 | 1.39× faster |
| integer floor divide | 1,024 elements, int64 | 1,199.3 | 864.1 | 1.39× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 750.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| Array method: reshape | 3 elements | 168.1 | 119.6 | 1.41× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 2,200.0 | 1.41× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,150.0 | 7,200.0 | 1.41× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 790.0 | 560.0 | 1.41× faster |
| random.seed | seed value | 1,342.5 | 951.5 | 1.41× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 850.0 | 1.41× faster |
| count nonzero | 1,024 elements | 511.5 | 361.5 | 1.41× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 780.0 | 550.0 | 1.42× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,350.0 | 1,650.0 | 1.42× faster |
| Output reuse: round | 512 × 3, float64 | 940.0 | 660.0 | 1.42× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 785.0 | 550.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| in-place power | 1,024 elements | 1,000.0 | 700.0 | 1.43× faster |
| concatenate | 3 elements | 384.5 | 269.0 | 1.43× faster |
| fromiter | 1,024 elements | 13,460.5 | 9,416.0 | 1.43× faster |
| empty | 3 elements | 125.4 | 87.7 | 1.43× faster |
| zeros | 3 elements | 135.8 | 94.9 | 1.43× faster |
| logical xor | 1,024 elements | 904.5 | 630.2 | 1.44× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,950.0 | 1.44× faster |
| divmod | 1,024 elements | 5,199.7 | 3,608.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 900.0 | 1.44× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 940.0 | 650.0 | 1.45× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 710.0 | 490.0 | 1.45× faster |
| Arguments: fromiter count | 8 Python integers | 610.0 | 420.0 | 1.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 800.0 | 550.0 | 1.45× faster |
| where(condition): 1d | 8 elements | 320.0 | 220.0 | 1.45× faster |
| Output reuse: isnan | 512 × 3, float64 | 480.0 | 330.0 | 1.45× faster |
| Output reuse: isinf | 512 × 3, float64 | 480.0 | 330.0 | 1.45× faster |
| integer greater | 1,024 elements, int64 | 404.5 | 277.4 | 1.46× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,775.4 | 1,899.4 | 1.46× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,050.0 | 1,400.0 | 1.46× faster |
| Arguments: bincount weights | 8 elements | 410.0 | 280.0 | 1.46× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,700.0 | 1.47× faster |
| integer less equal | 1,024 elements, int64 | 402.7 | 273.0 | 1.48× faster |
| operator.floordiv | 1,024 elements | 1,214.8 | 821.9 | 1.48× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 370.0 | 250.0 | 1.48× faster |
| Output reuse: log2 | 8 × 3, float64 | 370.0 | 250.0 | 1.48× faster |
| Output reuse: arctan | 8 × 3, float64 | 370.0 | 250.0 | 1.48× faster |
| random.rand | 1,024 elements | 3,710.0 | 2,502.5 | 1.48× faster |
| sqrt | 1,024 elements | 593.3 | 400.0 | 1.48× faster |
| atleast 1d | 1,024 elements | 205.0 | 138.0 | 1.49× faster |
| operator.divmod | 1,024 elements | 1,911.3 | 1,279.7 | 1.49× faster |
| Array method: astype | 1,024 elements | 460.6 | 307.4 | 1.50× faster |
| flip | 3 elements | 347.0 | 231.5 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,200.0 | 800.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 750.0 | 500.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 750.0 | 500.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Output reuse: radians | 8 × 3, float64 | 330.0 | 220.0 | 1.50× faster |
| Output reuse: square | 8 × 3, float64 | 300.0 | 200.0 | 1.50× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,250.0 | 830.0 | 1.51× faster |
| var | 1,024 elements | 5,538.5 | 3,677.5 | 1.51× faster |
| isinf | 1,024 elements | 363.5 | 241.0 | 1.51× faster |
| isnan | 1,024 elements | 368.5 | 242.5 | 1.52× faster |
| Output reuse: log | 8 × 3, float64 | 380.0 | 250.0 | 1.52× faster |
| flip | 1,024 elements | 351.0 | 230.5 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| float64 | scalar 3 | 123.5 | 81.0 | 1.52× faster |
| float64 | scalar 1,024 | 123.5 | 81.0 | 1.52× faster |
| concatenate | 1,024 elements | 697.0 | 456.5 | 1.53× faster |
| squeeze | 1 × 3 | 233.0 | 152.5 | 1.53× faster |
| array | 3 elements | 221.0 | 144.6 | 1.53× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,900.0 | 3,860.0 | 1.53× faster |
| integer mod | 1,024 elements, int64 | 1,625.2 | 1,063.1 | 1.53× faster |
| floor divide | 1,024 elements | 4,850.5 | 3,172.5 | 1.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,300.0 | 850.0 | 1.53× faster |
| Array method: all | 1,024 elements | 787.1 | 513.0 | 1.53× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,900.0 | 3,845.0 | 1.53× faster |
| pow | 1,024 elements | 7,000.7 | 4,555.4 | 1.54× faster |
| add | 3 elements | 249.6 | 162.4 | 1.54× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| Output reuse: log1p | 8 × 3, float64 | 400.0 | 260.0 | 1.54× faster |
| Array method: flatten | 3 elements | 172.4 | 111.8 | 1.54× faster |
| atleast 1d | 3 elements | 206.0 | 133.5 | 1.54× faster |
| integer divmod | 1,024 elements, int64 | 1,958.9 | 1,268.6 | 1.54× faster |
| equal | 1,024 elements | 411.9 | 266.6 | 1.55× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 850.0 | 550.0 | 1.55× faster |
| Output reuse: multiply | 512 × 3, float64 | 680.0 | 440.0 | 1.55× faster |
| power | 1,024 elements | 7,134.5 | 4,603.2 | 1.55× faster |
| integer equal | 1,024 elements, int64 | 400.9 | 258.6 | 1.55× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| Arguments: astype dtype | 512 × 3, float64 | 600.0 | 385.0 | 1.56× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,667.8 | 1,070.1 | 1.56× faster |
| integer operator.less | 1,024 elements, int64 | 427.0 | 273.4 | 1.56× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,600.0 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,000.0 | 3,200.0 | 1.56× faster |
| Output reuse: square | 512 × 3, float64 | 500.0 | 320.0 | 1.56× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,845.0 | 2,460.0 | 1.56× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 3,000.0 | 1.57× faster |
| remainder | 3 elements | 268.7 | 171.4 | 1.57× faster |
| integer remainder | 1,024 elements, int64 | 1,663.0 | 1,060.4 | 1.57× faster |
| Arguments: transpose axes | 512 × 3, float64 | 455.0 | 290.0 | 1.57× faster |
| greater | 1,024 elements | 411.3 | 261.8 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,360.0 | 1,500.0 | 1.57× faster |
| less equal | 1,024 elements | 427.2 | 271.4 | 1.57× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,260.0 | 3,340.0 | 1.57× faster |
| mod | 3 elements | 257.0 | 163.1 | 1.58× faster |
| integer less | 1,024 elements, int64 | 406.4 | 257.9 | 1.58× faster |
| subtract | 3 elements | 245.1 | 155.5 | 1.58× faster |
| Output reuse: arcsin | 8 × 3, float64 | 395.0 | 250.0 | 1.58× faster |
| integer greater equal | 1,024 elements, int64 | 433.7 | 274.4 | 1.58× faster |
| Output reuse: add | 512 × 3, float64 | 680.0 | 430.0 | 1.58× faster |
| remainder | 1,024 elements | 4,898.3 | 3,094.7 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 6,000.0 | 1.58× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 240.0 | 1.58× faster |
| Output reuse: floor | 512 × 3, float64 | 475.0 | 300.0 | 1.58× faster |
| iterable | 3 elements | 112.5 | 71.0 | 1.58× faster |
| less | 1,024 elements | 413.6 | 260.5 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,075.0 | 1,935.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 2,200.0 | 1.59× faster |
| Arguments: empty like shape | 8 × 3, float64 | 350.0 | 220.0 | 1.59× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 470.0 | 295.0 | 1.59× faster |
| Output reuse: take | 8 × 3, float64 | 1,100.0 | 690.0 | 1.59× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 590.0 | 370.0 | 1.59× faster |
| Array method: copy | 1,024 elements | 315.6 | 197.7 | 1.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 9,200.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| sqrt out | 512 elements | 480.0 | 300.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 350.0 | 1.60× faster |
| iterable | 1,024 elements | 112.0 | 70.0 | 1.60× faster |
| Arguments: take clip | 512 × 3, float64 | 1,970.0 | 1,230.0 | 1.60× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,800.0 | 1.60× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,800.0 | 1.60× faster |
| indices | 32 × 32 | 2,331.5 | 1,453.0 | 1.60× faster |
| pow | 3 elements | 281.3 | 175.3 | 1.60× faster |
| Arguments: transpose axes | 8 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| deg2rad | 3 elements | 217.8 | 135.1 | 1.61× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,545.0 | 4,680.0 | 1.61× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 500.0 | 310.0 | 1.61× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 310.0 | 1.61× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 7,500.0 | 1.61× faster |
| Array method: flatten | 1,024 elements | 330.1 | 204.6 | 1.61× faster |
| multiply | 3 elements | 246.9 | 152.9 | 1.61× faster |
| integer operator.greater equal | 1,024 elements, int64 | 448.9 | 277.8 | 1.62× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 380.0 | 235.0 | 1.62× faster |
| Output reuse: subtract | 512 × 3, float64 | 680.0 | 420.0 | 1.62× faster |
| radians | 3 elements | 218.8 | 135.0 | 1.62× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,900.0 | 6,100.0 | 1.62× faster |
| arctan | 1,024 elements | 3,398.5 | 2,093.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 2,400.0 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,220.0 | 3,205.0 | 1.63× faster |
| Output reuse: signbit | 512 × 3, float64 | 440.0 | 270.0 | 1.63× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,300.0 | 5,700.0 | 1.63× faster |
| power | 3 elements | 282.3 | 172.9 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 550.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,200.0 | 1.64× faster |
| rad2deg | 3 elements | 221.4 | 135.3 | 1.64× faster |
| integer operator.greater | 1,024 elements, int64 | 451.8 | 276.1 | 1.64× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| greater equal | 1,024 elements | 424.7 | 259.3 | 1.64× faster |
| Arguments: bincount weights | 512 elements | 950.0 | 580.0 | 1.64× faster |
| degrees | 3 elements | 219.6 | 133.8 | 1.64× faster |
| var | 3 elements | 4,841.5 | 2,949.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,400.0 | 1.64× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 510.0 | 310.0 | 1.65× faster |
| Array method: copy | 3 elements | 176.1 | 107.0 | 1.65× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,700.0 | 1.65× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 7,100.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 2,000.0 | 1.65× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 2,000.0 | 1.65× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,455.0 | 9,360.0 | 1.65× faster |
| 2D vector component-wise multiplication | pre-existing rows | 266.0 | 161.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 2,300.0 | 1.65× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,600.0 | 1.66× faster |
| right shift | 1,024 elements | 552.2 | 333.1 | 1.66× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,600.0 | 1.66× faster |
| integer subtract | 1,024 elements, int64 | 494.1 | 297.5 | 1.66× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| where(condition): 2d | 8 × 2 | 500.0 | 300.0 | 1.67× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,350.0 | 810.0 | 1.67× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| Output reuse: abs | 512 × 3, float64 | 500.0 | 300.0 | 1.67× faster |
| Output reuse: ceil | 512 × 3, float64 | 500.0 | 300.0 | 1.67× faster |
| around.decimals | 1,024 elements | 2,122.0 | 1,271.5 | 1.67× faster |
| Arguments: take clip | 8 × 3, float64 | 835.0 | 500.0 | 1.67× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,700.0 | 5,800.0 | 1.67× faster |
| Output reuse: trunc | 512 × 3, float64 | 485.0 | 290.0 | 1.67× faster |
| integer operator.equal | 1,024 elements, int64 | 457.9 | 273.6 | 1.67× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,350.0 | 2,000.0 | 1.68× faster |
| left shift | 1,024 elements | 509.0 | 303.3 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 2,800.0 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 2,200.0 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 2,200.0 | 1.68× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,960.0 | 4,135.0 | 1.68× faster |
| sin out | 8 elements | 320.0 | 190.0 | 1.68× faster |
| vecdot | 1,024 elements | 840.5 | 498.5 | 1.69× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| fmin | 1,024 elements | 452.5 | 268.0 | 1.69× faster |
| Output reuse: rint | 512 × 3, float64 | 490.0 | 290.0 | 1.69× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| Output reuse: maximum | 512 × 3, float64 | 880.0 | 520.0 | 1.69× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 6,200.0 | 1.69× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 6,200.0 | 1.69× faster |
| bincount | 3 elements | 240.5 | 142.0 | 1.69× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 2,300.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 850.0 | 500.0 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,000.0 | 1.70× faster |
| arcsinh | 1,024 elements | 6,888.5 | 4,051.0 | 1.70× faster |
| integer operator.less equal | 1,024 elements, int64 | 465.0 | 273.1 | 1.70× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,400.0 | 1.70× faster |
| 2D vector addition | pre-existing rows | 265.0 | 155.4 | 1.71× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,280.0 | 750.0 | 1.71× faster |
| fmax | 1,024 elements | 452.5 | 265.0 | 1.71× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 410.0 | 240.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| bitwise xor | 1,024 elements | 503.7 | 293.7 | 1.72× faster |
| 2D vector subtraction | pre-existing rows | 274.2 | 159.8 | 1.72× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 498.4 | 290.4 | 1.72× faster |
| not equal | 1,024 elements | 448.4 | 261.0 | 1.72× faster |
| Output reuse: divide | 512 × 3, float64 | 740.0 | 430.0 | 1.72× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,945.0 | 1,130.0 | 1.72× faster |
| Output reuse: sign | 8 × 3, float64 | 310.0 | 180.0 | 1.72× faster |
| Array protocol: unpickle | 3 int64 elements | 2,697.5 | 1,565.8 | 1.72× faster |
| Output reuse: minimum | 512 × 3, float64 | 880.0 | 510.0 | 1.73× faster |
| integer operator.multiply | 1,024 elements, int64 | 639.7 | 370.6 | 1.73× faster |
| arcsin | 1,024 elements | 4,328.0 | 2,507.0 | 1.73× faster |
| take | 1,024 elements | 1,458.0 | 844.5 | 1.73× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 501.6 | 290.4 | 1.73× faster |
| operator.left shift | 1,024 elements | 534.0 | 308.5 | 1.73× faster |
| floor divide | 3 elements | 255.2 | 147.3 | 1.73× faster |
| 3D vector addition | pre-existing rows | 279.0 | 161.0 | 1.73× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 750.0 | 1.73× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 750.0 | 1.73× faster |
| Output reuse: sqrt | 8 × 3, float64 | 295.0 | 170.0 | 1.74× faster |
| linalg.norm | 1,024 elements | 1,208.1 | 696.1 | 1.74× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,600.0 | 920.0 | 1.74× faster |
| integer not equal | 1,024 elements, int64 | 452.0 | 259.6 | 1.74× faster |
| prod | 1,024 elements | 2,263.5 | 1,299.5 | 1.74× faster |
| mod | 1,024 elements | 5,151.7 | 2,956.3 | 1.74× faster |
| 3D vector subtraction | pre-existing rows | 266.7 | 153.0 | 1.74× faster |
| round.decimals | 1,024 elements | 2,159.5 | 1,236.0 | 1.75× faster |
| integer multiply | 1,024 elements, int64 | 616.7 | 352.7 | 1.75× faster |
| integer operator.subtract | 1,024 elements, int64 | 496.8 | 284.1 | 1.75× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,322.7 | 2,471.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| Output reuse: right shift | 8 × 3, int64 | 490.0 | 280.0 | 1.75× faster |
| Output reuse: logical not | 512 × 3, float64 | 990.0 | 565.0 | 1.75× faster |
| Output reuse: log10 | 8 × 3, float64 | 430.0 | 245.0 | 1.76× faster |
| isfinite | 1,024 elements | 355.5 | 202.5 | 1.76× faster |
| integer operator.not equal | 1,024 elements, int64 | 485.6 | 276.3 | 1.76× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 6,600.0 | 1.76× faster |
| Output reuse: clip | 512 × 3, float64 | 1,830.0 | 1,040.0 | 1.76× faster |
| log2 | 1,024 elements | 3,607.5 | 2,050.0 | 1.76× faster |
| integer minimum | 1,024 elements, int64 | 454.1 | 258.0 | 1.76× faster |
| logical and | 1,024 elements | 762.1 | 432.9 | 1.76× faster |
| divide | 3 elements | 241.9 | 137.4 | 1.76× faster |
| integer maximum | 1,024 elements, int64 | 437.0 | 248.1 | 1.76× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 2,100.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 2,100.0 | 1.76× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,350.0 | 1,900.0 | 1.76× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: trunc | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: floor | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: ceil | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: isfinite | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: invert | 8 × 3, int64 | 300.0 | 170.0 | 1.76× faster |
| operator.right shift | 1,024 elements | 595.3 | 337.2 | 1.77× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 3,000.0 | 1.77× faster |
| Arguments: take wrap | 8 × 3, float64 | 850.0 | 480.0 | 1.77× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 620.0 | 350.0 | 1.77× faster |
| ndim | 1,024 elements | 159.5 | 90.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 2,200.0 | 1.77× faster |
| Output reuse: cos | 8 × 3, float64 | 390.0 | 220.0 | 1.77× faster |
| Output reuse: tan | 8 × 3, float64 | 390.0 | 220.0 | 1.77× faster |
| signbit | 1,024 elements | 332.5 | 187.5 | 1.77× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 280.0 | 1.79× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,900.0 | 6,100.0 | 1.79× faster |
| logical or | 1,024 elements | 792.2 | 442.5 | 1.79× faster |
| Output reuse: floor divide | 8 × 3, float64 | 520.0 | 290.0 | 1.79× faster |
| Output reuse: negative | 512 × 3, float64 | 520.0 | 290.0 | 1.79× faster |
| bitwise or | 1,024 elements | 520.2 | 289.8 | 1.80× faster |
| square | 1,024 elements | 390.0 | 217.0 | 1.80× faster |
| true divide | 3 elements | 241.2 | 134.2 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| in-place floor divide | 3 elements | 900.0 | 500.0 | 1.80× faster |
| Output reuse: sinh | 8 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| copysign | 3 elements | 257.5 | 143.0 | 1.80× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,100.0 | 5,600.0 | 1.80× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,100.0 | 5,600.0 | 1.80× faster |
| fmin.different | 1,024 elements | 420.5 | 233.0 | 1.80× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,550.0 | 1.81× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,750.0 | 6,500.0 | 1.81× faster |
| ndim | 3 elements | 160.0 | 88.5 | 1.81× faster |
| frombuffer.writable | 1,024 elements | 184.5 | 102.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 2,100.0 | 1.81× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,560.0 | 3,070.0 | 1.81× faster |
| fabs | 3 elements | 236.5 | 130.5 | 1.81× faster |
| sqrt out | 8 elements | 290.0 | 160.0 | 1.81× faster |
| Output reuse: log | 512 × 3, float64 | 5,565.0 | 3,070.0 | 1.81× faster |
| 3D vector component-wise multiplication | pre-existing rows | 280.2 | 154.4 | 1.81× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,800.0 | 6,500.0 | 1.82× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 2,200.0 | 1.82× faster |
| Output reuse: arccos | 8 × 3, float64 | 400.0 | 220.0 | 1.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 5,600.0 | 1.82× faster |
| Output reuse: remainder | 8 × 3, float64 | 510.0 | 280.0 | 1.82× faster |
| random.uniform | 1,024 elements | 4,739.0 | 2,599.0 | 1.82× faster |
| Output reuse: abs | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: rint | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: isnan | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: signbit | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| operator.xor | 1,024 elements | 527.6 | 289.2 | 1.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,150.0 | 1.83× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 420.0 | 230.0 | 1.83× faster |
| floor | 1,024 elements | 400.1 | 218.9 | 1.83× faster |
| rint | 1,024 elements | 393.0 | 215.0 | 1.83× faster |
| Output reuse: fabs | 8 × 3, float64 | 320.0 | 175.0 | 1.83× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,300.0 | 1.83× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 232.1 | 126.7 | 1.83× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,540.0 | 3,570.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: sin | 8 × 3, float64 | 385.0 | 210.0 | 1.83× faster |
| frombuffer.writable | 3 elements | 187.0 | 102.0 | 1.83× faster |
| ceil | 1,024 elements | 377.3 | 205.7 | 1.83× faster |
| trunc | 3 elements | 256.0 | 139.5 | 1.84× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 930.0 | 505.0 | 1.84× faster |
| arange | 3 elements | 273.3 | 148.4 | 1.84× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 600.0 | 325.0 | 1.85× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,900.0 | 5,900.0 | 1.85× faster |
| bitwise and | 1,024 elements | 530.1 | 286.9 | 1.85× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 2,700.0 | 1.85× faster |
| log | 1,024 elements | 3,801.0 | 2,051.5 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,150.0 | 1,700.0 | 1.85× faster |
| square | 3 elements | 235.5 | 127.0 | 1.85× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,500.0 | 6,200.0 | 1.85× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 700.0 | 1.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| Output reuse: right shift | 512 × 3, int64 | 780.0 | 420.0 | 1.86× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 11,110.0 | 5,980.0 | 1.86× faster |
| Output reuse: left shift | 512 × 3, int64 | 800.0 | 430.0 | 1.86× faster |
| arctan2 | 3 elements | 263.6 | 141.6 | 1.86× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 6,100.0 | 1.87× faster |
| integer true divide | 1,024 elements, int64 | 1,246.2 | 666.7 | 1.87× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,150.0 | 1,150.0 | 1.87× faster |
| Output reuse: invert | 512 × 3, int64 | 580.0 | 310.0 | 1.87× faster |
| unique: return counts | 512 elements | 7,200.0 | 3,845.0 | 1.87× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,950.0 | 4,245.0 | 1.87× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,600.0 | 1.88× faster |
| integer divide | 1,024 elements, int64 | 1,195.2 | 636.1 | 1.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,200.0 | 1,700.0 | 1.88× faster |
| Output reuse: isinf | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,450.0 | 1,300.0 | 1.88× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 6,100.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,700.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 2,700.0 | 1.89× faster |
| operator.divmod | 3 elements | 595.4 | 315.2 | 1.89× faster |
| fmax | 3 elements | 269.5 | 142.5 | 1.89× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 625.0 | 330.0 | 1.89× faster |
| Output reuse: greater | 512 × 3, float64 | 625.0 | 330.0 | 1.89× faster |
| integer divmod | 3 elements, int64 | 543.2 | 286.6 | 1.90× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,650.0 | 5,600.0 | 1.90× faster |
| fmin | 3 elements | 272.0 | 143.0 | 1.90× faster |
| normalize | 1,024 elements | 1,893.0 | 992.8 | 1.91× faster |
| Array protocol: pickle | 3 int64 elements | 3,972.7 | 2,082.4 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| Output reuse: equal | 512 × 3, float64 | 630.0 | 330.0 | 1.91× faster |
| Output reuse: less equal | 512 × 3, float64 | 630.0 | 330.0 | 1.91× faster |
| atleast 2d | 3 elements | 378.0 | 198.0 | 1.91× faster |
| Output reuse: greater equal | 512 × 3, float64 | 640.0 | 335.0 | 1.91× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,700.0 | 5,600.0 | 1.91× faster |
| arcsinh | 3 elements | 257.0 | 134.5 | 1.91× faster |
| fromiter | 3 elements | 451.0 | 236.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| bincount | 1,024 elements | 1,240.0 | 646.5 | 1.92× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,230.0 | 640.0 | 1.92× faster |
| atleast 2d | 1,024 elements | 375.5 | 195.0 | 1.93× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,600.0 | 2,900.0 | 1.93× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 2,900.0 | 1.93× faster |
| trunc | 1,024 elements | 422.0 | 218.5 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| Arguments: tobytes order | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,650.0 | 1.94× faster |
| Output reuse: less | 512 × 3, float64 | 640.0 | 330.0 | 1.94× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,650.0 | 6,000.0 | 1.94× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,150.0 | 7,800.0 | 1.94× faster |
| Output reuse: tan | 512 × 3, float64 | 6,120.0 | 3,150.0 | 1.94× faster |
| logical not | 1,024 elements | 676.0 | 347.8 | 1.94× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,240.4 | 637.5 | 1.95× faster |
| logical xor | 3 elements | 254.2 | 130.4 | 1.95× faster |
| abs | 1,024 elements | 366.8 | 188.1 | 1.95× faster |
| bitwise or | 3 elements | 243.6 | 124.8 | 1.95× faster |
| integer pow | 1,024 elements, int64 | 1,506.1 | 771.5 | 1.95× faster |
| Output reuse: exp | 512 × 3, float64 | 4,860.0 | 2,480.0 | 1.96× faster |
| integer operator.power | 1,024 elements, int64 | 1,526.7 | 778.1 | 1.96× faster |
| Array method: min | 1,024 elements | 458.1 | 233.3 | 1.96× faster |
| empty like | 3 elements | 207.5 | 105.5 | 1.97× faster |
| negative | 1,024 elements | 373.5 | 188.9 | 1.98× faster |
| rint | 3 elements | 247.5 | 125.0 | 1.98× faster |
| integer power | 1,024 elements, int64 | 1,535.7 | 774.9 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,900.0 | 5,500.0 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,900.0 | 5,500.0 | 1.98× faster |
| integer negative | 1,024 elements, int64 | 394.8 | 199.2 | 1.98× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 5,600.0 | 1.98× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,500.0 | 6,300.0 | 1.98× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,730.0 | 3,890.0 | 1.99× faster |
| expm1 | 3 elements | 251.5 | 126.5 | 1.99× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,330.0 | 15,205.0 | 1.99× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,295.0 | 1,150.0 | 2.00× faster |
| log10 | 3 elements | 243.5 | 122.0 | 2.00× faster |
| integer add | 1,024 elements, int64 | 496.7 | 248.8 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 550.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,350.0 | 2.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| integer greater | 3 elements, int64 | 246.8 | 123.4 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: astype dtype | 8 × 3, float64 | 280.0 | 140.0 | 2.00× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 880.0 | 440.0 | 2.00× faster |
| Output reuse: sign | 512 × 3, float64 | 1,020.0 | 510.0 | 2.00× faster |
| Output reuse: fmin | 512 × 3, float64 | 880.0 | 440.0 | 2.00× faster |
| sinh | 3 elements | 263.0 | 131.5 | 2.00× faster |
| logical or | 3 elements | 254.9 | 127.4 | 2.00× faster |
| Array method: astype | 3 elements | 229.0 | 114.2 | 2.01× faster |
| diagonal | 1 × 3 | 504.0 | 251.0 | 2.01× faster |
| signbit | 3 elements | 236.0 | 117.5 | 2.01× faster |
| diagonal | 32 × 32 | 509.5 | 253.5 | 2.01× faster |
| Array method: max | 1,024 elements | 500.1 | 248.7 | 2.01× faster |
| log1p | 3 elements | 247.5 | 123.0 | 2.01× faster |
| integer floor divide | 3 elements, int64 | 242.1 | 120.3 | 2.01× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 890.0 | 440.0 | 2.02× faster |
| Output reuse: fmax | 512 × 3, float64 | 890.0 | 440.0 | 2.02× faster |
| Output reuse: multiply | 8 × 3, float64 | 425.0 | 210.0 | 2.02× faster |
| Output reuse: divide | 8 × 3, float64 | 425.0 | 210.0 | 2.02× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,050.0 | 2,000.0 | 2.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 10,200.0 | 2.03× faster |
| floor | 3 elements | 220.6 | 108.7 | 2.03× faster |
| log1p | 1,024 elements | 5,184.5 | 2,553.0 | 2.03× faster |
| arcsin | 3 elements | 256.0 | 126.0 | 2.03× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,600.0 | 6,200.0 | 2.03× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,600.0 | 6,200.0 | 2.03× faster |
| isinf | 3 elements | 243.0 | 119.5 | 2.03× faster |
| where(condition): 1d | 512 elements | 1,200.0 | 590.0 | 2.03× faster |
| copy | 1,024 elements | 463.0 | 227.5 | 2.04× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,400.0 | 2.04× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,400.0 | 2.04× faster |
| sign | 1,024 elements | 743.9 | 364.0 | 2.04× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.0 | 2,250.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 2,250.0 | 2.04× faster |
| log | 3 elements | 251.5 | 123.0 | 2.04× faster |
| Output reuse: add | 8 × 3, float64 | 450.0 | 220.0 | 2.05× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,100.0 | 15,200.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 2,000.0 | 2.05× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 410.0 | 200.0 | 2.05× faster |
| hypot | 3 elements | 252.6 | 123.2 | 2.05× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,700.0 | 5,700.0 | 2.05× faster |
| exp | 1,024 elements | 3,398.0 | 1,653.5 | 2.06× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| bitwise xor | 3 elements | 246.0 | 119.6 | 2.06× faster |
| bitwise and | 3 elements | 257.1 | 124.7 | 2.06× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,600.0 | 2.06× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,630.0 | 790.0 | 2.06× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,500.0 | 2.07× faster |
| integer equal | 3 elements, int64 | 250.9 | 121.4 | 2.07× faster |
| isnan | 3 elements | 244.0 | 118.0 | 2.07× faster |
| 2D vector component-wise division | pre-existing rows | 259.0 | 125.2 | 2.07× faster |
| integer operator.negative | 1,024 elements, int64 | 418.2 | 202.1 | 2.07× faster |
| integer operator.add | 1,024 elements, int64 | 493.0 | 238.2 | 2.07× faster |
| Output reuse: take | 512 × 3, float64 | 2,070.0 | 1,000.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| minimum | 3 elements | 251.1 | 121.0 | 2.08× faster |
| expm1 | 1,024 elements | 4,061.5 | 1,957.0 | 2.08× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,100.0 | 530.0 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| integer add | 3 elements, int64 | 242.4 | 116.7 | 2.08× faster |
| left shift | 3 elements | 245.2 | 117.9 | 2.08× faster |
| integer power | 3 elements, int64 | 245.5 | 118.0 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,200.0 | 2.08× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,940.0 | 930.0 | 2.09× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 5,800.0 | 2.09× faster |
| integer pow | 3 elements, int64 | 248.2 | 118.9 | 2.09× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,900.0 | 5,700.0 | 2.09× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,700.0 | 5,600.0 | 2.09× faster |
| Output reuse: power | 8 × 3, float64 | 585.0 | 280.0 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 2,200.0 | 2.09× faster |
| Output reuse: not equal | 512 × 3, float64 | 690.0 | 330.0 | 2.09× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 383.0 | 183.0 | 2.09× faster |
| exp | 3 elements | 253.5 | 121.0 | 2.10× faster |
| ceil | 3 elements | 233.3 | 111.1 | 2.10× faster |
| isscalar | 3 elements | 533.5 | 254.0 | 2.10× faster |
| tan | 1,024 elements | 4,421.5 | 2,098.7 | 2.11× faster |
| size | 3 elements | 197.0 | 93.5 | 2.11× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,950.0 | 1,400.0 | 2.11× faster |
| absolute | 1,024 elements | 397.7 | 188.6 | 2.11× faster |
| greater equal | 3 elements | 253.9 | 120.4 | 2.11× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,500.0 | 6,400.0 | 2.11× faster |
| integer less | 3 elements, int64 | 245.3 | 116.2 | 2.11× faster |
| in-place floor divide | 1,024 elements | 1,900.0 | 900.0 | 2.11× faster |
| right shift | 3 elements | 256.6 | 121.5 | 2.11× faster |
| Output reuse: stack | 512 × 3, float64 | 4,720.0 | 2,230.0 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| integer negative | 3 elements, int64 | 222.1 | 104.7 | 2.12× faster |
| Output reuse: subtract | 8 × 3, float64 | 435.0 | 205.0 | 2.12× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,800.0 | 3,200.0 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 850.0 | 400.0 | 2.12× faster |
| in-place bitwise or | 3 elements | 850.0 | 400.0 | 2.12× faster |
| integer less equal | 3 elements, int64 | 255.8 | 120.2 | 2.13× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,470.0 | 690.0 | 2.13× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,700.0 | 2,200.0 | 2.14× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,200.0 | 2,900.0 | 2.14× faster |
| arccos | 3 elements | 223.7 | 104.6 | 2.14× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,000.0 | 2.14× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,000.0 | 2.14× faster |
| arctan | 3 elements | 250.5 | 117.0 | 2.14× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| size | 1,024 elements | 202.5 | 94.5 | 2.14× faster |
| logical and | 3 elements | 260.4 | 121.5 | 2.14× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,650.0 | 1,700.0 | 2.15× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,350.0 | 2.15× faster |
| column stack | 1,024 elements | 1,684.0 | 783.5 | 2.15× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,150.0 | 1,000.0 | 2.15× faster |
| Output reuse: fmax | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 420.0 | 195.0 | 2.15× faster |
| integer operator.power | 3 elements, int64 | 265.4 | 123.0 | 2.16× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,500.0 | 4,400.0 | 2.16× faster |
| tan | 3 elements | 230.6 | 106.8 | 2.16× faster |
| not equal | 3 elements | 249.0 | 115.3 | 2.16× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,250.0 | 2.16× faster |
| integer multiply | 3 elements, int64 | 243.9 | 112.9 | 2.16× faster |
| integer remainder | 3 elements, int64 | 244.0 | 112.9 | 2.16× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| fmin.different | 3 elements | 239.5 | 110.5 | 2.17× faster |
| operator.left shift | 3 elements | 270.1 | 124.5 | 2.17× faster |
| maximum | 3 elements | 261.5 | 120.5 | 2.17× faster |
| Output reuse: hypot | 8 × 3, float64 | 500.0 | 230.0 | 2.17× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,400.0 | 5,700.0 | 2.18× faster |
| frombuffer | 1,024 elements | 221.0 | 101.5 | 2.18× faster |
| Output reuse: vecdot | 8 × 3, float64 | 675.0 | 310.0 | 2.18× faster |
| copy | 3 elements | 300.5 | 138.0 | 2.18× faster |
| log2 | 3 elements | 250.5 | 115.0 | 2.18× faster |
| isfinite | 3 elements | 256.0 | 117.5 | 2.18× faster |
| integer subtract | 3 elements, int64 | 243.2 | 111.6 | 2.18× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,650.0 | 5,800.0 | 2.18× faster |
| frombuffer | 3 elements | 221.5 | 101.5 | 2.18× faster |
| squeeze | 1 × 16 × 64 | 232.5 | 106.5 | 2.18× faster |
| integer mod | 3 elements, int64 | 248.5 | 113.5 | 2.19× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,700.0 | 5,800.0 | 2.19× faster |
| integer greater equal | 3 elements, int64 | 266.2 | 121.5 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,300.0 | 4,700.0 | 2.19× faster |
| result type | 3 elements | 164.7 | 75.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,000.0 | 5,000.0 | 2.20× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: fmin | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| empty like | 1,024 elements | 233.5 | 106.0 | 2.20× faster |
| Output reuse: minimum | 8 × 3, float64 | 430.0 | 195.0 | 2.21× faster |
| sin | 3 elements | 235.3 | 106.7 | 2.21× faster |
| 3D vector component-wise division | pre-existing rows | 277.2 | 125.7 | 2.21× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,650.0 | 1,200.0 | 2.21× faster |
| less | 3 elements | 256.5 | 116.1 | 2.21× faster |
| equal | 3 elements | 253.9 | 114.9 | 2.21× faster |
| Output reuse: power | 512 × 3, float64 | 10,660.0 | 4,820.0 | 2.21× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,650.0 | 2,100.0 | 2.21× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,130.0 | 510.0 | 2.22× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,300.0 | 6,000.0 | 2.22× faster |
| isscalar | 1,024 elements | 535.5 | 241.5 | 2.22× faster |
| less equal | 3 elements | 254.3 | 114.6 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 450.0 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,450.0 | 4,700.0 | 2.22× faster |
| bitwise not | 3 elements | 217.5 | 97.8 | 2.22× faster |
| integer minimum | 3 elements, int64 | 256.2 | 115.2 | 2.22× faster |
| greater | 3 elements | 271.7 | 122.0 | 2.23× faster |
| bitwise invert | 3 elements | 218.8 | 98.2 | 2.23× faster |
| integer positive | 3 elements, int64 | 230.7 | 103.5 | 2.23× faster |
| interp.periodic | 1,024 elements | 24,519.0 | 10,977.0 | 2.23× faster |
| Output reuse: copysign | 8 × 3, float64 | 425.0 | 190.0 | 2.24× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,650.0 | 5,200.0 | 2.24× faster |
| operator.right shift | 3 elements | 279.8 | 124.8 | 2.24× faster |
| Output reuse: round | 8 × 3, float64 | 740.0 | 330.0 | 2.24× faster |
| sign | 3 elements | 241.1 | 107.5 | 2.24× faster |
| integer operator.bitwise or | 3 elements, int64 | 268.6 | 119.7 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 9,400.0 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,000.0 | 4,900.0 | 2.24× faster |
| integer not equal | 3 elements, int64 | 261.6 | 116.5 | 2.25× faster |
| operator.floordiv | 3 elements | 262.7 | 116.9 | 2.25× faster |
| invert | 3 elements | 234.6 | 104.3 | 2.25× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,700.0 | 5,200.0 | 2.25× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,150.0 | 1,400.0 | 2.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 800.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,350.0 | 600.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| integer operator.greater | 3 elements, int64 | 276.9 | 122.9 | 2.25× faster |
| cos | 3 elements | 235.5 | 104.5 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,150.0 | 4,500.0 | 2.26× faster |
| operator.xor | 3 elements | 267.1 | 118.3 | 2.26× faster |
| integer operator.bitwise and | 3 elements, int64 | 272.7 | 120.7 | 2.26× faster |
| Output reuse: expm1 | 512 × 3, float64 | 6,150.0 | 2,710.0 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,100.0 | 4,450.0 | 2.27× faster |
| positive | 3 elements | 226.1 | 99.0 | 2.28× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,800.0 | 2,100.0 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,600.0 | 4,200.0 | 2.29× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,030.0 | 450.0 | 2.29× faster |
| integer operator.less | 3 elements, int64 | 267.3 | 116.6 | 2.29× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,900.0 | 3,000.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 460.0 | 200.0 | 2.30× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 460.0 | 200.0 | 2.30× faster |
| integer maximum | 3 elements, int64 | 253.5 | 110.2 | 2.30× faster |
| sqrt | 3 elements | 224.0 | 97.3 | 2.30× faster |
| integer operator.equal | 3 elements, int64 | 280.0 | 121.6 | 2.30× faster |
| integer operator.less equal | 3 elements, int64 | 278.9 | 121.1 | 2.30× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,600.0 | 2.31× faster |
| Output reuse: maximum | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: less equal | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: greater equal | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,020.0 | 440.0 | 2.32× faster |
| integer absolute | 1,024 elements, int64 | 441.5 | 190.3 | 2.32× faster |
| integer operator.remainder | 3 elements, int64 | 266.1 | 114.6 | 2.32× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 8,300.0 | 2.33× faster |
| integer abs | 3 elements, int64 | 222.9 | 95.6 | 2.33× faster |
| integer operator.multiply | 3 elements, int64 | 266.7 | 114.3 | 2.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| integer operator.not equal | 3 elements, int64 | 283.6 | 121.3 | 2.34× faster |
| copysign | 1,024 elements | 714.5 | 305.0 | 2.34× faster |
| integer operator.greater equal | 3 elements, int64 | 281.6 | 120.2 | 2.34× faster |
| logical not | 3 elements | 242.8 | 103.6 | 2.34× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,900.0 | 5,500.0 | 2.35× faster |
| Arguments: tobytes order | 512 × 3, float64 | 800.0 | 340.0 | 2.35× faster |
| integer absolute | 3 elements, int64 | 225.8 | 95.9 | 2.35× faster |
| integer operator.subtract | 3 elements, int64 | 272.9 | 115.8 | 2.36× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 470.0 | 2.36× faster |
| integer abs | 1,024 elements, int64 | 447.4 | 189.3 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 1,100.0 | 2.36× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,780.0 | 2,860.0 | 2.37× faster |
| 3D vector absolute value | pre-existing rows | 219.6 | 92.6 | 2.37× faster |
| result type | 1,024 elements | 170.9 | 71.8 | 2.38× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,550.0 | 1,490.0 | 2.38× faster |
| 2D vector absolute value | pre-existing rows | 217.7 | 91.3 | 2.38× faster |
| Output reuse: not equal | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| integer positive | 1,024 elements, int64 | 463.4 | 193.5 | 2.39× faster |
| arccos | 1,024 elements | 4,337.2 | 1,811.0 | 2.39× faster |
| negative | 3 elements | 222.5 | 92.9 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| bitwise not | 1,024 elements | 447.6 | 186.5 | 2.40× faster |
| Array method: max | 3 elements | 357.4 | 148.9 | 2.40× faster |
| integer operator.add | 3 elements, int64 | 268.9 | 111.9 | 2.40× faster |
| abs | 3 elements | 222.5 | 92.5 | 2.41× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,900.0 | 2,450.0 | 2.41× faster |
| absolute | 3 elements | 223.0 | 92.6 | 2.41× faster |
| invert | 1,024 elements | 482.7 | 200.4 | 2.41× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,700.0 | 1,950.0 | 2.41× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,050.0 | 850.0 | 2.41× faster |
| Output reuse: cos | 512 × 3, float64 | 5,815.0 | 2,410.0 | 2.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,200.0 | 2.42× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,620.0 | 670.0 | 2.42× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,600.0 | 1,900.0 | 2.42× faster |
| bitwise invert | 1,024 elements | 444.4 | 183.4 | 2.42× faster |
| integer operator.positive | 1,024 elements, int64 | 487.2 | 200.7 | 2.43× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,650.0 | 1,500.0 | 2.43× faster |
| integer operator.absolute | 1,024 elements, int64 | 479.6 | 197.0 | 2.43× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,150.0 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,915.0 | 1,195.0 | 2.44× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 6,600.0 | 2.44× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,050.0 | 7,800.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,350.0 | 2.44× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 450.0 | 2.44× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 450.0 | 2.44× faster |
| Output reuse: equal | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: less | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,030.0 | 830.0 | 2.45× faster |
| integer operator.negative | 3 elements, int64 | 250.0 | 102.2 | 2.45× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,600.0 | 4,740.0 | 2.45× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,000.0 | 4,900.0 | 2.45× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,200.0 | 490.0 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,300.0 | 4,200.0 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| integer operator.invert | 3 elements, int64 | 252.6 | 102.9 | 2.45× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,980.0 | 3,250.0 | 2.46× faster |
| integer operator.positive | 3 elements, int64 | 252.8 | 102.9 | 2.46× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,450.0 | 1,400.0 | 2.46× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,680.0 | 680.0 | 2.47× faster |
| Array method: min | 3 elements | 378.2 | 153.0 | 2.47× faster |
| vstack | 1,024 elements | 1,609.5 | 650.5 | 2.47× faster |
| searchsorted | 1,024 elements | 9,205.0 | 3,712.5 | 2.48× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 770.0 | 310.0 | 2.48× faster |
| integer operator.absolute | 3 elements, int64 | 251.5 | 101.1 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,450.0 | 4,200.0 | 2.49× faster |
| outer | 1,024 elements | 6,472.0 | 2,598.0 | 2.49× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 8,050.0 | 3,230.0 | 2.49× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,600.0 | 3,850.0 | 2.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,750.0 | 1,100.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,250.0 | 1,300.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,500.0 | 3,800.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| Output reuse: greater | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| 2D vector unary plus | pre-existing rows | 245.7 | 97.7 | 2.51× faster |
| log10 | 1,024 elements | 5,394.0 | 2,140.5 | 2.52× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,400.0 | 2.52× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 4,400.0 | 2.52× faster |
| Array method: prod | 3 elements | 441.5 | 175.0 | 2.52× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,450.0 | 970.0 | 2.53× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,150.0 | 850.0 | 2.53× faster |
| 3D vector unary plus | pre-existing rows | 246.7 | 97.5 | 2.53× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,000.0 | 5,100.0 | 2.55× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 4,000.0 | 2.55× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,250.0 | 490.0 | 2.55× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,000.0 | 4,700.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| array equiv | 1,024 elements | 1,265.0 | 494.5 | 2.56× faster |
| bool | scalar 1,024 | 182.5 | 71.0 | 2.57× faster |
| 3D vector negation | pre-existing rows | 236.8 | 92.1 | 2.57× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,800.0 | 4,200.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,940.0 | 1,530.0 | 2.58× faster |
| sin out | 512 elements | 2,250.0 | 870.0 | 2.59× faster |
| Arguments: unique equal nan | 512 elements | 6,960.0 | 2,690.0 | 2.59× faster |
| arctan2 | 1,024 elements | 8,396.3 | 3,235.7 | 2.59× faster |
| bool | scalar 3 | 184.5 | 71.0 | 2.60× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,120.0 | 430.0 | 2.60× faster |
| integer operator.invert | 1,024 elements, int64 | 487.6 | 187.1 | 2.61× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 2,300.0 | 2.61× faster |
| where(condition): 2d | 512 × 2 | 4,360.0 | 1,670.0 | 2.61× faster |
| shape | 1,024 elements | 181.5 | 69.5 | 2.61× faster |
| unravel index | 3 elements | 528.0 | 202.0 | 2.61× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,640.0 | 1,390.0 | 2.62× faster |
| shape | 3 elements | 182.0 | 69.5 | 2.62× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,200.0 | 840.0 | 2.62× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,150.0 | 1,200.0 | 2.62× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,150.0 | 1,200.0 | 2.62× faster |
| cos | 1,024 elements | 4,210.2 | 1,603.7 | 2.63× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,250.0 | 2.64× faster |
| column stack | 3 elements | 1,121.5 | 424.5 | 2.64× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,110.0 | 420.0 | 2.64× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,110.0 | 420.0 | 2.64× faster |
| diag | 32 elements | 970.5 | 367.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,500.0 | 1,700.0 | 2.65× faster |
| Output reuse: stack | 8 × 3, float64 | 1,660.0 | 625.0 | 2.66× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,860.0 | 700.0 | 2.66× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 900.0 | 2.67× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,300.0 | 860.0 | 2.67× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,850.0 | 690.0 | 2.68× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,950.0 | 1,100.0 | 2.68× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,200.0 | 820.0 | 2.68× faster |
| around.decimals | 3 elements | 1,589.5 | 591.5 | 2.69× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 281.0 | 104.5 | 2.69× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,130.0 | 420.0 | 2.69× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| nonzero | 3 elements | 411.0 | 152.5 | 2.70× faster |
| Arguments: index range | 512 × 3, float64 | 17,150.0 | 6,360.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| full | 1,024 elements | 719.5 | 266.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 850.0 | 2.71× faster |
| 2D vector negation | pre-existing rows | 249.4 | 92.1 | 2.71× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,250.0 | 1,200.0 | 2.71× faster |
| Arguments: reshape copy | 8 × 3, float64 | 840.0 | 310.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,850.0 | 1,050.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,450.0 | 900.0 | 2.72× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,765.0 | 3,570.0 | 2.74× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,900.0 | 4,350.0 | 2.74× faster |
| stack | 1,024 elements | 1,767.0 | 645.9 | 2.74× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,600.0 | 950.0 | 2.74× faster |
| vstack | 3 elements | 1,282.5 | 467.0 | 2.75× faster |
| reshape | 1,024 elements | 504.5 | 183.5 | 2.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| divmod | 3 elements | 541.5 | 196.2 | 2.76× faster |
| sin | 1,024 elements | 3,934.4 | 1,425.5 | 2.76× faster |
| sinh | 1,024 elements | 6,917.0 | 2,505.5 | 2.76× faster |
| unravel index | 1,024 elements | 1,885.0 | 682.5 | 2.76× faster |
| array equal | 1,024 elements | 1,086.0 | 393.0 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,000.0 | 4,700.0 | 2.77× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,900.0 | 4,300.0 | 2.77× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 650.0 | 2.77× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 650.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| round.decimals | 3 elements | 1,644.0 | 592.5 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,500.0 | 900.0 | 2.78× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,100.0 | 4,700.0 | 2.79× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| ones | 1,024 elements | 831.7 | 296.9 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,050.0 | 4,300.0 | 2.80× faster |
| Output reuse: clip | 8 × 3, float64 | 1,430.0 | 510.0 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,000.0 | 5,700.0 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,900.0 | 2,100.0 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,900.0 | 2,100.0 | 2.81× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,900.0 | 4,200.0 | 2.83× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| diag | 3 elements | 748.0 | 264.0 | 2.83× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,100.0 | 2,500.0 | 2.84× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,000.0 | 5,600.0 | 2.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| Array method: sum | 1,024 elements | 516.5 | 179.7 | 2.87× faster |
| Output reuse: std | 512 × 3, float64 | 14,785.0 | 5,135.0 | 2.88× faster |
| Output reuse: sin | 512 × 3, float64 | 6,170.0 | 2,140.0 | 2.88× faster |
| full like | 1,024 elements | 854.5 | 295.5 | 2.89× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 5,700.0 | 2.89× faster |
| Array method: any | 3 elements | 723.0 | 249.5 | 2.90× faster |
| Output reuse: sum | 512 × 3, float64 | 4,970.0 | 1,710.0 | 2.91× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,270.0 | 780.0 | 2.91× faster |
| count nonzero | 3 elements | 226.0 | 77.5 | 2.92× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,900.0 | 5,100.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 650.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 1,400.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,050.0 | 700.0 | 2.93× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,950.0 | 5,100.0 | 2.93× faster |
| Output reuse: positive | 512 × 3, float64 | 880.0 | 300.0 | 2.93× faster |
| Array method: any | 1,024 elements | 863.0 | 293.5 | 2.94× faster |
| repeat | 1,024 elements | 2,190.0 | 744.5 | 2.94× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 950.0 | 2.95× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 392.1 | 132.7 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,800.0 | 2,300.0 | 2.96× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,800.0 | 2,300.0 | 2.96× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,100.0 | 2,400.0 | 2.96× faster |
| all | 1,024 elements | 1,394.2 | 470.4 | 2.96× faster |
| nanmin | 1,024 elements, finite/NaN | 1,819.5 | 613.0 | 2.97× faster |
| transpose | 1 × 3 | 329.5 | 111.0 | 2.97× faster |
| nanmax | 1,024 elements, finite/NaN | 1,829.5 | 616.0 | 2.97× faster |
| eye | 32 × 32 | 1,018.0 | 342.0 | 2.98× faster |
| Array protocol: iter | 3 int64 elements | 438.8 | 147.1 | 2.98× faster |
| transpose | 16 × 64 | 332.5 | 111.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,200.0 | 3.00× faster |
| Arguments: interp period | 512 elements | 9,585.0 | 3,170.0 | 3.02× faster |
| intp | scalar 1,024 | 212.0 | 70.0 | 3.03× faster |
| int64 | scalar 1,024 | 212.5 | 70.0 | 3.04× faster |
| intp | scalar 3 | 212.5 | 70.0 | 3.04× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,950.0 | 1,300.0 | 3.04× faster |
| int64 | scalar 3 | 213.0 | 70.0 | 3.04× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,700.0 | 2,200.0 | 3.05× faster |
| array equiv | 3 elements | 1,046.5 | 343.5 | 3.05× faster |
| 2D vector addition | indexed row, tuple as left operand | 524.8 | 172.1 | 3.05× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,830.0 | 600.0 | 3.05× faster |
| stack | 3 elements | 1,335.1 | 436.7 | 3.06× faster |
| eye | 2 × 2 | 752.5 | 246.0 | 3.06× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,050.0 | 5,200.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| matmul | 3 elements | 473.9 | 153.3 | 3.09× faster |
| isneginf | 1,024 elements | 1,083.5 | 350.0 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,200.0 | 2,000.0 | 3.10× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| squared distance | 1,024 elements | 1,344.4 | 432.1 | 3.11× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,700.0 | 2,150.0 | 3.12× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,260.0 | 725.0 | 3.12× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,650.0 | 850.0 | 3.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,050.0 | 3.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,300.0 | 4,900.0 | 3.12× faster |
| reshape | 3 elements | 520.0 | 166.5 | 3.12× faster |
| diff | 1,024 elements | 1,640.0 | 524.5 | 3.13× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,200.0 | 2,300.0 | 3.13× faster |
| Arguments: std correction | 512 × 3, float64 | 14,715.0 | 4,695.0 | 3.13× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,705.0 | 4,690.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,050.0 | 3.14× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,600.0 | 2,100.0 | 3.14× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,700.0 | 2,450.0 | 3.14× faster |
| Arguments: index range | 8 × 3, float64 | 1,525.0 | 485.0 | 3.14× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,550.0 | 2,400.0 | 3.15× faster |
| random.randint | 1,024 elements | 8,706.5 | 2,766.0 | 3.15× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,150.0 | 1,000.0 | 3.15× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 630.0 | 200.0 | 3.15× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,600.0 | 2,400.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,850.0 | 5,000.0 | 3.17× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 850.0 | 3.18× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,240.0 | 390.0 | 3.18× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,050.0 | 1,900.0 | 3.18× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 497.3 | 156.1 | 3.19× faster |
| positive | 1,024 elements | 609.9 | 191.4 | 3.19× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,700.0 | 2,100.0 | 3.19× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,000.0 | 4,700.0 | 3.19× faster |
| 3D vector addition | indexed row, tuple as left operand | 530.0 | 165.7 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,920.0 | 600.0 | 3.20× faster |
| Array protocol: repr | 1,024 int64 elements | 17,508.5 | 5,464.8 | 3.20× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,700.0 | 2,400.0 | 3.21× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 995.0 | 310.0 | 3.21× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,400.0 | 3.21× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,030.0 | 320.0 | 3.22× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,300.0 | 3.23× faster |
| linspace: dtype=float64 | 512 samples | 3,310.0 | 1,020.0 | 3.25× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,080.0 | 640.0 | 3.25× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,145.0 | 660.0 | 3.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,950.0 | 600.0 | 3.25× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 800.0 | 3.25× faster |
| array equal | 3 elements | 840.5 | 258.5 | 3.25× faster |
| trace | 32 × 32 | 750.5 | 230.5 | 3.26× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 512.8 | 157.4 | 3.26× faster |
| argmax | 1,024 elements | 1,042.0 | 319.5 | 3.26× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 1,900.0 | 3.26× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,200.0 | 1,900.0 | 3.26× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 520.5 | 158.6 | 3.28× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,100.0 | 3.29× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,270.0 | 690.0 | 3.29× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,000.0 | 3.30× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,300.0 | 3.31× faster |
| random.rand | 3 elements | 407.0 | 123.0 | 3.31× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 507.1 | 153.1 | 3.31× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,650.0 | 800.0 | 3.31× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,645.0 | 4,720.0 | 3.31× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,700.0 | 2,000.0 | 3.35× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,810.0 | 540.0 | 3.35× faster |
| Array method: sum | 3 elements | 362.3 | 108.0 | 3.35× faster |
| fliplr | 3 elements | 272.0 | 81.0 | 3.36× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 528.9 | 156.8 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,060.0 | 610.0 | 3.38× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,100.0 | 2,100.0 | 3.38× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,300.0 | 3.38× faster |
| 2D vector addition | indexed row, tuple as right operand | 508.1 | 149.8 | 3.39× faster |
| fliplr | 1,024 elements | 275.0 | 81.0 | 3.40× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,820.0 | 535.0 | 3.40× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 511.8 | 150.0 | 3.41× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,045.0 | 305.0 | 3.43× faster |
| moveaxis | 1 × 3 | 2,105.5 | 614.5 | 3.43× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 539.3 | 156.9 | 3.44× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 504.2 | 146.4 | 3.44× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,100.0 | 900.0 | 3.44× faster |
| cumprod | 1,024 elements | 4,510.4 | 1,308.1 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 547.4 | 158.6 | 3.45× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,300.0 | 3.46× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,110.0 | 320.0 | 3.47× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,470.0 | 2,140.0 | 3.49× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 2,000.0 | 3.50× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 840.0 | 240.0 | 3.50× faster |
| ix  | 1,024 elements | 1,771.6 | 505.8 | 3.50× faster |
| linspace: dtype=int64 | 512 samples | 3,975.0 | 1,130.0 | 3.52× faster |
| nonzero | 1,024 elements | 2,287.5 | 650.0 | 3.52× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 1,050.0 | 3.52× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 850.0 | 3.53× faster |
| trace | 1 × 3 | 766.0 | 217.0 | 3.53× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,120.0 | 600.0 | 3.53× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 533.3 | 150.9 | 3.53× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 517.6 | 146.3 | 3.54× faster |
| Arguments: full like shape | 8 × 3, float64 | 920.0 | 260.0 | 3.54× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,745.0 | 1,340.0 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 537.2 | 150.7 | 3.56× faster |
| where | 1,024 elements | 1,081.0 | 303.1 | 3.57× faster |
| 3D vector addition | indexed row, tuple as right operand | 532.9 | 149.4 | 3.57× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,775.0 | 1,335.0 | 3.58× faster |
| Arguments: ones like shape | 8 × 3, float64 | 930.0 | 260.0 | 3.58× faster |
| frombuffer.offset | 1,024 elements | 412.0 | 115.0 | 3.58× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,870.0 | 800.0 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,700.0 | 3.59× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 900.0 | 250.0 | 3.60× faster |
| frombuffer.offset | 3 elements | 410.5 | 114.0 | 3.60× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 421.1 | 116.8 | 3.61× faster |
| Output reuse: argmin | 8 × 3, float64 | 830.0 | 230.0 | 3.61× faster |
| Output reuse: argmax | 8 × 3, float64 | 830.0 | 230.0 | 3.61× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,250.0 | 900.0 | 3.61× faster |
| Output reuse: mean | 512 × 3, float64 | 6,230.0 | 1,720.0 | 3.62× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,250.0 | 345.0 | 3.62× faster |
| moveaxis | 16 × 64 | 2,133.5 | 586.0 | 3.64× faster |
| flatnonzero | 3 elements | 748.5 | 205.5 | 3.64× faster |
| integer divide | 3 elements, int64 | 531.5 | 145.9 | 3.64× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,150.0 | 590.0 | 3.64× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,200.0 | 1,700.0 | 3.65× faster |
| broadcast arrays | 1,024 elements | 921.0 | 252.5 | 3.65× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,720.0 | 470.0 | 3.66× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,020.0 | 2,440.0 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,390.0 | 375.0 | 3.71× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,150.0 | 580.0 | 3.71× faster |
| meshgrid | two 32-element vectors | 7,786.0 | 2,098.0 | 3.71× faster |
| broadcast arrays | 3 elements | 935.5 | 252.0 | 3.71× faster |
| linspace: dtype=bool | 512 samples | 3,610.0 | 970.0 | 3.72× faster |
| identity | 32 × 32 | 1,402.0 | 376.5 | 3.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,380.0 | 370.0 | 3.73× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,040.0 | 1,350.0 | 3.73× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,270.0 | 340.0 | 3.74× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,085.0 | 1,360.0 | 3.74× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| Array method: all | 3 elements | 611.9 | 163.1 | 3.75× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,850.0 | 3,150.0 | 3.76× faster |
| Arguments: searchsorted right | 512 elements | 790.0 | 210.0 | 3.76× faster |
| 2D vector addition | existing row, tuple as left operand | 425.6 | 112.7 | 3.78× faster |
| flatnonzero | 1,024 elements | 2,666.5 | 706.0 | 3.78× faster |
| ix  | 3 elements | 1,818.5 | 481.4 | 3.78× faster |
| integer true divide | 3 elements, int64 | 517.2 | 136.9 | 3.78× faster |
| vecdot | 3 elements | 412.5 | 109.0 | 3.78× faster |
| ones like | 1,024 elements | 1,056.0 | 279.0 | 3.78× faster |
| 2D vector subtraction | existing row, tuple as left operand | 427.1 | 112.6 | 3.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,900.0 | 500.0 | 3.80× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,750.0 | 460.0 | 3.80× faster |
| integer operator.matmul | 3 elements, int64 | 511.4 | 134.4 | 3.81× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,890.0 | 1,540.0 | 3.82× faster |
| where | 3 elements | 504.1 | 131.2 | 3.84× faster |
| isposinf | 1,024 elements | 1,357.0 | 352.0 | 3.86× faster |
| diff | 3 elements | 1,382.5 | 357.5 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 800.0 | 3.88× faster |
| Output reuse: var | 512 × 3, float64 | 14,225.0 | 3,660.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 3,000.0 | 3.90× faster |
| deg2rad | 1,024 elements | 1,184.9 | 303.7 | 3.90× faster |
| ravel multi index | 3 elements | 650.0 | 166.0 | 3.92× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,200.0 | 3.92× faster |
| broadcast shapes | 1,024 elements | 895.5 | 228.5 | 3.92× faster |
| distance | 1,024 elements | 1,780.5 | 453.6 | 3.93× faster |
| linspace: retstep=True | 512 samples | 3,260.0 | 830.0 | 3.93× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 440.3 | 111.8 | 3.94× faster |
| Output reuse: radians | 512 × 3, float64 | 1,775.0 | 450.0 | 3.94× faster |
| broadcast shapes | 3 elements | 907.0 | 229.5 | 3.95× faster |
| radians | 1,024 elements | 1,199.8 | 303.2 | 3.96× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,000.0 | 3,000.0 | 4.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 1,300.0 | 4.00× faster |
| hstack | 1,024 elements | 1,548.6 | 385.9 | 4.01× faster |
| 2D vector subtraction | existing row, tuple as right operand | 452.9 | 112.8 | 4.02× faster |
| 3D vector subtraction | existing row, tuple as left operand | 453.5 | 112.8 | 4.02× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,985.0 | 990.0 | 4.03× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,530.0 | 380.0 | 4.03× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,420.0 | 600.0 | 4.03× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 452.3 | 112.0 | 4.04× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,450.0 | 1,100.0 | 4.05× faster |
| matmul | 1,024 elements | 893.5 | 220.8 | 4.05× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,650.0 | 900.0 | 4.06× faster |
| rollaxis | 16 × 64 | 500.5 | 123.0 | 4.07× faster |
| Arguments: searchsorted right | 8 elements | 780.0 | 190.0 | 4.11× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,795.0 | 7,005.0 | 4.11× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| sort | 3 elements, non-monotonic | 732.0 | 177.5 | 4.12× faster |
| 3D vector addition | existing row, tuple as left operand | 467.7 | 113.0 | 4.14× faster |
| unique: return index | 512 elements | 8,610.0 | 2,080.0 | 4.14× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,780.0 | 430.0 | 4.14× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 468.8 | 113.2 | 4.14× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 468.7 | 113.1 | 4.14× faster |
| identity | 2 × 2 | 1,101.5 | 265.5 | 4.15× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,450.0 | 3,000.0 | 4.15× faster |
| rollaxis | 1 × 3 | 537.5 | 129.5 | 4.15× faster |
| ptp | 1,024 elements | 1,567.0 | 377.0 | 4.16× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 459.3 | 110.3 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 1,200.0 | 4.17× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,180.0 | 1,000.0 | 4.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D vector addition | existing row, tuple as right operand | 468.9 | 112.0 | 4.19× faster |
| take | 3 elements | 698.5 | 166.5 | 4.20× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,295.0 | 6,970.0 | 4.20× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 950.0 | 4.21× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| integer operator.true divide | 3 elements, int64 | 567.2 | 134.3 | 4.22× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,500.0 | 1,300.0 | 4.23× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,990.0 | 1,650.0 | 4.24× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,365.0 | 1,030.0 | 4.24× faster |
| Output reuse: amax | 512 × 3, float64 | 8,960.0 | 2,110.0 | 4.25× faster |
| 3D vector addition | existing row, tuple as right operand | 477.2 | 112.3 | 4.25× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| zeros like: dtype=bool | 8 elements | 850.0 | 200.0 | 4.25× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,850.0 | 670.0 | 4.25× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 481.2 | 112.8 | 4.27× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,220.0 | 3,330.0 | 4.27× faster |
| Arguments: var correction | 512 × 3, float64 | 14,310.0 | 3,350.0 | 4.27× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,500.0 | 350.0 | 4.29× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 466.9 | 108.7 | 4.30× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,310.0 | 770.0 | 4.30× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,280.0 | 530.0 | 4.30× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,790.0 | 5,041.2 | 4.32× faster |
| zeros like: dtype=float | 8 elements | 830.0 | 190.0 | 4.37× faster |
| cumsum | 1,024 elements | 4,397.0 | 1,004.0 | 4.38× faster |
| Arguments: var ddof | 512 × 3, float64 | 15,165.0 | 3,455.0 | 4.39× faster |
| operator.matmul | 3 elements | 431.0 | 98.0 | 4.40× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,425.0 | 5,975.0 | 4.42× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,950.0 | 440.0 | 4.43× faster |
| interp | 1,024 elements | 3,449.0 | 777.0 | 4.44× faster |
| clip | 1,024 elements | 1,629.7 | 366.4 | 4.45× faster |
| zeros like: dtype=bool | 512 elements | 890.0 | 200.0 | 4.45× faster |
| linspace: endpoint=False | 512 samples | 3,030.0 | 680.0 | 4.46× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,560.0 | 350.0 | 4.46× faster |
| Array protocol: iter | 1,024 int64 elements | 22,001.0 | 4,916.9 | 4.47× faster |
| round | 1,024 elements | 854.8 | 190.7 | 4.48× faster |
| expand dims | 3 elements | 1,194.0 | 265.5 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| zeros like: dtype=int | 8 elements | 855.0 | 190.0 | 4.50× faster |
| expand dims | 1,024 elements | 1,187.0 | 263.5 | 4.50× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,850.0 | 410.0 | 4.51× faster |
| full like | 3 elements | 605.5 | 133.5 | 4.54× faster |
| broadcast to | 3 elements | 1,590.0 | 349.0 | 4.56× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,695.0 | 1,030.0 | 4.56× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,780.0 | 390.0 | 4.56× faster |
| zeros like: dtype=float | 512 elements | 1,050.0 | 230.0 | 4.57× faster |
| broadcast to | 1,024 elements | 1,598.5 | 349.5 | 4.57× faster |
| 2D vector cross product | pre-existing rows | 335.7 | 73.3 | 4.58× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,145.0 | 5,905.0 | 4.60× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 3D vector subtraction | existing row, tuple as right operand | 524.1 | 112.8 | 4.65× faster |
| inner | 3 elements | 470.5 | 100.0 | 4.71× faster |
| Output reuse: prod | 512 × 3, float64 | 4,520.0 | 960.0 | 4.71× faster |
| argwhere | 1,024 elements | 3,650.3 | 773.0 | 4.72× faster |
| rad2deg | 1,024 elements | 1,192.2 | 251.8 | 4.73× faster |
| array split | 1,024 elements | 4,404.0 | 925.5 | 4.76× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,570.0 | 540.0 | 4.76× faster |
| operator.matmul | 1,024 elements | 864.0 | 181.0 | 4.77× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,500.0 | 2,400.0 | 4.79× faster |
| around | 1,024 elements | 961.0 | 200.5 | 4.79× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,780.0 | 370.0 | 4.81× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,850.0 | 800.0 | 4.81× faster |
| degrees | 1,024 elements | 1,195.6 | 247.7 | 4.83× faster |
| interp.unordered | 3 elements | 583.5 | 120.5 | 4.84× faster |
| repeat | 3 elements | 641.0 | 131.5 | 4.87× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,295.0 | 470.0 | 4.88× faster |
| 2D vector dot product | pre-existing rows | 376.1 | 77.0 | 4.88× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,030.0 | 210.0 | 4.90× faster |
| full | 3 elements | 494.0 | 100.5 | 4.92× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,770.0 | 360.0 | 4.92× faster |
| interp | 3 elements | 584.0 | 118.5 | 4.93× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,775.0 | 360.0 | 4.93× faster |
| Array method: mean | 1,024 elements | 1,547.0 | 312.5 | 4.95× faster |
| meshgrid | two 3-element vectors | 7,187.5 | 1,448.0 | 4.96× faster |
| dot | 1,024 elements | 800.6 | 161.1 | 4.97× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,450.0 | 2,300.0 | 4.98× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,340.0 | 470.0 | 4.98× faster |
| dot | 3 elements | 368.0 | 73.9 | 4.98× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,590.0 | 1,120.0 | 4.99× faster |
| inner | 1,024 elements | 941.0 | 188.5 | 4.99× faster |
| array split | 3 elements | 3,827.5 | 766.0 | 5.00× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,100.0 | 220.0 | 5.00× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,900.0 | 380.0 | 5.00× faster |
| 3D vector dot product | pre-existing rows | 384.0 | 76.6 | 5.01× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,030.0 | 1,800.0 | 5.02× faster |
| zeros like: dtype=int | 512 elements | 1,030.0 | 205.0 | 5.02× faster |
| array | 1,024 elements | 18,758.0 | 3,714.4 | 5.05× faster |
| amax | 1,024 elements | 1,031.7 | 203.7 | 5.06× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,980.0 | 980.0 | 5.08× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,280.0 | 645.0 | 5.09× faster |
| split | 1,024 elements | 4,997.0 | 978.5 | 5.11× faster |
| Output reuse: isneginf | 8 × 3, float64 | 870.0 | 170.0 | 5.12× faster |
| split | 3 elements | 4,367.5 | 853.0 | 5.12× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,080.0 | 210.0 | 5.14× faster |
| hstack | 3 elements | 899.5 | 173.4 | 5.19× faster |
| Output reuse: vecdot | 512 × 3, float64 | 9,525.0 | 1,830.0 | 5.20× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,710.0 | 520.0 | 5.21× faster |
| 3D vector squared length | pre-existing rows | 383.8 | 73.6 | 5.21× faster |
| std | 1,024 elements | 6,288.5 | 1,202.5 | 5.23× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,870.0 | 930.0 | 5.24× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,050.0 | 200.0 | 5.25× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,155.0 | 600.0 | 5.26× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,685.0 | 510.0 | 5.26× faster |
| linalg.det | 32 × 32 | 6,670.2 | 1,256.9 | 5.31× faster |
| 2D vector squared length | pre-existing rows | 388.1 | 72.6 | 5.35× faster |
| squared length | 1,024 elements | 825.0 | 154.0 | 5.36× faster |
| amin | 1,024 elements | 1,040.5 | 194.2 | 5.36× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,260.0 | 1,340.0 | 5.42× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,360.0 | 250.0 | 5.44× faster |
| Array method: mean | 3 elements | 1,390.5 | 250.0 | 5.56× faster |
| argmin | 1,024 elements | 1,046.0 | 187.0 | 5.59× faster |
| determinant | 32 × 32 | 6,701.7 | 1,184.8 | 5.66× faster |
| squared length | 3 elements | 392.5 | 69.3 | 5.66× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,930.0 | 340.0 | 5.68× faster |
| Output reuse: sum | 8 × 3, float64 | 1,435.0 | 250.0 | 5.74× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,975.0 | 2,940.0 | 5.77× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,090.0 | 1,740.0 | 5.80× faster |
| Output reuse: prod | 8 × 3, float64 | 1,335.0 | 230.0 | 5.80× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,315.0 | 1,260.0 | 5.81× faster |
| Array protocol: contains | 1,024 int64 elements | 1,194.4 | 204.5 | 5.84× faster |
| ones | 3 elements | 564.1 | 96.3 | 5.86× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,380.0 | 1,770.0 | 5.86× faster |
| isclose | 1,024 elements | 10,257.5 | 1,748.0 | 5.87× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,430.0 | 2,280.0 | 5.89× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,830.0 | 480.0 | 5.90× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,115.0 | 1,715.0 | 5.90× faster |
| Arguments: unique options | 512 elements | 16,695.0 | 2,810.0 | 5.94× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,070.0 | 180.0 | 5.94× faster |
| ravel multi index | 1,024 elements | 3,965.0 | 663.5 | 5.98× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,730.0 | 455.0 | 6.00× faster |
| Output reuse: amin | 512 × 3, float64 | 8,950.0 | 1,490.0 | 6.01× faster |
| Output reuse: amax | 8 × 3, float64 | 1,510.0 | 250.0 | 6.04× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,090.0 | 180.0 | 6.06× faster |
| Output reuse: all | 8 × 3, float64 | 1,395.0 | 230.0 | 6.07× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,050.0 | 500.0 | 6.10× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,700.0 | 440.0 | 6.14× faster |
| diagflat | 32 elements | 2,562.0 | 415.0 | 6.17× faster |
| zeros like | 1,024 elements | 923.3 | 148.6 | 6.21× faster |
| linspace: dtype=int64 | 8 samples | 3,305.0 | 530.0 | 6.24× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,070.0 | 170.0 | 6.29× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,660.0 | 4,065.0 | 6.31× faster |
| Output reuse: amin | 8 × 3, float64 | 1,520.0 | 240.0 | 6.33× faster |
| argmin | 3 elements | 769.5 | 121.0 | 6.36× faster |
| unique: return index | 8 elements | 2,800.0 | 440.0 | 6.36× faster |
| sum | 1,024 elements | 1,163.6 | 182.3 | 6.38× faster |
| argmax | 3 elements | 773.5 | 120.5 | 6.42× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,800.0 | 280.0 | 6.43× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,350.0 | 210.0 | 6.43× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,290.0 | 200.0 | 6.45× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,100.0 | 1,100.0 | 6.45× faster |
| around | 3 elements | 733.5 | 113.5 | 6.46× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,400.0 | 4,050.0 | 6.52× faster |
| Output reuse: any | 8 × 3, float64 | 1,440.0 | 220.0 | 6.55× faster |
| linspace: dtype=float64 | 8 samples | 2,855.0 | 435.0 | 6.56× faster |
| random.uniform | 3 elements | 1,103.0 | 161.5 | 6.83× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,550.0 | 1,100.0 | 6.86× faster |
| linspace | 1,024 elements | 3,488.4 | 504.5 | 6.91× faster |
| allclose | 1,024 elements | 11,519.0 | 1,642.5 | 7.01× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,650.0 | 1,800.0 | 7.03× faster |
| linspace: dtype=bool | 8 samples | 3,100.0 | 440.0 | 7.05× faster |
| round | 3 elements | 672.2 | 95.2 | 7.06× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,100.0 | 1,000.0 | 7.10× faster |
| outer | 3 elements | 1,116.0 | 156.5 | 7.13× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,860.0 | 260.0 | 7.15× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,290.0 | 180.0 | 7.17× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,280.0 | 1,710.0 | 7.18× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| ones like | 3 elements | 792.0 | 110.0 | 7.20× faster |
| linspace: endpoint=False | 8 samples | 2,615.0 | 360.0 | 7.26× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,700.0 | 1,050.0 | 7.33× faster |
| tile | 1,024 elements | 2,284.5 | 311.5 | 7.33× faster |
| argsort | 3 elements, non-monotonic | 947.0 | 129.0 | 7.34× faster |
| Arguments: interp period | 8 elements | 6,140.0 | 835.0 | 7.35× faster |
| searchsorted | 3 elements | 662.0 | 90.0 | 7.36× faster |
| isneginf | 3 elements | 864.5 | 117.5 | 7.36× faster |
| diagflat | 3 elements | 2,322.5 | 315.5 | 7.36× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,860.0 | 250.0 | 7.44× faster |
| linspace: retstep=True | 8 samples | 2,830.0 | 380.0 | 7.45× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 27,040.0 | 3,630.0 | 7.45× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,700.0 | 1,700.0 | 7.47× faster |
| ptp | 3 elements | 1,421.0 | 189.5 | 7.50× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,500.0 | 1,000.0 | 7.50× faster |
| zeros like | 3 elements | 710.5 | 93.7 | 7.58× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,600.0 | 1,000.0 | 7.60× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,450.0 | 190.0 | 7.63× faster |
| prod | 3 elements | 957.0 | 125.0 | 7.66× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,485.0 | 3,420.0 | 7.74× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,040.0 | 3,490.0 | 7.75× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,300.0 | 800.0 | 7.88× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,475.0 | 3,470.0 | 7.92× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 800.0 | 8.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 800.0 | 8.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 800.0 | 8.00× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,605.0 | 3,440.0 | 8.02× faster |
| nansum | 1,024 elements, finite/NaN | 4,448.5 | 550.5 | 8.08× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| cumsum | 3 elements | 1,018.5 | 125.0 | 8.15× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,400.0 | 900.0 | 8.22× faster |
| cumprod | 3 elements | 945.5 | 114.8 | 8.24× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,600.0 | 800.0 | 8.25× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,940.0 | 235.0 | 8.26× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,675.0 | 3,470.0 | 8.26× faster |
| 2D vector squared distance | pre-existing rows | 618.8 | 74.3 | 8.33× faster |
| sum | 3 elements | 942.4 | 112.4 | 8.38× faster |
| mean | 1,024 elements | 1,825.0 | 215.0 | 8.49× faster |
| 3D vector squared distance | pre-existing rows | 621.4 | 73.2 | 8.49× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 800.0 | 8.50× faster |
| interp.unordered | 1,024 elements | 43,729.5 | 5,094.5 | 8.58× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,990.0 | 230.0 | 8.65× faster |
| isposinf | 3 elements | 1,019.5 | 117.5 | 8.68× faster |
| any | 1,024 elements | 1,358.5 | 156.5 | 8.68× faster |
| amax | 3 elements | 957.7 | 109.7 | 8.73× faster |
| squared distance | 3 elements | 649.2 | 74.2 | 8.75× faster |
| nanmax | 3 elements, finite/NaN | 1,709.5 | 193.0 | 8.86× faster |
| cross | 1,024 × 3 | 16,321.0 | 1,817.8 | 8.98× faster |
| amin | 3 elements | 971.0 | 107.6 | 9.02× faster |
| indices | 2 × 2 | 1,708.5 | 189.0 | 9.04× faster |
| Output reuse: any | 512 × 3, float64 | 4,890.0 | 540.0 | 9.06× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,750.0 | 190.0 | 9.21× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,940.0 | 210.0 | 9.24× faster |
| clip | 3 elements | 1,339.0 | 143.2 | 9.35× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,350.0 | 250.0 | 9.40× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,360.0 | 250.0 | 9.44× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,650.0 | 700.0 | 9.50× faster |
| fabs | 1,024 elements | 2,121.0 | 222.0 | 9.55× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 700.0 | 9.57× faster |
| any | 3 elements | 1,510.0 | 157.0 | 9.62× faster |
| interp.periodic | 3 elements | 5,618.0 | 575.0 | 9.77× faster |
| 3D vector length (norm) | pre-existing rows | 782.4 | 79.8 | 9.80× faster |
| linalg.norm | 3 elements | 767.4 | 78.1 | 9.83× faster |
| 3D vector distance | pre-existing rows | 1,066.9 | 108.3 | 9.85× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,510.0 | 860.0 | 9.90× faster |
| all | 3 elements | 1,218.2 | 122.7 | 9.93× faster |
| 2D vector distance | pre-existing rows | 1,047.9 | 105.2 | 9.96× faster |
| roll | 1,024 elements | 4,576.0 | 457.0 | 10.01× faster |
| Output reuse: all | 512 × 3, float64 | 5,035.0 | 500.0 | 10.07× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,050.0 | 600.0 | 10.08× faster |
| 2D vector length (norm) | pre-existing rows | 802.2 | 79.5 | 10.09× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,100.0 | 700.0 | 10.14× faster |
| distance | 3 elements | 1,066.5 | 105.0 | 10.16× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 600.0 | 10.17× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,841.5 | 2,005.5 | 10.39× faster |
| Output reuse: mean | 8 × 3, float64 | 2,650.0 | 250.0 | 10.60× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,250.0 | 300.0 | 10.83× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,550.0 | 600.0 | 10.92× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,010.0 | 180.0 | 11.17× faster |
| mean | 3 elements | 1,711.5 | 152.0 | 11.26× faster |
| Output reuse: std | 8 × 3, float64 | 5,560.0 | 490.0 | 11.35× faster |
| linalg.det | 3 × 3 | 1,592.8 | 136.5 | 11.67× faster |
| determinant | 3 × 3 | 1,630.4 | 136.7 | 11.93× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,300.0 | 600.0 | 12.17× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,867.0 | 1,711.5 | 12.19× faster |
| Output reuse: var | 8 × 3, float64 | 5,515.0 | 450.0 | 12.26× faster |
| nansum | 3 elements, finite/NaN | 2,714.5 | 220.0 | 12.34× faster |
| linspace | 3 elements | 2,571.5 | 207.2 | 12.41× faster |
| unique: return counts | 8 elements | 5,090.0 | 410.0 | 12.41× faster |
| Output reuse: nansum | 8 × 3, float64 | 3,000.0 | 240.0 | 12.50× faster |
| normalize | 3 elements | 1,170.3 | 90.3 | 12.96× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,310.0 | 2,150.0 | 13.17× faster |
| 3D vector normalization | pre-existing rows | 1,196.9 | 90.8 | 13.18× faster |
| Arguments: unique equal nan | 8 elements | 5,275.0 | 400.0 | 13.19× faster |
| 2D vector normalization | pre-existing rows | 1,199.3 | 90.1 | 13.31× faster |
| random.randint | 3 elements | 2,779.5 | 204.5 | 13.59× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,850.0 | 2,230.0 | 13.83× faster |
| argwhere | 3 elements | 1,624.0 | 116.8 | 13.90× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,935.0 | 570.0 | 13.92× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,495.0 | 1,960.0 | 14.03× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,740.0 | 620.0 | 14.10× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,640.0 | 1,930.0 | 14.32× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,595.0 | 1,920.0 | 14.37× faster |
| tile | 3 elements | 1,951.0 | 132.5 | 14.72× faster |
| roll | 3 elements | 4,203.5 | 284.5 | 14.78× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,725.0 | 385.0 | 14.87× faster |
| mean method: out | 512 × 4 × 3, float64 | 30,575.0 | 2,055.0 | 14.88× faster |
| Arguments: unique options | 8 elements | 9,275.0 | 610.0 | 15.20× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,015.0 | 390.0 | 15.42× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,610.0 | 360.0 | 15.58× faster |
| nanmin | 3 elements, finite/NaN | 1,730.0 | 110.5 | 15.66× faster |
| Array protocol: contains | 3 int64 elements | 1,070.0 | 68.1 | 15.71× faster |
| Arguments: var correction | 8 × 3, float64 | 5,645.0 | 340.0 | 16.60× faster |
| Arguments: std correction | 8 × 3, float64 | 5,945.0 | 355.0 | 16.75× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,815.0 | 1,540.0 | 16.76× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,620.0 | 330.0 | 17.03× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,675.0 | 1,460.0 | 17.59× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,585.0 | 1,430.0 | 18.59× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,230.0 | 850.0 | 19.09× faster |
| sum function: out | 512 × 4 × 3, float64 | 27,805.0 | 1,420.0 | 19.58× faster |
| unique | 3 elements | 5,000.0 | 220.6 | 22.67× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,350.0 | 710.0 | 28.66× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 150,460.0 | 4,885.0 | 30.80× faster |
| unique: axis=0, return index | 8 × 2 | 16,095.0 | 520.0 | 30.95× faster |
| unique: axis=0, return counts | 512 × 2 | 141,780.0 | 4,570.0 | 31.02× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 23,485.0 | 740.0 | 31.74× faster |
| std | 3 elements | 7,049.5 | 217.5 | 32.41× faster |
| unique: axis=0, return counts | 8 × 2 | 18,175.0 | 530.0 | 34.29× faster |
| isclose | 3 elements | 8,426.5 | 242.5 | 34.75× faster |
| unique: axis=0, return index | 512 × 2 | 144,670.0 | 3,920.0 | 36.91× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 196,725.0 | 5,040.0 | 39.03× faster |
| allclose | 3 elements | 9,832.5 | 141.5 | 69.49× faster |
| 3D vector cross product | pre-existing rows | 11,018.5 | 93.3 | 118.10× faster |
| Array protocol: repr | 3 int64 elements | 12,871.0 | 108.4 | 118.74× faster |
| cross | 3 elements | 11,653.5 | 96.5 | 120.76× faster |
| coplanar | 4 points | 13,465.0 | 50.0 | 269.30× faster |
| coplanar | 1,024 points | 697,240.5 | 979.0 | 712.20× faster |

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

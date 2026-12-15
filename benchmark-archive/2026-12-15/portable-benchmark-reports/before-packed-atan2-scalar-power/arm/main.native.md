# nvarray full benchmark (aarch64, linux)

**2026-12-14 16:50 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1992/1997**
Median nvarray vs NumPy: **2.21× faster** · Average nvarray vs NumPy: **3.83× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 3 elements | 69.5 | 72.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 69.5 | 72.0 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 69.5 | 71.5 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 70.0 | 72.0 | 1.03× slower |
| Array method: tolist **NumPy wins** | 3 elements | 128.0 | 128.2 | 1.00× slower |
| Array protocol: len | 1,024 int64 elements | 54.5 | 54.1 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 212.3 | 210.2 | 1.01× faster |
| Output reuse: multiply | 512 × 3, float64 | 690.0 | 680.1 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 56.3 | 54.7 | 1.03× faster |
| zeros | 1,024 elements | 212.0 | 201.4 | 1.05× faster |
| Array method: tolist | 1,024 elements | 16,270.0 | 15,373.0 | 1.06× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 73,093.6 | 68,796.6 | 1.06× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 90,051.6 | 84,021.1 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 76,743.1 | 70,262.6 | 1.09× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,233.3 | 1,122.1 | 1.10× faster |
| Array protocol: reversed | 3 int64 elements | 269.3 | 244.4 | 1.10× faster |
| Arguments: asarray copy | 512 × 3, float64 | 155.0 | 140.0 | 1.11× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,500.0 | 1.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,500.0 | 1.12× faster |
| Array method: transpose | 1,024 elements | 189.5 | 169.0 | 1.12× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| Output reuse: sqrt | 512 × 3, float64 | 800.0 | 700.0 | 1.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,600.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array method: tobytes | 3 elements | 101.7 | 87.9 | 1.16× faster |
| Arguments: fromiter count | 512 Python integers | 6,950.0 | 5,975.0 | 1.16× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 152.0 | 130.5 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,443.5 | 1,229.0 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 233.5 | 197.0 | 1.19× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 950.0 | 800.0 | 1.19× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,000.0 | 840.0 | 1.19× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 60,466.0 | 50,758.5 | 1.19× faster |
| interp | 1,024 elements | 3,317.0 | 2,778.0 | 1.19× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,500.0 | 1.20× faster |
| Array method: transpose | 3 elements | 208.0 | 173.0 | 1.20× faster |
| fromiter | 1,024 elements | 13,489.0 | 11,196.0 | 1.20× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,240.0 | 10,930.0 | 1.21× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,600.0 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Array method: prod | 1,024 elements | 1,769.5 | 1,426.5 | 1.24× faster |
| Output reuse: sign | 512 × 3, float64 | 1,030.0 | 830.0 | 1.24× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,110.0 | 10,560.0 | 1.24× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 400.0 | 1.25× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,200.0 | 8,100.0 | 1.26× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 135.0 | 1.26× faster |
| Array method: reshape | 1,024 elements | 177.6 | 140.6 | 1.26× faster |
| add | 1,024 elements | 428.6 | 338.7 | 1.27× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,280.0 | 1,010.0 | 1.27× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 690.0 | 540.0 | 1.28× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| concatenate | 1,024 elements | 708.5 | 550.5 | 1.29× faster |
| maximum | 1,024 elements | 436.7 | 338.1 | 1.29× faster |
| Array method: ravel | 3 elements | 114.2 | 88.3 | 1.29× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,850.0 | 2,200.0 | 1.30× faster |
| Output reuse: isinf | 512 × 3, float64 | 480.0 | 370.0 | 1.30× faster |
| multiply | 1,024 elements | 438.1 | 337.6 | 1.30× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 7,700.0 | 1.30× faster |
| Array method: ravel | 1,024 elements | 115.3 | 88.5 | 1.30× faster |
| Output reuse: divmod | 8 × 3, float64 | 800.0 | 610.0 | 1.31× faster |
| nvarray | 3 elements | 128.9 | 98.1 | 1.31× faster |
| hypot | 1,024 elements | 4,443.4 | 3,377.8 | 1.32× faster |
| sign | 1,024 elements | 717.3 | 544.9 | 1.32× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,040.0 | 790.0 | 1.32× faster |
| integer remainder | 1,024 elements, int64 | 1,619.7 | 1,230.0 | 1.32× faster |
| Output reuse: isnan | 512 × 3, float64 | 490.0 | 370.0 | 1.32× faster |
| arange | 1,024 elements | 626.8 | 473.2 | 1.32× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,990.0 | 10,530.0 | 1.33× faster |
| integer mod | 1,024 elements, int64 | 1,725.8 | 1,295.1 | 1.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| unique | 1,024 elements | 8,552.1 | 6,373.6 | 1.34× faster |
| subtract | 1,024 elements | 432.5 | 321.0 | 1.35× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,374.3 | 1,017.5 | 1.35× faster |
| in-place mod | 1,024 elements | 2,300.0 | 1,700.0 | 1.35× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,691.4 | 1,248.2 | 1.36× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,435.0 | 5,485.0 | 1.36× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 700.0 | 1.36× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 700.0 | 1.36× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,500.0 | 1.36× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,500.0 | 1.36× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,800.0 | 7,200.0 | 1.36× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 2,200.0 | 1.36× faster |
| squeeze | 1 × 3 | 236.0 | 173.0 | 1.36× faster |
| sqrt | 1,024 elements | 613.0 | 448.7 | 1.37× faster |
| empty | 1,024 elements | 149.9 | 109.7 | 1.37× faster |
| true divide | 1,024 elements | 483.7 | 353.0 | 1.37× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 550.0 | 400.0 | 1.38× faster |
| Output reuse: degrees | 8 × 3, float64 | 330.0 | 240.0 | 1.38× faster |
| divide | 1,024 elements | 479.3 | 347.7 | 1.38× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,890.0 | 2,820.0 | 1.38× faster |
| flip | 1,024 elements | 353.5 | 256.0 | 1.38× faster |
| empty | 3 elements | 126.8 | 91.6 | 1.38× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 650.0 | 1.38× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 650.0 | 1.38× faster |
| concatenate | 3 elements | 404.5 | 292.0 | 1.39× faster |
| Arguments: bincount weights | 8 elements | 390.0 | 280.0 | 1.39× faster |
| minimum | 1,024 elements | 474.6 | 339.4 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,950.0 | 2,100.0 | 1.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,000.0 | 7,100.0 | 1.41× faster |
| flip | 3 elements | 346.5 | 246.0 | 1.41× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 850.0 | 1.41× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 850.0 | 1.41× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 850.0 | 1.41× faster |
| count nonzero | 1,024 elements | 515.0 | 363.5 | 1.42× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,920.0 | 2,050.0 | 1.42× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| in-place power | 1,024 elements | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: radians | 8 × 3, float64 | 330.0 | 230.0 | 1.43× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,950.0 | 1.44× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,450.0 | 2,400.0 | 1.44× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,150.0 | 800.0 | 1.44× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,840.0 | 4,060.0 | 1.44× faster |
| integer floor divide | 1,024 elements, int64 | 1,182.0 | 821.3 | 1.44× faster |
| zeros | 3 elements | 129.1 | 89.7 | 1.44× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 360.0 | 250.0 | 1.44× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,270.0 | 1,575.0 | 1.44× faster |
| atleast 1d | 3 elements | 210.0 | 145.5 | 1.44× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,240.0 | 3,630.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,300.0 | 900.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,300.0 | 900.0 | 1.44× faster |
| nvarray | 1,024 elements | 214.2 | 147.8 | 1.45× faster |
| logical xor | 1,024 elements | 869.6 | 599.2 | 1.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 800.0 | 550.0 | 1.45× faster |
| Output reuse: logical not | 8 × 3, float64 | 320.0 | 220.0 | 1.45× faster |
| Output reuse: abs | 512 × 3, float64 | 480.0 | 330.0 | 1.45× faster |
| arctan | 1,024 elements | 3,384.5 | 2,319.0 | 1.46× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 905.0 | 620.0 | 1.46× faster |
| less equal | 1,024 elements | 408.1 | 279.5 | 1.46× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 2,600.0 | 1.46× faster |
| Arguments: fromiter count | 8 Python integers | 570.0 | 390.0 | 1.46× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,500.0 | 1.47× faster |
| greater | 1,024 elements | 411.1 | 280.2 | 1.47× faster |
| array | 3 elements | 221.9 | 150.4 | 1.48× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 2,100.0 | 1.48× faster |
| operator.floordiv | 1,024 elements | 1,225.9 | 830.4 | 1.48× faster |
| atleast 1d | 1,024 elements | 217.0 | 146.5 | 1.48× faster |
| var | 3 elements | 4,810.0 | 3,245.0 | 1.48× faster |
| Output reuse: isfinite | 512 × 3, float64 | 460.0 | 310.0 | 1.48× faster |
| sqrt out | 512 elements | 490.0 | 330.0 | 1.48× faster |
| random.rand | 1,024 elements | 3,880.0 | 2,601.0 | 1.49× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| where(condition): 1d | 8 elements | 330.0 | 220.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,050.0 | 700.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 750.0 | 500.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| operator.divmod | 1,024 elements | 1,915.0 | 1,276.5 | 1.50× faster |
| isnan | 1,024 elements | 364.0 | 242.0 | 1.50× faster |
| isinf | 1,024 elements | 365.0 | 242.5 | 1.51× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,791.0 | 1,853.0 | 1.51× faster |
| Output reuse: log1p | 8 × 3, float64 | 400.0 | 265.0 | 1.51× faster |
| Array method: reshape | 3 elements | 177.0 | 117.2 | 1.51× faster |
| Output reuse: add | 512 × 3, float64 | 680.0 | 450.0 | 1.51× faster |
| Output reuse: subtract | 512 × 3, float64 | 680.0 | 450.0 | 1.51× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,255.0 | 830.0 | 1.51× faster |
| power | 3 elements | 261.2 | 172.7 | 1.51× faster |
| var | 1,024 elements | 5,635.0 | 3,724.5 | 1.51× faster |
| Output reuse: trunc | 512 × 3, float64 | 500.0 | 330.0 | 1.52× faster |
| Output reuse: square | 512 × 3, float64 | 500.0 | 330.0 | 1.52× faster |
| Arguments: transpose axes | 512 × 3, float64 | 425.0 | 280.0 | 1.52× faster |
| random.seed | seed value | 1,443.5 | 951.0 | 1.52× faster |
| Output reuse: arctan | 8 × 3, float64 | 380.0 | 250.0 | 1.52× faster |
| bitwise or | 1,024 elements | 473.5 | 311.3 | 1.52× faster |
| divmod | 1,024 elements | 5,475.8 | 3,599.1 | 1.52× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,845.0 | 3,840.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| Arguments: bincount weights | 512 elements | 945.0 | 620.0 | 1.52× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,520.0 | 4,925.0 | 1.53× faster |
| float64 | scalar 1,024 | 124.5 | 81.5 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,500.0 | 3,600.0 | 1.53× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,050.0 | 3,300.0 | 1.53× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,750.0 | 3,100.0 | 1.53× faster |
| Output reuse: signbit | 512 × 3, float64 | 445.0 | 290.0 | 1.53× faster |
| integer greater equal | 1,024 elements, int64 | 420.0 | 273.3 | 1.54× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 650.0 | 1.54× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 650.0 | 1.54× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 650.0 | 1.54× faster |
| radians | 3 elements | 217.0 | 141.0 | 1.54× faster |
| equal | 1,024 elements | 402.2 | 261.1 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,700.0 | 2,400.0 | 1.54× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 710.0 | 460.0 | 1.54× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 850.0 | 550.0 | 1.55× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 2,200.0 | 1.55× faster |
| bincount | 3 elements | 240.5 | 155.5 | 1.55× faster |
| integer less equal | 1,024 elements, int64 | 406.0 | 262.2 | 1.55× faster |
| integer greater | 1,024 elements, int64 | 406.8 | 262.5 | 1.55× faster |
| indices | 32 × 32 | 2,342.5 | 1,511.5 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 2,450.0 | 1.55× faster |
| Arguments: transpose axes | 8 × 3, float64 | 450.0 | 290.0 | 1.55× faster |
| integer equal | 1,024 elements, int64 | 405.4 | 261.2 | 1.55× faster |
| float64 | scalar 3 | 125.0 | 80.5 | 1.55× faster |
| Arguments: take clip | 512 × 3, float64 | 1,910.0 | 1,230.0 | 1.55× faster |
| Output reuse: round | 512 × 3, float64 | 940.0 | 605.0 | 1.55× faster |
| integer divmod | 1,024 elements, int64 | 1,994.8 | 1,283.6 | 1.55× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 810.0 | 520.0 | 1.56× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,680.0 | 1,720.1 | 1.56× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,600.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,300.0 | 1.57× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 3,000.0 | 1.57× faster |
| Arguments: astype dtype | 512 × 3, float64 | 580.0 | 370.0 | 1.57× faster |
| mod | 1,024 elements | 4,908.7 | 3,130.6 | 1.57× faster |
| greater equal | 1,024 elements | 408.2 | 259.9 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,100.0 | 700.0 | 1.57× faster |
| degrees | 3 elements | 219.4 | 139.5 | 1.57× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,260.0 | 3,340.0 | 1.57× faster |
| Output reuse: trunc | 8 × 3, float64 | 315.0 | 200.0 | 1.58× faster |
| integer less | 1,024 elements, int64 | 407.0 | 258.4 | 1.58× faster |
| integer operator.greater equal | 1,024 elements, int64 | 424.6 | 269.3 | 1.58× faster |
| less | 1,024 elements | 430.8 | 272.1 | 1.58× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 950.0 | 600.0 | 1.58× faster |
| Output reuse: log | 8 × 3, float64 | 380.0 | 240.0 | 1.58× faster |
| Output reuse: log2 | 8 × 3, float64 | 380.0 | 240.0 | 1.58× faster |
| mod | 3 elements | 251.8 | 158.9 | 1.58× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,910.0 | 4,355.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| iterable | 1,024 elements | 110.5 | 69.5 | 1.59× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,320.0 | 830.0 | 1.59× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,200.0 | 1.59× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 9,300.0 | 1.59× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 7,600.0 | 1.59× faster |
| fmin | 1,024 elements | 447.0 | 280.5 | 1.59× faster |
| Output reuse: floor | 512 × 3, float64 | 510.0 | 320.0 | 1.59× faster |
| Output reuse: ceil | 512 × 3, float64 | 495.0 | 310.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| Output reuse: square | 8 × 3, float64 | 320.0 | 200.0 | 1.60× faster |
| Output reuse: take | 8 × 3, float64 | 1,090.0 | 680.0 | 1.60× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,800.0 | 1.60× faster |
| remainder | 3 elements | 255.0 | 159.0 | 1.60× faster |
| Array method: astype | 1,024 elements | 462.0 | 287.7 | 1.61× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,800.0 | 6,100.0 | 1.61× faster |
| deg2rad | 3 elements | 216.9 | 134.9 | 1.61× faster |
| bitwise xor | 1,024 elements | 463.4 | 288.1 | 1.61× faster |
| iterable | 3 elements | 111.0 | 69.0 | 1.61× faster |
| bitwise and | 1,024 elements | 485.1 | 301.4 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 2,050.0 | 1.61× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,900.0 | 1.61× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 3,100.0 | 1.61× faster |
| pow | 1,024 elements | 6,817.7 | 4,225.7 | 1.61× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 485.0 | 300.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 2,100.0 | 1.62× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,700.0 | 1,050.0 | 1.62× faster |
| Arguments: empty like shape | 8 × 3, float64 | 340.0 | 210.0 | 1.62× faster |
| Array method: all | 1,024 elements | 789.3 | 487.5 | 1.62× faster |
| trunc | 1,024 elements | 383.0 | 236.5 | 1.62× faster |
| round.decimals | 1,024 elements | 2,240.5 | 1,383.0 | 1.62× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,470.0 | 4,610.0 | 1.62× faster |
| integer not equal | 1,024 elements, int64 | 439.2 | 270.6 | 1.62× faster |
| integer operator.less | 1,024 elements, int64 | 442.9 | 272.8 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 390.0 | 240.0 | 1.62× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,220.0 | 750.0 | 1.63× faster |
| Array method: copy | 3 elements | 173.0 | 106.3 | 1.63× faster |
| frombuffer.writable | 3 elements | 194.5 | 119.5 | 1.63× faster |
| multiply | 3 elements | 242.9 | 149.0 | 1.63× faster |
| sin out | 8 elements | 310.0 | 190.0 | 1.63× faster |
| subtract | 3 elements | 246.8 | 151.2 | 1.63× faster |
| remainder | 1,024 elements | 4,910.3 | 3,006.8 | 1.63× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,800.0 | 6,000.0 | 1.63× faster |
| Output reuse: rint | 512 × 3, float64 | 490.0 | 300.0 | 1.63× faster |
| fmax | 1,024 elements | 452.5 | 277.0 | 1.63× faster |
| operator.xor | 1,024 elements | 491.2 | 300.5 | 1.63× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 850.0 | 520.0 | 1.63× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,390.0 | 850.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 550.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 2,200.0 | 1.64× faster |
| log1p | 1,024 elements | 4,977.0 | 3,039.5 | 1.64× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,900.0 | 3,600.0 | 1.64× faster |
| fromiter | 3 elements | 456.0 | 278.0 | 1.64× faster |
| add | 3 elements | 261.5 | 159.2 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| Output reuse: concatenate | 8 × 3, float64 | 575.0 | 350.0 | 1.64× faster |
| Output reuse: divide | 512 × 3, float64 | 740.0 | 450.0 | 1.64× faster |
| Output reuse: negative | 512 × 3, float64 | 510.0 | 310.0 | 1.65× faster |
| Output reuse: arcsin | 8 × 3, float64 | 395.0 | 240.0 | 1.65× faster |
| floor divide | 1,024 elements | 4,952.3 | 3,007.9 | 1.65× faster |
| rad2deg | 3 elements | 228.2 | 138.6 | 1.65× faster |
| integer operator.equal | 1,024 elements, int64 | 433.6 | 263.1 | 1.65× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,700.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 2,000.0 | 1.65× faster |
| Array method: copy | 1,024 elements | 322.2 | 195.2 | 1.65× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 380.0 | 230.0 | 1.65× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 6,350.0 | 1.65× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 860.0 | 520.0 | 1.65× faster |
| Array protocol: unpickle | 3 int64 elements | 2,518.7 | 1,520.9 | 1.66× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,730.0 | 4,660.0 | 1.66× faster |
| integer operator.less equal | 1,024 elements, int64 | 455.5 | 274.5 | 1.66× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 7,050.0 | 1.66× faster |
| around.decimals | 1,024 elements | 2,370.5 | 1,426.0 | 1.66× faster |
| Array method: flatten | 3 elements | 177.1 | 106.5 | 1.66× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,000.0 | 1,200.0 | 1.67× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| Output reuse: expm1 | 8 × 3, float64 | 400.0 | 240.0 | 1.67× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 300.0 | 1.67× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 535.0 | 320.0 | 1.67× faster |
| Array method: flatten | 1,024 elements | 326.9 | 195.5 | 1.67× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,550.0 | 6,300.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,850.0 | 1,700.0 | 1.68× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,350.0 | 1,400.0 | 1.68× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,475.0 | 9,215.0 | 1.68× faster |
| pow | 3 elements | 276.1 | 164.2 | 1.68× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 2,200.0 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 2,200.0 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,200.0 | 1.68× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,600.0 | 5,700.0 | 1.68× faster |
| power | 1,024 elements | 7,185.8 | 4,263.5 | 1.69× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| integer operator.greater | 1,024 elements, int64 | 442.9 | 262.2 | 1.69× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,500.0 | 1.69× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,650.0 | 5,700.0 | 1.69× faster |
| Output reuse: log | 512 × 3, float64 | 5,570.0 | 3,290.0 | 1.69× faster |
| left shift | 1,024 elements | 535.7 | 316.2 | 1.69× faster |
| not equal | 1,024 elements | 461.0 | 271.9 | 1.70× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,560.0 | 920.0 | 1.70× faster |
| arcsinh | 1,024 elements | 6,916.5 | 4,074.5 | 1.70× faster |
| fabs | 3 elements | 231.0 | 136.0 | 1.70× faster |
| vecdot | 1,024 elements | 870.5 | 512.5 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 850.0 | 500.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 850.0 | 500.0 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 510.0 | 300.0 | 1.70× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,580.0 | 3,280.1 | 1.70× faster |
| where(condition): 2d | 8 × 2 | 520.0 | 305.0 | 1.70× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 580.0 | 340.0 | 1.71× faster |
| isfinite | 1,024 elements | 351.5 | 206.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,050.0 | 1.71× faster |
| Output reuse: log10 | 8 × 3, float64 | 410.0 | 240.0 | 1.71× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 493.5 | 288.8 | 1.71× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 3,100.0 | 1.71× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 3,100.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 2,450.0 | 1.71× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,150.0 | 3,000.0 | 1.72× faster |
| trunc | 3 elements | 239.5 | 139.5 | 1.72× faster |
| frombuffer.writable | 1,024 elements | 204.0 | 118.5 | 1.72× faster |
| unique: return counts | 512 elements | 7,205.0 | 4,185.0 | 1.72× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,800.0 | 1.72× faster |
| Output reuse: positive | 8 × 3, float64 | 310.0 | 180.0 | 1.72× faster |
| floor divide | 3 elements | 253.6 | 147.1 | 1.72× faster |
| floor | 1,024 elements | 373.1 | 216.4 | 1.72× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 2,900.0 | 1.72× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,450.0 | 1.72× faster |
| Output reuse: maximum | 512 × 3, float64 | 880.0 | 510.0 | 1.73× faster |
| atleast 2d | 3 elements | 385.0 | 223.0 | 1.73× faster |
| copysign | 3 elements | 259.0 | 150.0 | 1.73× faster |
| operator.right shift | 1,024 elements | 570.5 | 330.2 | 1.73× faster |
| Output reuse: minimum | 512 × 3, float64 | 890.0 | 515.0 | 1.73× faster |
| Arguments: take clip | 8 × 3, float64 | 830.0 | 480.0 | 1.73× faster |
| logical or | 1,024 elements | 755.5 | 436.3 | 1.73× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 750.0 | 1.73× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 750.0 | 1.73× faster |
| integer operator.subtract | 1,024 elements, int64 | 505.3 | 291.5 | 1.73× faster |
| prod | 1,024 elements | 2,257.5 | 1,299.0 | 1.74× faster |
| Output reuse: less | 512 × 3, float64 | 600.0 | 345.0 | 1.74× faster |
| log | 1,024 elements | 3,663.5 | 2,099.0 | 1.75× faster |
| atleast 2d | 1,024 elements | 391.0 | 224.0 | 1.75× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,700.0 | 6,700.0 | 1.75× faster |
| right shift | 1,024 elements | 551.7 | 315.4 | 1.75× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,200.0 | 2,400.0 | 1.75× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,960.0 | 1,120.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 630.0 | 360.0 | 1.75× faster |
| integer minimum | 1,024 elements, int64 | 440.4 | 251.5 | 1.75× faster |
| integer operator.not equal | 1,024 elements, int64 | 479.9 | 273.7 | 1.75× faster |
| Output reuse: vecdot | 8 × 3, float64 | 580.0 | 330.0 | 1.76× faster |
| Output reuse: tan | 512 × 3, float64 | 5,820.0 | 3,310.0 | 1.76× faster |
| signbit | 1,024 elements | 340.5 | 193.5 | 1.76× faster |
| logical and | 1,024 elements | 771.1 | 438.0 | 1.76× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 2,100.0 | 1.76× faster |
| operator.left shift | 1,024 elements | 526.9 | 298.8 | 1.76× faster |
| Output reuse: rint | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: invert | 8 × 3, int64 | 300.0 | 170.0 | 1.76× faster |
| take | 1,024 elements | 1,398.5 | 792.0 | 1.77× faster |
| fmin.different | 1,024 elements | 434.5 | 246.0 | 1.77× faster |
| Output reuse: cos | 8 × 3, float64 | 380.0 | 215.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 390.0 | 220.0 | 1.77× faster |
| Output reuse: tan | 8 × 3, float64 | 390.0 | 220.0 | 1.77× faster |
| Output reuse: arccos | 8 × 3, float64 | 390.0 | 220.0 | 1.77× faster |
| arcsinh | 3 elements | 256.5 | 144.5 | 1.78× faster |
| 2D vector subtraction | pre-existing rows | 265.6 | 149.5 | 1.78× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,200.0 | 6,300.0 | 1.78× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 450.0 | 1.78× faster |
| Output reuse: sign | 8 × 3, float64 | 320.0 | 180.0 | 1.78× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 510.9 | 287.3 | 1.78× faster |
| 3D vector component-wise multiplication | pre-existing rows | 270.0 | 151.7 | 1.78× faster |
| arcsin | 1,024 elements | 4,083.5 | 2,292.5 | 1.78× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 2,300.0 | 1.78× faster |
| Arguments: empty like shape | 512 × 3, float64 | 410.0 | 230.0 | 1.78× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 222.0 | 124.5 | 1.78× faster |
| integer multiply | 1,024 elements, int64 | 648.0 | 362.9 | 1.79× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,000.0 | 5,600.0 | 1.79× faster |
| 3D vector subtraction | pre-existing rows | 269.6 | 150.8 | 1.79× faster |
| integer subtract | 1,024 elements, int64 | 498.7 | 278.9 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,900.0 | 1.79× faster |
| diagonal | 1 × 3 | 509.5 | 284.5 | 1.79× faster |
| fmax | 3 elements | 270.5 | 151.0 | 1.79× faster |
| diagonal | 32 × 32 | 516.0 | 287.5 | 1.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| square | 1,024 elements | 398.0 | 221.0 | 1.80× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,550.0 | 5,300.0 | 1.80× faster |
| log2 | 1,024 elements | 3,816.0 | 2,111.0 | 1.81× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 2,100.0 | 1.81× faster |
| integer maximum | 1,024 elements, int64 | 447.7 | 247.2 | 1.81× faster |
| sqrt out | 8 elements | 290.0 | 160.0 | 1.81× faster |
| array split | 1,024 elements | 4,566.0 | 2,514.5 | 1.82× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,450.0 | 3,000.0 | 1.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,000.0 | 550.0 | 1.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,000.0 | 1,100.0 | 1.82× faster |
| Output reuse: equal | 512 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 5,600.0 | 1.82× faster |
| Output reuse: right shift | 8 × 3, int64 | 510.0 | 280.0 | 1.82× faster |
| Output reuse: sqrt | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: floor | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: isnan | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: signbit | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| logical xor | 3 elements | 251.4 | 137.8 | 1.82× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 6,300.0 | 1.83× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,200.0 | 2,300.0 | 1.83× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,700.0 | 6,400.0 | 1.83× faster |
| rint | 1,024 elements | 385.0 | 210.5 | 1.83× faster |
| empty like | 3 elements | 215.0 | 117.5 | 1.83× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,300.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| exp | 1,024 elements | 3,199.5 | 1,743.5 | 1.84× faster |
| ceil | 1,024 elements | 370.7 | 202.0 | 1.84× faster |
| Output reuse: exp | 512 × 3, float64 | 4,855.0 | 2,640.0 | 1.84× faster |
| square | 3 elements | 252.0 | 137.0 | 1.84× faster |
| Output reuse: sinh | 8 × 3, float64 | 460.0 | 250.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,050.0 | 2,200.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,950.0 | 1,600.0 | 1.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,900.0 | 5,900.0 | 1.85× faster |
| Output reuse: less equal | 512 × 3, float64 | 610.0 | 330.0 | 1.85× faster |
| Output reuse: greater | 512 × 3, float64 | 610.0 | 330.0 | 1.85× faster |
| Output reuse: greater equal | 512 × 3, float64 | 610.0 | 330.0 | 1.85× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 11,115.0 | 6,010.0 | 1.85× faster |
| integer divmod | 3 elements, int64 | 544.6 | 294.3 | 1.85× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,665.0 | 16,025.0 | 1.85× faster |
| copy | 1,024 elements | 451.5 | 243.5 | 1.85× faster |
| Output reuse: clip | 512 × 3, float64 | 1,800.0 | 970.0 | 1.86× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,497.6 | 2,423.4 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.0 | 5,600.0 | 1.86× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 700.0 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,600.0 | 1,400.0 | 1.86× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 210.0 | 1.86× faster |
| 3D vector addition | pre-existing rows | 279.9 | 150.5 | 1.86× faster |
| integer negative | 1,024 elements, int64 | 366.4 | 196.9 | 1.86× faster |
| rint | 3 elements | 228.0 | 122.5 | 1.86× faster |
| fmin | 3 elements | 282.0 | 151.5 | 1.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,050.0 | 1,100.0 | 1.86× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| Arguments: astype dtype | 8 × 3, float64 | 280.0 | 150.0 | 1.87× faster |
| arctan2 | 3 elements | 269.4 | 144.3 | 1.87× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,100.0 | 5,400.0 | 1.87× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 580.0 | 310.0 | 1.87× faster |
| 2D vector addition | pre-existing rows | 281.6 | 150.5 | 1.87× faster |
| ndim | 1,024 elements | 160.0 | 85.5 | 1.87× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,550.0 | 3,500.0 | 1.87× faster |
| Arguments: tobytes order | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| integer operator.multiply | 1,024 elements, int64 | 670.7 | 357.6 | 1.88× faster |
| ndim | 3 elements | 159.5 | 85.0 | 1.88× faster |
| true divide | 3 elements | 248.9 | 132.6 | 1.88× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,700.0 | 1.88× faster |
| Output reuse: ceil | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| Output reuse: isinf | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| Output reuse: isfinite | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| 2D vector component-wise multiplication | pre-existing rows | 279.1 | 148.2 | 1.88× faster |
| sinh | 3 elements | 251.5 | 133.5 | 1.88× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,600.0 | 6,150.0 | 1.89× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,950.0 | 5,800.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| frombuffer | 1,024 elements | 221.0 | 117.0 | 1.89× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,257.3 | 665.1 | 1.89× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,010.0 | 4,235.0 | 1.89× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,600.0 | 5,600.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 2,800.0 | 1.89× faster |
| Output reuse: floor divide | 8 × 3, float64 | 550.0 | 290.0 | 1.90× faster |
| divide | 3 elements | 241.2 | 127.1 | 1.90× faster |
| frombuffer | 3 elements | 221.5 | 116.5 | 1.90× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,600.0 | 6,100.0 | 1.90× faster |
| signbit | 3 elements | 238.0 | 125.0 | 1.90× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,200.0 | 5,350.0 | 1.91× faster |
| Output reuse: left shift | 8 × 3, int64 | 515.0 | 270.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 840.0 | 440.0 | 1.91× faster |
| Output reuse: fmax | 512 × 3, float64 | 840.0 | 440.0 | 1.91× faster |
| Output reuse: fmin | 512 × 3, float64 | 840.0 | 440.0 | 1.91× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,020.0 | 15,200.0 | 1.91× faster |
| hypot | 3 elements | 247.9 | 129.8 | 1.91× faster |
| split | 1,024 elements | 4,960.5 | 2,595.0 | 1.91× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,100.0 | 5,800.0 | 1.91× faster |
| random.uniform | 1,024 elements | 4,866.5 | 2,542.5 | 1.91× faster |
| integer power | 3 elements, int64 | 239.3 | 124.9 | 1.92× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,150.0 | 600.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| bincount | 1,024 elements | 1,254.5 | 654.5 | 1.92× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,100.0 | 6,300.0 | 1.92× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,100.0 | 6,300.0 | 1.92× faster |
| integer pow | 1,024 elements, int64 | 1,487.0 | 774.1 | 1.92× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,350.0 | 1.93× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,350.0 | 1.93× faster |
| operator.divmod | 3 elements | 575.5 | 298.7 | 1.93× faster |
| arange | 3 elements | 271.3 | 140.7 | 1.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 2,800.0 | 1.93× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 945.1 | 490.0 | 1.93× faster |
| abs | 1,024 elements | 393.7 | 204.0 | 1.93× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 850.0 | 440.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,500.0 | 1.93× faster |
| Arguments: take wrap | 8 × 3, float64 | 870.0 | 450.0 | 1.93× faster |
| normalize | 1,024 elements | 1,903.3 | 983.7 | 1.93× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,000.0 | 6,200.0 | 1.94× faster |
| where(condition): 1d | 512 elements | 1,200.0 | 620.0 | 1.94× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,550.0 | 1.94× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,100.0 | 7,800.0 | 1.94× faster |
| integer true divide | 1,024 elements, int64 | 1,227.9 | 634.2 | 1.94× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,220.0 | 630.0 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,700.0 | 1.94× faster |
| Output reuse: fabs | 8 × 3, float64 | 330.0 | 170.0 | 1.94× faster |
| integer divide | 1,024 elements, int64 | 1,234.8 | 635.5 | 1.94× faster |
| interp.periodic | 1,024 elements | 24,915.5 | 12,822.0 | 1.94× faster |
| minimum | 3 elements | 250.0 | 128.6 | 1.94× faster |
| array split | 3 elements | 3,930.0 | 2,019.5 | 1.95× faster |
| bitwise xor | 3 elements | 240.9 | 123.6 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 2,000.0 | 1.95× faster |
| logical or | 3 elements | 260.6 | 133.4 | 1.95× faster |
| log1p | 3 elements | 245.5 | 125.5 | 1.96× faster |
| arcsin | 3 elements | 246.0 | 125.5 | 1.96× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,400.0 | 2,750.0 | 1.96× faster |
| integer equal | 3 elements, int64 | 245.1 | 124.8 | 1.96× faster |
| expm1 | 3 elements | 245.5 | 125.0 | 1.96× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,750.0 | 1,400.0 | 1.96× faster |
| Output reuse: remainder | 8 × 3, float64 | 550.0 | 280.0 | 1.96× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,400.0 | 5,800.0 | 1.97× faster |
| Output reuse: invert | 512 × 3, int64 | 570.0 | 290.0 | 1.97× faster |
| integer operator.power | 1,024 elements, int64 | 1,599.4 | 813.4 | 1.97× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12,000.0 | 6,100.0 | 1.97× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,150.0 | 1,600.0 | 1.97× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,150.0 | 1,600.0 | 1.97× faster |
| linalg.norm | 1,024 elements | 1,213.6 | 615.2 | 1.97× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,400.0 | 1.98× faster |
| integer add | 1,024 elements, int64 | 472.8 | 238.6 | 1.98× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 5,900.0 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,900.0 | 6,000.0 | 1.98× faster |
| absolute | 1,024 elements | 391.1 | 197.1 | 1.98× faster |
| Array method: min | 1,024 elements | 491.5 | 247.2 | 1.99× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,830.0 | 920.0 | 1.99× faster |
| squeeze | 1 × 16 × 64 | 234.0 | 117.5 | 1.99× faster |
| Array method: astype | 3 elements | 223.7 | 112.3 | 1.99× faster |
| integer mod | 3 elements, int64 | 240.1 | 120.4 | 1.99× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 2,600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,350.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 650.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 450.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| logical and | 3 elements | 257.0 | 128.5 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,460.0 | 730.0 | 2.00× faster |
| logical not | 1,024 elements | 702.9 | 350.9 | 2.00× faster |
| log2 | 3 elements | 244.5 | 122.0 | 2.00× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,450.0 | 5,700.0 | 2.01× faster |
| negative | 1,024 elements | 377.5 | 187.7 | 2.01× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,550.0 | 770.0 | 2.01× faster |
| floor | 3 elements | 220.3 | 109.4 | 2.01× faster |
| integer pow | 3 elements, int64 | 241.3 | 119.8 | 2.01× faster |
| ceil | 3 elements | 220.0 | 109.2 | 2.01× faster |
| Output reuse: not equal | 512 × 3, float64 | 665.0 | 330.0 | 2.02× faster |
| arctan | 3 elements | 261.0 | 129.5 | 2.02× faster |
| integer operator.negative | 1,024 elements, int64 | 393.6 | 195.2 | 2.02× faster |
| log | 3 elements | 242.0 | 120.0 | 2.02× faster |
| integer floor divide | 3 elements, int64 | 239.3 | 118.6 | 2.02× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 391.0 | 193.5 | 2.02× faster |
| exp | 3 elements | 242.5 | 120.0 | 2.02× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 32,405.0 | 16,030.0 | 2.02× faster |
| integer power | 1,024 elements, int64 | 1,563.9 | 771.5 | 2.03× faster |
| log10 | 3 elements | 260.5 | 128.5 | 2.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,900.0 | 10,800.0 | 2.03× faster |
| integer less | 3 elements, int64 | 254.0 | 125.2 | 2.03× faster |
| log10 | 1,024 elements | 5,668.5 | 2,794.0 | 2.03× faster |
| Array method: max | 1,024 elements | 473.9 | 233.5 | 2.03× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 650.0 | 320.0 | 2.03× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,600.0 | 5,700.0 | 2.04× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,850.0 | 1,400.0 | 2.04× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,850.0 | 1,400.0 | 2.04× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,100.0 | 5,450.0 | 2.04× faster |
| maximum | 3 elements | 250.5 | 122.9 | 2.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,900.0 | 2,400.0 | 2.04× faster |
| fmin.different | 3 elements | 240.5 | 117.5 | 2.05× faster |
| integer not equal | 3 elements, int64 | 246.7 | 120.5 | 2.05× faster |
| bitwise or | 3 elements | 245.1 | 119.7 | 2.05× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 410.0 | 200.0 | 2.05× faster |
| isfinite | 3 elements | 243.0 | 118.5 | 2.05× faster |
| equal | 3 elements | 250.3 | 122.0 | 2.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,900.0 | 2.05× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,180.0 | 15,190.0 | 2.05× faster |
| left shift | 3 elements | 243.8 | 118.7 | 2.05× faster |
| not equal | 3 elements | 262.7 | 127.9 | 2.05× faster |
| right shift | 3 elements | 242.4 | 118.0 | 2.05× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,110.0 | 540.0 | 2.06× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,470.0 | 1,200.0 | 2.06× faster |
| integer greater equal | 3 elements, int64 | 246.3 | 119.6 | 2.06× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,800.0 | 3,300.0 | 2.06× faster |
| integer greater | 3 elements, int64 | 249.0 | 120.8 | 2.06× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,600.0 | 2.06× faster |
| Array protocol: pickle | 3 int64 elements | 3,816.2 | 1,848.7 | 2.06× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| integer operator.add | 1,024 elements, int64 | 492.1 | 238.1 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| less equal | 3 elements | 256.3 | 123.7 | 2.07× faster |
| isnan | 3 elements | 244.5 | 118.0 | 2.07× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,350.0 | 2.07× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,350.0 | 2.07× faster |
| greater equal | 3 elements | 256.2 | 123.4 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| integer less equal | 3 elements, int64 | 250.8 | 120.6 | 2.08× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,000.0 | 6,250.0 | 2.08× faster |
| bitwise not | 3 elements | 214.1 | 102.9 | 2.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,250.0 | 600.0 | 2.08× faster |
| empty like | 1,024 elements | 246.0 | 118.0 | 2.08× faster |
| 3D vector component-wise division | pre-existing rows | 260.3 | 124.8 | 2.09× faster |
| expm1 | 1,024 elements | 3,838.0 | 1,840.0 | 2.09× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,700.0 | 5,600.0 | 2.09× faster |
| cos | 3 elements | 229.7 | 109.9 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 2,200.0 | 2.09× faster |
| integer operator.greater | 3 elements, int64 | 264.4 | 126.2 | 2.10× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 2,100.0 | 2.10× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,800.0 | 6,100.0 | 2.10× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,150.0 | 1,500.0 | 2.10× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 5,900.0 | 2.10× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,300.0 | 6,800.0 | 2.10× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 5,800.0 | 2.10× faster |
| integer operator.less | 3 elements, int64 | 268.0 | 127.4 | 2.10× faster |
| tan | 3 elements | 236.8 | 112.5 | 2.10× faster |
| bitwise and | 3 elements | 253.9 | 120.5 | 2.11× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,950.0 | 1,400.0 | 2.11× faster |
| 2D vector component-wise division | pre-existing rows | 258.2 | 122.4 | 2.11× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,450.0 | 5,900.0 | 2.11× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,300.0 | 6,300.0 | 2.11× faster |
| in-place floor divide | 1,024 elements | 1,900.0 | 900.0 | 2.11× faster |
| sin | 3 elements | 221.7 | 105.0 | 2.11× faster |
| arccos | 3 elements | 231.8 | 109.6 | 2.11× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,750.0 | 1,300.0 | 2.12× faster |
| tan | 1,024 elements | 4,759.2 | 2,249.1 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,700.0 | 2.12× faster |
| split | 3 elements | 4,483.5 | 2,114.0 | 2.12× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 2,300.0 | 2.13× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,000.0 | 2.14× faster |
| Output reuse: expm1 | 512 × 3, float64 | 6,160.0 | 2,875.0 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| integer add | 3 elements, int64 | 242.6 | 113.1 | 2.15× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,350.0 | 2.15× faster |
| positive | 3 elements | 222.4 | 103.5 | 2.15× faster |
| isinf | 3 elements | 252.5 | 117.5 | 2.15× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,450.0 | 1,600.0 | 2.16× faster |
| isscalar | 1,024 elements | 535.0 | 248.0 | 2.16× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,850.0 | 2,700.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,200.0 | 2.17× faster |
| Output reuse: subtract | 8 × 3, float64 | 455.0 | 210.0 | 2.17× faster |
| Output reuse: hypot | 8 × 3, float64 | 520.0 | 240.0 | 2.17× faster |
| column stack | 1,024 elements | 1,812.5 | 836.5 | 2.17× faster |
| integer multiply | 3 elements, int64 | 243.0 | 112.0 | 2.17× faster |
| integer subtract | 3 elements, int64 | 242.6 | 111.8 | 2.17× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,130.0 | 520.0 | 2.17× faster |
| Output reuse: cos | 512 × 3, float64 | 5,530.0 | 2,540.0 | 2.18× faster |
| operator.right shift | 3 elements | 269.8 | 123.9 | 2.18× faster |
| Output reuse: left shift | 512 × 3, int64 | 850.0 | 390.0 | 2.18× faster |
| invert | 3 elements | 224.8 | 103.1 | 2.18× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,000.0 | 5,500.0 | 2.18× faster |
| sqrt | 3 elements | 212.6 | 97.3 | 2.18× faster |
| greater | 3 elements | 266.4 | 121.9 | 2.19× faster |
| less | 3 elements | 259.7 | 118.8 | 2.19× faster |
| integer operator.equal | 3 elements, int64 | 272.2 | 124.4 | 2.19× faster |
| size | 3 elements | 197.0 | 90.0 | 2.19× faster |
| Output reuse: add | 8 × 3, float64 | 460.0 | 210.0 | 2.19× faster |
| Output reuse: take | 512 × 3, float64 | 2,170.0 | 990.0 | 2.19× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 4,400.0 | 2.20× faster |
| Output reuse: right shift | 512 × 3, int64 | 860.0 | 390.0 | 2.21× faster |
| integer operator.bitwise or | 3 elements, int64 | 267.0 | 121.0 | 2.21× faster |
| integer absolute | 3 elements, int64 | 217.6 | 98.5 | 2.21× faster |
| bitwise invert | 3 elements | 225.6 | 102.1 | 2.21× faster |
| Output reuse: power | 8 × 3, float64 | 620.0 | 280.0 | 2.21× faster |
| integer negative | 3 elements, int64 | 222.1 | 100.2 | 2.22× faster |
| integer operator.power | 3 elements, int64 | 275.3 | 124.0 | 2.22× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,350.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 450.0 | 2.22× faster |
| Output reuse: power | 512 × 3, float64 | 10,670.0 | 4,800.0 | 2.22× faster |
| integer operator.greater equal | 3 elements, int64 | 270.1 | 121.5 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 4,400.0 | 2.23× faster |
| size | 1,024 elements | 210.5 | 94.5 | 2.23× faster |
| integer remainder | 3 elements, int64 | 253.8 | 113.9 | 2.23× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,750.0 | 5,700.0 | 2.24× faster |
| copy | 3 elements | 330.0 | 147.5 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,400.0 | 4,200.0 | 2.24× faster |
| Output reuse: multiply | 8 × 3, float64 | 470.0 | 210.0 | 2.24× faster |
| copysign | 1,024 elements | 701.0 | 313.0 | 2.24× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,950.0 | 3,100.0 | 2.24× faster |
| 2D vector absolute value | pre-existing rows | 216.8 | 96.7 | 2.24× faster |
| sign | 3 elements | 221.2 | 98.6 | 2.24× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| Output reuse: divide | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| isscalar | 3 elements | 557.5 | 247.5 | 2.25× faster |
| integer abs | 3 elements, int64 | 218.8 | 97.1 | 2.25× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 9,350.0 | 2.26× faster |
| operator.left shift | 3 elements | 273.5 | 121.1 | 2.26× faster |
| integer maximum | 3 elements, int64 | 253.0 | 111.9 | 2.26× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,800.0 | 5,200.0 | 2.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,800.0 | 5,200.0 | 2.27× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,950.0 | 1,300.0 | 2.27× faster |
| integer operator.not equal | 3 elements, int64 | 283.7 | 124.9 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 4,400.0 | 2.27× faster |
| Output reuse: round | 8 × 3, float64 | 750.0 | 330.0 | 2.27× faster |
| operator.xor | 3 elements | 266.4 | 117.1 | 2.27× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,645.0 | 3,355.0 | 2.28× faster |
| searchsorted | 1,024 elements | 9,250.0 | 4,049.0 | 2.28× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| result type | 3 elements | 167.0 | 72.9 | 2.29× faster |
| integer positive | 3 elements, int64 | 232.3 | 101.4 | 2.29× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| operator.floordiv | 3 elements | 271.5 | 118.2 | 2.30× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,980.0 | 3,470.0 | 2.30× faster |
| integer operator.multiply | 3 elements, int64 | 269.1 | 116.8 | 2.30× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,150.0 | 5,700.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,085.0 | 470.0 | 2.31× faster |
| integer operator.less equal | 3 elements, int64 | 278.2 | 120.5 | 2.31× faster |
| negative | 3 elements | 220.9 | 95.6 | 2.31× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,700.0 | 1,600.0 | 2.31× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,780.0 | 1,200.0 | 2.32× faster |
| integer minimum | 3 elements, int64 | 255.2 | 109.9 | 2.32× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,030.0 | 870.0 | 2.33× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,350.0 | 8,700.0 | 2.34× faster |
| integer operator.bitwise and | 3 elements, int64 | 280.7 | 120.0 | 2.34× faster |
| vstack | 1,024 elements | 1,627.0 | 695.5 | 2.34× faster |
| integer abs | 1,024 elements, int64 | 444.1 | 189.3 | 2.35× faster |
| absolute | 3 elements | 219.5 | 93.5 | 2.35× faster |
| Output reuse: fmin | 8 × 3, float64 | 470.0 | 200.0 | 2.35× faster |
| logical not | 3 elements | 237.5 | 101.0 | 2.35× faster |
| integer positive | 1,024 elements, int64 | 458.1 | 194.8 | 2.35× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 4,250.0 | 2.35× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 470.0 | 2.36× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,100.0 | 2.36× faster |
| 3D vector absolute value | pre-existing rows | 230.0 | 97.3 | 2.36× faster |
| column stack | 3 elements | 1,168.5 | 494.0 | 2.37× faster |
| Output reuse: copysign | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| arccos | 1,024 elements | 4,506.9 | 1,902.5 | 2.37× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,780.1 | 2,860.0 | 2.37× faster |
| Output reuse: maximum | 8 × 3, float64 | 475.0 | 200.0 | 2.38× faster |
| abs | 3 elements | 233.8 | 98.3 | 2.38× faster |
| integer absolute | 1,024 elements, int64 | 450.3 | 189.3 | 2.38× faster |
| integer operator.add | 3 elements, int64 | 271.1 | 113.4 | 2.39× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,800.0 | 2,000.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| Arguments: interp period | 512 elements | 9,525.0 | 3,965.0 | 2.40× faster |
| Output reuse: stack | 512 × 3, float64 | 5,070.0 | 2,110.0 | 2.40× faster |
| Array method: prod | 3 elements | 447.0 | 186.0 | 2.40× faster |
| 3D vector unary plus | pre-existing rows | 237.4 | 98.6 | 2.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,650.0 | 1,100.0 | 2.41× faster |
| Output reuse: minimum | 8 × 3, float64 | 470.0 | 195.0 | 2.41× faster |
| integer operator.invert | 3 elements, int64 | 234.3 | 97.2 | 2.41× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| Output reuse: fmax | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| Arguments: tobytes order | 512 × 3, float64 | 800.0 | 330.0 | 2.42× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,150.0 | 8,300.0 | 2.43× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,265.0 | 520.0 | 2.43× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,150.0 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,560.0 | 640.0 | 2.44× faster |
| integer operator.subtract | 3 elements, int64 | 272.3 | 111.7 | 2.44× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,050.0 | 430.0 | 2.44× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 17,100.0 | 7,000.0 | 2.44× faster |
| bitwise not | 1,024 elements | 453.5 | 185.6 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| integer operator.absolute | 1,024 elements, int64 | 458.7 | 187.6 | 2.45× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,610.0 | 4,740.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,450.0 | 1,000.0 | 2.45× faster |
| integer operator.positive | 1,024 elements, int64 | 477.4 | 194.7 | 2.45× faster |
| diag | 32 elements | 959.0 | 391.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| Array method: max | 3 elements | 380.3 | 154.9 | 2.46× faster |
| Array method: min | 3 elements | 358.7 | 146.0 | 2.46× faster |
| integer operator.positive | 3 elements, int64 | 250.7 | 101.9 | 2.46× faster |
| bitwise invert | 1,024 elements | 457.6 | 185.7 | 2.46× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,450.0 | 1,400.0 | 2.46× faster |
| integer operator.remainder | 3 elements, int64 | 287.4 | 116.6 | 2.46× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| unravel index | 3 elements | 527.0 | 213.5 | 2.47× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,100.0 | 4,900.0 | 2.47× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,420.0 | 980.0 | 2.47× faster |
| repeat | 1,024 elements | 1,864.0 | 754.0 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,700.0 | 1,900.0 | 2.47× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,640.0 | 1,470.0 | 2.48× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,180.0 | 880.0 | 2.48× faster |
| array equiv | 1,024 elements | 1,256.5 | 506.0 | 2.48× faster |
| result type | 1,024 elements | 173.3 | 69.7 | 2.49× faster |
| integer operator.invert | 1,024 elements, int64 | 481.8 | 193.7 | 2.49× faster |
| nonzero | 3 elements | 412.0 | 165.5 | 2.49× faster |
| round.decimals | 3 elements | 1,635.0 | 655.5 | 2.49× faster |
| unravel index | 1,024 elements | 1,785.5 | 715.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,250.0 | 1,300.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 4,000.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,150.0 | 860.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 750.0 | 300.0 | 2.50× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,050.0 | 420.0 | 2.50× faster |
| integer operator.absolute | 3 elements, int64 | 239.1 | 95.4 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,550.0 | 3,800.0 | 2.51× faster |
| Arguments: unique equal nan | 512 elements | 6,955.0 | 2,750.0 | 2.53× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,900.0 | 4,700.0 | 2.53× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| invert | 1,024 elements | 474.9 | 186.8 | 2.54× faster |
| 2D vector unary plus | pre-existing rows | 247.4 | 97.2 | 2.55× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,700.0 | 4,200.0 | 2.55× faster |
| full | 1,024 elements | 744.5 | 292.0 | 2.55× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,940.0 | 760.0 | 2.55× faster |
| vstack | 3 elements | 1,272.0 | 498.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| integer operator.negative | 3 elements, int64 | 252.1 | 98.6 | 2.56× faster |
| Arguments: index range | 512 × 3, float64 | 17,080.0 | 6,680.0 | 2.56× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 2,500.0 | 2.56× faster |
| around.decimals | 3 elements | 1,617.5 | 629.5 | 2.57× faster |
| bool | scalar 1,024 | 182.5 | 71.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,600.0 | 4,900.0 | 2.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,350.0 | 1,300.0 | 2.58× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 850.0 | 2.59× faster |
| shape | 1,024 elements | 182.5 | 70.5 | 2.59× faster |
| Arguments: reshape copy | 8 × 3, float64 | 830.0 | 320.0 | 2.59× faster |
| 2D vector negation | pre-existing rows | 238.9 | 92.1 | 2.59× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,150.0 | 3,900.0 | 2.60× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 2,300.0 | 2.61× faster |
| Output reuse: sin | 512 × 3, float64 | 5,870.0 | 2,250.0 | 2.61× faster |
| diag | 3 elements | 755.5 | 289.5 | 2.61× faster |
| Output reuse: equal | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| Output reuse: not equal | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| Output reuse: less | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| Output reuse: less equal | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| Output reuse: greater | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| Output reuse: greater equal | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| reshape | 1,024 elements | 504.0 | 193.0 | 2.61× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| bool | scalar 3 | 187.0 | 71.5 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| shape | 3 elements | 182.5 | 69.5 | 2.63× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,690.0 | 640.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,700.0 | 2.65× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 4,000.0 | 2.65× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 4,000.0 | 2.65× faster |
| sinh | 1,024 elements | 6,422.5 | 2,419.5 | 2.65× faster |
| cos | 1,024 elements | 4,308.5 | 1,622.4 | 2.66× faster |
| Output reuse: stack | 8 × 3, float64 | 1,675.0 | 630.0 | 2.66× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,260.0 | 850.0 | 2.66× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,750.0 | 1,410.0 | 2.66× faster |
| Output reuse: positive | 512 × 3, float64 | 825.0 | 310.0 | 2.66× faster |
| Array method: any | 3 elements | 762.5 | 286.0 | 2.67× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,120.0 | 420.0 | 2.67× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,120.0 | 420.0 | 2.67× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,280.0 | 480.0 | 2.67× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,845.0 | 690.0 | 2.67× faster |
| 3D vector negation | pre-existing rows | 251.7 | 94.0 | 2.68× faster |
| array equal | 1,024 elements | 1,098.0 | 410.0 | 2.68× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,950.0 | 1,100.0 | 2.68× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,200.0 | 4,900.0 | 2.69× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,135.0 | 420.0 | 2.70× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 284.0 | 105.0 | 2.70× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,850.0 | 680.0 | 2.72× faster |
| Output reuse: sinh | 512 × 3, float64 | 10,280.0 | 3,775.0 | 2.72× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,950.0 | 1,450.0 | 2.72× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,100.0 | 2,600.0 | 2.73× faster |
| sin out | 512 elements | 2,240.0 | 820.0 | 2.73× faster |
| arctan2 | 1,024 elements | 8,856.1 | 3,231.5 | 2.74× faster |
| transpose | 1 × 3 | 307.5 | 112.0 | 2.75× faster |
| stack | 1,024 elements | 1,796.7 | 654.4 | 2.75× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,750.0 | 1,000.0 | 2.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,000.0 | 4,700.0 | 2.77× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,150.0 | 1,500.0 | 2.77× faster |
| sin | 1,024 elements | 4,030.6 | 1,455.4 | 2.77× faster |
| ones | 1,024 elements | 789.1 | 284.3 | 2.78× faster |
| divmod | 3 elements | 556.8 | 200.0 | 2.78× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,550.0 | 4,500.0 | 2.79× faster |
| Output reuse: sum | 512 × 3, float64 | 4,775.0 | 1,710.0 | 2.79× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| transpose | 16 × 64 | 315.0 | 112.5 | 2.80× faster |
| eye | 2 × 2 | 787.5 | 281.0 | 2.80× faster |
| full like | 1,024 elements | 895.0 | 319.0 | 2.81× faster |
| eye | 32 × 32 | 1,072.5 | 381.5 | 2.81× faster |
| array equiv | 3 elements | 1,025.0 | 363.5 | 2.82× faster |
| Output reuse: clip | 8 × 3, float64 | 1,410.0 | 500.0 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,700.0 | 4,500.0 | 2.82× faster |
| where(condition): 2d | 512 × 2 | 4,770.0 | 1,690.0 | 2.82× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,150.0 | 5,700.0 | 2.83× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| diff | 1,024 elements | 1,582.0 | 558.0 | 2.84× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,400.0 | 2,250.0 | 2.84× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,150.0 | 4,250.0 | 2.86× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,240.0 | 780.0 | 2.87× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,450.0 | 850.0 | 2.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,200.0 | 5,600.0 | 2.89× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 5,700.0 | 2.89× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 378.2 | 130.4 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| nonzero | 1,024 elements | 2,339.5 | 803.5 | 2.91× faster |
| Arguments: index range | 8 × 3, float64 | 1,430.0 | 490.0 | 2.92× faster |
| all | 1,024 elements | 1,318.6 | 451.6 | 2.92× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,900.0 | 5,100.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| isneginf | 1,024 elements | 1,095.0 | 372.5 | 2.94× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 850.0 | 2.94× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 850.0 | 2.94× faster |
| sort | 3 elements, non-monotonic | 570.0 | 193.0 | 2.95× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,500.0 | 2,200.0 | 2.95× faster |
| trace | 1 × 3 | 759.5 | 257.0 | 2.96× faster |
| Array protocol: iter | 3 int64 elements | 450.0 | 151.2 | 2.98× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,550.0 | 520.0 | 2.98× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,800.0 | 5,300.0 | 2.98× faster |
| reshape | 3 elements | 519.0 | 174.0 | 2.98× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,165.0 | 725.0 | 2.99× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,950.0 | 650.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| Array protocol: reversed | 1,024 int64 elements | 22,962.0 | 7,597.8 | 3.02× faster |
| nanmin | 1,024 elements, finite/NaN | 1,853.0 | 611.5 | 3.03× faster |
| squared distance | 1,024 elements | 1,268.5 | 418.4 | 3.03× faster |
| trace | 32 × 32 | 764.5 | 251.5 | 3.04× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,855.0 | 610.0 | 3.04× faster |
| nanmax | 1,024 elements, finite/NaN | 1,865.0 | 613.0 | 3.04× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,700.0 | 2,200.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 2,000.0 | 3.05× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 610.0 | 200.0 | 3.05× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,750.0 | 900.0 | 3.06× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,750.0 | 900.0 | 3.06× faster |
| intp | scalar 1,024 | 215.5 | 70.5 | 3.06× faster |
| Output reuse: std | 512 × 3, float64 | 14,905.0 | 4,870.0 | 3.06× faster |
| int64 | scalar 3 | 216.0 | 70.5 | 3.06× faster |
| array equal | 3 elements | 842.5 | 274.5 | 3.07× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| intp | scalar 3 | 214.5 | 69.5 | 3.09× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,100.0 | 2,300.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| Array protocol: iter | 1,024 int64 elements | 21,976.0 | 7,066.7 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,450.0 | 1,100.0 | 3.14× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,820.0 | 4,720.1 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,400.0 | 3.14× faster |
| stack | 3 elements | 1,318.1 | 419.1 | 3.15× faster |
| fliplr | 3 elements | 278.5 | 88.5 | 3.15× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,100.0 | 5,100.0 | 3.16× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,950.0 | 2,200.0 | 3.16× faster |
| flatnonzero | 1,024 elements | 2,777.5 | 878.0 | 3.16× faster |
| random.randint | 1,024 elements | 8,881.5 | 2,807.0 | 3.16× faster |
| positive | 1,024 elements | 644.6 | 203.7 | 3.16× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,300.0 | 5,150.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,900.5 | 600.0 | 3.17× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,030.0 | 325.0 | 3.17× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,050.0 | 3.17× faster |
| Arguments: std correction | 512 × 3, float64 | 14,900.0 | 4,695.0 | 3.17× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,810.0 | 570.0 | 3.18× faster |
| Array method: sum | 1,024 elements | 541.1 | 170.4 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| count nonzero | 3 elements | 245.0 | 77.0 | 3.18× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,050.0 | 1,900.0 | 3.18× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,550.0 | 2,050.0 | 3.20× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,350.0 | 2,300.0 | 3.20× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,920.0 | 600.0 | 3.20× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,050.0 | 4,700.0 | 3.20× faster |
| fliplr | 1,024 elements | 282.0 | 87.5 | 3.22× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,450.0 | 2,000.0 | 3.23× faster |
| int64 | scalar 1,024 | 227.5 | 70.5 | 3.23× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,750.0 | 2,400.0 | 3.23× faster |
| frombuffer.offset | 1,024 elements | 413.5 | 128.0 | 3.23× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,235.0 | 690.0 | 3.24× faster |
| frombuffer.offset | 3 elements | 415.0 | 128.0 | 3.24× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,250.0 | 1,000.0 | 3.25× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,150.0 | 660.0 | 3.26× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,085.0 | 640.0 | 3.26× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,550.0 | 2,000.0 | 3.27× faster |
| Array protocol: repr | 1,024 int64 elements | 17,724.0 | 5,395.2 | 3.29× faster |
| linspace: dtype=float64 | 512 samples | 3,490.0 | 1,060.1 | 3.29× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,250.0 | 2,200.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| Array method: any | 1,024 elements | 911.0 | 276.0 | 3.30× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,545.0 | 4,700.0 | 3.31× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,800.0 | 2,050.0 | 3.32× faster |
| broadcast arrays | 1,024 elements | 921.5 | 276.5 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,050.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,350.0 | 2,200.0 | 3.34× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,350.0 | 1,300.0 | 3.35× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,700.0 | 2,300.0 | 3.35× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,150.0 | 3.35× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,700.0 | 2,000.0 | 3.35× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,400.0 | 2,200.0 | 3.36× faster |
| broadcast arrays | 3 elements | 927.0 | 275.5 | 3.36× faster |
| cumprod | 1,024 elements | 4,649.8 | 1,381.7 | 3.37× faster |
| Array method: sum | 3 elements | 359.0 | 106.6 | 3.37× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 950.0 | 3.37× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 950.0 | 3.37× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 950.0 | 3.37× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 522.1 | 154.5 | 3.38× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,170.0 | 640.0 | 3.39× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,150.0 | 3.39× faster |
| Arguments: searchsorted right | 512 elements | 780.0 | 230.0 | 3.39× faster |
| Output reuse: argmax | 8 × 3, float64 | 780.0 | 230.0 | 3.39× faster |
| flatnonzero | 3 elements | 775.0 | 228.5 | 3.39× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 506.0 | 148.7 | 3.40× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,090.0 | 320.0 | 3.41× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,700.0 | 4,600.0 | 3.41× faster |
| matmul | 3 elements | 488.3 | 142.6 | 3.42× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 860.0 | 250.0 | 3.44× faster |
| 2D vector addition | indexed row, tuple as left operand | 509.5 | 147.9 | 3.44× faster |
| identity | 32 × 32 | 1,376.5 | 399.5 | 3.45× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 534.1 | 154.8 | 3.45× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,450.5 | 1,000.0 | 3.45× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,835.0 | 530.0 | 3.46× faster |
| diff | 3 elements | 1,373.5 | 396.5 | 3.46× faster |
| moveaxis | 1 × 3 | 2,038.5 | 587.0 | 3.47× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 800.0 | 230.0 | 3.48× faster |
| Arguments: ones like shape | 8 × 3, float64 | 870.0 | 250.0 | 3.48× faster |
| Arguments: full like shape | 8 × 3, float64 | 870.0 | 250.0 | 3.48× faster |
| random.rand | 3 elements | 440.5 | 126.5 | 3.48× faster |
| Output reuse: mean | 512 × 3, float64 | 5,955.0 | 1,710.0 | 3.48× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,800.0 | 800.0 | 3.50× faster |
| moveaxis | 16 × 64 | 2,051.5 | 586.0 | 3.50× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 507.1 | 144.3 | 3.51× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,830.0 | 520.0 | 3.52× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,250.0 | 3.52× faster |
| ix  | 1,024 elements | 1,676.6 | 476.2 | 3.52× faster |
| where | 3 elements | 491.1 | 139.4 | 3.52× faster |
| linspace: dtype=int64 | 512 samples | 4,230.0 | 1,200.0 | 3.52× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 850.0 | 3.53× faster |
| Output reuse: argmin | 8 × 3, float64 | 780.0 | 220.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| argmax | 1,024 elements | 1,116.0 | 313.0 | 3.57× faster |
| linspace: dtype=bool | 512 samples | 3,660.0 | 1,025.0 | 3.57× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| meshgrid | two 32-element vectors | 7,917.5 | 2,215.0 | 3.57× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 504.7 | 141.1 | 3.58× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,360.0 | 380.0 | 3.58× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,790.0 | 500.0 | 3.58× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,250.0 | 900.0 | 3.61× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,800.0 | 3.61× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 512.5 | 141.7 | 3.62× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,230.0 | 340.0 | 3.62× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 529.9 | 146.0 | 3.63× faster |
| rollaxis | 16 × 64 | 507.5 | 139.5 | 3.64× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 427.7 | 117.5 | 3.64× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 545.5 | 149.6 | 3.65× faster |
| 3D vector addition | indexed row, tuple as right operand | 534.6 | 146.5 | 3.65× faster |
| ravel multi index | 3 elements | 615.5 | 168.5 | 3.65× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 538.2 | 147.3 | 3.65× faster |
| ix  | 3 elements | 1,674.6 | 458.3 | 3.65× faster |
| ones like | 1,024 elements | 1,086.0 | 297.0 | 3.66× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,040.0 | 830.0 | 3.66× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,360.0 | 370.0 | 3.68× faster |
| where | 1,024 elements | 1,099.2 | 299.0 | 3.68× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.0 | 580.0 | 3.69× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,850.0 | 500.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| Arguments: searchsorted right | 8 elements | 740.0 | 200.0 | 3.70× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,735.1 | 1,550.0 | 3.70× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,110.0 | 570.0 | 3.70× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,370.0 | 370.0 | 3.70× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 535.3 | 144.3 | 3.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D vector addition | existing row, tuple as left operand | 433.9 | 116.4 | 3.73× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,075.0 | 1,360.0 | 3.73× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,740.0 | 1,270.0 | 3.73× faster |
| linspace: retstep=True | 512 samples | 3,250.0 | 870.0 | 3.74× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 547.8 | 146.4 | 3.74× faster |
| vecdot | 3 elements | 421.0 | 112.5 | 3.74× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,750.0 | 1,000.0 | 3.75× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,730.0 | 1,260.0 | 3.75× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 566.6 | 150.6 | 3.76× faster |
| radians | 1,024 elements | 1,200.8 | 318.4 | 3.77× faster |
| integer divide | 3 elements, int64 | 518.2 | 137.0 | 3.78× faster |
| integer operator.matmul | 3 elements, int64 | 477.4 | 126.1 | 3.79× faster |
| Output reuse: radians | 512 × 3, float64 | 1,780.0 | 470.0 | 3.79× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,980.0 | 1,050.0 | 3.79× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| rollaxis | 1 × 3 | 504.5 | 132.5 | 3.81× faster |
| hstack | 1,024 elements | 1,425.5 | 373.8 | 3.81× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,250.0 | 590.0 | 3.81× faster |
| 2D vector addition | indexed row, tuple as right operand | 549.3 | 144.0 | 3.81× faster |
| 3D vector addition | indexed row, tuple as left operand | 566.4 | 147.8 | 3.83× faster |
| take | 3 elements | 668.0 | 174.0 | 3.84× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 423.9 | 110.2 | 3.85× faster |
| broadcast shapes | 1,024 elements | 898.5 | 233.0 | 3.86× faster |
| integer true divide | 3 elements, int64 | 528.4 | 136.8 | 3.86× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,860.0 | 480.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| distance | 1,024 elements | 1,768.4 | 454.0 | 3.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,700.0 | 3,000.0 | 3.90× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 3,000.0 | 3.90× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,020.0 | 2,310.0 | 3.90× faster |
| deg2rad | 1,024 elements | 1,196.0 | 305.3 | 3.92× faster |
| integer operator.true divide | 3 elements, int64 | 532.9 | 135.6 | 3.93× faster |
| 2D vector subtraction | existing row, tuple as left operand | 446.9 | 113.5 | 3.94× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,540.0 | 390.0 | 3.95× faster |
| matmul | 1,024 elements | 899.6 | 227.1 | 3.96× faster |
| isposinf | 1,024 elements | 1,402.0 | 353.5 | 3.97× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,900.0 | 3,000.0 | 3.97× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,360.0 | 1,350.0 | 3.97× faster |
| identity | 2 × 2 | 1,161.5 | 292.5 | 3.97× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 445.1 | 111.8 | 3.98× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 446.3 | 111.3 | 4.01× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,410.0 | 600.0 | 4.02× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 3,000.0 | 4.03× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 451.3 | 111.7 | 4.04× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,000.0 | 990.0 | 4.04× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,650.0 | 900.0 | 4.06× faster |
| Array method: all | 3 elements | 650.4 | 159.9 | 4.07× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,710.0 | 420.0 | 4.07× faster |
| 3D vector subtraction | existing row, tuple as left operand | 466.8 | 114.4 | 4.08× faster |
| Output reuse: var | 512 × 3, float64 | 14,290.0 | 3,495.0 | 4.09× faster |
| expand dims | 3 elements | 1,179.0 | 288.0 | 4.09× faster |
| 2D vector subtraction | existing row, tuple as right operand | 449.3 | 109.4 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,840.0 | 690.0 | 4.12× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 451.4 | 109.5 | 4.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 461.7 | 111.8 | 4.13× faster |
| broadcast shapes | 3 elements | 965.0 | 233.5 | 4.13× faster |
| 3D vector addition | existing row, tuple as right operand | 454.0 | 109.5 | 4.15× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,990.0 | 6,970.1 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,750.0 | 900.0 | 4.17× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,695.0 | 1,125.0 | 4.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,200.0 | 1,000.0 | 4.20× faster |
| expand dims | 1,024 elements | 1,210.5 | 288.0 | 4.20× faster |
| 3D vector addition | existing row, tuple as left operand | 470.9 | 111.9 | 4.21× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 950.0 | 4.21× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,950.0 | 700.0 | 4.21× faster |
| Output reuse: amax | 512 × 3, float64 | 8,480.0 | 2,010.0 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,495.0 | 6,955.0 | 4.24× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,000.0 | 1,650.0 | 4.24× faster |
| 2D vector addition | existing row, tuple as right operand | 462.6 | 108.9 | 4.25× faster |
| zeros like: dtype=bool | 8 elements | 850.0 | 200.0 | 4.25× faster |
| full | 3 elements | 500.5 | 117.5 | 4.26× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,310.0 | 540.0 | 4.28× faster |
| 3D vector subtraction | existing row, tuple as right operand | 472.1 | 110.1 | 4.29× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,500.0 | 3,370.0 | 4.30× faster |
| Arguments: var correction | 512 × 3, float64 | 14,470.0 | 3,360.0 | 4.31× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 473.9 | 110.0 | 4.31× faster |
| broadcast to | 1,024 elements | 1,656.5 | 384.0 | 4.31× faster |
| zeros like: dtype=int | 8 elements | 800.0 | 185.0 | 4.32× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,290.0 | 760.0 | 4.33× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,375.0 | 1,010.0 | 4.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| unique: return index | 512 elements | 8,510.0 | 1,960.0 | 4.34× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,600.0 | 3,360.0 | 4.35× faster |
| broadcast to | 3 elements | 1,668.0 | 383.5 | 4.35× faster |
| round | 1,024 elements | 835.1 | 191.6 | 4.36× faster |
| full like | 3 elements | 654.0 | 149.0 | 4.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,285.0 | 5,965.0 | 4.41× faster |
| operator.matmul | 3 elements | 432.0 | 98.0 | 4.41× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,470.0 | 330.0 | 4.45× faster |
| cumsum | 1,024 elements | 4,507.5 | 1,009.0 | 4.47× faster |
| zeros like: dtype=float | 8 elements | 850.0 | 190.0 | 4.47× faster |
| linspace: endpoint=False | 512 samples | 3,055.0 | 680.0 | 4.49× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| zeros like: dtype=bool | 512 elements | 905.0 | 200.0 | 4.53× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,025.0 | 5,970.0 | 4.53× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,870.0 | 410.0 | 4.56× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,780.0 | 390.0 | 4.56× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,690.0 | 370.0 | 4.57× faster |
| 2D vector cross product | pre-existing rows | 336.2 | 73.2 | 4.59× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| argwhere | 1,024 elements | 3,422.9 | 732.6 | 4.67× faster |
| meshgrid | two 3-element vectors | 7,340.5 | 1,568.0 | 4.68× faster |
| degrees | 1,024 elements | 1,215.6 | 259.0 | 4.69× faster |
| diagflat | 3 elements | 2,449.5 | 521.5 | 4.70× faster |
| interp.unordered | 3 elements | 555.5 | 118.0 | 4.71× faster |
| Output reuse: prod | 512 × 3, float64 | 4,520.0 | 960.0 | 4.71× faster |
| clip | 1,024 elements | 1,701.7 | 361.3 | 4.71× faster |
| Output reuse: isneginf | 8 × 3, float64 | 850.0 | 180.0 | 4.72× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| array | 1,024 elements | 19,509.0 | 4,103.5 | 4.75× faster |
| zeros like | 1,024 elements | 920.2 | 193.5 | 4.76× faster |
| rad2deg | 1,024 elements | 1,195.8 | 251.4 | 4.76× faster |
| Array method: mean | 1,024 elements | 1,668.5 | 350.5 | 4.76× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,290.0 | 480.0 | 4.77× faster |
| interp | 3 elements | 551.5 | 115.5 | 4.77× faster |
| around | 1,024 elements | 969.5 | 203.0 | 4.78× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,580.0 | 540.0 | 4.78× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,000.5 | 2,300.0 | 4.78× faster |
| dot | 3 elements | 363.7 | 75.8 | 4.80× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,975.0 | 620.0 | 4.80× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,100.0 | 2,300.0 | 4.83× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,730.0 | 980.0 | 4.83× faster |
| ptp | 1,024 elements | 1,899.0 | 389.5 | 4.88× faster |
| 2D vector dot product | pre-existing rows | 361.0 | 73.5 | 4.91× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,470.0 | 500.0 | 4.94× faster |
| zeros like: dtype=int | 512 elements | 990.0 | 200.0 | 4.95× faster |
| operator.matmul | 1,024 elements | 904.0 | 182.0 | 4.97× faster |
| inner | 3 elements | 457.5 | 92.0 | 4.97× faster |
| 3D vector dot product | pre-existing rows | 366.7 | 73.5 | 4.99× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,000.0 | 800.0 | 5.00× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,050.0 | 210.0 | 5.00× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,260.0 | 650.0 | 5.02× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,835.0 | 365.0 | 5.03× faster |
| dot | 1,024 elements | 803.1 | 159.5 | 5.04× faster |
| inner | 1,024 elements | 905.0 | 178.0 | 5.08× faster |
| repeat | 3 elements | 691.0 | 135.5 | 5.10× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,330.0 | 1,420.0 | 5.16× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,910.0 | 370.0 | 5.16× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,040.0 | 200.0 | 5.20× faster |
| amin | 1,024 elements | 1,030.0 | 197.9 | 5.20× faster |
| determinant | 32 × 32 | 6,235.5 | 1,190.0 | 5.24× faster |
| std | 1,024 elements | 6,080.5 | 1,155.0 | 5.26× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,040.0 | 1,715.0 | 5.27× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,845.0 | 350.0 | 5.27× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,055.0 | 200.0 | 5.28× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,975.1 | 940.0 | 5.29× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,700.0 | 510.0 | 5.29× faster |
| zeros like: dtype=float | 512 elements | 1,060.0 | 200.0 | 5.30× faster |
| linalg.det | 32 × 32 | 6,474.8 | 1,203.3 | 5.38× faster |
| squared length | 1,024 elements | 833.8 | 154.7 | 5.39× faster |
| hstack | 3 elements | 946.9 | 175.0 | 5.41× faster |
| Arguments: unique options | 512 elements | 16,730.0 | 3,080.0 | 5.43× faster |
| amax | 1,024 elements | 1,069.7 | 196.3 | 5.45× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,090.0 | 200.0 | 5.45× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,905.0 | 1,260.0 | 5.48× faster |
| Array protocol: contains | 1,024 int64 elements | 1,183.9 | 215.6 | 5.49× faster |
| Output reuse: sum | 8 × 3, float64 | 1,375.0 | 250.0 | 5.50× faster |
| diagflat | 32 elements | 2,531.5 | 460.0 | 5.50× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,810.0 | 510.0 | 5.51× faster |
| squared length | 3 elements | 395.6 | 71.7 | 5.52× faster |
| 3D vector squared length | pre-existing rows | 411.7 | 74.5 | 5.53× faster |
| Output reuse: amax | 8 × 3, float64 | 1,400.0 | 250.0 | 5.60× faster |
| argmin | 1,024 elements | 1,050.0 | 187.0 | 5.61× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,705.0 | 480.0 | 5.64× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,360.0 | 240.0 | 5.67× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,380.0 | 1,825.0 | 5.69× faster |
| Output reuse: any | 8 × 3, float64 | 1,315.0 | 230.0 | 5.72× faster |
| 2D vector squared length | pre-existing rows | 402.8 | 70.4 | 5.72× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,720.0 | 300.0 | 5.73× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,090.0 | 190.0 | 5.74× faster |
| Array method: mean | 3 elements | 1,540.5 | 268.0 | 5.75× faster |
| Output reuse: all | 8 × 3, float64 | 1,325.0 | 230.0 | 5.76× faster |
| ravel multi index | 1,024 elements | 3,729.5 | 641.5 | 5.81× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 550.0 | 5.82× faster |
| ones | 3 elements | 544.5 | 92.8 | 5.87× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,095.0 | 1,720.0 | 5.87× faster |
| isclose | 1,024 elements | 10,428.5 | 1,774.0 | 5.88× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,000.1 | 2,890.0 | 5.88× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,125.0 | 1,720.0 | 5.89× faster |
| Output reuse: prod | 8 × 3, float64 | 1,360.0 | 230.0 | 5.91× faster |
| Output reuse: amin | 512 × 3, float64 | 8,480.0 | 1,420.0 | 5.97× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,690.0 | 450.0 | 5.98× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,750.0 | 460.0 | 5.98× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,920.0 | 320.0 | 6.00× faster |
| argmax | 3 elements | 753.0 | 125.0 | 6.02× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,220.0 | 860.0 | 6.07× faster |
| Output reuse: amin | 8 × 3, float64 | 1,460.0 | 240.0 | 6.08× faster |
| linspace | 1,024 elements | 3,153.1 | 513.9 | 6.14× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,440.0 | 2,180.0 | 6.17× faster |
| around | 3 elements | 719.5 | 116.5 | 6.18× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,050.0 | 170.0 | 6.18× faster |
| outer | 1,024 elements | 14,403.0 | 2,327.5 | 6.19× faster |
| sum | 1,024 elements | 1,131.0 | 181.7 | 6.22× faster |
| linspace: dtype=int64 | 8 samples | 3,495.0 | 555.0 | 6.30× faster |
| random.uniform | 3 elements | 1,160.0 | 183.5 | 6.32× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,350.0 | 210.0 | 6.43× faster |
| ones like | 3 elements | 801.5 | 124.0 | 6.46× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,120.0 | 170.0 | 6.59× faster |
| unique: return index | 8 elements | 2,910.0 | 440.0 | 6.61× faster |
| linspace: dtype=bool | 8 samples | 3,130.0 | 470.0 | 6.66× faster |
| isneginf | 3 elements | 821.5 | 123.0 | 6.68× faster |
| argmin | 3 elements | 829.5 | 124.0 | 6.69× faster |
| tile | 1,024 elements | 2,214.0 | 330.5 | 6.70× faster |
| linspace: dtype=float64 | 8 samples | 3,035.0 | 450.0 | 6.74× faster |
| outer | 3 elements | 1,122.0 | 166.0 | 6.76× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,320.0 | 195.0 | 6.77× faster |
| searchsorted | 3 elements | 666.5 | 96.0 | 6.94× faster |
| round | 3 elements | 701.1 | 100.4 | 6.98× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,000.0 | 1,000.0 | 7.00× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,750.0 | 250.0 | 7.00× faster |
| allclose | 1,024 elements | 11,543.0 | 1,644.5 | 7.02× faster |
| argsort | 3 elements, non-monotonic | 937.5 | 132.5 | 7.08× faster |
| linspace: retstep=True | 8 samples | 2,840.0 | 400.0 | 7.10× faster |
| Arguments: interp period | 8 elements | 5,680.0 | 800.0 | 7.10× faster |
| ptp | 3 elements | 1,423.5 | 199.5 | 7.14× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,325.0 | 1,720.0 | 7.17× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,290.0 | 180.0 | 7.17× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,850.0 | 950.0 | 7.21× faster |
| linspace: endpoint=False | 8 samples | 2,470.0 | 340.0 | 7.26× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,300.0 | 1,000.0 | 7.30× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,390.0 | 190.0 | 7.32× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,835.0 | 250.0 | 7.34× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,350.0 | 1,000.0 | 7.35× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,090.0 | 3,680.0 | 7.36× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,065.0 | 3,660.0 | 7.39× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 27,105.0 | 3,640.0 | 7.45× faster |
| any | 3 elements | 1,244.5 | 166.5 | 7.47× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,500.0 | 1,000.0 | 7.50× faster |
| prod | 3 elements | 962.5 | 128.0 | 7.52× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,600.0 | 1,000.0 | 7.60× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,600.0 | 1,000.0 | 7.60× faster |
| zeros like | 3 elements | 711.7 | 93.6 | 7.60× faster |
| cumsum | 3 elements | 1,021.5 | 133.5 | 7.65× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 27,850.1 | 3,600.0 | 7.74× faster |
| interp.unordered | 1,024 elements | 42,003.0 | 5,413.5 | 7.76× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,250.0 | 3,480.0 | 7.83× faster |
| nansum | 1,024 elements, finite/NaN | 4,385.5 | 557.0 | 7.87× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,515.1 | 3,480.0 | 7.91× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,540.1 | 3,450.0 | 7.98× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,675.0 | 3,450.0 | 8.02× faster |
| mean | 1,024 elements | 1,874.5 | 233.0 | 8.05× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| any | 1,024 elements | 1,362.5 | 167.5 | 8.13× faster |
| indices | 2 × 2 | 1,673.0 | 205.5 | 8.14× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 800.0 | 8.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,600.0 | 800.0 | 8.25× faster |
| cumprod | 3 elements | 950.7 | 114.7 | 8.29× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,830.0 | 220.0 | 8.32× faster |
| amax | 3 elements | 956.7 | 114.8 | 8.33× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,700.0 | 800.0 | 8.38× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,890.0 | 225.0 | 8.40× faster |
| amin | 3 elements | 913.0 | 108.6 | 8.41× faster |
| 2D vector squared distance | pre-existing rows | 619.7 | 73.1 | 8.48× faster |
| squared distance | 3 elements | 630.5 | 73.9 | 8.53× faster |
| interp.periodic | 3 elements | 5,719.0 | 664.0 | 8.61× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,830.0 | 210.0 | 8.71× faster |
| isposinf | 3 elements | 1,026.0 | 117.5 | 8.73× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 800.0 | 8.75× faster |
| 3D vector squared distance | pre-existing rows | 650.9 | 73.8 | 8.82× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 800.0 | 9.00× faster |
| sum | 3 elements | 995.9 | 110.4 | 9.02× faster |
| clip | 3 elements | 1,322.4 | 144.8 | 9.13× faster |
| roll | 1,024 elements | 4,586.0 | 500.5 | 9.16× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,340.0 | 250.0 | 9.36× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,340.0 | 250.0 | 9.36× faster |
| Output reuse: any | 512 × 3, float64 | 4,875.1 | 520.0 | 9.38× faster |
| linalg.norm | 3 elements | 771.9 | 82.3 | 9.38× faster |
| cross | 1,024 × 3 | 16,871.0 | 1,798.6 | 9.38× faster |
| 2D vector length (norm) | pre-existing rows | 760.9 | 79.9 | 9.52× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,500.0 | 890.0 | 9.55× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,770.0 | 185.0 | 9.57× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 700.0 | 9.57× faster |
| fabs | 1,024 elements | 2,169.0 | 225.0 | 9.64× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,797.5 | 2,039.5 | 9.71× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,800.0 | 700.0 | 9.71× faster |
| 3D vector length (norm) | pre-existing rows | 818.7 | 83.4 | 9.82× faster |
| Output reuse: mean | 8 × 3, float64 | 2,480.0 | 250.0 | 9.92× faster |
| distance | 3 elements | 1,084.2 | 108.5 | 9.99× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 600.0 | 10.00× faster |
| all | 3 elements | 1,131.3 | 111.6 | 10.14× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,250.0 | 320.0 | 10.16× faster |
| 3D vector distance | pre-existing rows | 1,096.0 | 107.5 | 10.20× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,150.0 | 600.0 | 10.25× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,200.0 | 600.0 | 10.33× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,850.0 | 650.0 | 10.54× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| 2D vector distance | pre-existing rows | 1,111.3 | 103.8 | 10.71× faster |
| mean | 3 elements | 1,664.5 | 155.0 | 10.74× faster |
| nansum | 3 elements, finite/NaN | 2,339.0 | 217.0 | 10.78× faster |
| linalg.det | 3 × 3 | 1,461.9 | 134.9 | 10.84× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,060.0 | 190.0 | 10.84× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,600.0 | 600.0 | 11.00× faster |
| Output reuse: std | 8 × 3, float64 | 5,550.0 | 490.0 | 11.33× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,908.0 | 1,664.5 | 11.36× faster |
| determinant | 3 × 3 | 1,551.4 | 136.2 | 11.39× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,870.0 | 245.0 | 11.71× faster |
| Output reuse: var | 8 × 3, float64 | 5,310.0 | 450.0 | 11.80× faster |
| random.randint | 3 elements | 2,731.5 | 226.5 | 12.06× faster |
| Output reuse: all | 512 × 3, float64 | 5,860.0 | 480.0 | 12.21× faster |
| linspace | 3 elements | 2,466.3 | 199.8 | 12.34× faster |
| unique: return counts | 8 elements | 5,045.0 | 400.0 | 12.61× faster |
| 2D vector normalization | pre-existing rows | 1,224.3 | 94.9 | 12.90× faster |
| normalize | 3 elements | 1,176.8 | 91.1 | 12.92× faster |
| Arguments: unique equal nan | 8 elements | 5,055.1 | 390.0 | 12.96× faster |
| mean method: out | 512 × 4 × 3, float64 | 29,095.1 | 2,225.0 | 13.08× faster |
| 3D vector normalization | pre-existing rows | 1,200.3 | 91.7 | 13.09× faster |
| argwhere | 3 elements | 1,602.7 | 122.1 | 13.13× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,980.0 | 2,205.0 | 13.14× faster |
| roll | 3 elements | 4,195.5 | 316.0 | 13.28× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,795.0 | 2,060.0 | 13.49× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,960.0 | 2,060.0 | 13.57× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,160.0 | 640.0 | 14.31× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,320.0 | 580.0 | 14.34× faster |
| tile | 3 elements | 1,989.5 | 137.5 | 14.47× faster |
| Arguments: var correction | 8 × 3, float64 | 5,380.0 | 360.0 | 14.94× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,750.0 | 380.0 | 15.13× faster |
| Arguments: unique options | 8 elements | 8,920.0 | 580.0 | 15.38× faster |
| nanmax | 3 elements, finite/NaN | 1,694.5 | 110.0 | 15.40× faster |
| nanmin | 3 elements, finite/NaN | 1,685.5 | 108.0 | 15.61× faster |
| Array protocol: contains | 3 int64 elements | 1,016.7 | 64.6 | 15.74× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,035.0 | 380.0 | 15.88× faster |
| Arguments: std correction | 8 × 3, float64 | 5,660.0 | 355.0 | 15.94× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,620.0 | 350.0 | 16.06× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 27,065.1 | 1,680.0 | 16.11× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,955.0 | 1,670.0 | 16.14× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,335.0 | 320.0 | 16.67× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,400.0 | 1,560.0 | 16.92× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,755.0 | 1,570.0 | 17.04× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,250.0 | 810.0 | 20.06× faster |
| unique | 3 elements | 4,900.0 | 224.7 | 21.81× faster |
| std | 3 elements | 5,142.0 | 216.5 | 23.75× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,400.0 | 700.0 | 29.14× faster |
| isclose | 3 elements | 8,525.5 | 270.5 | 31.52× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,965.0 | 690.0 | 31.83× faster |
| unique: axis=0, return counts | 512 × 2 | 138,380.1 | 4,320.0 | 32.03× faster |
| unique: axis=0, return index | 8 × 2 | 16,190.0 | 500.0 | 32.38× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 151,460.1 | 4,470.1 | 33.88× faster |
| unique: axis=0, return counts | 8 × 2 | 18,645.0 | 530.0 | 35.18× faster |
| unique: axis=0, return index | 512 × 2 | 147,840.1 | 3,900.0 | 37.91× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 194,645.2 | 5,055.0 | 38.51× faster |
| allclose | 3 elements | 9,665.0 | 147.0 | 65.75× faster |
| cross | 3 elements | 11,137.5 | 93.7 | 118.86× faster |
| Array protocol: repr | 3 int64 elements | 13,032.5 | 108.7 | 119.89× faster |
| 3D vector cross product | pre-existing rows | 11,647.0 | 93.8 | 124.17× faster |
| coplanar | 4 points | 14,406.0 | 53.0 | 271.81× faster |
| coplanar | 1,024 points | 697,463.7 | 1,025.0 | 680.45× faster |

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

# nvarray full benchmark (aarch64, linux)

**2026-12-15 17:50 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **2.26× faster** · Average nvarray vs NumPy: **3.95× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| vecdot **NumPy wins** | 1,024 elements | 848.0 | 1,015.5 | 1.20× slower |
| asarray **NumPy wins** | 1,024 elements | 65.5 | 69.0 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 66.0 | 68.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 66.0 | 68.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 67.5 | 68.5 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.4 | 53.6 | 1.00× slower |
| Array method: tobytes | 1,024 elements | 216.5 | 214.9 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 55.6 | 53.5 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 85,384.9 | 81,617.4 | 1.05× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Array method: tolist | 1,024 elements | 16,391.0 | 15,268.5 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Array method: tolist | 3 elements | 135.0 | 124.4 | 1.09× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,213.0 | 1,112.2 | 1.09× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 74,101.5 | 67,923.0 | 1.09× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,500.0 | 1.12× faster |
| Array method: transpose | 3 elements | 188.5 | 166.0 | 1.14× faster |
| Array method: transpose | 1,024 elements | 182.0 | 160.0 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,385.1 | 1,216.6 | 1.14× faster |
| Array method: tobytes | 3 elements | 101.4 | 89.0 | 1.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,450.0 | 1.14× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 75,153.5 | 65,499.0 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array method: tolist.rows | 3 × 3 float64 | 232.5 | 201.5 | 1.15× faster |
| Output reuse: sign | 512 × 3, float64 | 960.0 | 830.0 | 1.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,400.0 | 1.17× faster |
| interp | 1,024 elements | 3,263.5 | 2,791.0 | 1.17× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 139.5 | 119.0 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,050.0 | 2,600.0 | 1.17× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 60,770.5 | 51,240.5 | 1.19× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 950.0 | 800.0 | 1.19× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,070.0 | 10,945.0 | 1.19× faster |
| Output reuse: sqrt | 512 × 3, float64 | 795.0 | 660.0 | 1.20× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 390.0 | 1.21× faster |
| Array protocol: reversed | 3 int64 elements | 278.3 | 229.7 | 1.21× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.0 | 140.0 | 1.21× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 370.0 | 1.22× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Output reuse: isinf | 512 × 3, float64 | 460.0 | 370.0 | 1.24× faster |
| Array method: prod | 1,024 elements | 1,671.0 | 1,343.5 | 1.24× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 800.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 400.0 | 1.25× faster |
| in-place power | 3 elements | 500.0 | 400.0 | 1.25× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,055.0 | 10,375.0 | 1.26× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 7,700.0 | 1.26× faster |
| integer mod | 1,024 elements, int64 | 1,636.6 | 1,286.5 | 1.27× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,500.0 | 1.28× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 2,500.0 | 1.28× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,000.0 | 780.0 | 1.28× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| in-place power | 1,024 elements | 900.0 | 700.0 | 1.29× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 2,400.0 | 1.29× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,700.0 | 1.29× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 2,000.0 | 1.30× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 7,300.0 | 1.30× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 2,300.0 | 1.30× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,600.0 | 1.31× faster |
| Array method: reshape | 1,024 elements | 167.6 | 127.2 | 1.32× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,030.0 | 780.0 | 1.32× faster |
| Array method: ravel | 1,024 elements | 114.8 | 86.3 | 1.33× faster |
| integer remainder | 1,024 elements, int64 | 1,623.6 | 1,219.5 | 1.33× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,414.5 | 1,062.0 | 1.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 750.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 14,730.0 | 11,005.0 | 1.34× faster |
| zeros | 1,024 elements | 210.2 | 156.9 | 1.34× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,722.1 | 1,276.3 | 1.35× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,760.0 | 2,770.0 | 1.36× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,290.0 | 945.0 | 1.37× faster |
| sign | 1,024 elements | 735.8 | 538.3 | 1.37× faster |
| unique | 1,024 elements | 8,266.3 | 6,024.3 | 1.37× faster |
| Array method: ravel | 3 elements | 118.3 | 86.2 | 1.37× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| multiply | 1,024 elements | 435.6 | 316.5 | 1.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 6,900.0 | 1.38× faster |
| hypot | 1,024 elements | 4,263.9 | 3,096.8 | 1.38× faster |
| maximum | 1,024 elements | 435.5 | 316.2 | 1.38× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 2,100.0 | 1.38× faster |
| arange | 1,024 elements | 625.4 | 451.7 | 1.38× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 650.0 | 1.38× faster |
| Output reuse: isfinite | 512 × 3, float64 | 430.0 | 310.0 | 1.39× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,250.0 | 900.0 | 1.39× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,250.0 | 900.0 | 1.39× faster |
| minimum | 1,024 elements | 442.0 | 317.5 | 1.39× faster |
| count nonzero | 1,024 elements | 505.5 | 362.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| subtract | 1,024 elements | 439.0 | 312.4 | 1.41× faster |
| random.seed | seed value | 1,338.0 | 951.5 | 1.41× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 2,200.0 | 1.41× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 850.0 | 1.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 850.0 | 600.0 | 1.42× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 330.0 | 1.42× faster |
| add | 1,024 elements | 435.4 | 305.6 | 1.42× faster |
| sqrt | 1,024 elements | 604.3 | 423.5 | 1.43× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,010.0 | 3,510.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| sqrt out | 512 elements | 480.0 | 335.0 | 1.43× faster |
| fromiter | 1,024 elements | 13,569.5 | 9,459.5 | 1.43× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,950.0 | 1.44× faster |
| arctan | 1,024 elements | 3,567.5 | 2,477.5 | 1.44× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 360.0 | 250.0 | 1.44× faster |
| Arguments: fromiter count | 512 Python integers | 6,940.0 | 4,810.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 650.0 | 450.0 | 1.44× faster |
| Arguments: bincount weights | 8 elements | 390.0 | 270.0 | 1.44× faster |
| true divide | 1,024 elements | 466.3 | 322.3 | 1.45× faster |
| divide | 1,024 elements | 466.8 | 322.2 | 1.45× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,250.0 | 860.0 | 1.45× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 2,200.0 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,350.0 | 2,300.0 | 1.46× faster |
| concatenate | 3 elements | 393.0 | 269.5 | 1.46× faster |
| Output reuse: remainder | 512 × 3, float64 | 6,855.0 | 4,700.0 | 1.46× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,165.0 | 4,910.0 | 1.46× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 2,600.0 | 1.46× faster |
| divmod | 1,024 elements | 5,196.9 | 3,550.5 | 1.46× faster |
| logical xor | 1,024 elements | 853.2 | 582.8 | 1.46× faster |
| Output reuse: signbit | 512 × 3, float64 | 425.0 | 290.0 | 1.47× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 750.0 | 1.47× faster |
| flip | 1,024 elements | 341.5 | 232.5 | 1.47× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 1,700.0 | 1.47× faster |
| integer floor divide | 1,024 elements, int64 | 1,192.5 | 810.2 | 1.47× faster |
| integer divmod | 1,024 elements, int64 | 1,909.2 | 1,295.0 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,949.5 | 2,000.0 | 1.47× faster |
| Output reuse: logical not | 8 × 3, float64 | 310.0 | 210.0 | 1.48× faster |
| Output reuse: subtract | 512 × 3, float64 | 650.0 | 440.0 | 1.48× faster |
| ceil | 1,024 elements | 391.1 | 263.9 | 1.48× faster |
| flip | 3 elements | 346.0 | 233.0 | 1.48× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| Arguments: transpose axes | 8 × 3, float64 | 420.0 | 280.0 | 1.50× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 750.0 | 500.0 | 1.50× faster |
| Output reuse: add | 512 × 3, float64 | 660.0 | 440.0 | 1.50× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,850.0 | 5,225.0 | 1.50× faster |
| empty | 3 elements | 125.1 | 83.0 | 1.51× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 830.0 | 550.0 | 1.51× faster |
| integer equal | 1,024 elements, int64 | 400.5 | 265.3 | 1.51× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,870.0 | 1,900.0 | 1.51× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,885.5 | 1,905.4 | 1.51× faster |
| empty | 1,024 elements | 150.5 | 99.3 | 1.52× faster |
| operator.floordiv | 1,024 elements | 1,289.8 | 850.7 | 1.52× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,800.0 | 2,500.0 | 1.52× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 2,500.0 | 1.52× faster |
| atleast 1d | 3 elements | 206.0 | 135.5 | 1.52× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 2,300.0 | 1.52× faster |
| where(condition): 1d | 8 elements | 320.0 | 210.0 | 1.52× faster |
| nvarray | 3 elements | 136.1 | 89.3 | 1.52× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,180.0 | 4,050.0 | 1.53× faster |
| float64 | scalar 1,024 | 123.0 | 80.5 | 1.53× faster |
| atleast 1d | 1,024 elements | 204.0 | 133.5 | 1.53× faster |
| Array method: reshape | 3 elements | 168.2 | 109.9 | 1.53× faster |
| isinf | 1,024 elements | 383.5 | 250.5 | 1.53× faster |
| float64 | scalar 3 | 122.5 | 80.0 | 1.53× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 6,200.0 | 1.53× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,179.9 | 4,030.0 | 1.53× faster |
| Output reuse: degrees | 8 × 3, float64 | 330.0 | 215.0 | 1.53× faster |
| concatenate | 1,024 elements | 708.0 | 460.5 | 1.54× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 650.0 | 1.54× faster |
| operator.divmod | 1,024 elements | 1,916.6 | 1,243.6 | 1.54× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 2,200.0 | 1.55× faster |
| Output reuse: multiply | 512 × 3, float64 | 680.0 | 440.0 | 1.55× faster |
| greater | 1,024 elements | 406.9 | 263.2 | 1.55× faster |
| Output reuse: radians | 8 × 3, float64 | 325.0 | 210.0 | 1.55× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 3,100.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 2,450.0 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 450.0 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 840.0 | 540.0 | 1.56× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 840.0 | 540.0 | 1.56× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 950.0 | 610.0 | 1.56× faster |
| zeros | 3 elements | 135.9 | 87.0 | 1.56× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,250.0 | 800.0 | 1.56× faster |
| Output reuse: minimum | 512 × 3, float64 | 845.0 | 540.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| integer operator.greater equal | 1,024 elements, int64 | 412.6 | 263.6 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| Output reuse: rint | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| nvarray | 1,024 elements | 212.3 | 135.5 | 1.57× faster |
| squeeze | 1 × 3 | 244.5 | 156.0 | 1.57× faster |
| Array method: all | 1,024 elements | 789.5 | 503.4 | 1.57× faster |
| iterable | 3 elements | 111.5 | 71.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,600.0 | 6,100.0 | 1.57× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,600.0 | 6,100.0 | 1.57× faster |
| Output reuse: maximum | 512 × 3, float64 | 850.0 | 540.0 | 1.57× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 740.0 | 470.0 | 1.57× faster |
| integer less | 1,024 elements, int64 | 413.5 | 262.4 | 1.58× faster |
| isnan | 1,024 elements | 394.5 | 250.0 | 1.58× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,430.0 | 3,440.0 | 1.58× faster |
| Arguments: fromiter count | 8 Python integers | 600.0 | 380.0 | 1.58× faster |
| integer less equal | 1,024 elements, int64 | 417.3 | 264.1 | 1.58× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| Output reuse: logical not | 512 × 3, float64 | 935.0 | 590.0 | 1.58× faster |
| var | 1,024 elements | 5,587.5 | 3,523.0 | 1.59× faster |
| Arguments: take clip | 512 × 3, float64 | 2,000.0 | 1,260.0 | 1.59× faster |
| var | 3 elements | 4,761.5 | 2,999.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 6,100.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 2,200.0 | 1.59× faster |
| Arguments: empty like shape | 8 × 3, float64 | 350.0 | 220.0 | 1.59× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 7,600.0 | 1.59× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,245.0 | 1,410.0 | 1.59× faster |
| iterable | 1,024 elements | 111.5 | 70.0 | 1.59× faster |
| greater equal | 1,024 elements | 402.2 | 251.8 | 1.60× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 750.0 | 1.60× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,280.0 | 800.0 | 1.60× faster |
| random.rand | 1,024 elements | 4,064.5 | 2,538.0 | 1.60× faster |
| power | 3 elements | 260.4 | 162.6 | 1.60× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,800.0 | 1.60× faster |
| Arguments: astype dtype | 512 × 3, float64 | 610.0 | 380.0 | 1.61× faster |
| Output reuse: log | 512 × 3, float64 | 5,285.0 | 3,290.0 | 1.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,400.0 | 1.61× faster |
| Arguments: transpose axes | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 9,200.0 | 1.61× faster |
| mod | 1,024 elements | 4,875.4 | 3,029.2 | 1.61× faster |
| integer greater | 1,024 elements, int64 | 406.3 | 252.3 | 1.61× faster |
| log1p | 1,024 elements | 4,970.0 | 3,081.5 | 1.61× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 3,100.0 | 1.61× faster |
| Output reuse: trunc | 512 × 3, float64 | 500.0 | 310.0 | 1.61× faster |
| Output reuse: divmod | 8 × 3, float64 | 855.0 | 530.0 | 1.61× faster |
| Output reuse: divide | 512 × 3, float64 | 710.0 | 440.0 | 1.61× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 6,000.0 | 1.62× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,375.0 | 850.0 | 1.62× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,500.0 | 3,400.0 | 1.62× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,405.0 | 9,520.0 | 1.62× faster |
| integer greater equal | 1,024 elements, int64 | 417.5 | 257.9 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 2,100.0 | 1.62× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 2,100.0 | 1.62× faster |
| indices | 32 × 32 | 2,357.0 | 1,455.0 | 1.62× faster |
| less equal | 1,024 elements | 432.7 | 267.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,250.0 | 2,000.0 | 1.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,600.0 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 650.0 | 400.0 | 1.62× faster |
| pow | 1,024 elements | 6,815.3 | 4,188.9 | 1.63× faster |
| Array method: astype | 1,024 elements | 451.8 | 277.2 | 1.63× faster |
| sin out | 8 elements | 310.0 | 190.0 | 1.63× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,240.0 | 760.0 | 1.63× faster |
| Output reuse: square | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| array | 3 elements | 218.9 | 134.0 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 550.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 550.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 550.0 | 1.64× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,820.0 | 1,720.0 | 1.64× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,000.0 | 6,700.0 | 1.64× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 700.0 | 1.64× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,150.0 | 700.0 | 1.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| less | 1,024 elements | 437.5 | 265.7 | 1.65× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,600.0 | 3,400.0 | 1.65× faster |
| Array method: copy | 1,024 elements | 314.5 | 190.5 | 1.65× faster |
| subtract | 3 elements | 244.3 | 147.7 | 1.65× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,650.0 | 1,600.0 | 1.66× faster |
| floor divide | 1,024 elements | 5,158.0 | 3,110.6 | 1.66× faster |
| fmin | 1,024 elements | 473.5 | 285.5 | 1.66× faster |
| round.decimals | 1,024 elements | 2,157.0 | 1,300.5 | 1.66× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,800.0 | 7,100.0 | 1.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,000.0 | 600.0 | 1.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 6,300.0 | 1.67× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| equal | 1,024 elements | 424.2 | 254.1 | 1.67× faster |
| power | 1,024 elements | 7,096.5 | 4,234.6 | 1.68× faster |
| integer operator.less | 1,024 elements, int64 | 419.3 | 250.1 | 1.68× faster |
| bincount | 3 elements | 241.5 | 144.0 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 2,200.0 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,200.0 | 1.68× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,200.0 | 1.68× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| pow | 3 elements | 262.5 | 156.0 | 1.68× faster |
| copysign | 3 elements | 264.5 | 157.0 | 1.68× faster |
| Output reuse: equal | 512 × 3, float64 | 590.0 | 350.0 | 1.69× faster |
| Output reuse: greater | 512 × 3, float64 | 590.0 | 350.0 | 1.69× faster |
| multiply | 3 elements | 248.0 | 147.1 | 1.69× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 492.9 | 292.3 | 1.69× faster |
| integer operator.equal | 1,024 elements, int64 | 422.7 | 250.6 | 1.69× faster |
| around.decimals | 1,024 elements | 2,165.0 | 1,283.0 | 1.69× faster |
| Output reuse: log1p | 8 × 3, float64 | 405.0 | 240.0 | 1.69× faster |
| Array method: copy | 3 elements | 169.7 | 100.5 | 1.69× faster |
| Output reuse: negative | 512 × 3, float64 | 490.0 | 290.0 | 1.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,550.0 | 2,100.0 | 1.69× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,640.0 | 970.0 | 1.69× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,950.0 | 4,110.0 | 1.69× faster |
| arcsinh | 1,024 elements | 7,216.0 | 4,267.0 | 1.69× faster |
| integer subtract | 1,024 elements, int64 | 461.5 | 272.8 | 1.69× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| Array protocol: unpickle | 3 int64 elements | 2,656.9 | 1,568.6 | 1.69× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,149.5 | 5,400.0 | 1.69× faster |
| Output reuse: round | 512 × 3, float64 | 1,000.0 | 590.0 | 1.69× faster |
| take | 1,024 elements | 1,382.5 | 815.0 | 1.70× faster |
| fmax | 1,024 elements | 456.5 | 269.0 | 1.70× faster |
| integer operator.less equal | 1,024 elements, int64 | 434.2 | 255.6 | 1.70× faster |
| rad2deg | 3 elements | 227.7 | 134.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 850.0 | 500.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,000.0 | 1.70× faster |
| Arguments: take clip | 8 × 3, float64 | 800.0 | 470.0 | 1.70× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,400.0 | 1.70× faster |
| left shift | 1,024 elements | 522.9 | 306.1 | 1.71× faster |
| remainder | 1,024 elements | 4,989.8 | 2,916.2 | 1.71× faster |
| trunc | 1,024 elements | 406.5 | 237.5 | 1.71× faster |
| radians | 3 elements | 229.0 | 133.6 | 1.71× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,800.0 | 1.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| square | 1,024 elements | 391.0 | 228.0 | 1.71× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,326.8 | 2,521.9 | 1.72× faster |
| fmin | 3 elements | 266.5 | 155.0 | 1.72× faster |
| degrees | 3 elements | 229.1 | 133.2 | 1.72× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,450.0 | 1.72× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,350.0 | 3,100.0 | 1.73× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 380.0 | 220.0 | 1.73× faster |
| Arguments: empty like shape | 512 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| Output reuse: arctan | 8 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| log2 | 1,024 elements | 3,609.5 | 2,089.5 | 1.73× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,150.0 | 2,400.0 | 1.73× faster |
| Array method: flatten | 3 elements | 175.0 | 101.2 | 1.73× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 6,700.0 | 1.73× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,200.0 | 3,000.0 | 1.73× faster |
| prod | 1,024 elements | 2,254.5 | 1,298.5 | 1.74× faster |
| Output reuse: less | 512 × 3, float64 | 600.0 | 345.0 | 1.74× faster |
| Arguments: bincount weights | 512 elements | 1,010.0 | 580.0 | 1.74× faster |
| signbit | 1,024 elements | 354.5 | 203.5 | 1.74× faster |
| Array method: flatten | 1,024 elements | 331.1 | 189.8 | 1.74× faster |
| integer multiply | 1,024 elements, int64 | 641.6 | 367.7 | 1.74× faster |
| add | 3 elements | 254.0 | 145.4 | 1.75× faster |
| remainder | 3 elements | 250.9 | 143.6 | 1.75× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 2,800.0 | 1.75× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| Output reuse: log | 8 × 3, float64 | 385.0 | 220.0 | 1.75× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 630.0 | 360.0 | 1.75× faster |
| mod | 3 elements | 249.8 | 142.4 | 1.75× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,930.0 | 1,100.0 | 1.75× faster |
| integer operator.greater | 1,024 elements, int64 | 442.4 | 251.7 | 1.76× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 485.3 | 276.1 | 1.76× faster |
| isfinite | 1,024 elements | 377.0 | 214.0 | 1.76× faster |
| Arguments: tobytes order | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: less equal | 512 × 3, float64 | 600.0 | 340.0 | 1.76× faster |
| fmin.different | 1,024 elements | 434.5 | 246.0 | 1.77× faster |
| fabs | 3 elements | 248.5 | 140.5 | 1.77× faster |
| bitwise and | 1,024 elements | 520.3 | 294.0 | 1.77× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,800.0 | 6,100.0 | 1.77× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 2,200.0 | 1.77× faster |
| Output reuse: log2 | 8 × 3, float64 | 390.0 | 220.0 | 1.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,550.0 | 2,000.0 | 1.77× faster |
| fmax | 3 elements | 265.5 | 149.5 | 1.78× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,480.0 | 16,020.0 | 1.78× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 450.0 | 1.78× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 900.0 | 1.78× faster |
| Output reuse: trunc | 8 × 3, float64 | 320.0 | 180.0 | 1.78× faster |
| 2D vector subtraction | pre-existing rows | 269.0 | 151.2 | 1.78× faster |
| integer operator.subtract | 1,024 elements, int64 | 518.0 | 290.9 | 1.78× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 410.0 | 230.0 | 1.78× faster |
| Output reuse: arcsin | 8 × 3, float64 | 410.0 | 230.0 | 1.78× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,350.0 | 3,000.0 | 1.78× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,750.0 | 2,100.0 | 1.79× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,000.0 | 5,600.0 | 1.79× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,000.0 | 5,600.0 | 1.79× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 280.0 | 1.79× faster |
| deg2rad | 3 elements | 227.9 | 127.5 | 1.79× faster |
| frombuffer.writable | 1,024 elements | 186.5 | 104.0 | 1.79× faster |
| integer operator.multiply | 1,024 elements, int64 | 658.3 | 366.9 | 1.79× faster |
| frombuffer.writable | 3 elements | 184.0 | 102.5 | 1.80× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 485.0 | 270.0 | 1.80× faster |
| Output reuse: concatenate | 8 × 3, float64 | 575.0 | 320.0 | 1.80× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,699.5 | 1,500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,800.0 | 1,000.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| bitwise or | 1,024 elements | 500.9 | 278.0 | 1.80× faster |
| operator.xor | 1,024 elements | 508.0 | 281.8 | 1.80× faster |
| 3D vector subtraction | pre-existing rows | 271.9 | 150.7 | 1.80× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 2,050.0 | 1.80× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,200.0 | 6,200.0 | 1.81× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,550.0 | 1.81× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 560.0 | 310.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 2,100.0 | 1.81× faster |
| Output reuse: exp | 8 × 3, float64 | 380.0 | 209.9 | 1.81× faster |
| Output reuse: invert | 8 × 3, int64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,660.0 | 3,120.0 | 1.81× faster |
| integer operator.not equal | 1,024 elements, int64 | 460.1 | 253.3 | 1.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 1,650.0 | 1.82× faster |
| operator.left shift | 1,024 elements | 531.7 | 292.4 | 1.82× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 6,300.0 | 1.83× faster |
| Output reuse: fmin | 512 × 3, float64 | 840.0 | 460.0 | 1.83× faster |
| Output reuse: greater equal | 512 × 3, float64 | 640.0 | 350.0 | 1.83× faster |
| 2D vector addition | pre-existing rows | 278.1 | 152.0 | 1.83× faster |
| integer minimum | 1,024 elements, int64 | 434.2 | 237.2 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 605.0 | 330.0 | 1.83× faster |
| 3D vector addition | pre-existing rows | 278.9 | 152.1 | 1.83× faster |
| logical or | 1,024 elements | 785.3 | 427.8 | 1.84× faster |
| arcsin | 1,024 elements | 4,347.0 | 2,366.5 | 1.84× faster |
| array split | 1,024 elements | 4,399.0 | 2,394.5 | 1.84× faster |
| Output reuse: take | 8 × 3, float64 | 1,085.0 | 590.0 | 1.84× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,150.0 | 2,800.0 | 1.84× faster |
| bitwise xor | 1,024 elements | 518.8 | 281.9 | 1.84× faster |
| not equal | 1,024 elements | 465.3 | 252.8 | 1.84× faster |
| Output reuse: expm1 | 8 × 3, float64 | 405.0 | 220.0 | 1.84× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 940.0 | 510.0 | 1.84× faster |
| integer not equal | 1,024 elements, int64 | 487.7 | 264.3 | 1.85× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 650.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| integer maximum | 1,024 elements, int64 | 431.6 | 233.3 | 1.85× faster |
| Output reuse: tan | 512 × 3, float64 | 5,810.0 | 3,140.0 | 1.85× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,200.0 | 6,050.0 | 1.85× faster |
| trunc | 3 elements | 262.0 | 141.5 | 1.85× faster |
| rint | 1,024 elements | 400.0 | 215.5 | 1.86× faster |
| square | 3 elements | 239.5 | 129.0 | 1.86× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 519.9 | 280.0 | 1.86× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,600.0 | 1,400.0 | 1.86× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 520.0 | 280.0 | 1.86× faster |
| fromiter | 3 elements | 439.5 | 236.5 | 1.86× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 11,135.0 | 5,990.0 | 1.86× faster |
| operator.right shift | 1,024 elements | 592.2 | 318.4 | 1.86× faster |
| Output reuse: arccos | 8 × 3, float64 | 410.0 | 220.0 | 1.86× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 6,100.0 | 1.87× faster |
| Output reuse: log10 | 8 × 3, float64 | 430.0 | 230.0 | 1.87× faster |
| Output reuse: fmax | 512 × 3, float64 | 860.0 | 460.0 | 1.87× faster |
| Output reuse: exp | 512 × 3, float64 | 4,660.0 | 2,490.0 | 1.87× faster |
| sqrt out | 8 elements | 300.0 | 160.0 | 1.88× faster |
| where(condition): 2d | 8 × 2 | 525.0 | 280.0 | 1.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 1,600.0 | 1.88× faster |
| Output reuse: sign | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| ndim | 1,024 elements | 161.0 | 85.5 | 1.88× faster |
| Output reuse: not equal | 512 × 3, float64 | 660.0 | 350.0 | 1.89× faster |
| Arguments: take wrap | 8 × 3, float64 | 830.0 | 440.0 | 1.89× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,925.0 | 4,200.0 | 1.89× faster |
| logical not | 1,024 elements | 672.5 | 356.3 | 1.89× faster |
| 2D vector component-wise multiplication | pre-existing rows | 275.2 | 145.8 | 1.89× faster |
| ndim | 3 elements | 160.5 | 85.0 | 1.89× faster |
| exp | 1,024 elements | 3,150.0 | 1,666.5 | 1.89× faster |
| rint | 3 elements | 244.0 | 129.0 | 1.89× faster |
| empty like | 3 elements | 210.0 | 111.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 2,800.0 | 1.89× faster |
| Output reuse: log1p | 512 × 3, float64 | 8,360.0 | 4,415.0 | 1.89× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,900.0 | 5,750.0 | 1.90× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,830.0 | 965.0 | 1.90× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,000.0 | 5,800.0 | 1.90× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,150.0 | 5,350.0 | 1.90× faster |
| atleast 2d | 1,024 elements | 381.5 | 201.0 | 1.90× faster |
| log | 1,024 elements | 3,996.0 | 2,100.5 | 1.90× faster |
| Output reuse: vecdot | 8 × 3, float64 | 590.0 | 310.0 | 1.90× faster |
| random.uniform | 1,024 elements | 4,883.5 | 2,565.0 | 1.90× faster |
| Output reuse: tan | 8 × 3, float64 | 400.0 | 210.0 | 1.90× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,100.0 | 5,300.0 | 1.91× faster |
| integer operator.power | 1,024 elements, int64 | 1,507.1 | 790.6 | 1.91× faster |
| copy | 1,024 elements | 443.5 | 232.5 | 1.91× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,500.0 | 5,500.0 | 1.91× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,700.0 | 5,600.0 | 1.91× faster |
| sinh | 3 elements | 269.5 | 141.0 | 1.91× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,100.0 | 5,800.0 | 1.91× faster |
| integer pow | 1,024 elements, int64 | 1,506.3 | 786.6 | 1.91× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,150.0 | 600.0 | 1.92× faster |
| logical or | 3 elements | 246.9 | 128.8 | 1.92× faster |
| floor | 1,024 elements | 390.2 | 203.3 | 1.92× faster |
| arcsinh | 3 elements | 275.5 | 143.5 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| unique: return counts | 512 elements | 7,395.0 | 3,840.0 | 1.93× faster |
| logical and | 1,024 elements | 792.1 | 411.2 | 1.93× faster |
| right shift | 1,024 elements | 586.2 | 304.1 | 1.93× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| integer true divide | 1,024 elements, int64 | 1,195.9 | 618.1 | 1.93× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,550.0 | 1.94× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 226.5 | 117.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,550.0 | 800.0 | 1.94× faster |
| Output reuse: abs | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: negative | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: sqrt | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: rint | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: signbit | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,050.0 | 5,700.0 | 1.94× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,650.0 | 1.94× faster |
| Output reuse: fabs | 8 × 3, float64 | 320.0 | 165.0 | 1.94× faster |
| true divide | 3 elements | 237.6 | 122.5 | 1.94× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 13,200.0 | 6,800.0 | 1.94× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,700.0 | 5,500.0 | 1.95× faster |
| bincount | 1,024 elements | 1,255.0 | 645.0 | 1.95× faster |
| 3D vector component-wise multiplication | pre-existing rows | 282.9 | 145.3 | 1.95× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,530.0 | 3,350.0 | 1.95× faster |
| integer divmod | 3 elements, int64 | 541.4 | 276.9 | 1.96× faster |
| log1p | 3 elements | 241.5 | 123.5 | 1.96× faster |
| arctan2 | 3 elements | 258.6 | 132.2 | 1.96× faster |
| atleast 2d | 3 elements | 382.5 | 195.5 | 1.96× faster |
| divide | 3 elements | 240.4 | 122.6 | 1.96× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,350.0 | 1.96× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,750.0 | 1,400.0 | 1.96× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,750.0 | 1,400.0 | 1.96× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,750.0 | 1,400.0 | 1.96× faster |
| integer power | 1,024 elements, int64 | 1,489.7 | 758.2 | 1.96× faster |
| Array method: max | 1,024 elements | 459.2 | 233.7 | 1.96× faster |
| interp.periodic | 1,024 elements | 24,649.5 | 12,531.0 | 1.97× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,150.0 | 1,600.0 | 1.97× faster |
| Output reuse: isnan | 8 × 3, float64 | 315.0 | 160.0 | 1.97× faster |
| Array method: min | 1,024 elements | 462.6 | 234.7 | 1.97× faster |
| log10 | 3 elements | 244.5 | 124.0 | 1.97× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 7,700.0 | 1.97× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,290.0 | 1,160.0 | 1.97× faster |
| floor divide | 3 elements | 250.8 | 126.9 | 1.98× faster |
| Output reuse: sinh | 8 × 3, float64 | 455.0 | 230.0 | 1.98× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 5,600.0 | 1.98× faster |
| where(condition): 1d | 512 elements | 1,210.0 | 610.0 | 1.98× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 6,200.0 | 1.98× faster |
| split | 1,024 elements | 4,886.5 | 2,450.5 | 1.99× faster |
| abs | 1,024 elements | 364.7 | 182.7 | 2.00× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,297.0 | 649.0 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 2,050.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 2,600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,200.0 | 5,600.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 650.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 550.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 870.0 | 435.0 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| Output reuse: floor | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| Output reuse: ceil | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| Output reuse: isinf | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| Output reuse: isfinite | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| Output reuse: remainder | 8 × 3, float64 | 540.0 | 270.0 | 2.00× faster |
| Output reuse: invert | 512 × 3, int64 | 610.0 | 305.0 | 2.00× faster |
| expm1 | 3 elements | 247.5 | 123.5 | 2.00× faster |
| normalize | 1,024 elements | 1,882.7 | 937.6 | 2.01× faster |
| logical xor | 3 elements | 245.0 | 122.0 | 2.01× faster |
| arcsin | 3 elements | 258.5 | 128.5 | 2.01× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,595.0 | 15,180.0 | 2.02× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,605.0 | 15,180.0 | 2.02× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,230.0 | 610.0 | 2.02× faster |
| array split | 3 elements | 3,854.5 | 1,911.5 | 2.02× faster |
| absolute | 1,024 elements | 376.9 | 186.9 | 2.02× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 870.0 | 430.0 | 2.02× faster |
| floor | 3 elements | 217.8 | 107.6 | 2.02× faster |
| Output reuse: cos | 8 × 3, float64 | 405.0 | 200.0 | 2.02× faster |
| log | 3 elements | 238.0 | 117.5 | 2.03× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,950.0 | 5,400.0 | 2.03× faster |
| integer divide | 1,024 elements, int64 | 1,257.2 | 619.7 | 2.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 10,200.0 | 2.03× faster |
| integer operator.negative | 1,024 elements, int64 | 371.6 | 182.7 | 2.03× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,850.0 | 1,400.0 | 2.04× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,850.0 | 1,400.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 2,600.0 | 2.04× faster |
| Output reuse: left shift | 8 × 3, int64 | 510.0 | 250.0 | 2.04× faster |
| Output reuse: right shift | 8 × 3, int64 | 510.0 | 250.0 | 2.04× faster |
| arctan | 3 elements | 255.0 | 125.0 | 2.04× faster |
| Array protocol: pickle | 3 int64 elements | 3,812.4 | 1,868.6 | 2.04× faster |
| Output reuse: clip | 512 × 3, float64 | 1,940.0 | 950.0 | 2.04× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 2,100.0 | 2.05× faster |
| negative | 1,024 elements | 374.8 | 183.0 | 2.05× faster |
| Output reuse: right shift | 512 × 3, int64 | 840.0 | 410.0 | 2.05× faster |
| Output reuse: sin | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,045.0 | 15,139.9 | 2.05× faster |
| log2 | 3 elements | 242.0 | 118.0 | 2.05× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,900.0 | 5,800.0 | 2.05× faster |
| Output reuse: floor divide | 8 × 3, float64 | 555.0 | 270.0 | 2.06× faster |
| sinh | 1,024 elements | 6,761.0 | 3,287.5 | 2.06× faster |
| minimum | 3 elements | 246.3 | 119.7 | 2.06× faster |
| tan | 3 elements | 219.0 | 106.4 | 2.06× faster |
| fmin.different | 3 elements | 248.5 | 120.5 | 2.06× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,600.0 | 2.06× faster |
| isinf | 3 elements | 253.0 | 122.5 | 2.07× faster |
| integer less equal | 3 elements, int64 | 251.2 | 121.6 | 2.07× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,500.0 | 2.07× faster |
| integer floor divide | 3 elements, int64 | 250.7 | 121.3 | 2.07× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,000.0 | 5,800.0 | 2.07× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,000.0 | 5,800.0 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,450.0 | 2.07× faster |
| integer negative | 1,024 elements, int64 | 382.2 | 184.6 | 2.07× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,470.0 | 710.0 | 2.07× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D vector component-wise division | pre-existing rows | 259.8 | 125.4 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,350.0 | 2.07× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,350.0 | 2.07× faster |
| Output reuse: left shift | 512 × 3, int64 | 830.0 | 400.0 | 2.08× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,000.0 | 5,300.0 | 2.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,300.0 | 2.08× faster |
| Arguments: astype dtype | 8 × 3, float64 | 270.0 | 130.0 | 2.08× faster |
| signbit | 3 elements | 255.5 | 123.0 | 2.08× faster |
| integer add | 1,024 elements, int64 | 498.3 | 239.7 | 2.08× faster |
| integer multiply | 3 elements, int64 | 239.1 | 115.0 | 2.08× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,650.0 | 5,600.0 | 2.08× faster |
| left shift | 3 elements | 253.4 | 121.7 | 2.08× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,250.0 | 600.0 | 2.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,800.0 | 2,300.0 | 2.09× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,100.0 | 3,400.0 | 2.09× faster |
| integer less | 3 elements, int64 | 253.6 | 121.4 | 2.09× faster |
| operator.divmod | 3 elements | 595.2 | 284.8 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.0 | 2,200.0 | 2.09× faster |
| arange | 3 elements | 277.5 | 132.7 | 2.09× faster |
| Output reuse: power | 512 × 3, float64 | 10,645.0 | 5,080.0 | 2.10× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,950.0 | 5,700.0 | 2.10× faster |
| not equal | 3 elements | 248.7 | 118.6 | 2.10× faster |
| tan | 1,024 elements | 4,607.5 | 2,195.7 | 2.10× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,050.0 | 500.0 | 2.10× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,050.0 | 500.0 | 2.10× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,050.0 | 500.0 | 2.10× faster |
| in-place right shift | 1,024 elements | 1,050.0 | 500.0 | 2.10× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 630.0 | 300.0 | 2.10× faster |
| integer equal | 3 elements, int64 | 253.1 | 120.2 | 2.11× faster |
| integer pow | 3 elements, int64 | 238.6 | 113.3 | 2.11× faster |
| ceil | 3 elements | 229.9 | 109.1 | 2.11× faster |
| integer power | 3 elements, int64 | 239.4 | 113.5 | 2.11× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,500.0 | 6,400.0 | 2.11× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 382.0 | 181.0 | 2.11× faster |
| isnan | 3 elements | 257.5 | 122.0 | 2.11× faster |
| integer not equal | 3 elements, int64 | 255.0 | 120.8 | 2.11× faster |
| maximum | 3 elements | 247.2 | 117.0 | 2.11× faster |
| integer negative | 3 elements, int64 | 214.3 | 101.4 | 2.11× faster |
| Array method: astype | 3 elements | 231.1 | 109.3 | 2.11× faster |
| integer greater equal | 3 elements, int64 | 244.1 | 115.3 | 2.12× faster |
| bitwise and | 3 elements | 255.6 | 120.4 | 2.12× faster |
| exp | 3 elements | 249.5 | 117.5 | 2.12× faster |
| isfinite | 3 elements | 258.0 | 121.5 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 1,600.0 | 2.12× faster |
| less equal | 3 elements | 264.6 | 124.5 | 2.13× faster |
| arccos | 3 elements | 224.5 | 105.6 | 2.13× faster |
| diagonal | 32 × 32 | 531.5 | 250.0 | 2.13× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,700.0 | 5,500.0 | 2.13× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,450.0 | 1,150.0 | 2.13× faster |
| column stack | 1,024 elements | 1,690.5 | 793.0 | 2.13× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 4,550.0 | 2.13× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,090.0 | 510.0 | 2.14× faster |
| equal | 3 elements | 251.3 | 117.5 | 2.14× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 5,700.0 | 2.14× faster |
| integer greater | 3 elements, int64 | 255.8 | 119.4 | 2.14× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,400.0 | 2.14× faster |
| copy | 3 elements | 299.0 | 139.5 | 2.14× faster |
| integer operator.add | 1,024 elements, int64 | 516.1 | 240.4 | 2.15× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,650.0 | 1,700.0 | 2.15× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,840.0 | 2,720.0 | 2.15× faster |
| diagonal | 1 × 3 | 536.0 | 249.5 | 2.15× faster |
| integer absolute | 3 elements, int64 | 214.2 | 99.7 | 2.15× faster |
| logical and | 3 elements | 261.1 | 121.5 | 2.15× faster |
| linalg.norm | 1,024 elements | 1,277.7 | 593.9 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| bitwise or | 3 elements | 253.4 | 117.4 | 2.16× faster |
| hypot | 3 elements | 248.7 | 115.1 | 2.16× faster |
| bitwise xor | 3 elements | 241.7 | 111.8 | 2.16× faster |
| 3D vector component-wise division | pre-existing rows | 269.3 | 124.4 | 2.16× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| frombuffer | 1,024 elements | 220.0 | 101.5 | 2.17× faster |
| integer mod | 3 elements, int64 | 239.4 | 110.3 | 2.17× faster |
| frombuffer | 3 elements | 219.5 | 101.0 | 2.17× faster |
| integer operator.less equal | 3 elements, int64 | 264.9 | 121.8 | 2.17× faster |
| less | 3 elements | 254.3 | 116.9 | 2.18× faster |
| cos | 3 elements | 220.2 | 101.0 | 2.18× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,650.0 | 2.18× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 2,700.0 | 2.19× faster |
| integer remainder | 3 elements, int64 | 251.3 | 115.0 | 2.19× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,400.0 | 4,300.0 | 2.19× faster |
| greater equal | 3 elements | 257.4 | 117.6 | 2.19× faster |
| integer subtract | 3 elements, int64 | 239.7 | 109.5 | 2.19× faster |
| right shift | 3 elements | 257.4 | 117.5 | 2.19× faster |
| expm1 | 1,024 elements | 4,703.0 | 2,140.5 | 2.20× faster |
| searchsorted | 1,024 elements | 9,115.0 | 4,144.5 | 2.20× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,900.0 | 4,500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| squeeze | 1 × 16 × 64 | 234.5 | 106.5 | 2.20× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,450.0 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,500.0 | 4,300.0 | 2.21× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 420.0 | 190.0 | 2.21× faster |
| bitwise not | 3 elements | 213.4 | 96.5 | 2.21× faster |
| integer positive | 3 elements, int64 | 216.5 | 97.9 | 2.21× faster |
| size | 3 elements | 198.0 | 89.5 | 2.21× faster |
| size | 1,024 elements | 198.0 | 89.5 | 2.21× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,030.0 | 4,980.0 | 2.21× faster |
| empty like | 1,024 elements | 237.0 | 107.0 | 2.21× faster |
| bitwise invert | 3 elements | 213.8 | 96.5 | 2.22× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,350.0 | 2.22× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,000.0 | 450.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 450.0 | 2.22× faster |
| integer add | 3 elements, int64 | 239.9 | 107.8 | 2.23× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,900.0 | 2,200.0 | 2.23× faster |
| logical not | 3 elements | 220.3 | 98.9 | 2.23× faster |
| invert | 3 elements | 215.4 | 96.6 | 2.23× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,350.0 | 1,500.0 | 2.23× faster |
| isscalar | 1,024 elements | 557.5 | 249.5 | 2.23× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,700.0 | 2,100.0 | 2.24× faster |
| integer operator.greater | 3 elements, int64 | 261.9 | 116.8 | 2.24× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,200.0 | 3,200.0 | 2.25× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,700.0 | 5,200.0 | 2.25× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,600.0 | 5,600.0 | 2.25× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 5,200.0 | 2.25× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 800.0 | 2.25× faster |
| isscalar | 3 elements | 537.0 | 238.5 | 2.25× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 9,349.5 | 2.26× faster |
| greater | 3 elements | 263.5 | 116.6 | 2.26× faster |
| sin | 3 elements | 231.0 | 102.1 | 2.26× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,000.0 | 5,300.0 | 2.26× faster |
| sign | 3 elements | 231.2 | 102.1 | 2.26× faster |
| copysign | 1,024 elements | 700.0 | 308.5 | 2.27× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 5,900.0 | 2.27× faster |
| Output reuse: take | 512 × 3, float64 | 2,090.0 | 920.0 | 2.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,700.0 | 5,150.0 | 2.27× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,605.0 | 705.0 | 2.28× faster |
| Output reuse: stack | 512 × 3, float64 | 5,000.0 | 2,190.0 | 2.28× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| in-place bitwise and | 3 elements | 800.0 | 350.0 | 2.29× faster |
| integer minimum | 3 elements, int64 | 252.5 | 110.4 | 2.29× faster |
| positive | 3 elements | 218.1 | 95.3 | 2.29× faster |
| Output reuse: cos | 512 × 3, float64 | 5,510.0 | 2,400.0 | 2.30× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,125.0 | 490.0 | 2.30× faster |
| Output reuse: power | 8 × 3, float64 | 620.0 | 270.0 | 2.30× faster |
| 2D vector unary plus | pre-existing rows | 234.0 | 101.8 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,570.0 | 3,280.0 | 2.31× faster |
| integer abs | 3 elements, int64 | 226.7 | 98.0 | 2.31× faster |
| 3D vector unary plus | pre-existing rows | 235.0 | 101.4 | 2.32× faster |
| integer operator.greater equal | 3 elements, int64 | 264.9 | 114.3 | 2.32× faster |
| integer operator.equal | 3 elements, int64 | 263.8 | 113.8 | 2.32× faster |
| operator.floordiv | 3 elements | 278.9 | 120.3 | 2.32× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,400.0 | 2.32× faster |
| sqrt | 3 elements | 223.1 | 96.1 | 2.32× faster |
| integer operator.less | 3 elements, int64 | 268.2 | 115.4 | 2.32× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 8,300.0 | 2.33× faster |
| Output reuse: hypot | 8 × 3, float64 | 535.0 | 230.0 | 2.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| integer operator.not equal | 3 elements, int64 | 263.8 | 112.9 | 2.34× faster |
| integer positive | 1,024 elements, int64 | 450.6 | 192.4 | 2.34× faster |
| integer operator.power | 3 elements, int64 | 266.3 | 113.6 | 2.34× faster |
| integer operator.bitwise or | 3 elements, int64 | 265.0 | 113.0 | 2.35× faster |
| integer maximum | 3 elements, int64 | 251.3 | 107.0 | 2.35× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,010.0 | 430.0 | 2.35× faster |
| integer operator.positive | 1,024 elements, int64 | 467.1 | 198.6 | 2.35× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| operator.left shift | 3 elements | 283.4 | 120.2 | 2.36× faster |
| operator.right shift | 3 elements | 269.0 | 114.0 | 2.36× faster |
| integer operator.remainder | 3 elements, int64 | 273.7 | 115.9 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,440.0 | 2,710.0 | 2.38× faster |
| arccos | 1,024 elements | 4,506.6 | 1,895.2 | 2.38× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,930.0 | 1,230.0 | 2.38× faster |
| absolute | 3 elements | 218.4 | 91.6 | 2.38× faster |
| abs | 3 elements | 218.6 | 91.1 | 2.40× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| invert | 1,024 elements | 441.4 | 183.9 | 2.40× faster |
| negative | 3 elements | 229.5 | 95.5 | 2.40× faster |
| operator.xor | 3 elements | 280.3 | 116.6 | 2.40× faster |
| where(condition): 2d | 512 × 2 | 4,360.0 | 1,810.0 | 2.41× faster |
| 3D vector absolute value | pre-existing rows | 230.4 | 95.6 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,100.0 | 1,700.0 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,100.0 | 1,700.0 | 2.41× faster |
| log10 | 1,024 elements | 5,259.0 | 2,180.5 | 2.41× faster |
| split | 3 elements | 4,672.5 | 1,936.0 | 2.41× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,200.0 | 2.42× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,305.0 | 540.0 | 2.42× faster |
| 2D vector absolute value | pre-existing rows | 231.8 | 95.8 | 2.42× faster |
| Output reuse: add | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| Output reuse: subtract | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| Output reuse: divide | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| Output reuse: fmax | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| bitwise invert | 1,024 elements | 443.8 | 182.7 | 2.43× faster |
| result type | 3 elements | 165.7 | 68.2 | 2.43× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 7,850.0 | 2.43× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,130.0 | 875.0 | 2.43× faster |
| integer operator.bitwise and | 3 elements, int64 | 271.7 | 111.6 | 2.43× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,050.0 | 430.0 | 2.44× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 17,100.0 | 7,000.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,100.0 | 450.0 | 2.44× faster |
| integer operator.positive | 3 elements, int64 | 234.8 | 95.8 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| Arguments: tobytes order | 512 × 3, float64 | 810.0 | 330.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,950.0 | 4,850.0 | 2.46× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| integer operator.absolute | 1,024 elements, int64 | 451.3 | 182.8 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,200.0 | 1,700.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 850.0 | 2.47× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 850.0 | 2.47× faster |
| integer operator.multiply | 3 elements, int64 | 279.8 | 113.2 | 2.47× faster |
| Output reuse: minimum | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| Output reuse: copysign | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| integer abs | 1,024 elements, int64 | 447.6 | 180.9 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,400.0 | 4,200.0 | 2.48× faster |
| result type | 1,024 elements | 175.4 | 70.8 | 2.48× faster |
| Output reuse: multiply | 8 × 3, float64 | 460.0 | 185.0 | 2.49× faster |
| bitwise not | 1,024 elements | 456.3 | 183.4 | 2.49× faster |
| integer operator.add | 3 elements, int64 | 279.3 | 112.1 | 2.49× faster |
| cos | 1,024 elements | 4,200.2 | 1,684.7 | 2.49× faster |
| Arguments: unique equal nan | 512 elements | 7,010.0 | 2,810.0 | 2.49× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,595.0 | 1,040.0 | 2.50× faster |
| integer operator.invert | 1,024 elements, int64 | 461.3 | 184.6 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,499.5 | 1,000.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,500.0 | 3,800.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 4,000.0 | 2.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,000.0 | 5,600.0 | 2.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,000.0 | 5,600.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,750.0 | 700.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 475.0 | 190.0 | 2.50× faster |
| vstack | 1,024 elements | 1,664.0 | 664.0 | 2.51× faster |
| integer operator.invert | 3 elements, int64 | 234.5 | 93.4 | 2.51× faster |
| repeat | 1,024 elements | 1,866.5 | 743.0 | 2.51× faster |
| integer operator.subtract | 3 elements, int64 | 284.0 | 113.0 | 2.51× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,730.0 | 1,480.0 | 2.52× faster |
| Array method: prod | 3 elements | 434.0 | 172.0 | 2.52× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,800.0 | 1,900.0 | 2.53× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 480.0 | 190.0 | 2.53× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,200.0 | 4,800.0 | 2.54× faster |
| array equiv | 1,024 elements | 1,239.5 | 487.5 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| Array method: max | 3 elements | 365.1 | 143.0 | 2.55× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| Output reuse: fmin | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| integer absolute | 1,024 elements, int64 | 510.0 | 199.1 | 2.56× faster |
| Arguments: index range | 512 × 3, float64 | 17,065.0 | 6,660.0 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,100.0 | 5,100.0 | 2.57× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,580.0 | 615.0 | 2.57× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 700.0 | 2.57× faster |
| column stack | 3 elements | 1,130.5 | 439.5 | 2.57× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,055.0 | 410.0 | 2.57× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 8,110.0 | 3,145.0 | 2.58× faster |
| bool | scalar 3 | 185.0 | 71.5 | 2.59× faster |
| diag | 32 elements | 961.5 | 371.0 | 2.59× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,600.0 | 3,700.0 | 2.59× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,500.0 | 2.60× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| bool | scalar 1,024 | 185.0 | 71.0 | 2.61× faster |
| Array method: min | 3 elements | 365.6 | 140.1 | 2.61× faster |
| Output reuse: maximum | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| unravel index | 1,024 elements | 1,884.5 | 721.0 | 2.61× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| around.decimals | 3 elements | 1,552.5 | 593.5 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,130.0 | 430.0 | 2.63× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,100.0 | 4,600.0 | 2.63× faster |
| 3D vector negation | pre-existing rows | 246.2 | 93.5 | 2.63× faster |
| Output reuse: round | 8 × 3, float64 | 790.0 | 300.0 | 2.63× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,800.0 | 4,100.0 | 2.63× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,780.0 | 1,435.0 | 2.63× faster |
| 2D vector negation | pre-existing rows | 243.8 | 92.5 | 2.64× faster |
| shape | 3 elements | 183.5 | 69.5 | 2.64× faster |
| integer operator.absolute | 3 elements, int64 | 245.7 | 93.0 | 2.64× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,200.0 | 2.64× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 420.0 | 2.64× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,825.0 | 690.0 | 2.64× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,650.0 | 1,000.0 | 2.65× faster |
| nonzero | 3 elements | 411.0 | 155.0 | 2.65× faster |
| shape | 1,024 elements | 183.0 | 69.0 | 2.65× faster |
| integer operator.negative | 3 elements, int64 | 248.9 | 93.6 | 2.66× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,200.0 | 4,200.0 | 2.67× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 2,400.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,060.0 | 770.0 | 2.68× faster |
| full | 1,024 elements | 716.0 | 266.5 | 2.69× faster |
| outer | 1,024 elements | 6,430.5 | 2,387.5 | 2.69× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| Output reuse: greater | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| unravel index | 3 elements | 559.0 | 206.5 | 2.71× faster |
| sin out | 512 elements | 2,250.0 | 830.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,150.0 | 790.0 | 2.72× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 790.0 | 290.0 | 2.72× faster |
| round.decimals | 3 elements | 1,622.5 | 593.5 | 2.73× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 2,300.0 | 2.74× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,630.0 | 595.0 | 2.74× faster |
| reshape | 1,024 elements | 505.5 | 184.5 | 2.74× faster |
| Output reuse: sin | 512 × 3, float64 | 5,855.0 | 2,130.0 | 2.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| Output reuse: positive | 512 × 3, float64 | 825.0 | 300.0 | 2.75× faster |
| Output reuse: sum | 512 × 3, float64 | 4,990.0 | 1,810.0 | 2.76× faster |
| array equal | 1,024 elements | 1,090.5 | 395.5 | 2.76× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,000.0 | 1,450.0 | 2.76× faster |
| Output reuse: equal | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| Output reuse: not equal | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| Output reuse: less | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| Output reuse: less equal | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| Output reuse: greater equal | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,190.0 | 430.0 | 2.77× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,600.0 | 1,650.0 | 2.79× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,840.0 | 660.0 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,200.0 | 5,800.0 | 2.79× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,170.0 | 775.0 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,950.0 | 4,600.0 | 2.82× faster |
| variable-count repeat | 512 elements, float64, contiguous | 11,000.0 | 3,900.0 | 2.82× faster |
| arctan2 | 1,024 elements | 8,778.5 | 3,110.5 | 2.82× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 289.5 | 102.5 | 2.82× faster |
| eye | 32 × 32 | 1,006.5 | 356.0 | 2.83× faster |
| sin | 1,024 elements | 4,040.3 | 1,427.7 | 2.83× faster |
| vstack | 3 elements | 1,274.0 | 450.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,295.0 | 810.0 | 2.83× faster |
| diag | 3 elements | 739.5 | 261.0 | 2.83× faster |
| nonzero | 1,024 elements | 2,291.0 | 806.5 | 2.84× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,500.0 | 4,400.0 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,950.0 | 4,200.0 | 2.85× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,400.0 | 2,600.0 | 2.85× faster |
| all | 1,024 elements | 1,309.0 | 458.7 | 2.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| nanmin | 1,024 elements, finite/NaN | 1,856.0 | 647.0 | 2.87× faster |
| ones | 1,024 elements | 783.8 | 273.2 | 2.87× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,050.0 | 4,200.0 | 2.87× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,210.0 | 420.0 | 2.88× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,300.0 | 6,000.0 | 2.88× faster |
| Output reuse: sinh | 512 × 3, float64 | 10,270.0 | 3,560.0 | 2.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| full like | 1,024 elements | 858.0 | 296.0 | 2.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,000.0 | 2.90× faster |
| Array method: any | 3 elements | 708.0 | 244.0 | 2.90× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,100.0 | 5,200.0 | 2.90× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,650.0 | 1,600.0 | 2.91× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,400.0 | 2,200.0 | 2.91× faster |
| Array method: sum | 1,024 elements | 516.2 | 177.2 | 2.91× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,749.5 | 600.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| count nonzero | 3 elements | 224.0 | 76.5 | 2.93× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,140.0 | 1,410.0 | 2.94× faster |
| Array protocol: iter | 1,024 int64 elements | 21,547.0 | 7,331.2 | 2.94× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,265.0 | 430.0 | 2.94× faster |
| Arguments: reshape copy | 8 × 3, float64 | 855.0 | 290.0 | 2.95× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,800.0 | 5,000.0 | 2.96× faster |
| array equiv | 3 elements | 1,026.5 | 346.0 | 2.97× faster |
| transpose | 1 × 3 | 330.5 | 111.0 | 2.98× faster |
| transpose | 16 × 64 | 330.5 | 111.0 | 2.98× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,900.0 | 5,000.0 | 2.98× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,640.0 | 545.0 | 3.01× faster |
| Arguments: std correction | 512 × 3, float64 | 14,934.9 | 4,950.0 | 3.02× faster |
| intp | scalar 3 | 213.5 | 70.5 | 3.03× faster |
| int64 | scalar 1,024 | 214.5 | 70.5 | 3.04× faster |
| nanmax | 1,024 elements, finite/NaN | 1,877.5 | 614.5 | 3.06× faster |
| sort | 3 elements, non-monotonic | 599.0 | 196.0 | 3.06× faster |
| intp | scalar 1,024 | 215.5 | 70.5 | 3.06× faster |
| Arguments: interp period | 512 elements | 9,875.0 | 3,230.0 | 3.06× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,715.0 | 7,087.9 | 3.06× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,150.0 | 700.0 | 3.07× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,400.0 | 3.07× faster |
| flatnonzero | 1,024 elements | 2,646.5 | 860.5 | 3.08× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| eye | 2 × 2 | 757.0 | 246.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| divmod | 3 elements | 539.0 | 174.5 | 3.09× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,295.0 | 740.0 | 3.10× faster |
| int64 | scalar 3 | 219.0 | 70.5 | 3.11× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,115.0 | 680.0 | 3.11× faster |
| Output reuse: stack | 8 × 3, float64 | 1,680.0 | 540.0 | 3.11× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,849.5 | 2,200.0 | 3.11× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,280.0 | 410.0 | 3.12× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| stack | 1,024 elements | 1,794.3 | 570.4 | 3.15× faster |
| reshape | 3 elements | 532.0 | 169.0 | 3.15× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 630.0 | 200.0 | 3.15× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,100.0 | 5,100.0 | 3.16× faster |
| diff | 1,024 elements | 1,622.5 | 513.0 | 3.16× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,899.5 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,690.0 | 4,950.0 | 3.17× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,855.0 | 4,680.0 | 3.17× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,250.0 | 4,800.0 | 3.18× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 384.6 | 120.6 | 3.19× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,900.0 | 4,650.0 | 3.20× faster |
| trace | 32 × 32 | 784.0 | 244.5 | 3.21× faster |
| Output reuse: std | 512 × 3, float64 | 15,750.0 | 4,910.0 | 3.21× faster |
| squared distance | 1,024 elements | 1,302.4 | 405.6 | 3.21× faster |
| Array protocol: iter | 3 int64 elements | 444.3 | 138.3 | 3.21× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,400.0 | 3.21× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,850.0 | 575.0 | 3.22× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,900.0 | 900.0 | 3.22× faster |
| random.rand | 3 elements | 426.5 | 132.0 | 3.23× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,100.0 | 3.24× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,900.0 | 4,600.0 | 3.24× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| random.randint | 1,024 elements | 9,102.0 | 2,798.5 | 3.25× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,200.0 | 1,900.0 | 3.26× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,220.0 | 680.0 | 3.26× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,075.0 | 635.0 | 3.27× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,700.0 | 2,050.0 | 3.27× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| positive | 1,024 elements | 608.5 | 185.1 | 3.29× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| Output reuse: clip | 8 × 3, float64 | 1,500.0 | 450.0 | 3.33× faster |
| array equal | 3 elements | 880.5 | 264.0 | 3.34× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,350.0 | 2,200.0 | 3.34× faster |
| trace | 1 × 3 | 781.0 | 233.5 | 3.34× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,350.0 | 1,000.0 | 3.35× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,350.0 | 1,000.0 | 3.35× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,040.0 | 310.0 | 3.35× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,550.0 | 1,950.0 | 3.36× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,050.0 | 1,200.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,790.0 | 530.0 | 3.38× faster |
| Array method: sum | 3 elements | 364.9 | 107.9 | 3.38× faster |
| matmul | 3 elements | 474.4 | 140.1 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,800.0 | 2,300.0 | 3.39× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 2,150.0 | 3.40× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| fliplr | 3 elements | 275.5 | 81.0 | 3.40× faster |
| fliplr | 1,024 elements | 276.5 | 81.0 | 3.41× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,050.0 | 600.0 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,850.0 | 2,000.0 | 3.43× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,125.0 | 620.0 | 3.43× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,400.0 | 700.0 | 3.43× faster |
| Arguments: index range | 8 × 3, float64 | 1,510.0 | 440.0 | 3.43× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,804.9 | 525.0 | 3.44× faster |
| cumprod | 1,024 elements | 4,732.2 | 1,376.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 1,800.0 | 3.44× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,200.0 | 1,800.0 | 3.44× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,100.0 | 900.0 | 3.44× faster |
| isneginf | 1,024 elements | 1,261.5 | 366.0 | 3.45× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,935.0 | 560.0 | 3.46× faster |
| Array protocol: repr | 1,024 int64 elements | 19,096.0 | 5,524.3 | 3.46× faster |
| linspace: dtype=float64 | 512 samples | 3,530.0 | 1,020.0 | 3.46× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 950.0 | 3.47× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 950.0 | 3.47× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 1,900.0 | 3.47× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,600.0 | 1,900.0 | 3.47× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,120.0 | 610.0 | 3.48× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| Output reuse: mean | 512 × 3, float64 | 6,280.0 | 1,790.0 | 3.51× faster |
| flatnonzero | 3 elements | 753.0 | 214.0 | 3.52× faster |
| argmax | 1,024 elements | 1,060.5 | 301.0 | 3.52× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,050.0 | 2,000.0 | 3.52× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 506.3 | 143.3 | 3.53× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,900.0 | 1,950.0 | 3.54× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,200.0 | 900.0 | 3.56× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 518.8 | 145.8 | 3.56× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,500.0 | 2,100.0 | 3.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 950.0 | 3.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,300.0 | 1,200.0 | 3.58× faster |
| moveaxis | 16 × 64 | 2,094.5 | 583.0 | 3.59× faster |
| Array method: any | 1,024 elements | 870.5 | 242.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| Arguments: full like shape | 8 × 3, float64 | 900.0 | 250.0 | 3.60× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 865.0 | 240.0 | 3.60× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,250.0 | 900.0 | 3.61× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,250.0 | 900.0 | 3.61× faster |
| vecdot | 3 elements | 407.5 | 112.5 | 3.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 1,900.0 | 3.63× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 526.9 | 145.0 | 3.63× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,000.0 | 1,100.0 | 3.64× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 910.0 | 250.0 | 3.64× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,100.0 | 300.0 | 3.67× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,250.0 | 1,700.0 | 3.68× faster |
| stack | 3 elements | 1,306.4 | 355.1 | 3.68× faster |
| ones like | 1,024 elements | 1,023.0 | 278.0 | 3.68× faster |
| frombuffer.offset | 3 elements | 416.0 | 113.0 | 3.68× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 1,900.0 | 3.68× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 1,900.0 | 3.68× faster |
| moveaxis | 1 × 3 | 2,160.0 | 585.5 | 3.69× faster |
| broadcast arrays | 1,024 elements | 918.0 | 248.5 | 3.69× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,720.0 | 465.0 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 499.3 | 134.9 | 3.70× faster |
| linspace: dtype=int64 | 512 samples | 4,219.9 | 1,140.0 | 3.70× faster |
| where | 3 elements | 484.3 | 130.5 | 3.71× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,080.0 | 560.0 | 3.71× faster |
| broadcast arrays | 3 elements | 940.5 | 252.5 | 3.72× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,000.0 | 1,340.0 | 3.73× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,810.0 | 485.0 | 3.73× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,905.0 | 1,580.0 | 3.74× faster |
| frombuffer.offset | 1,024 elements | 427.0 | 114.0 | 3.75× faster |
| Arguments: searchsorted right | 8 elements | 750.0 | 200.0 | 3.75× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,030.0 | 1,340.0 | 3.75× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,200.0 | 1,650.0 | 3.76× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 533.7 | 141.3 | 3.78× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| Output reuse: radians | 512 × 3, float64 | 1,700.0 | 450.0 | 3.78× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 422.8 | 111.6 | 3.79× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 415.6 | 109.6 | 3.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| diff | 3 elements | 1,353.5 | 356.0 | 3.80× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,485.0 | 390.0 | 3.81× faster |
| integer operator.matmul | 3 elements, int64 | 453.8 | 119.1 | 3.81× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,050.0 | 800.0 | 3.81× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 518.9 | 135.5 | 3.83× faster |
| where | 1,024 elements | 1,051.8 | 274.5 | 3.83× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 512.2 | 133.6 | 3.83× faster |
| 2D vector addition | indexed row, tuple as left operand | 533.4 | 138.9 | 3.84× faster |
| ravel multi index | 3 elements | 662.5 | 172.5 | 3.84× faster |
| linspace: retstep=True | 512 samples | 3,075.0 | 800.0 | 3.84× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,850.0 | 1,000.0 | 3.85× faster |
| broadcast shapes | 1,024 elements | 895.5 | 232.5 | 3.85× faster |
| ix  | 1,024 elements | 1,673.1 | 433.5 | 3.86× faster |
| 2D vector subtraction | existing row, tuple as left operand | 447.3 | 115.8 | 3.86× faster |
| linspace: dtype=bool | 512 samples | 3,805.0 | 985.0 | 3.86× faster |
| 3D vector addition | indexed row, tuple as left operand | 552.9 | 143.1 | 3.86× faster |
| broadcast shapes | 3 elements | 908.5 | 235.0 | 3.87× faster |
| identity | 32 × 32 | 1,388.0 | 359.0 | 3.87× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,900.0 | 750.0 | 3.87× faster |
| 2D vector addition | indexed row, tuple as right operand | 516.4 | 133.4 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| Arguments: ones like shape | 8 × 3, float64 | 930.0 | 240.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| isposinf | 1,024 elements | 1,385.5 | 356.0 | 3.89× faster |
| deg2rad | 1,024 elements | 1,196.6 | 306.5 | 3.90× faster |
| 2D vector addition | existing row, tuple as left operand | 431.1 | 110.2 | 3.91× faster |
| 3D vector addition | indexed row, tuple as right operand | 529.0 | 135.0 | 3.92× faster |
| 3D vector addition | existing row, tuple as left operand | 448.5 | 114.4 | 3.92× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 527.1 | 134.2 | 3.93× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 429.5 | 109.2 | 3.93× faster |
| hstack | 1,024 elements | 1,354.4 | 344.1 | 3.94× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,150.0 | 800.0 | 3.94× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,550.0 | 900.0 | 3.94× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,210.0 | 560.0 | 3.95× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 439.4 | 110.9 | 3.96× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,230.0 | 560.0 | 3.98× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 536.5 | 134.5 | 3.99× faster |
| 3D vector subtraction | existing row, tuple as left operand | 454.4 | 113.7 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,400.0 | 3,100.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,400.0 | 3,100.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,800.0 | 3,200.0 | 4.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,200.0 | 800.0 | 4.00× faster |
| Arguments: searchsorted right | 512 elements | 840.0 | 210.0 | 4.00× faster |
| rollaxis | 16 × 64 | 528.5 | 132.0 | 4.00× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,300.0 | 7,300.0 | 4.01× faster |
| rollaxis | 1 × 3 | 530.5 | 132.0 | 4.02× faster |
| distance | 1,024 elements | 1,737.2 | 431.5 | 4.03× faster |
| 2D vector subtraction | existing row, tuple as right operand | 432.4 | 107.2 | 4.03× faster |
| Output reuse: cumprod | 512 × 3, float64 | 5,019.9 | 1,240.0 | 4.05× faster |
| Output reuse: cumsum | 512 × 3, float64 | 5,030.0 | 1,240.0 | 4.06× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 534.8 | 131.8 | 4.06× faster |
| 2D vector addition | existing row, tuple as right operand | 434.8 | 107.1 | 4.06× faster |
| ix  | 3 elements | 1,700.6 | 416.9 | 4.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,900.0 | 1,200.0 | 4.08× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 444.9 | 108.9 | 4.09× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 451.2 | 110.4 | 4.09× faster |
| matmul | 1,024 elements | 931.5 | 227.8 | 4.09× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,800.0 | 440.0 | 4.09× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 545.6 | 133.2 | 4.10× faster |
| integer divide | 3 elements, int64 | 541.4 | 131.8 | 4.11× faster |
| Arguments: var correction | 512 × 3, float64 | 14,425.0 | 3,510.0 | 4.11× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 554.8 | 134.9 | 4.11× faster |
| integer true divide | 3 elements, int64 | 512.4 | 124.4 | 4.12× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,484.9 | 2,300.0 | 4.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| Array method: all | 3 elements | 608.0 | 146.9 | 4.14× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 455.3 | 109.9 | 4.14× faster |
| Output reuse: argmin | 8 × 3, float64 | 830.0 | 200.0 | 4.15× faster |
| Output reuse: argmax | 8 × 3, float64 | 830.0 | 200.0 | 4.15× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,700.0 | 650.0 | 4.15× faster |
| 3D vector subtraction | existing row, tuple as right operand | 450.0 | 108.2 | 4.16× faster |
| identity | 2 × 2 | 1,111.0 | 266.5 | 4.17× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,550.0 | 850.0 | 4.18× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,200.0 | 1,000.0 | 4.20× faster |
| meshgrid | two 32-element vectors | 8,648.0 | 2,054.5 | 4.21× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,000.0 | 950.0 | 4.21× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 29,275.0 | 6,935.0 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 7,600.0 | 1,800.0 | 4.22× faster |
| take | 3 elements | 717.5 | 169.5 | 4.23× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 469.9 | 110.9 | 4.24× faster |
| Output reuse: amax | 512 × 3, float64 | 8,950.0 | 2,110.0 | 4.24× faster |
| Output reuse: var | 512 × 3, float64 | 15,135.0 | 3,540.0 | 4.28× faster |
| Arguments: var ddof | 512 × 3, float64 | 15,190.0 | 3,535.0 | 4.30× faster |
| zeros like: dtype=bool | 8 elements | 860.0 | 200.0 | 4.30× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,010.0 | 1,630.0 | 4.30× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,335.0 | 310.0 | 4.31× faster |
| operator.matmul | 3 elements | 427.0 | 99.0 | 4.31× faster |
| radians | 1,024 elements | 1,258.8 | 291.5 | 4.32× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,685.0 | 390.0 | 4.32× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,354.9 | 3,320.0 | 4.32× faster |
| integer operator.true divide | 3 elements, int64 | 552.2 | 127.6 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 850.0 | 4.35× faster |
| 3D vector addition | existing row, tuple as right operand | 469.8 | 107.9 | 4.35× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,440.0 | 330.0 | 4.36× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,705.0 | 390.0 | 4.37× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,445.0 | 330.0 | 4.38× faster |
| unique: return index | 512 elements | 8,679.9 | 1,970.0 | 4.41× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,360.0 | 5,975.0 | 4.41× faster |
| full like | 3 elements | 602.0 | 136.0 | 4.43× faster |
| round | 1,024 elements | 850.4 | 189.5 | 4.49× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 800.0 | 4.50× faster |
| expand dims | 3 elements | 1,267.5 | 281.5 | 4.50× faster |
| ptp | 1,024 elements | 1,582.5 | 349.0 | 4.53× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,359.9 | 960.0 | 4.54× faster |
| Output reuse: prod | 512 × 3, float64 | 4,550.0 | 1,000.0 | 4.55× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,550.0 | 560.0 | 4.55× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,870.0 | 630.0 | 4.56× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,290.0 | 720.0 | 4.57× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,255.0 | 5,960.0 | 4.57× faster |
| full | 3 elements | 481.5 | 105.0 | 4.59× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,295.0 | 500.0 | 4.59× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,300.0 | 500.0 | 4.60× faster |
| cumsum | 1,024 elements | 4,876.5 | 1,059.5 | 4.60× faster |
| dot | 3 elements | 359.0 | 77.7 | 4.62× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| broadcast to | 1,024 elements | 1,590.5 | 343.5 | 4.63× faster |
| broadcast to | 3 elements | 1,592.5 | 342.0 | 4.66× faster |
| expand dims | 1,024 elements | 1,296.5 | 278.0 | 4.66× faster |
| linspace: endpoint=False | 512 samples | 2,870.0 | 615.0 | 4.67× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,700.0 | 2,500.0 | 4.68× faster |
| 2D vector cross product | pre-existing rows | 356.8 | 76.1 | 4.69× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,740.0 | 1,010.0 | 4.69× faster |
| clip | 1,024 elements | 1,753.6 | 373.6 | 4.69× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,750.0 | 2,500.0 | 4.70× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 6,600.0 | 1,400.0 | 4.71× faster |
| zeros like: dtype=int | 8 elements | 850.0 | 180.0 | 4.72× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,800.0 | 380.0 | 4.74× faster |
| zeros like: dtype=bool | 512 elements | 900.0 | 190.0 | 4.74× faster |
| argwhere | 1,024 elements | 3,655.6 | 770.5 | 4.74× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| operator.matmul | 1,024 elements | 863.5 | 181.5 | 4.76× faster |
| around | 1,024 elements | 941.5 | 197.5 | 4.77× faster |
| zeros like: dtype=float | 8 elements | 860.0 | 180.0 | 4.78× faster |
| interp.unordered | 3 elements | 547.5 | 114.5 | 4.78× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 6,700.0 | 1,400.0 | 4.79× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 6,700.0 | 1,400.0 | 4.79× faster |
| interp | 3 elements | 550.5 | 114.5 | 4.81× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,570.0 | 325.0 | 4.83× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,950.0 | 1,020.0 | 4.85× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 6,800.0 | 1,400.0 | 4.86× faster |
| repeat | 3 elements | 647.0 | 133.0 | 4.86× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,760.0 | 360.0 | 4.89× faster |
| array | 1,024 elements | 18,484.0 | 3,773.2 | 4.90× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,030.0 | 210.0 | 4.90× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,460.0 | 500.0 | 4.92× faster |
| meshgrid | two 3-element vectors | 7,205.0 | 1,445.0 | 4.99× faster |
| dot | 1,024 elements | 831.1 | 166.2 | 5.00× faster |
| rad2deg | 1,024 elements | 1,249.1 | 248.3 | 5.03× faster |
| inner | 3 elements | 484.0 | 96.0 | 5.04× faster |
| inner | 1,024 elements | 937.5 | 185.5 | 5.05× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 7,100.0 | 1,400.0 | 5.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 7,100.0 | 1,400.0 | 5.07× faster |
| 3D vector dot product | pre-existing rows | 374.7 | 73.7 | 5.08× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,975.0 | 970.0 | 5.13× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,030.0 | 200.0 | 5.15× faster |
| std | 1,024 elements | 6,015.5 | 1,163.5 | 5.17× faster |
| 2D vector dot product | pre-existing rows | 378.2 | 72.9 | 5.19× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,340.0 | 450.0 | 5.20× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,840.0 | 930.0 | 5.20× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 16,700.0 | 3,200.0 | 5.22× faster |
| degrees | 1,024 elements | 1,236.4 | 236.6 | 5.23× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 6,800.0 | 1,300.0 | 5.23× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 6,800.0 | 1,300.0 | 5.23× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,355.0 | 450.0 | 5.23× faster |
| zeros like: dtype=int | 512 elements | 1,050.0 | 200.0 | 5.25× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,050.0 | 200.0 | 5.25× faster |
| linalg.det | 32 × 32 | 6,250.9 | 1,186.9 | 5.27× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,295.0 | 245.0 | 5.29× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,850.0 | 350.0 | 5.29× faster |
| 3D vector squared length | pre-existing rows | 390.3 | 73.4 | 5.32× faster |
| around | 3 elements | 731.5 | 137.5 | 5.32× faster |
| determinant | 32 × 32 | 6,255.9 | 1,170.2 | 5.35× faster |
| zeros like: dtype=float | 512 elements | 1,045.0 | 195.0 | 5.36× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,295.0 | 1,350.0 | 5.40× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,000.0 | 185.0 | 5.41× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,860.0 | 340.0 | 5.47× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,290.0 | 600.0 | 5.48× faster |
| Array method: mean | 1,024 elements | 1,604.0 | 292.0 | 5.49× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,990.0 | 360.0 | 5.53× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,300.0 | 1,320.0 | 5.53× faster |
| Output reuse: isneginf | 8 × 3, float64 | 890.0 | 160.0 | 5.56× faster |
| squared length | 1,024 elements | 865.6 | 154.9 | 5.59× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,500.0 | 1,700.0 | 5.59× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,815.0 | 500.0 | 5.63× faster |
| squared length | 3 elements | 409.0 | 72.6 | 5.63× faster |
| amax | 1,024 elements | 1,051.9 | 186.6 | 5.64× faster |
| 2D vector squared length | pre-existing rows | 407.6 | 71.6 | 5.69× faster |
| amin | 1,024 elements | 1,061.3 | 185.8 | 5.71× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,215.0 | 560.0 | 5.74× faster |
| argmin | 1,024 elements | 1,049.0 | 182.0 | 5.76× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,630.0 | 455.0 | 5.78× faster |
| Array method: mean | 3 elements | 1,390.0 | 240.0 | 5.79× faster |
| Array protocol: contains | 1,024 int64 elements | 1,201.5 | 206.5 | 5.82× faster |
| isclose | 1,024 elements | 10,203.0 | 1,746.0 | 5.84× faster |
| diagflat | 32 elements | 2,503.5 | 424.5 | 5.90× faster |
| Arguments: unique options | 512 elements | 16,535.0 | 2,800.0 | 5.91× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,130.0 | 190.0 | 5.95× faster |
| ravel multi index | 1,024 elements | 3,976.5 | 667.5 | 5.96× faster |
| ones | 3 elements | 550.6 | 92.0 | 5.98× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| Output reuse: sum | 8 × 3, float64 | 1,380.0 | 230.0 | 6.00× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,880.0 | 1,810.0 | 6.01× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,110.0 | 1,680.0 | 6.02× faster |
| hstack | 3 elements | 949.5 | 157.7 | 6.02× faster |
| Output reuse: amin | 512 × 3, float64 | 8,940.0 | 1,480.0 | 6.04× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 8,500.0 | 1,400.0 | 6.07× faster |
| Output reuse: prod | 8 × 3, float64 | 1,340.0 | 220.0 | 6.09× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 8,550.0 | 1,400.0 | 6.11× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,424.9 | 2,840.0 | 6.14× faster |
| zeros like | 1,024 elements | 929.4 | 151.0 | 6.15× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 3,080.0 | 490.0 | 6.29× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,150.0 | 500.0 | 6.30× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,020.0 | 320.0 | 6.31× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,650.0 | 1,675.0 | 6.36× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,160.0 | 2,220.0 | 6.38× faster |
| linspace | 1,024 elements | 3,213.3 | 502.9 | 6.39× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,790.0 | 280.0 | 6.39× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,755.0 | 425.0 | 6.48× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,850.0 | 435.0 | 6.55× faster |
| argmax | 3 elements | 767.0 | 117.0 | 6.56× faster |
| sum | 1,024 elements | 1,122.3 | 170.7 | 6.57× faster |
| Output reuse: any | 8 × 3, float64 | 1,390.0 | 210.0 | 6.62× faster |
| linspace: dtype=int64 | 8 samples | 3,310.0 | 500.0 | 6.62× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,130.0 | 170.0 | 6.65× faster |
| Output reuse: amax | 8 × 3, float64 | 1,470.0 | 220.0 | 6.68× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 8,700.0 | 1,300.0 | 6.69× faster |
| random.uniform | 3 elements | 1,099.0 | 164.0 | 6.70× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,365.0 | 800.0 | 6.71× faster |
| Output reuse: amin | 8 × 3, float64 | 1,480.0 | 220.0 | 6.73× faster |
| argmin | 3 elements | 789.5 | 116.5 | 6.78× faster |
| ones like | 3 elements | 774.5 | 114.0 | 6.79× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,360.0 | 200.0 | 6.80× faster |
| searchsorted | 3 elements | 655.5 | 96.0 | 6.83× faster |
| Output reuse: all | 8 × 3, float64 | 1,370.0 | 200.0 | 6.85× faster |
| argsort | 3 elements, non-monotonic | 953.0 | 137.5 | 6.93× faster |
| allclose | 1,024 elements | 11,355.0 | 1,637.5 | 6.93× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,110.0 | 160.0 | 6.94× faster |
| tile | 1,024 elements | 2,228.0 | 319.5 | 6.97× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,700.0 | 1,100.0 | 7.00× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,270.0 | 180.0 | 7.06× faster |
| unique: return index | 8 elements | 2,830.0 | 400.0 | 7.08× faster |
| round | 3 elements | 661.2 | 93.2 | 7.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,100.0 | 1,000.0 | 7.10× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,350.0 | 190.0 | 7.11× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,800.0 | 1,800.0 | 7.11× faster |
| linspace: dtype=float64 | 8 samples | 3,060.0 | 430.0 | 7.12× faster |
| linspace: dtype=bool | 8 samples | 3,265.0 | 450.0 | 7.26× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,300.0 | 1,000.0 | 7.30× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,930.0 | 1,770.0 | 7.31× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,700.0 | 1,050.0 | 7.33× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,505.0 | 3,570.0 | 7.42× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 27,049.9 | 3,610.0 | 7.49× faster |
| outer | 3 elements | 1,124.0 | 149.0 | 7.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 900.0 | 7.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 900.0 | 7.56× faster |
| linspace: retstep=True | 8 samples | 2,645.0 | 350.0 | 7.56× faster |
| diagflat | 3 elements | 2,337.0 | 308.5 | 7.58× faster |
| cumsum | 3 elements | 1,189.5 | 156.0 | 7.62× faster |
| ptp | 3 elements | 1,419.0 | 185.0 | 7.67× faster |
| interp.unordered | 1,024 elements | 41,780.0 | 5,437.5 | 7.68× faster |
| zeros like | 3 elements | 684.1 | 89.0 | 7.69× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,750.0 | 1,650.0 | 7.73× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,750.0 | 1,000.0 | 7.75× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,739.9 | 3,450.0 | 7.75× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,040.0 | 3,480.0 | 7.77× faster |
| linspace: endpoint=False | 8 samples | 2,470.0 | 315.0 | 7.84× faster |
| any | 3 elements | 1,212.5 | 154.0 | 7.87× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,205.0 | 3,440.0 | 7.91× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 29,060.0 | 3,670.0 | 7.92× faster |
| prod | 3 elements | 957.0 | 120.5 | 7.94× faster |
| nansum | 1,024 elements, finite/NaN | 4,343.0 | 544.0 | 7.98× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 900.0 | 8.00× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,505.0 | 3,420.0 | 8.04× faster |
| isneginf | 3 elements | 978.5 | 121.5 | 8.05× faster |
| Arguments: interp period | 8 elements | 6,195.0 | 765.0 | 8.10× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,550.0 | 800.0 | 8.19× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,885.0 | 230.0 | 8.20× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,480.0 | 180.0 | 8.22× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 800.0 | 8.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,600.0 | 800.0 | 8.25× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,810.0 | 3,450.0 | 8.35× faster |
| 3D vector squared distance | pre-existing rows | 648.2 | 76.9 | 8.43× faster |
| amax | 3 elements | 942.6 | 111.7 | 8.44× faster |
| squared distance | 3 elements | 617.2 | 72.9 | 8.47× faster |
| cumprod | 3 elements | 990.2 | 116.9 | 8.47× faster |
| 2D vector squared distance | pre-existing rows | 619.1 | 72.9 | 8.49× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,870.0 | 220.0 | 8.50× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,910.0 | 220.0 | 8.68× faster |
| amin | 3 elements | 954.1 | 109.7 | 8.70× faster |
| mean | 1,024 elements | 1,854.5 | 212.5 | 8.73× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,000.0 | 800.0 | 8.75× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 800.0 | 8.75× faster |
| any | 1,024 elements | 1,351.5 | 154.0 | 8.78× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,940.0 | 220.0 | 8.82× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,100.0 | 800.0 | 8.88× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,150.0 | 800.0 | 8.94× faster |
| 3D vector length (norm) | pre-existing rows | 765.7 | 83.7 | 9.15× faster |
| indices | 2 × 2 | 1,702.0 | 186.0 | 9.15× faster |
| linalg.norm | 3 elements | 762.3 | 83.3 | 9.15× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,480.0 | 270.0 | 9.19× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,750.0 | 190.0 | 9.21× faster |
| sum | 3 elements | 991.0 | 107.3 | 9.24× faster |
| cross | 1,024 × 3 | 16,673.0 | 1,793.6 | 9.30× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,788.5 | 2,115.0 | 9.36× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,550.0 | 700.0 | 9.36× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,490.0 | 265.0 | 9.40× faster |
| clip | 3 elements | 1,379.6 | 145.5 | 9.48× faster |
| 3D vector distance | pre-existing rows | 1,040.7 | 108.0 | 9.64× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,850.0 | 700.0 | 9.79× faster |
| interp.periodic | 3 elements | 5,551.5 | 567.0 | 9.79× faster |
| fabs | 1,024 elements | 2,164.0 | 220.0 | 9.84× faster |
| 2D vector length (norm) | pre-existing rows | 828.3 | 83.7 | 9.90× faster |
| Output reuse: ptp | 8 × 3, float64 | 2,000.0 | 200.0 | 10.00× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,100.0 | 310.0 | 10.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,050.0 | 600.0 | 10.08× faster |
| Output reuse: any | 512 × 3, float64 | 5,150.0 | 510.0 | 10.10× faster |
| 2D vector distance | pre-existing rows | 1,091.9 | 108.1 | 10.10× faster |
| distance | 3 elements | 1,041.2 | 101.9 | 10.22× faster |
| isposinf | 3 elements | 1,191.5 | 115.5 | 10.32× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,200.0 | 600.0 | 10.33× faster |
| Output reuse: mean | 8 × 3, float64 | 2,490.0 | 240.0 | 10.38× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| roll | 1,024 elements | 5,224.5 | 484.5 | 10.78× faster |
| Output reuse: all | 512 × 3, float64 | 5,290.0 | 490.0 | 10.80× faster |
| all | 3 elements | 1,188.2 | 109.6 | 10.84× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,950.0 | 820.0 | 10.91× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,550.0 | 600.0 | 10.92× faster |
| nansum | 3 elements, finite/NaN | 2,264.5 | 206.5 | 10.97× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,650.0 | 600.0 | 11.08× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,120.0 | 190.0 | 11.16× faster |
| mean | 3 elements | 1,664.0 | 149.0 | 11.17× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,885.0 | 1,752.5 | 11.35× faster |
| normalize | 3 elements | 1,160.1 | 100.9 | 11.50× faster |
| 3D vector normalization | pre-existing rows | 1,183.2 | 101.4 | 11.67× faster |
| 2D vector normalization | pre-existing rows | 1,178.5 | 99.8 | 11.81× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 8,350.0 | 700.0 | 11.93× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,400.0 | 600.0 | 12.33× faster |
| random.randint | 3 elements | 2,767.0 | 223.0 | 12.41× faster |
| determinant | 3 × 3 | 1,481.6 | 115.5 | 12.83× faster |
| linalg.det | 3 × 3 | 1,495.1 | 115.7 | 12.92× faster |
| roll | 3 elements | 5,032.0 | 385.0 | 13.07× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,465.0 | 2,090.0 | 13.14× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,555.0 | 2,080.0 | 13.25× faster |
| linspace | 3 elements | 2,446.8 | 183.1 | 13.36× faster |
| mean function: out | 512 × 4 × 3, float64 | 29,750.0 | 2,205.0 | 13.49× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,799.9 | 2,050.0 | 13.56× faster |
| Output reuse: var | 8 × 3, float64 | 5,590.0 | 410.0 | 13.63× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,970.0 | 215.0 | 13.81× faster |
| Output reuse: std | 8 × 3, float64 | 5,890.0 | 424.9 | 13.86× faster |
| unique: return counts | 8 elements | 5,100.0 | 360.0 | 14.17× faster |
| argwhere | 3 elements | 1,542.4 | 107.9 | 14.29× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,355.0 | 565.0 | 14.79× faster |
| Arguments: unique equal nan | 8 elements | 5,330.0 | 360.0 | 14.81× faster |
| tile | 3 elements | 1,976.0 | 133.0 | 14.86× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,530.0 | 370.0 | 14.95× faster |
| nanmax | 3 elements, finite/NaN | 1,700.0 | 110.0 | 15.45× faster |
| Array protocol: contains | 3 int64 elements | 1,064.8 | 68.3 | 15.59× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,800.0 | 370.0 | 15.68× faster |
| nanmin | 3 elements, finite/NaN | 1,703.5 | 108.0 | 15.77× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,870.0 | 560.0 | 15.84× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,650.0 | 1,650.0 | 16.15× faster |
| sum method: out | 512 × 4 × 3, float64 | 27,065.0 | 1,670.0 | 16.21× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,800.0 | 1,580.0 | 16.33× faster |
| Arguments: var correction | 8 × 3, float64 | 5,730.0 | 340.0 | 16.85× faster |
| Arguments: unique options | 8 elements | 9,440.0 | 560.0 | 16.86× faster |
| Arguments: std correction | 8 × 3, float64 | 5,990.0 | 350.0 | 17.11× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,585.0 | 1,545.0 | 17.21× faster |
| Arguments: std dtype | 8 × 3, float64 | 6,010.0 | 340.0 | 17.68× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,750.0 | 320.0 | 17.97× faster |
| Output reuse: ptp | 512 × 3, float64 | 17,060.0 | 800.0 | 21.32× faster |
| unique | 3 elements | 5,100.0 | 206.1 | 24.75× faster |
| std | 3 elements | 5,164.0 | 200.0 | 25.82× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,360.0 | 640.0 | 31.81× faster |
| unique: axis=0, return counts | 512 × 2 | 136,739.9 | 4,270.0 | 32.02× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 150,339.9 | 4,550.0 | 33.04× faster |
| isclose | 3 elements | 8,316.0 | 243.0 | 34.22× faster |
| unique: axis=0, return index | 8 × 2 | 16,000.0 | 460.0 | 34.78× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,140.0 | 610.0 | 36.30× faster |
| unique: axis=0, return index | 512 × 2 | 141,014.8 | 3,840.0 | 36.72× faster |
| unique: axis=0, return counts | 8 × 2 | 18,095.0 | 480.0 | 37.70× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 201,839.9 | 4,970.0 | 40.61× faster |
| allclose | 3 elements | 9,490.0 | 142.0 | 66.83× faster |
| 3D vector cross product | pre-existing rows | 11,543.0 | 97.0 | 119.00× faster |
| cross | 3 elements | 11,619.0 | 96.8 | 120.03× faster |
| Array protocol: repr | 3 int64 elements | 12,986.0 | 105.1 | 123.56× faster |
| coplanar | 4 points | 14,717.0 | 53.0 | 277.68× faster |
| coplanar | 1,024 points | 706,631.0 | 1,031.5 | 685.05× faster |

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

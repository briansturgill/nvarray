# nvarray full benchmark (aarch64, linux)

**2026-12-15 12:04 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1990/1997**
Median nvarray vs NumPy: **2.20× faster** · Average nvarray vs NumPy: **3.82× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Array protocol: len **NumPy wins** | 3 int64 elements | 53.5 | 56.2 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 66.5 | 68.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 67.0 | 69.0 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 67.0 | 68.5 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 67.5 | 69.0 | 1.02× slower |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 140.0 | same speed |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 150.0 | same speed |
| Array method: tolist | 3 elements | 129.1 | 128.5 | 1.00× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 87,849.0 | 84,900.5 | 1.03× faster |
| Array protocol: reversed | 3 int64 elements | 264.5 | 254.9 | 1.04× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 73,994.5 | 71,054.5 | 1.04× faster |
| Array protocol: len | 1,024 int64 elements | 56.2 | 53.8 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 215.2 | 205.3 | 1.05× faster |
| Array method: tolist | 1,024 elements | 16,438.0 | 15,501.0 | 1.06× faster |
| zeros | 1,024 elements | 209.8 | 194.4 | 1.08× faster |
| nvarray | 1,024 elements | 202.5 | 185.4 | 1.09× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,284.2 | 1,173.2 | 1.09× faster |
| Array method: tolist.rows | 3 × 3 float64 | 232.0 | 209.5 | 1.11× faster |
| Array method: tobytes | 3 elements | 97.2 | 87.6 | 1.11× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 135.0 | 1.11× faster |
| Output reuse: sqrt | 512 × 3, float64 | 790.0 | 710.0 | 1.11× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 4,200.0 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 73,952.0 | 65,967.0 | 1.12× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 59,068.0 | 52,441.0 | 1.13× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,413.5 | 1,236.8 | 1.14× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,295.0 | 11,570.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,400.0 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,400.0 | 1.17× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 600.0 | 1.17× faster |
| fromiter | 1,024 elements | 13,653.5 | 11,642.0 | 1.17× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,085.0 | 10,950.0 | 1.19× faster |
| Array method: transpose | 3 elements | 210.5 | 176.0 | 1.20× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 145.5 | 121.0 | 1.20× faster |
| Array method: transpose | 1,024 elements | 206.5 | 171.5 | 1.20× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,000.0 | 830.0 | 1.20× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,400.0 | 1.21× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,400.0 | 1.21× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,080.0 | 10,740.0 | 1.22× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 4,100.0 | 1.22× faster |
| Arguments: fromiter count | 512 Python integers | 6,970.0 | 5,680.0 | 1.23× faster |
| Output reuse: sign | 512 × 3, float64 | 1,020.0 | 830.0 | 1.23× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 3,900.0 | 1.23× faster |
| Array method: prod | 1,024 elements | 1,752.0 | 1,419.5 | 1.23× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 2,100.0 | 1.24× faster |
| Array method: ravel | 3 elements | 113.8 | 91.8 | 1.24× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 800.0 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,633.5 | 1,303.0 | 1.25× faster |
| Array method: reshape | 1,024 elements | 168.3 | 133.7 | 1.26× faster |
| Output reuse: isinf | 512 × 3, float64 | 470.0 | 370.0 | 1.27× faster |
| interp | 1,024 elements | 3,579.5 | 2,811.5 | 1.27× faster |
| concatenate | 3 elements | 386.0 | 302.5 | 1.28× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 2,500.0 | 1.28× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 3,900.0 | 1.28× faster |
| empty | 1,024 elements | 149.2 | 116.2 | 1.28× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 900.0 | 700.0 | 1.29× faster |
| in-place power | 1,024 elements | 900.0 | 700.0 | 1.29× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,700.0 | 1.29× faster |
| Output reuse: isnan | 512 × 3, float64 | 480.0 | 370.0 | 1.30× faster |
| add | 1,024 elements | 436.6 | 335.5 | 1.30× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| unique | 1,024 elements | 8,209.9 | 6,262.0 | 1.31× faster |
| Array method: ravel | 1,024 elements | 114.4 | 87.1 | 1.31× faster |
| integer remainder | 1,024 elements, int64 | 1,617.5 | 1,231.0 | 1.31× faster |
| squeeze | 1 × 3 | 228.0 | 173.5 | 1.31× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,341.2 | 1,013.3 | 1.32× faster |
| arctan | 1,024 elements | 3,445.0 | 2,600.5 | 1.32× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,280.0 | 965.0 | 1.33× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,050.0 | 790.0 | 1.33× faster |
| nvarray | 3 elements | 128.8 | 96.8 | 1.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 2,100.0 | 1.33× faster |
| sqrt out | 512 elements | 470.0 | 350.0 | 1.34× faster |
| log2 | 1,024 elements | 3,625.5 | 2,698.5 | 1.34× faster |
| sqrt | 1,024 elements | 577.1 | 428.9 | 1.35× faster |
| divide | 1,024 elements | 459.0 | 340.0 | 1.35× faster |
| true divide | 1,024 elements | 456.0 | 337.7 | 1.35× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,470.0 | 5,530.0 | 1.35× faster |
| minimum | 1,024 elements | 437.3 | 322.8 | 1.35× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 700.0 | 1.36× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 700.0 | 1.36× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,500.0 | 1.36× faster |
| subtract | 1,024 elements | 434.7 | 319.0 | 1.36× faster |
| maximum | 1,024 elements | 443.0 | 325.0 | 1.36× faster |
| hypot | 1,024 elements | 4,246.1 | 3,111.5 | 1.36× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| Output reuse: degrees | 8 × 3, float64 | 330.0 | 240.0 | 1.38× faster |
| sign | 1,024 elements | 725.4 | 527.0 | 1.38× faster |
| Output reuse: divmod | 8 × 3, float64 | 800.0 | 580.0 | 1.38× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 690.0 | 500.0 | 1.38× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 650.0 | 1.38× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 650.0 | 1.38× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 650.0 | 1.38× faster |
| flip | 1,024 elements | 345.0 | 249.0 | 1.39× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,050.0 | 2,200.0 | 1.39× faster |
| integer mod | 1,024 elements, int64 | 1,705.2 | 1,229.6 | 1.39× faster |
| log | 1,024 elements | 3,702.5 | 2,664.5 | 1.39× faster |
| multiply | 1,024 elements | 446.7 | 321.4 | 1.39× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,500.0 | 9,700.0 | 1.39× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 6,750.0 | 1.39× faster |
| count nonzero | 1,024 elements | 507.5 | 364.0 | 1.39× faster |
| flip | 3 elements | 344.5 | 247.0 | 1.39× faster |
| arange | 1,024 elements | 654.3 | 469.1 | 1.39× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 6,800.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| atleast 1d | 3 elements | 205.5 | 146.0 | 1.41× faster |
| Output reuse: logical not | 8 × 3, float64 | 310.0 | 220.0 | 1.41× faster |
| atleast 1d | 1,024 elements | 204.5 | 144.5 | 1.42× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 795.0 | 560.0 | 1.42× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,180.0 | 830.0 | 1.42× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.0 | 3,705.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| operator.divmod | 1,024 elements | 1,925.3 | 1,344.6 | 1.43× faster |
| Output reuse: radians | 8 × 3, float64 | 330.0 | 230.0 | 1.43× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 890.1 | 620.0 | 1.44× faster |
| concatenate | 1,024 elements | 707.0 | 492.0 | 1.44× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 800.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 800.0 | 1.44× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,280.0 | 3,670.0 | 1.44× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 2,500.0 | 1.44× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 360.0 | 250.0 | 1.44× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 900.0 | 1.44× faster |
| Arguments: bincount weights | 8 elements | 390.0 | 270.0 | 1.44× faster |
| logical xor | 1,024 elements | 864.1 | 596.8 | 1.45× faster |
| random.seed | seed value | 1,378.0 | 951.5 | 1.45× faster |
| empty | 3 elements | 125.8 | 86.8 | 1.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,000.0 | 1.45× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,535.0 | 4,500.0 | 1.45× faster |
| zeros | 3 elements | 131.8 | 90.3 | 1.46× faster |
| Arguments: fromiter count | 8 Python integers | 570.0 | 390.0 | 1.46× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,020.0 | 7,520.0 | 1.47× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,685.0 | 1,830.0 | 1.47× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,150.0 | 3,510.0 | 1.47× faster |
| indices | 32 × 32 | 2,405.0 | 1,638.0 | 1.47× faster |
| random.rand | 1,024 elements | 3,929.0 | 2,670.0 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,900.0 | 1.47× faster |
| integer equal | 1,024 elements, int64 | 395.5 | 268.2 | 1.47× faster |
| Array method: reshape | 3 elements | 168.3 | 114.0 | 1.48× faster |
| divmod | 1,024 elements | 5,235.9 | 3,545.0 | 1.48× faster |
| operator.floordiv | 1,024 elements | 1,279.3 | 865.6 | 1.48× faster |
| integer floor divide | 1,024 elements, int64 | 1,245.3 | 842.5 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,300.0 | 1.48× faster |
| Output reuse: add | 512 × 3, float64 | 680.0 | 460.0 | 1.48× faster |
| Arguments: transpose axes | 8 × 3, float64 | 430.0 | 290.0 | 1.48× faster |
| Output reuse: isfinite | 512 × 3, float64 | 460.0 | 310.0 | 1.48× faster |
| Output reuse: square | 512 × 3, float64 | 490.0 | 330.0 | 1.48× faster |
| exp | 1,024 elements | 3,209.5 | 2,161.0 | 1.49× faster |
| isnan | 1,024 elements | 364.0 | 244.0 | 1.49× faster |
| Output reuse: trunc | 512 × 3, float64 | 500.0 | 335.0 | 1.49× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,225.0 | 3,500.0 | 1.49× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,300.0 | 8,900.0 | 1.49× faster |
| deg2rad | 3 elements | 214.5 | 143.5 | 1.49× faster |
| integer greater equal | 1,024 elements, int64 | 401.3 | 268.3 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Output reuse: signbit | 512 × 3, float64 | 435.0 | 290.0 | 1.50× faster |
| arcsin | 1,024 elements | 4,056.0 | 2,698.0 | 1.50× faster |
| arctan2 | 1,024 elements | 8,384.7 | 5,576.6 | 1.50× faster |
| integer divmod | 1,024 elements, int64 | 1,907.5 | 1,265.9 | 1.51× faster |
| less | 1,024 elements | 412.6 | 273.6 | 1.51× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,425.0 | 4,250.0 | 1.51× faster |
| array | 3 elements | 219.1 | 144.9 | 1.51× faster |
| isinf | 1,024 elements | 367.5 | 243.0 | 1.51× faster |
| Array method: copy | 1,024 elements | 310.1 | 204.8 | 1.51× faster |
| integer operator.less | 1,024 elements, int64 | 415.6 | 274.2 | 1.52× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 835.0 | 550.0 | 1.52× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,864.9 | 1,886.3 | 1.52× faster |
| Output reuse: power | 512 × 3, float64 | 10,660.0 | 7,010.0 | 1.52× faster |
| frombuffer.writable | 3 elements | 195.5 | 128.5 | 1.52× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,940.0 | 1,930.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| Output reuse: round | 512 × 3, float64 | 960.0 | 630.0 | 1.52× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,200.0 | 4,060.0 | 1.53× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 840.0 | 550.0 | 1.53× faster |
| var | 1,024 elements | 5,619.5 | 3,675.0 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 3,400.0 | 1.53× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,530.0 | 4,920.0 | 1.53× faster |
| float64 | scalar 1,024 | 124.0 | 81.0 | 1.53× faster |
| equal | 1,024 elements | 419.7 | 273.8 | 1.53× faster |
| Output reuse: subtract | 512 × 3, float64 | 690.0 | 450.0 | 1.53× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 2,150.0 | 1.53× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,150.0 | 1,400.0 | 1.54× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,195.0 | 4,030.0 | 1.54× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| frombuffer.writable | 1,024 elements | 195.5 | 127.0 | 1.54× faster |
| bincount | 3 elements | 245.5 | 158.5 | 1.55× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,270.0 | 1,465.0 | 1.55× faster |
| integer less equal | 1,024 elements, int64 | 401.4 | 259.0 | 1.55× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,240.0 | 800.0 | 1.55× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 7,350.0 | 1.55× faster |
| Array method: astype | 1,024 elements | 478.1 | 307.6 | 1.55× faster |
| iterable | 1,024 elements | 113.5 | 73.0 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| Output reuse: multiply | 512 × 3, float64 | 700.0 | 450.0 | 1.56× faster |
| iterable | 3 elements | 111.5 | 71.5 | 1.56× faster |
| Output reuse: log | 8 × 3, float64 | 390.0 | 250.0 | 1.56× faster |
| Output reuse: log2 | 8 × 3, float64 | 390.0 | 250.0 | 1.56× faster |
| Output reuse: arcsin | 8 × 3, float64 | 390.0 | 250.0 | 1.56× faster |
| less equal | 1,024 elements | 405.0 | 259.6 | 1.56× faster |
| bitwise and | 1,024 elements | 468.8 | 300.1 | 1.56× faster |
| Array method: copy | 3 elements | 170.6 | 109.2 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,000.0 | 3,200.0 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,000.0 | 3,200.0 | 1.56× faster |
| Output reuse: floor | 512 × 3, float64 | 500.0 | 320.0 | 1.56× faster |
| greater equal | 1,024 elements | 406.1 | 259.8 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,300.0 | 1.57× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 720.0 | 460.0 | 1.57× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,380.0 | 880.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,850.0 | 2,450.0 | 1.57× faster |
| fromiter | 3 elements | 428.0 | 272.0 | 1.57× faster |
| Output reuse: rint | 512 × 3, float64 | 480.0 | 305.0 | 1.57× faster |
| integer operator.equal | 1,024 elements, int64 | 412.9 | 261.5 | 1.58× faster |
| integer less | 1,024 elements, int64 | 411.1 | 260.2 | 1.58× faster |
| Array method: all | 1,024 elements | 790.0 | 499.9 | 1.58× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,700.0 | 7,400.0 | 1.58× faster |
| rad2deg | 3 elements | 216.8 | 137.1 | 1.58× faster |
| radians | 3 elements | 216.6 | 136.8 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 600.0 | 1.58× faster |
| Arguments: bincount weights | 512 elements | 950.0 | 600.0 | 1.58× faster |
| Output reuse: arctan | 8 × 3, float64 | 380.0 | 240.0 | 1.58× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,890.0 | 4,350.0 | 1.58× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 5,800.0 | 1.59× faster |
| Arguments: transpose axes | 512 × 3, float64 | 460.0 | 290.0 | 1.59× faster |
| expm1 | 3 elements | 246.0 | 155.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,475.0 | 4,700.0 | 1.59× faster |
| Array method: flatten | 1,024 elements | 312.6 | 196.5 | 1.59× faster |
| power | 1,024 elements | 7,267.1 | 4,565.5 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,550.0 | 1,600.0 | 1.59× faster |
| Arguments: astype dtype | 512 × 3, float64 | 590.0 | 370.0 | 1.59× faster |
| float64 | scalar 3 | 130.0 | 81.5 | 1.60× faster |
| sin out | 512 elements | 2,250.0 | 1,410.0 | 1.60× faster |
| power | 3 elements | 257.2 | 161.0 | 1.60× faster |
| left shift | 1,024 elements | 503.9 | 315.3 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| Output reuse: square | 8 × 3, float64 | 320.0 | 200.0 | 1.60× faster |
| Output reuse: negative | 512 × 3, float64 | 480.0 | 300.0 | 1.60× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,200.0 | 750.0 | 1.60× faster |
| integer operator.greater equal | 1,024 elements, int64 | 418.4 | 261.4 | 1.60× faster |
| degrees | 3 elements | 221.4 | 138.3 | 1.60× faster |
| integer greater | 1,024 elements, int64 | 417.2 | 260.6 | 1.60× faster |
| Arguments: take clip | 512 × 3, float64 | 1,970.0 | 1,230.0 | 1.60× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,585.0 | 9,730.0 | 1.60× faster |
| remainder | 1,024 elements | 4,951.3 | 3,090.6 | 1.60× faster |
| mod | 3 elements | 257.2 | 160.5 | 1.60× faster |
| integer operator.less equal | 1,024 elements, int64 | 441.6 | 274.8 | 1.61× faster |
| subtract | 3 elements | 243.3 | 151.3 | 1.61× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,750.0 | 7,300.0 | 1.61× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,800.0 | 6,700.0 | 1.61× faster |
| integer operator.greater | 1,024 elements, int64 | 420.4 | 260.8 | 1.61× faster |
| Arguments: take clip | 8 × 3, float64 | 790.0 | 490.0 | 1.61× faster |
| Output reuse: ceil | 512 × 3, float64 | 500.0 | 310.0 | 1.61× faster |
| pow | 1,024 elements | 6,814.6 | 4,220.0 | 1.61× faster |
| pow | 3 elements | 261.0 | 161.5 | 1.62× faster |
| vecdot | 1,024 elements | 838.5 | 518.5 | 1.62× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,500.0 | 3,400.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 2,100.0 | 1.62× faster |
| around.decimals | 1,024 elements | 2,331.0 | 1,437.0 | 1.62× faster |
| floor divide | 1,024 elements | 5,088.5 | 3,136.5 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| fmin | 1,024 elements | 448.5 | 276.0 | 1.62× faster |
| integer subtract | 1,024 elements, int64 | 464.0 | 285.3 | 1.63× faster |
| Array method: flatten | 3 elements | 175.2 | 107.5 | 1.63× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,300.0 | 5,700.0 | 1.63× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,700.0 | 1.63× faster |
| Output reuse: trunc | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| add | 3 elements | 246.9 | 151.3 | 1.63× faster |
| greater | 1,024 elements | 426.0 | 260.8 | 1.63× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,950.0 | 6,700.0 | 1.63× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,750.0 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,200.0 | 1.64× faster |
| mod | 1,024 elements | 4,893.9 | 2,987.4 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,000.0 | 6,700.0 | 1.64× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 700.0 | 1.64× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,150.0 | 700.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| multiply | 3 elements | 259.8 | 157.9 | 1.65× faster |
| round.decimals | 1,024 elements | 2,363.0 | 1,432.0 | 1.65× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 595.0 | 360.0 | 1.65× faster |
| remainder | 3 elements | 276.2 | 167.1 | 1.65× faster |
| fmax | 1,024 elements | 459.0 | 277.5 | 1.65× faster |
| log1p | 1,024 elements | 4,978.0 | 3,008.5 | 1.65× faster |
| floor divide | 3 elements | 250.2 | 151.2 | 1.65× faster |
| bitwise or | 1,024 elements | 475.6 | 286.1 | 1.66× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,000.0 | 600.0 | 1.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 6,900.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 400.0 | 240.0 | 1.67× faster |
| Output reuse: divide | 512 × 3, float64 | 750.0 | 450.0 | 1.67× faster |
| Output reuse: maximum | 512 × 3, float64 | 900.0 | 540.0 | 1.67× faster |
| Output reuse: minimum | 512 × 3, float64 | 900.0 | 540.0 | 1.67× faster |
| not equal | 1,024 elements | 439.9 | 263.9 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,150.0 | 1.67× faster |
| Arguments: empty like shape | 8 × 3, float64 | 360.0 | 215.0 | 1.67× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.0 | 340.0 | 1.68× faster |
| Output reuse: logical not | 512 × 3, float64 | 990.0 | 590.0 | 1.68× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,350.0 | 1,400.0 | 1.68× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,350.0 | 1,400.0 | 1.68× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,630.0 | 970.0 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 2,200.0 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,200.0 | 1.68× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,600.0 | 5,700.0 | 1.68× faster |
| sin out | 8 elements | 320.0 | 190.0 | 1.68× faster |
| Output reuse: sign | 8 × 3, float64 | 320.0 | 190.0 | 1.68× faster |
| Output reuse: take | 8 × 3, float64 | 1,095.0 | 650.0 | 1.68× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 5,400.0 | 1.69× faster |
| trunc | 1,024 elements | 391.0 | 232.0 | 1.69× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 2,250.0 | 1.69× faster |
| prod | 1,024 elements | 2,197.0 | 1,300.0 | 1.69× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| Output reuse: log10 | 8 × 3, float64 | 440.0 | 260.0 | 1.69× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,200.0 | 7,200.0 | 1.69× faster |
| fabs | 3 elements | 236.5 | 139.5 | 1.70× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,700.0 | 6,900.0 | 1.70× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 2,300.0 | 1.70× faster |
| rint | 1,024 elements | 373.5 | 220.0 | 1.70× faster |
| split | 1,024 elements | 4,940.0 | 2,908.5 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 5,700.0 | 1.70× faster |
| logical or | 1,024 elements | 746.4 | 438.3 | 1.70× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,400.0 | 1.70× faster |
| integer multiply | 1,024 elements, int64 | 606.6 | 355.9 | 1.70× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 580.0 | 340.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 2,050.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,050.0 | 1,200.0 | 1.71× faster |
| trunc | 3 elements | 242.0 | 141.5 | 1.71× faster |
| signbit | 1,024 elements | 331.0 | 193.5 | 1.71× faster |
| take | 1,024 elements | 1,359.5 | 793.5 | 1.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| Output reuse: equal | 512 × 3, float64 | 600.0 | 350.0 | 1.71× faster |
| Output reuse: less | 512 × 3, float64 | 600.0 | 350.0 | 1.71× faster |
| where(condition): 2d | 8 × 2 | 515.0 | 300.0 | 1.72× faster |
| operator.xor | 1,024 elements | 489.1 | 284.6 | 1.72× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,500.0 | 3,200.0 | 1.72× faster |
| Array protocol: unpickle | 3 int64 elements | 2,616.8 | 1,520.6 | 1.72× faster |
| Output reuse: abs | 8 × 3, float64 | 310.0 | 180.0 | 1.72× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,930.0 | 1,120.0 | 1.72× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 290.0 | 1.72× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 290.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,450.0 | 2,000.0 | 1.72× faster |
| array split | 1,024 elements | 4,375.5 | 2,534.5 | 1.73× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| Output reuse: exp | 8 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| fmin.different | 1,024 elements | 418.0 | 242.0 | 1.73× faster |
| Output reuse: greater | 512 × 3, float64 | 605.0 | 350.0 | 1.73× faster |
| integer operator.subtract | 1,024 elements, int64 | 481.6 | 278.6 | 1.73× faster |
| fmax | 3 elements | 264.5 | 153.0 | 1.73× faster |
| isfinite | 1,024 elements | 358.0 | 207.0 | 1.73× faster |
| square | 3 elements | 251.0 | 145.0 | 1.73× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 2,250.0 | 1.73× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 530.2 | 305.8 | 1.73× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,330.0 | 4,220.0 | 1.74× faster |
| bitwise xor | 1,024 elements | 506.3 | 291.2 | 1.74× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 400.0 | 230.0 | 1.74× faster |
| Output reuse: expm1 | 8 × 3, float64 | 400.0 | 230.0 | 1.74× faster |
| Output reuse: log1p | 8 × 3, float64 | 435.0 | 250.0 | 1.74× faster |
| 2D vector subtraction | pre-existing rows | 271.0 | 155.7 | 1.74× faster |
| Output reuse: less equal | 512 × 3, float64 | 610.0 | 350.0 | 1.74× faster |
| integer operator.not equal | 1,024 elements, int64 | 454.4 | 260.6 | 1.74× faster |
| fmin | 3 elements | 269.0 | 154.0 | 1.75× faster |
| integer maximum | 1,024 elements, int64 | 420.2 | 240.2 | 1.75× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 3D vector addition | pre-existing rows | 264.0 | 150.7 | 1.75× faster |
| var | 3 elements | 5,727.5 | 3,266.5 | 1.75× faster |
| operator.left shift | 1,024 elements | 531.9 | 302.6 | 1.76× faster |
| integer not equal | 1,024 elements, int64 | 454.4 | 258.4 | 1.76× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 2,100.0 | 1.76× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,100.0 | 6,300.0 | 1.76× faster |
| copysign | 3 elements | 261.0 | 148.0 | 1.76× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 1,700.0 | 1.76× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,860.0 | 4,450.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 3,000.0 | 1.77× faster |
| Output reuse: clip | 512 × 3, float64 | 1,820.0 | 1,030.0 | 1.77× faster |
| ndim | 1,024 elements | 160.0 | 90.5 | 1.77× faster |
| integer minimum | 1,024 elements, int64 | 425.0 | 240.3 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| frombuffer | 3 elements | 230.0 | 130.0 | 1.77× faster |
| square | 1,024 elements | 387.0 | 218.5 | 1.77× faster |
| diagonal | 1 × 3 | 505.5 | 285.0 | 1.77× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 450.0 | 1.78× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,521.7 | 2,543.1 | 1.78× faster |
| atleast 2d | 1,024 elements | 381.0 | 214.0 | 1.78× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,300.0 | 6,900.0 | 1.78× faster |
| Arguments: take wrap | 8 × 3, float64 | 820.0 | 460.0 | 1.78× faster |
| 3D vector component-wise multiplication | pre-existing rows | 265.9 | 149.0 | 1.78× faster |
| diagonal | 32 × 32 | 506.0 | 283.5 | 1.78× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,250.0 | 700.0 | 1.79× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 500.0 | 280.0 | 1.79× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 237.5 | 132.8 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,900.0 | 1.79× faster |
| integer operator.multiply | 1,024 elements, int64 | 664.4 | 370.4 | 1.79× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 610.0 | 340.0 | 1.79× faster |
| Output reuse: rint | 8 × 3, float64 | 305.0 | 170.0 | 1.79× faster |
| operator.right shift | 1,024 elements | 596.1 | 332.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,800.0 | 1,000.0 | 1.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,550.0 | 5,300.0 | 1.80× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,900.0 | 6,600.0 | 1.80× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 560.0 | 310.0 | 1.81× faster |
| floor | 1,024 elements | 371.7 | 205.6 | 1.81× faster |
| ndim | 3 elements | 160.0 | 88.5 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,300.0 | 1.81× faster |
| sqrt out | 8 elements | 290.0 | 160.0 | 1.81× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 545.2 | 300.7 | 1.81× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,000.0 | 550.0 | 1.82× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 550.0 | 1.82× faster |
| where(condition): 1d | 8 elements | 400.0 | 220.0 | 1.82× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 550.0 | 1.82× faster |
| Output reuse: greater equal | 512 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| atleast 2d | 3 elements | 386.5 | 212.5 | 1.82× faster |
| logical and | 1,024 elements | 788.8 | 433.6 | 1.82× faster |
| integer true divide | 1,024 elements, int64 | 1,214.9 | 667.5 | 1.82× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 2,800.0 | 1.82× faster |
| Output reuse: remainder | 8 × 3, float64 | 510.0 | 280.0 | 1.82× faster |
| arange | 3 elements | 277.3 | 152.2 | 1.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,700.0 | 1.82× faster |
| Output reuse: sqrt | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: ceil | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: isinf | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: signbit | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: fabs | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| integer divide | 1,024 elements, int64 | 1,219.6 | 668.0 | 1.83× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,200.0 | 1.83× faster |
| Output reuse: floor divide | 8 × 3, float64 | 530.0 | 290.0 | 1.83× faster |
| random.uniform | 1,024 elements | 4,969.5 | 2,718.0 | 1.83× faster |
| right shift | 1,024 elements | 579.1 | 316.7 | 1.83× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,300.0 | 1.83× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,300.0 | 1.83× faster |
| copy | 1,024 elements | 458.5 | 250.5 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: invert | 512 × 3, int64 | 570.0 | 310.0 | 1.84× faster |
| 2D vector component-wise multiplication | pre-existing rows | 272.7 | 148.3 | 1.84× faster |
| Array protocol: pickle | 3 int64 elements | 3,913.8 | 2,127.1 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| logical xor | 3 elements | 242.8 | 131.8 | 1.84× faster |
| divide | 3 elements | 249.6 | 135.3 | 1.84× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| Output reuse: fmin | 512 × 3, float64 | 850.0 | 460.0 | 1.85× faster |
| log | 3 elements | 244.0 | 132.0 | 1.85× faster |
| logical not | 1,024 elements | 673.1 | 363.6 | 1.85× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,240.0 | 1,210.0 | 1.85× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,000.0 | 5,400.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,350.0 | 1.85× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 2,700.0 | 1.85× faster |
| Output reuse: floor | 8 × 3, float64 | 315.0 | 170.0 | 1.85× faster |
| unique: return counts | 512 elements | 7,190.0 | 3,880.0 | 1.85× faster |
| ceil | 1,024 elements | 382.0 | 206.1 | 1.85× faster |
| true divide | 3 elements | 249.9 | 134.8 | 1.85× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,500.0 | 6,200.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,600.0 | 1,400.0 | 1.86× faster |
| Output reuse: not equal | 512 × 3, float64 | 650.0 | 350.0 | 1.86× faster |
| arctan | 3 elements | 240.5 | 129.5 | 1.86× faster |
| exp | 3 elements | 241.5 | 130.0 | 1.86× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,000.0 | 1.86× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 930.0 | 500.0 | 1.86× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,290.0 | 15,200.0 | 1.86× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,830.0 | 3,130.0 | 1.86× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,800.0 | 3,650.0 | 1.86× faster |
| log10 | 3 elements | 245.0 | 131.5 | 1.86× faster |
| Output reuse: tan | 8 × 3, float64 | 410.0 | 220.0 | 1.86× faster |
| linalg.norm | 1,024 elements | 1,164.3 | 624.1 | 1.87× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,810.0 | 970.0 | 1.87× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,500.0 | 1.87× faster |
| Output reuse: vecdot | 8 × 3, float64 | 560.0 | 300.0 | 1.87× faster |
| 2D vector addition | pre-existing rows | 279.2 | 149.4 | 1.87× faster |
| Output reuse: fmax | 512 × 3, float64 | 860.0 | 460.0 | 1.87× faster |
| 3D vector subtraction | pre-existing rows | 280.5 | 150.0 | 1.87× faster |
| frombuffer | 1,024 elements | 232.0 | 124.0 | 1.87× faster |
| rint | 3 elements | 234.0 | 125.0 | 1.87× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,600.0 | 1.88× faster |
| Arguments: tobytes order | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: power | 8 × 3, float64 | 600.0 | 320.0 | 1.88× faster |
| Output reuse: invert | 8 × 3, int64 | 300.0 | 160.0 | 1.88× faster |
| empty like | 3 elements | 209.5 | 111.5 | 1.88× faster |
| Output reuse: tan | 512 × 3, float64 | 5,810.0 | 3,090.0 | 1.88× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,000.0 | 5,850.0 | 1.88× faster |
| log2 | 3 elements | 245.5 | 130.5 | 1.88× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,950.0 | 6,350.0 | 1.88× faster |
| Output reuse: negative | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| Output reuse: isnan | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,450.0 | 1,300.0 | 1.88× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,000.0 | 5,300.0 | 1.89× faster |
| ceil | 3 elements | 217.0 | 114.7 | 1.89× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,230.0 | 650.0 | 1.89× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,600.0 | 5,600.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| bincount | 1,024 elements | 1,249.0 | 659.5 | 1.89× faster |
| arcsin | 3 elements | 244.5 | 129.0 | 1.90× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,000.0 | 5,800.0 | 1.90× faster |
| integer divmod | 3 elements, int64 | 547.7 | 288.7 | 1.90× faster |
| log10 | 1,024 elements | 5,262.0 | 2,772.5 | 1.90× faster |
| Output reuse: cos | 8 × 3, float64 | 410.0 | 215.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| Output reuse: sin | 8 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| minimum | 3 elements | 246.8 | 129.0 | 1.91× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 5,800.0 | 1.91× faster |
| logical or | 3 elements | 244.4 | 127.7 | 1.91× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,055.0 | 15,180.0 | 1.91× faster |
| log1p | 3 elements | 249.0 | 130.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| array split | 3 elements | 3,813.5 | 1,989.0 | 1.92× faster |
| expm1 | 1,024 elements | 3,807.5 | 1,985.5 | 1.92× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,850.0 | 6,700.0 | 1.92× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,700.0 | 6,100.0 | 1.92× faster |
| Array method: astype | 3 elements | 230.6 | 120.2 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 260.0 | 1.92× faster |
| integer less equal | 3 elements, int64 | 241.8 | 125.6 | 1.93× faster |
| integer operator.power | 1,024 elements, int64 | 1,562.4 | 811.5 | 1.93× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,400.0 | 2,800.0 | 1.93× faster |
| Arguments: astype dtype | 8 × 3, float64 | 270.0 | 140.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| interp.periodic | 1,024 elements | 26,084.0 | 13,481.5 | 1.93× faster |
| integer pow | 1,024 elements, int64 | 1,490.2 | 769.6 | 1.94× faster |
| integer power | 1,024 elements, int64 | 1,493.0 | 771.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: cos | 512 × 3, float64 | 5,510.0 | 2,840.0 | 1.94× faster |
| Output reuse: positive | 8 × 3, float64 | 330.0 | 170.0 | 1.94× faster |
| Output reuse: isfinite | 8 × 3, float64 | 330.0 | 170.0 | 1.94× faster |
| abs | 1,024 elements | 371.0 | 191.0 | 1.94× faster |
| absolute | 1,024 elements | 374.0 | 192.3 | 1.94× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,700.0 | 5,500.0 | 1.95× faster |
| normalize | 1,024 elements | 1,935.8 | 994.6 | 1.95× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,234.4 | 633.8 | 1.95× faster |
| where(condition): 1d | 512 elements | 1,190.0 | 610.0 | 1.95× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 369.0 | 189.0 | 1.95× faster |
| hypot | 3 elements | 244.2 | 125.0 | 1.95× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 860.0 | 440.0 | 1.95× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 860.0 | 440.0 | 1.95× faster |
| integer add | 1,024 elements, int64 | 463.1 | 236.8 | 1.96× faster |
| integer floor divide | 3 elements, int64 | 251.2 | 128.3 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,600.0 | 1.96× faster |
| Output reuse: left shift | 8 × 3, int64 | 510.0 | 260.0 | 1.96× faster |
| logical and | 3 elements | 255.7 | 129.7 | 1.97× faster |
| Output reuse: sin | 512 × 3, float64 | 5,860.0 | 2,970.0 | 1.97× faster |
| squeeze | 1 × 16 × 64 | 233.0 | 118.0 | 1.97× faster |
| negative | 1,024 elements | 370.1 | 187.4 | 1.97× faster |
| Output reuse: sinh | 8 × 3, float64 | 465.0 | 235.0 | 1.98× faster |
| column stack | 1,024 elements | 1,660.5 | 838.0 | 1.98× faster |
| integer not equal | 3 elements, int64 | 251.5 | 126.8 | 1.98× faster |
| greater | 3 elements | 247.4 | 124.6 | 1.99× faster |
| floor | 3 elements | 217.0 | 109.1 | 1.99× faster |
| integer less | 3 elements, int64 | 242.6 | 121.9 | 1.99× faster |
| copy | 3 elements | 299.0 | 150.0 | 1.99× faster |
| operator.divmod | 3 elements | 600.8 | 300.9 | 2.00× faster |
| integer pow | 3 elements, int64 | 241.0 | 120.7 | 2.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 2,050.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,800.0 | 2,400.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 2,600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,350.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,350.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,450.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 650.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Output reuse: arccos | 8 × 3, float64 | 420.0 | 210.0 | 2.00× faster |
| Output reuse: left shift | 512 × 3, int64 | 840.0 | 420.0 | 2.00× faster |
| arcsinh | 3 elements | 259.0 | 129.5 | 2.00× faster |
| maximum | 3 elements | 250.7 | 125.2 | 2.00× faster |
| integer equal | 3 elements, int64 | 242.3 | 120.9 | 2.00× faster |
| integer mod | 3 elements, int64 | 246.0 | 122.6 | 2.01× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 32,175.0 | 16,020.0 | 2.01× faster |
| signbit | 3 elements | 236.0 | 117.5 | 2.01× faster |
| integer power | 3 elements, int64 | 239.6 | 119.1 | 2.01× faster |
| Array method: max | 1,024 elements | 496.8 | 246.3 | 2.02× faster |
| sinh | 3 elements | 268.5 | 133.0 | 2.02× faster |
| fmin.different | 3 elements | 239.5 | 118.5 | 2.02× faster |
| Array method: min | 1,024 elements | 470.4 | 232.6 | 2.02× faster |
| tan | 3 elements | 220.4 | 108.8 | 2.03× faster |
| bitwise or | 3 elements | 254.8 | 125.4 | 2.03× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,600.0 | 6,200.0 | 2.03× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,600.0 | 6,200.0 | 2.03× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 2,900.0 | 2.03× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,400.0 | 2.04× faster |
| equal | 3 elements | 247.6 | 121.6 | 2.04× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,300.0 | 2.04× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,040.0 | 510.0 | 2.04× faster |
| integer operator.negative | 1,024 elements, int64 | 400.2 | 195.8 | 2.04× faster |
| integer negative | 1,024 elements, int64 | 384.4 | 187.8 | 2.05× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,100.0 | 15,190.0 | 2.05× faster |
| Output reuse: multiply | 8 × 3, float64 | 430.0 | 210.0 | 2.05× faster |
| arctan2 | 3 elements | 263.4 | 128.6 | 2.05× faster |
| integer greater equal | 3 elements, int64 | 247.9 | 121.0 | 2.05× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,900.0 | 5,800.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,900.0 | 2.05× faster |
| right shift | 3 elements | 247.4 | 120.5 | 2.05× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,520.0 | 740.0 | 2.05× faster |
| isscalar | 1,024 elements | 533.5 | 259.0 | 2.06× faster |
| integer greater | 3 elements, int64 | 261.3 | 126.8 | 2.06× faster |
| integer remainder | 3 elements, int64 | 243.8 | 118.3 | 2.06× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,700.0 | 3,250.0 | 2.06× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,500.0 | 2.07× faster |
| left shift | 3 elements | 246.8 | 119.2 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,600.0 | 5,600.0 | 2.07× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| isnan | 3 elements | 245.5 | 118.5 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,350.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,300.0 | 2.08× faster |
| isinf | 3 elements | 243.5 | 117.0 | 2.08× faster |
| bitwise xor | 3 elements | 264.4 | 127.0 | 2.08× faster |
| Output reuse: hypot | 8 × 3, float64 | 500.0 | 240.0 | 2.08× faster |
| bitwise and | 3 elements | 249.1 | 119.4 | 2.09× faster |
| not equal | 3 elements | 249.0 | 119.2 | 2.09× faster |
| isfinite | 3 elements | 246.5 | 118.0 | 2.09× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,700.0 | 5,600.0 | 2.09× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 5,600.0 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 2,200.0 | 2.09× faster |
| cos | 3 elements | 228.0 | 109.0 | 2.09× faster |
| empty like | 1,024 elements | 235.5 | 112.5 | 2.09× faster |
| greater equal | 3 elements | 250.4 | 119.6 | 2.09× faster |
| sin | 3 elements | 218.9 | 104.5 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,400.0 | 2,100.0 | 2.10× faster |
| Output reuse: add | 8 × 3, float64 | 440.0 | 210.0 | 2.10× faster |
| integer operator.greater | 3 elements, int64 | 261.8 | 124.9 | 2.10× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,470.0 | 700.0 | 2.10× faster |
| split | 3 elements | 4,351.0 | 2,069.5 | 2.10× faster |
| bitwise not | 3 elements | 219.6 | 104.4 | 2.10× faster |
| integer operator.add | 1,024 elements, int64 | 494.0 | 234.5 | 2.11× faster |
| less | 3 elements | 260.8 | 123.7 | 2.11× faster |
| 3D vector component-wise division | pre-existing rows | 265.3 | 125.8 | 2.11× faster |
| in-place floor divide | 1,024 elements | 1,900.0 | 900.0 | 2.11× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,700.0 | 2.12× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,985.0 | 3,765.0 | 2.12× faster |
| sign | 3 elements | 220.0 | 103.7 | 2.12× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,550.0 | 1,200.0 | 2.12× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 850.0 | 400.0 | 2.12× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,550.0 | 2.13× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 490.0 | 230.0 | 2.13× faster |
| integer add | 3 elements, int64 | 244.7 | 114.8 | 2.13× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| integer multiply | 3 elements, int64 | 242.7 | 113.5 | 2.14× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,400.0 | 2.14× faster |
| integer operator.not equal | 3 elements, int64 | 265.6 | 123.9 | 2.14× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,350.0 | 2.15× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,100.0 | 4,700.0 | 2.15× faster |
| Output reuse: subtract | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| Output reuse: divide | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| Output reuse: maximum | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| size | 3 elements | 200.0 | 93.0 | 2.15× faster |
| size | 1,024 elements | 199.0 | 92.5 | 2.15× faster |
| invert | 3 elements | 224.4 | 104.3 | 2.15× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| Output reuse: right shift | 512 × 3, int64 | 830.0 | 385.0 | 2.16× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 5,750.0 | 2.16× faster |
| bitwise invert | 3 elements | 213.5 | 99.0 | 2.16× faster |
| isscalar | 3 elements | 549.0 | 254.5 | 2.16× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 410.0 | 190.0 | 2.16× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,250.0 | 2.16× faster |
| integer operator.greater equal | 3 elements, int64 | 264.3 | 122.2 | 2.16× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,060.0 | 490.0 | 2.16× faster |
| integer minimum | 3 elements, int64 | 252.1 | 116.4 | 2.17× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| operator.floordiv | 3 elements | 265.7 | 122.6 | 2.17× faster |
| arccos | 3 elements | 230.9 | 106.4 | 2.17× faster |
| integer operator.less | 3 elements, int64 | 274.6 | 126.5 | 2.17× faster |
| integer operator.power | 3 elements, int64 | 272.5 | 125.5 | 2.17× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 15,200.0 | 7,000.0 | 2.17× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,700.0 | 2.18× faster |
| integer subtract | 3 elements, int64 | 258.7 | 118.8 | 2.18× faster |
| Output reuse: take | 512 × 3, float64 | 2,170.0 | 995.0 | 2.18× faster |
| 2D vector component-wise division | pre-existing rows | 271.0 | 124.2 | 2.18× faster |
| positive | 3 elements | 217.4 | 99.6 | 2.18× faster |
| operator.right shift | 3 elements | 273.7 | 125.3 | 2.18× faster |
| integer operator.less equal | 3 elements, int64 | 263.2 | 120.4 | 2.19× faster |
| logical not | 3 elements | 219.5 | 100.2 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,300.0 | 4,700.0 | 2.19× faster |
| less equal | 3 elements | 261.4 | 119.0 | 2.20× faster |
| integer operator.multiply | 3 elements, int64 | 264.5 | 120.4 | 2.20× faster |
| integer maximum | 3 elements, int64 | 240.4 | 109.4 | 2.20× faster |
| integer positive | 3 elements, int64 | 218.0 | 99.2 | 2.20× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: minimum | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.0 | 2,095.0 | 2.20× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,550.0 | 5,700.0 | 2.20× faster |
| Output reuse: round | 8 × 3, float64 | 750.0 | 340.0 | 2.21× faster |
| integer abs | 3 elements, int64 | 213.8 | 96.9 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,400.0 | 4,250.0 | 2.21× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| integer negative | 3 elements, int64 | 219.5 | 99.1 | 2.21× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,020.0 | 460.0 | 2.22× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,350.0 | 2.22× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,900.0 | 1,300.0 | 2.23× faster |
| tan | 1,024 elements | 4,601.5 | 2,061.5 | 2.23× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 425.0 | 190.0 | 2.24× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,700.0 | 2,100.0 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,400.0 | 4,200.0 | 2.24× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 5,400.0 | 2.24× faster |
| integer operator.bitwise and | 3 elements, int64 | 270.4 | 120.5 | 2.24× faster |
| Output reuse: stack | 512 × 3, float64 | 5,005.0 | 2,230.0 | 2.24× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,800.0 | 5,700.0 | 2.25× faster |
| operator.xor | 3 elements | 283.0 | 125.8 | 2.25× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,700.0 | 5,200.0 | 2.25× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,200.0 | 2.25× faster |
| operator.left shift | 3 elements | 285.1 | 126.7 | 2.25× faster |
| sqrt | 3 elements | 212.4 | 94.3 | 2.25× faster |
| copysign | 1,024 elements | 703.0 | 312.0 | 2.25× faster |
| vstack | 1,024 elements | 1,600.5 | 708.5 | 2.26× faster |
| integer absolute | 3 elements, int64 | 221.0 | 97.6 | 2.26× faster |
| 3D vector unary plus | pre-existing rows | 235.0 | 103.7 | 2.27× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,020.0 | 450.0 | 2.27× faster |
| 2D vector unary plus | pre-existing rows | 233.5 | 102.9 | 2.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,800.0 | 5,200.0 | 2.27× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,250.0 | 550.0 | 2.27× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| in-place bitwise xor | 3 elements | 800.0 | 350.0 | 2.29× faster |
| Arguments: tobytes order | 512 × 3, float64 | 800.0 | 350.0 | 2.29× faster |
| integer operator.bitwise or | 3 elements, int64 | 281.9 | 122.7 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| integer positive | 1,024 elements, int64 | 444.7 | 193.1 | 2.30× faster |
| absolute | 3 elements | 218.7 | 94.7 | 2.31× faster |
| column stack | 3 elements | 1,138.0 | 492.5 | 2.31× faster |
| abs | 3 elements | 229.1 | 99.0 | 2.31× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: fmin | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: not equal | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: less | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,550.0 | 2.32× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| integer operator.remainder | 3 elements, int64 | 270.3 | 115.7 | 2.34× faster |
| integer operator.add | 3 elements, int64 | 266.6 | 114.1 | 2.34× faster |
| negative | 3 elements | 218.3 | 93.4 | 2.34× faster |
| bitwise invert | 1,024 elements | 441.2 | 188.3 | 2.34× faster |
| integer operator.positive | 1,024 elements, int64 | 462.8 | 197.5 | 2.34× faster |
| integer abs | 1,024 elements, int64 | 441.5 | 188.2 | 2.35× faster |
| unravel index | 3 elements | 517.0 | 220.0 | 2.35× faster |
| integer operator.equal | 3 elements, int64 | 282.5 | 120.2 | 2.35× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,270.0 | 540.0 | 2.35× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,400.0 | 2.36× faster |
| sin | 1,024 elements | 4,016.1 | 1,699.5 | 2.36× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 1,900.0 | 2.37× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| integer operator.invert | 3 elements, int64 | 234.5 | 99.0 | 2.37× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,350.0 | 2.37× faster |
| bitwise not | 1,024 elements | 464.4 | 195.8 | 2.37× faster |
| result type | 3 elements | 165.2 | 69.6 | 2.37× faster |
| invert | 1,024 elements | 448.4 | 188.7 | 2.38× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,050.0 | 440.0 | 2.39× faster |
| result type | 1,024 elements | 165.7 | 69.4 | 2.39× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,350.0 | 1,400.0 | 2.39× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| integer operator.subtract | 3 elements, int64 | 284.6 | 118.5 | 2.40× faster |
| integer absolute | 1,024 elements, int64 | 446.6 | 185.9 | 2.40× faster |
| 3D vector absolute value | pre-existing rows | 228.6 | 94.8 | 2.41× faster |
| Output reuse: fmax | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| Output reuse: copysign | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,930.0 | 1,210.0 | 2.42× faster |
| integer operator.positive | 3 elements, int64 | 238.2 | 98.2 | 2.43× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| Output reuse: greater | 8 × 3, float64 | 450.0 | 185.0 | 2.43× faster |
| integer operator.invert | 1,024 elements, int64 | 451.0 | 185.4 | 2.43× faster |
| integer operator.negative | 3 elements, int64 | 240.0 | 98.6 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| Output reuse: equal | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: greater equal | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| integer operator.absolute | 3 elements, int64 | 244.5 | 100.0 | 2.44× faster |
| 2D vector absolute value | pre-existing rows | 228.3 | 93.3 | 2.45× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,650.0 | 1,900.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| integer operator.absolute | 1,024 elements, int64 | 473.6 | 192.9 | 2.46× faster |
| searchsorted | 1,024 elements | 9,173.0 | 3,730.0 | 2.46× faster |
| nonzero | 3 elements | 408.0 | 165.5 | 2.47× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,565.0 | 1,040.0 | 2.47× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 450.0 | 2.47× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,110.0 | 450.0 | 2.47× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,110.0 | 450.0 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 4,050.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,200.0 | 1,700.0 | 2.47× faster |
| diag | 32 elements | 962.5 | 389.0 | 2.47× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,930.0 | 780.0 | 2.47× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,900.0 | 5,200.0 | 2.48× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,900.0 | 5,200.0 | 2.48× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,160.0 | 870.0 | 2.48× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,590.0 | 640.0 | 2.48× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,730.0 | 1,500.0 | 2.49× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,120.0 | 450.0 | 2.49× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,500.0 | 4,200.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| Output reuse: less equal | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| bool | scalar 3 | 186.5 | 74.5 | 2.50× faster |
| arcsinh | 1,024 elements | 6,897.0 | 2,751.5 | 2.51× faster |
| repeat | 1,024 elements | 1,903.0 | 758.5 | 2.51× faster |
| bool | scalar 1,024 | 184.5 | 73.5 | 2.51× faster |
| Array method: max | 3 elements | 391.6 | 156.0 | 2.51× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 8,095.0 | 3,220.0 | 2.51× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 4,250.0 | 2.52× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,600.0 | 4,200.0 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,600.0 | 3,800.0 | 2.53× faster |
| Array method: min | 3 elements | 369.2 | 146.1 | 2.53× faster |
| 3D vector negation | pre-existing rows | 236.7 | 93.5 | 2.53× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 750.0 | 2.53× faster |
| array equiv | 1,024 elements | 1,276.5 | 503.5 | 2.54× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,100.0 | 2,800.0 | 2.54× faster |
| Array method: prod | 3 elements | 459.0 | 181.0 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,950.0 | 4,700.0 | 2.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,200.0 | 1,650.0 | 2.55× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| Arguments: index range | 512 × 3, float64 | 17,105.0 | 6,710.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| round.decimals | 3 elements | 1,708.5 | 667.0 | 2.56× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,050.0 | 800.0 | 2.56× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,640.0 | 640.0 | 2.56× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 745.0 | 290.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| unravel index | 1,024 elements | 1,819.0 | 706.5 | 2.57× faster |
| vstack | 3 elements | 1,265.5 | 491.5 | 2.57× faster |
| where(condition): 2d | 512 × 2 | 4,335.0 | 1,680.0 | 2.58× faster |
| 2D vector negation | pre-existing rows | 236.8 | 91.6 | 2.59× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 4,100.0 | 2.59× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,900.0 | 4,600.0 | 2.59× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,190.0 | 460.0 | 2.59× faster |
| around.decimals | 3 elements | 1,722.0 | 665.5 | 2.59× faster |
| full | 1,024 elements | 719.5 | 277.5 | 2.59× faster |
| shape | 1,024 elements | 182.5 | 70.0 | 2.61× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 2,300.0 | 2.61× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,350.0 | 900.0 | 2.61× faster |
| shape | 3 elements | 183.0 | 70.0 | 2.61× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| cos | 1,024 elements | 4,430.3 | 1,692.6 | 2.62× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,175.0 | 830.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 2,400.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,990.0 | 1,520.0 | 2.62× faster |
| diag | 3 elements | 765.0 | 291.0 | 2.63× faster |
| reshape | 1,024 elements | 511.5 | 194.5 | 2.63× faster |
| array equal | 1,024 elements | 1,103.0 | 419.0 | 2.63× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,950.0 | 1,500.0 | 2.63× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,810.0 | 685.0 | 2.64× faster |
| Arguments: unique equal nan | 512 elements | 6,990.0 | 2,640.0 | 2.65× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 4,000.0 | 2.65× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 3,950.0 | 2.66× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| in-place bitwise or | 3 elements | 800.0 | 300.0 | 2.67× faster |
| Array method: any | 3 elements | 760.5 | 284.5 | 2.67× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 4,000.0 | 2.68× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,170.0 | 810.0 | 2.68× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,850.0 | 690.0 | 2.68× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,280.0 | 850.0 | 2.68× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,800.0 | 2.68× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,150.0 | 800.0 | 2.69× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 3,900.0 | 2.69× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| arccos | 1,024 elements | 4,279.9 | 1,579.4 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| count nonzero | 3 elements | 223.5 | 81.5 | 2.74× faster |
| Output reuse: sum | 512 × 3, float64 | 4,695.0 | 1,710.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| transpose | 16 × 64 | 311.5 | 113.0 | 2.76× faster |
| transpose | 1 × 3 | 310.0 | 112.0 | 2.77× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 650.0 | 2.77× faster |
| Output reuse: clip | 8 × 3, float64 | 1,440.0 | 520.0 | 2.77× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,830.0 | 1,380.0 | 2.78× faster |
| eye | 2 × 2 | 751.0 | 270.5 | 2.78× faster |
| full like | 1,024 elements | 855.0 | 307.5 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,350.0 | 4,800.0 | 2.78× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 291.5 | 104.5 | 2.79× faster |
| Output reuse: positive | 512 × 3, float64 | 810.0 | 290.0 | 2.79× faster |
| divmod | 3 elements | 552.2 | 197.5 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| sinh | 1,024 elements | 6,454.0 | 2,302.0 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,000.0 | 5,700.0 | 2.81× faster |
| outer | 1,024 elements | 6,410.0 | 2,280.0 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,800.0 | 1,700.0 | 2.82× faster |
| eye | 32 × 32 | 1,045.0 | 369.5 | 2.83× faster |
| array equiv | 3 elements | 1,035.5 | 365.5 | 2.83× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,950.0 | 2,100.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,900.0 | 4,200.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,900.0 | 4,200.0 | 2.83× faster |
| Output reuse: stack | 8 × 3, float64 | 1,700.0 | 600.0 | 2.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,850.0 | 650.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,050.0 | 5,600.0 | 2.87× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 5,300.0 | 2.87× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,200.0 | 2,500.0 | 2.88× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 5,100.0 | 2.88× faster |
| all | 1,024 elements | 1,312.9 | 455.3 | 2.88× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 780.0 | 2.88× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 11,080.0 | 3,840.0 | 2.89× faster |
| ones | 1,024 elements | 815.4 | 282.4 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.0 | 900.0 | 2.89× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,560.0 | 540.0 | 2.89× faster |
| Output reuse: std | 512 × 3, float64 | 14,765.0 | 5,110.0 | 2.89× faster |
| Arguments: interp period | 512 elements | 9,570.0 | 3,310.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| nanmax | 1,024 elements, finite/NaN | 1,781.0 | 614.0 | 2.90× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,800.0 | 5,100.0 | 2.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,100.0 | 2,100.0 | 2.90× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,900.0 | 5,100.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 6,600.0 | 2.92× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 404.6 | 138.3 | 2.93× faster |
| squared distance | 1,024 elements | 1,291.6 | 441.4 | 2.93× faster |
| nanmin | 1,024 elements, finite/NaN | 1,803.0 | 616.0 | 2.93× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| Arguments: reshape copy | 8 × 3, float64 | 850.0 | 290.0 | 2.93× faster |
| int64 | scalar 3 | 212.5 | 72.5 | 2.93× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,350.0 | 800.0 | 2.94× faster |
| stack | 1,024 elements | 1,900.1 | 645.8 | 2.94× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,650.0 | 900.0 | 2.94× faster |
| int64 | scalar 1,024 | 214.0 | 72.5 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,800.0 | 2,300.0 | 2.96× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,100.0 | 2,400.0 | 2.96× faster |
| sort | 3 elements, non-monotonic | 566.0 | 191.0 | 2.96× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,150.0 | 1,400.0 | 2.96× faster |
| intp | scalar 3 | 215.0 | 72.5 | 2.97× faster |
| nonzero | 1,024 elements | 2,343.5 | 789.0 | 2.97× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,710.0 | 4,950.0 | 2.97× faster |
| trace | 32 × 32 | 759.5 | 254.5 | 2.98× faster |
| Arguments: std correction | 512 × 3, float64 | 14,770.0 | 4,940.0 | 2.99× faster |
| diff | 1,024 elements | 1,680.0 | 561.5 | 2.99× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| reshape | 3 elements | 523.5 | 174.5 | 3.00× faster |
| intp | scalar 1,024 | 216.0 | 72.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,100.0 | 2,350.0 | 3.02× faster |
| Output reuse: sinh | 512 × 3, float64 | 10,270.0 | 3,390.0 | 3.03× faster |
| Array protocol: iter | 3 int64 elements | 452.4 | 148.9 | 3.04× faster |
| Array protocol: reversed | 1,024 int64 elements | 22,881.0 | 7,528.4 | 3.04× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,000.0 | 6,250.0 | 3.04× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,700.0 | 2,200.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 2,000.0 | 3.05× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,830.0 | 600.0 | 3.05× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,040.0 | 340.0 | 3.06× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,120.0 | 690.0 | 3.07× faster |
| trace | 1 × 3 | 756.0 | 246.0 | 3.07× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| isneginf | 1,024 elements | 1,092.0 | 354.5 | 3.08× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,100.0 | 4,900.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,100.0 | 2,300.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 14,550.0 | 4,700.0 | 3.10× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,100.0 | 1,000.0 | 3.10× faster |
| array equal | 3 elements | 860.5 | 277.5 | 3.10× faster |
| fliplr | 1,024 elements | 273.0 | 88.0 | 3.10× faster |
| matmul | 3 elements | 445.0 | 143.4 | 3.10× faster |
| fliplr | 3 elements | 275.0 | 88.5 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| Array method: sum | 1,024 elements | 538.9 | 173.2 | 3.11× faster |
| flatnonzero | 1,024 elements | 2,653.5 | 852.5 | 3.11× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,850.0 | 2,200.0 | 3.11× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,200.0 | 5,200.0 | 3.12× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,650.0 | 850.0 | 3.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 2,050.0 | 3.12× faster |
| Array protocol: iter | 1,024 int64 elements | 22,051.0 | 7,057.6 | 3.12× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 800.0 | 3.12× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,500.0 | 2,400.0 | 3.12× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,500.0 | 2,400.0 | 3.12× faster |
| Array method: sum | 3 elements | 351.1 | 112.3 | 3.13× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| positive | 1,024 elements | 610.2 | 193.6 | 3.15× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 1,900.0 | 3.16× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 190.0 | 3.16× faster |
| stack | 3 elements | 1,347.8 | 426.4 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,600.0 | 2,400.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,050.0 | 3.17× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,200.0 | 5,100.0 | 3.18× faster |
| frombuffer.offset | 3 elements | 432.5 | 136.0 | 3.18× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,000.0 | 4,700.0 | 3.19× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,920.0 | 600.0 | 3.20× faster |
| frombuffer.offset | 1,024 elements | 436.0 | 136.0 | 3.21× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,700.0 | 2,400.0 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 497.4 | 154.9 | 3.21× faster |
| flatnonzero | 3 elements | 733.5 | 228.0 | 3.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,450.0 | 2,000.0 | 3.23× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,300.0 | 3.23× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,135.0 | 660.0 | 3.23× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,050.0 | 3.24× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,080.0 | 640.0 | 3.25× faster |
| linspace: dtype=float64 | 512 samples | 3,300.0 | 1,010.0 | 3.27× faster |
| Array protocol: repr | 1,024 int64 elements | 17,836.5 | 5,453.8 | 3.27× faster |
| random.randint | 1,024 elements | 9,188.5 | 2,806.5 | 3.27× faster |
| argmax | 1,024 elements | 1,061.0 | 324.0 | 3.27× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,260.0 | 690.0 | 3.28× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,555.0 | 4,740.0 | 3.28× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,280.0 | 390.0 | 3.28× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 1,850.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 509.5 | 152.9 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 600.0 | 3.33× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,070.0 | 320.0 | 3.34× faster |
| broadcast arrays | 3 elements | 925.5 | 276.5 | 3.35× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,350.0 | 1,000.0 | 3.35× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,700.0 | 2,000.0 | 3.35× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,700.0 | 2,000.0 | 3.35× faster |
| moveaxis | 1 × 3 | 2,049.5 | 611.0 | 3.35× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,795.0 | 535.0 | 3.36× faster |
| Arguments: index range | 8 × 3, float64 | 1,510.0 | 450.0 | 3.36× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,050.0 | 2,100.0 | 3.36× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,250.0 | 3.36× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,050.0 | 610.0 | 3.36× faster |
| Array method: any | 1,024 elements | 924.5 | 275.0 | 3.36× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 518.2 | 153.9 | 3.37× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 950.0 | 3.37× faster |
| random.rand | 3 elements | 462.0 | 137.0 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,790.0 | 530.0 | 3.38× faster |
| cumprod | 1,024 elements | 4,438.2 | 1,313.6 | 3.38× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 504.6 | 149.3 | 3.38× faster |
| Output reuse: argmin | 8 × 3, float64 | 780.0 | 230.0 | 3.39× faster |
| Output reuse: argmax | 8 × 3, float64 | 780.0 | 230.0 | 3.39× faster |
| broadcast arrays | 1,024 elements | 933.0 | 275.0 | 3.39× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 6,200.0 | 3.40× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,050.0 | 600.0 | 3.42× faster |
| 2D vector addition | indexed row, tuple as left operand | 512.3 | 149.5 | 3.43× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,400.0 | 700.0 | 3.43× faster |
| meshgrid | two 32-element vectors | 7,814.0 | 2,272.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 517.4 | 150.0 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 6,000.0 | 3.45× faster |
| Output reuse: mean | 512 × 3, float64 | 5,910.0 | 1,710.0 | 3.46× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,145.0 | 620.0 | 3.46× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 527.4 | 151.9 | 3.47× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 800.0 | 230.0 | 3.48× faster |
| ix  | 1,024 elements | 1,635.4 | 469.5 | 3.48× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,750.0 | 3.49× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,150.0 | 900.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 510.0 | 145.7 | 3.50× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,105.0 | 600.0 | 3.51× faster |
| linspace: dtype=int64 | 512 samples | 4,000.0 | 1,140.0 | 3.51× faster |
| 3D vector addition | indexed row, tuple as left operand | 529.2 | 150.4 | 3.52× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 554.1 | 157.2 | 3.52× faster |
| diff | 3 elements | 1,396.0 | 396.0 | 3.53× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 850.0 | 3.53× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,030.0 | 1,420.0 | 3.54× faster |
| 3D vector addition | indexed row, tuple as right operand | 523.9 | 147.8 | 3.54× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 519.2 | 146.4 | 3.55× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 512.5 | 144.1 | 3.56× faster |
| 2D vector addition | indexed row, tuple as right operand | 520.3 | 146.1 | 3.56× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,710.0 | 480.0 | 3.56× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,060.0 | 1,420.0 | 3.56× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| moveaxis | 16 × 64 | 2,126.5 | 595.0 | 3.57× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,790.0 | 500.0 | 3.58× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,700.0 | 3.59× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,755.0 | 1,325.0 | 3.59× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| Arguments: full like shape | 8 × 3, float64 | 900.0 | 250.0 | 3.60× faster |
| vecdot | 3 elements | 412.5 | 114.5 | 3.60× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,030.0 | 840.0 | 3.61× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,375.0 | 380.0 | 3.62× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 532.8 | 147.2 | 3.62× faster |
| distance | 1,024 elements | 1,703.8 | 470.1 | 3.62× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,740.0 | 480.0 | 3.62× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,900.0 | 800.0 | 3.62× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,380.0 | 380.0 | 3.63× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 550.0 | 3.64× faster |
| Arguments: searchsorted right | 512 elements | 800.0 | 220.0 | 3.64× faster |
| integer true divide | 3 elements, int64 | 520.6 | 142.2 | 3.66× faster |
| ones like | 1,024 elements | 1,036.5 | 281.0 | 3.69× faster |
| ravel multi index | 3 elements | 617.5 | 167.0 | 3.70× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,995.0 | 2,430.0 | 3.70× faster |
| linspace: dtype=bool | 512 samples | 3,595.0 | 970.0 | 3.71× faster |
| ix  | 3 elements | 1,714.1 | 462.2 | 3.71× faster |
| linspace: retstep=True | 512 samples | 3,085.0 | 830.0 | 3.72× faster |
| hstack | 1,024 elements | 1,386.3 | 372.9 | 3.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 423.9 | 113.4 | 3.74× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,135.0 | 570.0 | 3.75× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 555.9 | 148.3 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 435.0 | 115.9 | 3.75× faster |
| 3D vector subtraction | existing row, tuple as left operand | 443.0 | 117.9 | 3.76× faster |
| where | 3 elements | 530.6 | 141.1 | 3.76× faster |
| broadcast shapes | 3 elements | 889.5 | 236.0 | 3.77× faster |
| Output reuse: radians | 512 × 3, float64 | 1,780.0 | 470.0 | 3.79× faster |
| where | 1,024 elements | 1,114.7 | 294.1 | 3.79× faster |
| Arguments: ones like shape | 8 × 3, float64 | 910.0 | 240.0 | 3.79× faster |
| identity | 32 × 32 | 1,495.0 | 393.5 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| broadcast shapes | 1,024 elements | 893.0 | 235.0 | 3.80× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 445.0 | 117.1 | 3.80× faster |
| integer operator.matmul | 3 elements, int64 | 473.0 | 124.4 | 3.80× faster |
| Output reuse: cumsum | 512 × 3, float64 | 5,000.0 | 1,315.0 | 3.80× faster |
| 2D vector addition | existing row, tuple as left operand | 432.9 | 113.8 | 3.80× faster |
| 2D vector subtraction | existing row, tuple as left operand | 447.4 | 117.1 | 3.82× faster |
| rollaxis | 1 × 3 | 503.5 | 131.5 | 3.83× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 920.0 | 240.0 | 3.83× faster |
| integer operator.true divide | 3 elements, int64 | 531.8 | 138.4 | 3.84× faster |
| 2D vector addition | existing row, tuple as right operand | 443.6 | 115.0 | 3.86× faster |
| rollaxis | 16 × 64 | 506.5 | 131.0 | 3.87× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 432.3 | 111.8 | 3.87× faster |
| Output reuse: var | 512 × 3, float64 | 14,220.0 | 3,670.0 | 3.87× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,970.0 | 1,540.0 | 3.88× faster |
| radians | 1,024 elements | 1,184.5 | 303.9 | 3.90× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,950.0 | 500.0 | 3.90× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,700.0 | 3,000.0 | 3.90× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 3,000.0 | 3.90× faster |
| matmul | 1,024 elements | 919.0 | 235.6 | 3.90× faster |
| integer divide | 3 elements, int64 | 539.5 | 137.5 | 3.92× faster |
| deg2rad | 1,024 elements | 1,188.1 | 302.6 | 3.93× faster |
| Arguments: searchsorted right | 8 elements | 770.0 | 195.0 | 3.95× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,900.0 | 3,000.0 | 3.97× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 431.6 | 108.6 | 3.97× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,405.0 | 600.0 | 4.01× faster |
| Output reuse: amax | 512 × 3, float64 | 8,470.0 | 2,110.0 | 4.01× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 441.2 | 109.8 | 4.02× faster |
| take | 3 elements | 697.5 | 173.5 | 4.02× faster |
| Arguments: var correction | 512 × 3, float64 | 14,285.0 | 3,550.0 | 4.02× faster |
| identity | 2 × 2 | 1,182.0 | 293.5 | 4.03× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 3,000.0 | 4.03× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,575.0 | 390.0 | 4.04× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 438.7 | 108.5 | 4.04× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,400.0 | 4,300.0 | 4.05× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,700.0 | 420.0 | 4.05× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,975.0 | 980.0 | 4.06× faster |
| isposinf | 1,024 elements | 1,442.0 | 355.5 | 4.06× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,995.0 | 980.0 | 4.08× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,000.0 | 735.0 | 4.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,900.0 | 1,200.0 | 4.08× faster |
| 3D vector addition | existing row, tuple as right operand | 448.5 | 109.6 | 4.09× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,310.0 | 320.0 | 4.09× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| expand dims | 1,024 elements | 1,185.5 | 287.5 | 4.12× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,245.0 | 7,330.0 | 4.13× faster |
| broadcast to | 1,024 elements | 1,589.0 | 385.0 | 4.13× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 3,900.0 | 4.13× faster |
| Array method: all | 3 elements | 629.5 | 152.3 | 4.13× faster |
| expand dims | 3 elements | 1,182.5 | 286.0 | 4.13× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,515.0 | 3,505.0 | 4.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D vector subtraction | existing row, tuple as right operand | 455.5 | 108.9 | 4.18× faster |
| ptp | 1,024 elements | 1,592.0 | 380.5 | 4.18× faster |
| 3D vector addition | existing row, tuple as left operand | 471.5 | 112.3 | 4.20× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,320.0 | 550.0 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 3D vector subtraction | existing row, tuple as right operand | 465.2 | 110.1 | 4.23× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 480.4 | 113.5 | 4.23× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,390.0 | 6,940.0 | 4.23× faster |
| unique: return index | 512 elements | 8,500.0 | 2,000.0 | 4.25× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,325.0 | 1,720.0 | 4.26× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,810.0 | 420.0 | 4.31× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,280.0 | 760.0 | 4.32× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| broadcast to | 3 elements | 1,692.0 | 390.0 | 4.34× faster |
| repeat | 3 elements | 638.5 | 147.0 | 4.34× faster |
| full like | 3 elements | 623.5 | 143.5 | 4.34× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 850.0 | 4.35× faster |
| zeros like: dtype=bool | 8 elements | 850.0 | 195.0 | 4.36× faster |
| clip | 1,024 elements | 1,648.3 | 377.5 | 4.37× faster |
| full | 3 elements | 493.5 | 113.0 | 4.37× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,720.0 | 1,075.0 | 4.39× faster |
| operator.matmul | 3 elements | 432.5 | 98.5 | 4.39× faster |
| zeros like: dtype=float | 8 elements | 835.0 | 190.0 | 4.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| linspace: endpoint=False | 512 samples | 2,860.0 | 650.0 | 4.40× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,395.0 | 5,995.0 | 4.40× faster |
| cumsum | 1,024 elements | 4,465.5 | 1,012.5 | 4.41× faster |
| meshgrid | two 3-element vectors | 7,193.0 | 1,628.0 | 4.42× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 380.0 | 4.42× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| Arguments: var ddof | 512 × 3, float64 | 15,060.0 | 3,395.0 | 4.44× faster |
| Output reuse: prod | 512 × 3, float64 | 4,290.0 | 960.0 | 4.47× faster |
| around | 1,024 elements | 969.5 | 216.5 | 4.48× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,760.0 | 390.0 | 4.51× faster |
| 2D vector cross product | pre-existing rows | 331.2 | 72.6 | 4.56× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,280.0 | 5,920.0 | 4.61× faster |
| round | 1,024 elements | 879.4 | 190.4 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| interp.unordered | 3 elements | 554.0 | 119.5 | 4.64× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,580.0 | 340.0 | 4.65× faster |
| zeros like: dtype=int | 8 elements | 860.0 | 185.0 | 4.65× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,800.0 | 600.0 | 4.67× faster |
| Output reuse: logical xor | 8 × 3, float64 | 980.0 | 210.0 | 4.67× faster |
| zeros like: dtype=bool | 512 elements | 935.0 | 200.0 | 4.67× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,585.0 | 550.0 | 4.70× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,610.0 | 980.0 | 4.70× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,800.0 | 2,500.0 | 4.72× faster |
| dot | 1,024 elements | 795.6 | 168.1 | 4.73× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| rad2deg | 1,024 elements | 1,242.9 | 261.2 | 4.76× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,000.0 | 210.0 | 4.76× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,430.0 | 510.0 | 4.76× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,700.0 | 2,450.0 | 4.78× faster |
| argwhere | 1,024 elements | 3,525.3 | 735.9 | 4.79× faster |
| degrees | 1,024 elements | 1,206.9 | 251.8 | 4.79× faster |
| interp | 3 elements | 555.5 | 115.5 | 4.81× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,470.0 | 510.0 | 4.84× faster |
| operator.matmul | 1,024 elements | 864.5 | 178.5 | 4.84× faster |
| 2D vector dot product | pre-existing rows | 356.9 | 73.6 | 4.85× faster |
| 3D vector dot product | pre-existing rows | 364.7 | 74.3 | 4.91× faster |
| array | 1,024 elements | 18,534.0 | 3,763.1 | 4.93× faster |
| dot | 3 elements | 381.4 | 77.2 | 4.94× faster |
| zeros like: dtype=int | 512 elements | 1,040.0 | 210.0 | 4.95× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,090.0 | 220.0 | 4.95× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,000.0 | 200.0 | 5.00× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,900.0 | 380.0 | 5.00× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,010.0 | 1,800.0 | 5.01× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,260.0 | 650.0 | 5.02× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,960.0 | 980.0 | 5.06× faster |
| inner | 1,024 elements | 889.5 | 175.5 | 5.07× faster |
| amax | 1,024 elements | 1,016.8 | 198.4 | 5.12× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| zeros like: dtype=float | 512 elements | 1,035.0 | 200.0 | 5.17× faster |
| Output reuse: sum | 8 × 3, float64 | 1,300.0 | 250.0 | 5.20× faster |
| linalg.det | 32 × 32 | 6,580.6 | 1,263.4 | 5.21× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,650.0 | 700.0 | 5.21× faster |
| Array method: mean | 1,024 elements | 1,753.5 | 336.0 | 5.22× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,560.0 | 490.0 | 5.22× faster |
| amin | 1,024 elements | 1,024.4 | 194.3 | 5.27× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,830.0 | 345.0 | 5.30× faster |
| 3D vector squared length | pre-existing rows | 390.7 | 73.6 | 5.31× faster |
| std | 1,024 elements | 6,020.5 | 1,134.0 | 5.31× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,135.0 | 590.0 | 5.31× faster |
| determinant | 32 × 32 | 6,282.8 | 1,182.0 | 5.32× faster |
| 2D vector squared length | pre-existing rows | 387.6 | 72.8 | 5.32× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,830.0 | 530.0 | 5.34× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,850.0 | 345.0 | 5.36× faster |
| Output reuse: isneginf | 8 × 3, float64 | 860.0 | 160.0 | 5.38× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,300.0 | 240.0 | 5.42× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,835.0 | 1,260.0 | 5.42× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 550.0 | 5.45× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 5,075.0 | 930.0 | 5.46× faster |
| Output reuse: amax | 8 × 3, float64 | 1,365.0 | 250.0 | 5.46× faster |
| Output reuse: prod | 8 × 3, float64 | 1,260.0 | 230.0 | 5.48× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,280.0 | 1,320.0 | 5.52× faster |
| argmin | 1,024 elements | 1,049.5 | 189.5 | 5.54× faster |
| squared length | 1,024 elements | 863.3 | 154.9 | 5.57× faster |
| squared length | 3 elements | 414.7 | 73.9 | 5.61× faster |
| Array method: mean | 3 elements | 1,535.5 | 272.0 | 5.65× faster |
| hstack | 3 elements | 940.9 | 165.8 | 5.67× faster |
| Output reuse: amin | 512 × 3, float64 | 8,480.0 | 1,490.0 | 5.69× faster |
| Output reuse: amin | 8 × 3, float64 | 1,370.0 | 240.0 | 5.71× faster |
| diagflat | 32 elements | 2,556.0 | 447.5 | 5.71× faster |
| Array protocol: contains | 1,024 int64 elements | 1,171.5 | 205.0 | 5.71× faster |
| Arguments: unique options | 512 elements | 16,570.0 | 2,880.0 | 5.75× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,890.0 | 2,890.0 | 5.84× faster |
| ravel multi index | 1,024 elements | 3,732.0 | 638.5 | 5.84× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,360.0 | 1,770.0 | 5.85× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,810.0 | 480.0 | 5.85× faster |
| isclose | 1,024 elements | 10,360.5 | 1,769.5 | 5.86× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,115.0 | 1,720.0 | 5.88× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,140.0 | 1,720.0 | 5.90× faster |
| ones | 3 elements | 570.3 | 96.1 | 5.93× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,130.0 | 190.0 | 5.95× faster |
| Output reuse: all | 8 × 3, float64 | 1,310.0 | 220.0 | 5.95× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,690.0 | 450.0 | 5.98× faster |
| unique: return index | 8 elements | 2,785.0 | 460.0 | 6.05× faster |
| Output reuse: any | 8 × 3, float64 | 1,395.0 | 230.0 | 6.07× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,740.0 | 450.0 | 6.09× faster |
| linspace: dtype=int64 | 8 samples | 3,300.0 | 540.0 | 6.11× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,165.0 | 2,310.0 | 6.13× faster |
| argmax | 3 elements | 773.5 | 125.5 | 6.16× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,980.0 | 320.0 | 6.19× faster |
| around | 3 elements | 776.0 | 124.5 | 6.23× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 170.0 | 6.24× faster |
| inner | 3 elements | 576.5 | 91.5 | 6.30× faster |
| argmin | 3 elements | 786.5 | 124.5 | 6.32× faster |
| sum | 1,024 elements | 1,145.4 | 180.6 | 6.34× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,340.0 | 210.0 | 6.38× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,050.0 | 1,100.0 | 6.41× faster |
| random.uniform | 3 elements | 1,170.5 | 182.5 | 6.41× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,200.0 | 810.0 | 6.42× faster |
| zeros like | 1,024 elements | 968.5 | 150.3 | 6.44× faster |
| searchsorted | 3 elements | 629.5 | 97.0 | 6.49× faster |
| outer | 3 elements | 1,088.5 | 167.5 | 6.50× faster |
| diagflat | 3 elements | 2,283.0 | 351.0 | 6.50× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,050.0 | 160.0 | 6.56× faster |
| linspace: dtype=float64 | 8 samples | 2,890.0 | 440.0 | 6.57× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,250.0 | 1,100.0 | 6.59× faster |
| ones like | 3 elements | 774.5 | 117.5 | 6.59× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,785.0 | 270.0 | 6.61× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,750.0 | 260.0 | 6.73× faster |
| linspace | 1,024 elements | 3,310.3 | 491.7 | 6.73× faster |
| argsort | 3 elements, non-monotonic | 888.5 | 130.5 | 6.81× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,295.0 | 1,800.0 | 6.83× faster |
| tile | 1,024 elements | 2,250.0 | 328.5 | 6.85× faster |
| ptp | 3 elements | 1,401.0 | 203.5 | 6.88× faster |
| allclose | 1,024 elements | 11,488.5 | 1,653.5 | 6.95× faster |
| zeros like | 3 elements | 679.3 | 97.3 | 6.98× faster |
| linspace: retstep=True | 8 samples | 2,655.0 | 380.0 | 6.99× faster |
| linspace: dtype=bool | 8 samples | 3,080.0 | 440.0 | 7.00× faster |
| isneginf | 3 elements | 819.5 | 117.0 | 7.00× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,300.0 | 185.0 | 7.03× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,760.0 | 250.0 | 7.04× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,100.0 | 1,000.0 | 7.10× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,350.0 | 190.0 | 7.11× faster |
| Arguments: interp period | 8 elements | 5,715.0 | 800.0 | 7.14× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,550.0 | 1,050.0 | 7.19× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| linspace: endpoint=False | 8 samples | 2,460.0 | 340.0 | 7.24× faster |
| any | 3 elements | 1,208.5 | 167.0 | 7.24× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,550.0 | 900.0 | 7.28× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,650.0 | 3,470.0 | 7.39× faster |
| round | 3 elements | 714.3 | 95.6 | 7.47× faster |
| prod | 3 elements | 955.0 | 127.0 | 7.52× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,550.0 | 1,000.0 | 7.55× faster |
| cumsum | 3 elements | 1,028.0 | 135.5 | 7.59× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 26,220.0 | 3,455.0 | 7.59× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,600.0 | 1,000.0 | 7.60× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,815.0 | 3,630.0 | 7.66× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,390.0 | 3,440.0 | 7.67× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,380.0 | 3,420.0 | 7.71× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,395.0 | 180.0 | 7.75× faster |
| nansum | 1,024 elements, finite/NaN | 4,344.5 | 559.0 | 7.77× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,250.0 | 3,500.0 | 7.79× faster |
| interp.unordered | 1,024 elements | 41,187.0 | 5,280.5 | 7.80× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,225.0 | 3,480.0 | 7.82× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,970.0 | 3,650.0 | 7.94× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 800.0 | 8.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 800.0 | 8.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| 2D vector squared distance | pre-existing rows | 611.4 | 74.0 | 8.26× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,820.0 | 220.0 | 8.27× faster |
| amax | 3 elements | 905.9 | 109.3 | 8.29× faster |
| amin | 3 elements | 901.3 | 107.7 | 8.37× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,890.0 | 225.0 | 8.40× faster |
| squared distance | 3 elements | 620.1 | 73.6 | 8.43× faster |
| cumprod | 3 elements | 995.0 | 117.7 | 8.45× faster |
| any | 1,024 elements | 1,422.5 | 167.0 | 8.52× faster |
| interp.periodic | 3 elements | 5,712.5 | 664.0 | 8.60× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,810.0 | 210.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,950.0 | 800.0 | 8.69× faster |
| sum | 3 elements | 1,004.2 | 115.2 | 8.72× faster |
| mean | 1,024 elements | 1,945.5 | 222.5 | 8.74× faster |
| isposinf | 3 elements | 1,028.0 | 117.0 | 8.79× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,200.0 | 700.0 | 8.86× faster |
| 3D vector squared distance | pre-existing rows | 654.1 | 73.6 | 8.89× faster |
| clip | 3 elements | 1,312.2 | 145.2 | 9.04× faster |
| Output reuse: any | 512 × 3, float64 | 4,890.0 | 540.0 | 9.06× faster |
| cross | 1,024 × 3 | 16,560.0 | 1,814.9 | 9.12× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,465.0 | 270.0 | 9.13× faster |
| indices | 2 × 2 | 1,879.0 | 205.0 | 9.17× faster |
| 3D vector length (norm) | pre-existing rows | 738.6 | 79.8 | 9.26× faster |
| 2D vector length (norm) | pre-existing rows | 743.4 | 80.3 | 9.26× faster |
| fabs | 1,024 elements | 2,128.0 | 229.5 | 9.27× faster |
| linalg.norm | 3 elements | 742.9 | 80.0 | 9.29× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 9,300.0 | 1,000.0 | 9.30× faster |
| roll | 1,024 elements | 4,548.0 | 489.0 | 9.30× faster |
| Output reuse: mean | 8 × 3, float64 | 2,350.0 | 250.0 | 9.40× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,470.0 | 260.0 | 9.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 700.0 | 9.57× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,730.0 | 180.0 | 9.61× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,750.0 | 700.0 | 9.64× faster |
| 2D vector distance | pre-existing rows | 1,017.2 | 104.3 | 9.75× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,960.0 | 915.0 | 9.79× faster |
| distance | 3 elements | 1,028.5 | 105.0 | 9.80× faster |
| 3D vector distance | pre-existing rows | 1,026.2 | 104.6 | 9.81× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,900.0 | 700.0 | 9.86× faster |
| all | 3 elements | 1,135.8 | 114.1 | 9.95× faster |
| Output reuse: all | 512 × 3, float64 | 5,010.0 | 500.0 | 10.02× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,050.0 | 600.0 | 10.08× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 600.0 | 10.17× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,200.0 | 700.0 | 10.29× faster |
| nansum | 3 elements, finite/NaN | 2,400.5 | 232.5 | 10.32× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,230.0 | 310.0 | 10.42× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,668.0 | 1,872.5 | 10.50× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,992.0 | 1,805.5 | 10.52× faster |
| mean | 3 elements | 1,696.5 | 156.5 | 10.84× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,095.0 | 190.0 | 11.03× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 600.0 | 11.17× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,750.0 | 600.0 | 11.25× faster |
| Output reuse: std | 8 × 3, float64 | 5,500.0 | 480.0 | 11.46× faster |
| linalg.det | 3 × 3 | 1,499.5 | 130.4 | 11.50× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,770.0 | 240.0 | 11.54× faster |
| Output reuse: var | 8 × 3, float64 | 5,240.0 | 450.0 | 11.64× faster |
| determinant | 3 × 3 | 1,555.9 | 131.0 | 11.88× faster |
| normalize | 3 elements | 1,141.1 | 93.9 | 12.15× faster |
| random.randint | 3 elements | 2,883.5 | 236.5 | 12.19× faster |
| linspace | 3 elements | 2,475.9 | 201.8 | 12.27× faster |
| unique: return counts | 8 elements | 5,050.0 | 400.0 | 12.62× faster |
| 3D vector normalization | pre-existing rows | 1,164.6 | 92.1 | 12.64× faster |
| 2D vector normalization | pre-existing rows | 1,168.0 | 90.9 | 12.85× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,890.0 | 2,220.0 | 13.01× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,950.0 | 2,220.0 | 13.04× faster |
| Arguments: unique equal nan | 8 elements | 4,990.0 | 380.0 | 13.13× faster |
| argwhere | 3 elements | 1,538.7 | 117.1 | 13.14× faster |
| roll | 3 elements | 4,232.5 | 313.5 | 13.50× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,090.0 | 2,070.0 | 13.57× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,015.0 | 2,060.0 | 13.60× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,905.0 | 570.0 | 13.87× faster |
| tile | 3 elements | 1,992.5 | 139.0 | 14.33× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,750.0 | 610.0 | 14.34× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,395.0 | 370.0 | 14.58× faster |
| Arguments: unique options | 8 elements | 8,685.0 | 590.0 | 14.72× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,675.0 | 370.0 | 15.34× faster |
| nanmax | 3 elements, finite/NaN | 1,703.5 | 110.0 | 15.49× faster |
| nanmin | 3 elements, finite/NaN | 1,690.5 | 109.0 | 15.51× faster |
| Array protocol: contains | 3 int64 elements | 1,004.3 | 64.6 | 15.55× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,640.0 | 1,590.0 | 16.13× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,895.0 | 1,600.0 | 16.18× faster |
| Arguments: var correction | 8 × 3, float64 | 5,695.0 | 340.0 | 16.75× faster |
| Arguments: std correction | 8 × 3, float64 | 5,920.0 | 350.0 | 16.91× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,630.0 | 1,570.0 | 16.96× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,555.0 | 1,560.0 | 17.02× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,870.0 | 340.0 | 17.26× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,605.0 | 310.0 | 18.08× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,245.0 | 855.0 | 19.00× faster |
| unique | 3 elements | 5,000.0 | 224.4 | 22.28× faster |
| std | 3 elements | 5,396.5 | 221.5 | 24.36× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,705.0 | 670.0 | 29.41× faster |
| unique: axis=0, return counts | 512 × 2 | 135,900.0 | 4,485.0 | 30.30× faster |
| isclose | 3 elements | 8,358.0 | 269.0 | 31.07× faster |
| unique: axis=0, return index | 8 × 2 | 15,945.0 | 510.0 | 31.26× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 23,085.0 | 730.0 | 31.62× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 149,805.0 | 4,580.0 | 32.71× faster |
| unique: axis=0, return counts | 8 × 2 | 18,150.0 | 520.0 | 34.90× faster |
| unique: axis=0, return index | 512 × 2 | 141,825.0 | 3,870.0 | 36.65× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 192,645.0 | 5,050.0 | 38.15× faster |
| allclose | 3 elements | 9,858.5 | 151.0 | 65.29× faster |
| 3D vector cross product | pre-existing rows | 11,005.0 | 94.0 | 117.07× faster |
| Array protocol: repr | 3 int64 elements | 12,996.0 | 107.8 | 120.56× faster |
| cross | 3 elements | 11,725.0 | 94.6 | 123.94× faster |
| coplanar | 4 points | 13,641.0 | 51.5 | 264.87× faster |
| coplanar | 1,024 points | 698,323.1 | 996.5 | 700.78× faster |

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

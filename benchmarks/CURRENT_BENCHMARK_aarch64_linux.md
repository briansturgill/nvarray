# nvarray full benchmark (aarch64, linux)

**2026-12-09 11:19 MST** · **4018 benchmark measurements** · **2009 NumPy comparisons**

nvarray faster than NumPy: **2001/2009**
Median nvarray vs NumPy: **2.11× faster** · Average nvarray vs NumPy: **3.07× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 3 elements | 66.5 | 69.5 | 1.05× slower |
| Array method: tolist.rows **NumPy wins** | 1,024 × 3 float64 | 87,120.5 | 90,897.5 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 66.0 | 68.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 66.5 | 68.5 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 66.5 | 68.0 | 1.02× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.5 | 53.7 | 1.00× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 53.4 | 53.5 | 1.00× slower |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 140.0 | same speed |
| Array method: tolistoftuples | 1,024 × 3 float64 | 72,471.0 | 71,486.0 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 212.7 | 208.9 | 1.02× faster |
| Array method: tolist | 3 elements | 128.3 | 123.6 | 1.04× faster |
| zeros | 1,024 elements | 202.4 | 193.2 | 1.05× faster |
| Array method: tolist | 1,024 elements | 16,300.0 | 15,430.0 | 1.06× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| empty | 1,024 elements | 141.4 | 131.7 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 76,962.5 | 71,123.5 | 1.08× faster |
| Array method: tobytes | 3 elements | 96.9 | 88.7 | 1.09× faster |
| Output reuse: power | 512 × 3, float64 | 10,140.0 | 9,140.0 | 1.11× faster |
| power | 1,024 elements | 6,801.7 | 6,084.9 | 1.12× faster |
| pow | 1,024 elements | 6,813.8 | 6,089.5 | 1.12× faster |
| Array method: tolist.rows | 3 × 3 float64 | 218.5 | 194.5 | 1.12× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,408.8 | 1,243.8 | 1.13× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,265.0 | 6,410.0 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,294.0 | 1,134.6 | 1.14× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 266.5 | 230.6 | 1.16× faster |
| Output reuse: isfinite | 512 × 3, float64 | 430.0 | 370.0 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 59,412.5 | 50,953.0 | 1.17× faster |
| nvarray | 1,024 elements | 203.0 | 173.9 | 1.17× faster |
| Output reuse: sign | 512 × 3, float64 | 970.0 | 830.0 | 1.17× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,040.0 | 11,045.0 | 1.18× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,030.0 | 11,010.0 | 1.18× faster |
| Array method: transpose | 1,024 elements | 197.5 | 166.0 | 1.19× faster |
| Array method: transpose | 3 elements | 202.5 | 169.5 | 1.19× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,240.0 | 11,020.0 | 1.20× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 150.5 | 125.0 | 1.20× faster |
| Output reuse: sqrt | 512 × 3, float64 | 810.0 | 670.0 | 1.21× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,730.0 | 21,275.0 | 1.21× faster |
| fromiter | 1,024 elements | 13,472.0 | 11,105.0 | 1.21× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 370.0 | 1.22× faster |
| add | 1,024 elements | 426.7 | 350.1 | 1.22× faster |
| unique: return index | 512 elements | 8,680.0 | 7,070.0 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| unique: return counts | 512 elements | 7,175.0 | 5,790.0 | 1.24× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 400.0 | 1.25× faster |
| in-place power | 3 elements | 500.0 | 400.0 | 1.25× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,745.0 | 3,780.0 | 1.26× faster |
| subtract | 1,024 elements | 431.8 | 343.4 | 1.26× faster |
| divide | 1,024 elements | 458.7 | 364.7 | 1.26× faster |
| sqrt | 1,024 elements | 587.0 | 466.3 | 1.26× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 7,700.0 | 1.26× faster |
| Output reuse: isnan | 512 × 3, float64 | 460.0 | 365.0 | 1.26× faster |
| sign | 1,024 elements | 714.6 | 566.7 | 1.26× faster |
| integer floor divide | 1,024 elements, int64 | 1,255.6 | 992.4 | 1.27× faster |
| interp | 1,024 elements | 3,348.5 | 2,641.5 | 1.27× faster |
| random.rand | 1,024 elements | 3,799.5 | 2,996.5 | 1.27× faster |
| Array method: prod | 1,024 elements | 1,713.5 | 1,344.5 | 1.27× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,770.0 | 20,209.9 | 1.28× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,000.0 | 9,400.0 | 1.28× faster |
| concatenate | 3 elements | 401.5 | 314.0 | 1.28× faster |
| empty | 3 elements | 131.4 | 102.6 | 1.28× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,270.0 | 990.0 | 1.28× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| in-place power | 1,024 elements | 900.0 | 700.0 | 1.29× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 9,400.0 | 1.29× faster |
| arange | 1,024 elements | 644.0 | 500.1 | 1.29× faster |
| operator.floordiv | 1,024 elements | 1,214.3 | 941.5 | 1.29× faster |
| multiply | 1,024 elements | 462.8 | 358.6 | 1.29× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,700.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 650.0 | 500.0 | 1.30× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 2,300.0 | 1.30× faster |
| true divide | 1,024 elements | 474.7 | 362.7 | 1.31× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,750.0 | 2,100.0 | 1.31× faster |
| nvarray | 3 elements | 128.6 | 98.2 | 1.31× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,419.9 | 20,170.0 | 1.31× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,455.0 | 20,185.0 | 1.31× faster |
| integer operator.power | 1,024 elements, int64 | 1,511.0 | 1,148.4 | 1.32× faster |
| zeros | 3 elements | 135.6 | 102.9 | 1.32× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 7,200.0 | 1.32× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 310.0 | 1.32× faster |
| squeeze | 1 × 3 | 237.0 | 178.0 | 1.33× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,100.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| Array method: reshape | 1,024 elements | 167.9 | 125.9 | 1.33× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,345.0 | 1,008.3 | 1.33× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,800.0 | 8,800.0 | 1.34× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 350.0 | 1.34× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,500.0 | 9,300.0 | 1.34× faster |
| Arguments: empty like shape | 8 × 3, float64 | 330.0 | 245.0 | 1.35× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 230.0 | 1.35× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,370.0 | 20,240.0 | 1.35× faster |
| unique | 1,024 elements | 8,157.0 | 6,032.0 | 1.35× faster |
| Arguments: fromiter count | 512 Python integers | 6,950.0 | 5,130.0 | 1.35× faster |
| integer multiply | 1,024 elements, int64 | 616.6 | 454.5 | 1.36× faster |
| divmod | 1,024 elements | 5,202.6 | 3,834.8 | 1.36× faster |
| Arguments: astype dtype | 512 × 3, float64 | 570.0 | 420.0 | 1.36× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,200.0 | 1,620.0 | 1.36× faster |
| integer power | 1,024 elements, int64 | 1,547.8 | 1,139.7 | 1.36× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 699.5 | 1.36× faster |
| hypot | 1,024 elements | 4,410.0 | 3,246.0 | 1.36× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,525.0 | 20,250.0 | 1.36× faster |
| Array method: ravel | 1,024 elements | 120.9 | 88.8 | 1.36× faster |
| imag | 1,024 elements | 308.5 | 226.5 | 1.36× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 995.0 | 730.0 | 1.36× faster |
| Array method: ravel | 3 elements | 122.4 | 89.8 | 1.36× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,570.0 | 20,210.0 | 1.36× faster |
| logical xor | 1,024 elements | 866.7 | 635.2 | 1.36× faster |
| integer operator.multiply | 1,024 elements, int64 | 651.5 | 475.7 | 1.37× faster |
| integer pow | 1,024 elements, int64 | 1,558.2 | 1,136.2 | 1.37× faster |
| Array method: copy | 1,024 elements | 314.3 | 229.1 | 1.37× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,750.0 | 20,220.0 | 1.37× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,970.0 | 3,620.0 | 1.37× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 550.0 | 400.0 | 1.38× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 2,100.0 | 1.38× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 2,100.0 | 1.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,100.0 | 1.38× faster |
| Output reuse: invert | 8 × 3, int64 | 290.0 | 210.0 | 1.38× faster |
| minimum | 1,024 elements | 442.4 | 318.6 | 1.39× faster |
| concatenate | 1,024 elements | 748.5 | 538.0 | 1.39× faster |
| Array method: flatten | 1,024 elements | 316.3 | 227.3 | 1.39× faster |
| Arguments: bincount weights | 8 elements | 390.0 | 280.0 | 1.39× faster |
| maximum | 1,024 elements | 469.7 | 336.8 | 1.39× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| Arguments: empty like shape | 512 × 3, float64 | 350.0 | 250.0 | 1.40× faster |
| integer greater | 1,024 elements, int64 | 399.2 | 285.0 | 1.40× faster |
| atleast 1d | 3 elements | 202.5 | 144.5 | 1.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 6,700.0 | 1.40× faster |
| count nonzero | 1,024 elements | 506.5 | 360.5 | 1.40× faster |
| where(condition): 1d | 8 elements | 310.0 | 220.0 | 1.41× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 220.0 | 1.41× faster |
| Output reuse: logical not | 8 × 3, float64 | 310.0 | 220.0 | 1.41× faster |
| integer divmod | 1,024 elements, int64 | 1,883.0 | 1,335.7 | 1.41× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,854.2 | 2,022.1 | 1.41× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,600.0 | 6,800.0 | 1.41× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,850.0 | 5,560.0 | 1.41× faster |
| atleast 1d | 1,024 elements | 202.0 | 143.0 | 1.41× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 2,900.0 | 1.41× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,230.0 | 870.0 | 1.41× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,050.0 | 7,800.0 | 1.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 850.0 | 600.0 | 1.42× faster |
| Output reuse: add | 512 × 3, float64 | 640.0 | 450.0 | 1.42× faster |
| integer remainder | 1,024 elements, int64 | 1,615.1 | 1,134.6 | 1.42× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 330.0 | 1.42× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,040.0 | 730.0 | 1.42× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,100.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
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
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 1,750.0 | 1.43× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,050.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 700.0 | 490.0 | 1.43× faster |
| bincount | 3 elements | 251.0 | 175.5 | 1.43× faster |
| linalg.det | 32 × 32 | 6,540.1 | 4,554.7 | 1.44× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,930.0 | 2,040.0 | 1.44× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 800.0 | 1.44× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 800.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 800.0 | 1.44× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 250.0 | 1.44× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,200.0 | 3,600.0 | 1.44× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 3,600.0 | 1.44× faster |
| integer less | 1,024 elements, int64 | 394.5 | 273.0 | 1.45× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 695.0 | 480.0 | 1.45× faster |
| integer maximum | 1,024 elements, int64 | 438.7 | 302.0 | 1.45× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,140.0 | 4,910.0 | 1.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 550.0 | 1.45× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 2,200.0 | 1.45× faster |
| sqrt out | 512 elements | 480.0 | 330.0 | 1.45× faster |
| var | 1,024 elements | 5,701.0 | 3,917.5 | 1.46× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,350.0 | 2,300.0 | 1.46× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,950.0 | 8,200.0 | 1.46× faster |
| integer equal | 1,024 elements, int64 | 396.9 | 272.2 | 1.46× faster |
| isfinite | 1,024 elements | 397.0 | 272.0 | 1.46× faster |
| empty like | 1,024 elements | 233.0 | 159.5 | 1.46× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 380.0 | 260.0 | 1.46× faster |
| Arguments: fromiter count | 8 Python integers | 570.0 | 390.0 | 1.46× faster |
| integer minimum | 1,024 elements, int64 | 436.0 | 298.3 | 1.46× faster |
| var | 3 elements | 4,916.5 | 3,358.5 | 1.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 2,800.0 | 1.46× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,050.0 | 1,400.0 | 1.46× faster |
| Output reuse: subtract | 512 × 3, float64 | 645.0 | 440.0 | 1.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,500.0 | 1.47× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 320.0 | 1.47× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,575.0 | 2,430.0 | 1.47× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,060.0 | 720.0 | 1.47× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 3,600.0 | 1.47× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,075.0 | 730.0 | 1.47× faster |
| Array method: reshape | 3 elements | 169.7 | 115.1 | 1.47× faster |
| operator.divmod | 1,024 elements | 2,002.1 | 1,357.3 | 1.48× faster |
| Arguments: bincount weights | 512 elements | 930.0 | 630.0 | 1.48× faster |
| Output reuse: multiply | 512 × 3, float64 | 650.0 | 440.0 | 1.48× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 2,300.0 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,300.0 | 1.48× faster |
| fabs | 3 elements | 231.5 | 156.5 | 1.48× faster |
| Output reuse: arcsin | 8 × 3, float64 | 370.0 | 250.0 | 1.48× faster |
| determinant | 32 × 32 | 6,475.5 | 4,373.9 | 1.48× faster |
| arctan | 1,024 elements | 3,487.5 | 2,354.5 | 1.48× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,150.0 | 8,200.0 | 1.48× faster |
| fmax | 3 elements | 265.5 | 179.0 | 1.48× faster |
| fmin | 3 elements | 268.5 | 181.0 | 1.48× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 3,500.0 | 1.49× faster |
| deg2rad | 3 elements | 224.7 | 151.2 | 1.49× faster |
| less equal | 1,024 elements | 413.5 | 278.0 | 1.49× faster |
| Arguments: take clip | 512 × 3, float64 | 1,860.0 | 1,250.0 | 1.49× faster |
| integer subtract | 1,024 elements, int64 | 479.9 | 322.5 | 1.49× faster |
| integer greater equal | 1,024 elements, int64 | 401.8 | 270.0 | 1.49× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 820.0 | 550.0 | 1.49× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,250.0 | 6,200.0 | 1.49× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,200.0 | 7,500.0 | 1.49× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,000.0 | 3,345.0 | 1.49× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 890.0 | 595.0 | 1.50× faster |
| flip | 1,024 elements | 368.5 | 246.0 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,350.0 | 900.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 6,200.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 260.0 | 1.50× faster |
| trunc | 3 elements | 241.5 | 161.0 | 1.50× faster |
| array | 3 elements | 216.0 | 143.9 | 1.50× faster |
| isnan | 1,024 elements | 408.5 | 272.0 | 1.50× faster |
| equal | 1,024 elements | 405.5 | 269.9 | 1.50× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 820.0 | 545.0 | 1.50× faster |
| random.seed | seed value | 1,432.0 | 951.0 | 1.51× faster |
| float64 | scalar 3 | 123.5 | 82.0 | 1.51× faster |
| less | 1,024 elements | 428.5 | 284.5 | 1.51× faster |
| integer mod | 1,024 elements, int64 | 1,622.2 | 1,077.0 | 1.51× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,070.0 | 4,690.0 | 1.51× faster |
| radians | 3 elements | 216.4 | 143.4 | 1.51× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 830.0 | 550.0 | 1.51× faster |
| bitwise and | 1,024 elements | 458.7 | 303.6 | 1.51× faster |
| greater | 1,024 elements | 411.6 | 272.4 | 1.51× faster |
| Array protocol: unpickle | 3 int64 elements | 2,434.3 | 1,610.4 | 1.51× faster |
| greater equal | 1,024 elements | 429.9 | 284.3 | 1.51× faster |
| vecdot | 1,024 elements | 855.0 | 564.5 | 1.51× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 3,100.0 | 1.52× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 6,200.0 | 1.52× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 310.0 | 1.52× faster |
| float64 | scalar 1,024 | 123.0 | 81.0 | 1.52× faster |
| degrees | 3 elements | 216.9 | 142.7 | 1.52× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,855.0 | 3,850.0 | 1.52× faster |
| Array method: astype | 1,024 elements | 482.7 | 317.4 | 1.52× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,825.0 | 3,830.0 | 1.52× faster |
| Output reuse: divide | 512 × 3, float64 | 700.0 | 460.0 | 1.52× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,650.0 | 1,084.1 | 1.52× faster |
| fromiter | 3 elements | 430.5 | 282.5 | 1.52× faster |
| square | 1,024 elements | 434.5 | 285.0 | 1.52× faster |
| Array method: copy | 3 elements | 173.6 | 113.8 | 1.53× faster |
| Output reuse: maximum | 512 × 3, float64 | 840.0 | 550.0 | 1.53× faster |
| Output reuse: divmod | 8 × 3, float64 | 810.0 | 530.0 | 1.53× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 6,150.0 | 1.53× faster |
| integer less equal | 1,024 elements, int64 | 411.9 | 268.9 | 1.53× faster |
| rad2deg | 3 elements | 228.0 | 148.8 | 1.53× faster |
| fmin | 1,024 elements | 501.5 | 326.5 | 1.54× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| integer operator.greater | 1,024 elements, int64 | 438.8 | 285.2 | 1.54× faster |
| frombuffer.writable | 3 elements | 187.0 | 121.5 | 1.54× faster |
| copysign | 3 elements | 255.0 | 165.5 | 1.54× faster |
| Output reuse: log | 8 × 3, float64 | 370.0 | 240.0 | 1.54× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 494.0 | 320.2 | 1.54× faster |
| square | 3 elements | 240.0 | 155.5 | 1.54× faster |
| bitwise or | 1,024 elements | 470.2 | 304.6 | 1.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 1,100.0 | 1.55× faster |
| frombuffer.writable | 1,024 elements | 188.0 | 121.0 | 1.55× faster |
| trunc | 1,024 elements | 433.5 | 279.0 | 1.55× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,750.0 | 3,050.0 | 1.56× faster |
| floor | 1,024 elements | 384.0 | 246.5 | 1.56× faster |
| integer operator.less | 1,024 elements, int64 | 421.6 | 270.5 | 1.56× faster |
| fmax | 1,024 elements | 510.0 | 327.0 | 1.56× faster |
| bitwise xor | 1,024 elements | 475.0 | 304.2 | 1.56× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,250.0 | 800.0 | 1.56× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,600.0 | 1.56× faster |
| Array method: flatten | 3 elements | 178.5 | 114.2 | 1.56× faster |
| Output reuse: minimum | 512 × 3, float64 | 860.0 | 550.0 | 1.56× faster |
| conjugate | 3 elements | 241.0 | 154.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| Output reuse: rint | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,845.0 | 1,815.0 | 1.57× faster |
| isinf | 1,024 elements | 427.5 | 272.5 | 1.57× faster |
| integer operator.equal | 1,024 elements, int64 | 424.7 | 270.7 | 1.57× faster |
| empty like | 3 elements | 205.0 | 130.5 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 7,700.0 | 1.57× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| random.uniform | 1,024 elements | 4,744.5 | 3,018.5 | 1.57× faster |
| integer operator.less equal | 1,024 elements, int64 | 448.6 | 285.4 | 1.57× faster |
| subtract | 3 elements | 241.0 | 153.3 | 1.57× faster |
| integer operator.negative | 1,024 elements, int64 | 386.2 | 245.5 | 1.57× faster |
| Output reuse: trunc | 8 × 3, float64 | 300.0 | 190.0 | 1.58× faster |
| Output reuse: square | 8 × 3, float64 | 300.0 | 190.0 | 1.58× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 3,100.0 | 1.58× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,250.0 | 790.0 | 1.58× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 600.0 | 1.58× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 950.0 | 600.0 | 1.58× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 6,000.0 | 1.58× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 460.0 | 290.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| signbit | 1,024 elements | 380.5 | 239.5 | 1.59× faster |
| integer divide | 1,024 elements, int64 | 1,240.1 | 780.1 | 1.59× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,200.0 | 1.59× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 219.2 | 137.7 | 1.59× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 270.0 | 1.59× faster |
| log | 1,024 elements | 3,707.5 | 2,327.5 | 1.59× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 590.0 | 1.59× faster |
| iterable | 1,024 elements | 111.0 | 69.5 | 1.60× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,390.0 | 9,620.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,750.0 | 1.60× faster |
| where(condition): 2d | 8 × 2 | 480.0 | 300.0 | 1.60× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,200.0 | 750.0 | 1.60× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,000.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 400.0 | 250.0 | 1.60× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,200.0 | 750.0 | 1.60× faster |
| pow | 3 elements | 276.9 | 173.0 | 1.60× faster |
| fmin.different | 1,024 elements | 469.0 | 293.0 | 1.60× faster |
| around.decimals | 1,024 elements | 2,293.0 | 1,430.0 | 1.60× faster |
| iterable | 3 elements | 111.5 | 69.5 | 1.60× faster |
| flip | 3 elements | 482.5 | 300.5 | 1.61× faster |
| arcsinh | 3 elements | 250.5 | 156.0 | 1.61× faster |
| indices | 32 × 32 | 2,471.5 | 1,537.5 | 1.61× faster |
| Output reuse: round | 512 × 3, float64 | 1,045.0 | 650.0 | 1.61× faster |
| power | 3 elements | 262.6 | 163.3 | 1.61× faster |
| integer operator.subtract | 1,024 elements, int64 | 517.3 | 321.6 | 1.61× faster |
| Output reuse: log2 | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| left shift | 1,024 elements | 520.1 | 323.3 | 1.61× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,800.0 | 1.61× faster |
| Output reuse: positive | 8 × 3, float64 | 290.0 | 180.0 | 1.61× faster |
| Output reuse: isfinite | 8 × 3, float64 | 290.0 | 180.0 | 1.61× faster |
| negative | 1,024 elements | 374.0 | 232.1 | 1.61× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 9,100.0 | 1.62× faster |
| operator.xor | 1,024 elements | 489.3 | 302.4 | 1.62× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,100.0 | 1.62× faster |
| sinh | 3 elements | 252.0 | 155.5 | 1.62× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 508.3 | 313.6 | 1.62× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,784.5 | 11,586.5 | 1.62× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 185.0 | 1.62× faster |
| integer not equal | 1,024 elements, int64 | 435.9 | 268.7 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,300.0 | 800.0 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| rint | 3 elements | 233.5 | 143.5 | 1.63× faster |
| floor divide | 1,024 elements | 4,828.6 | 2,965.4 | 1.63× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,320.0 | 810.0 | 1.63× faster |
| right shift | 1,024 elements | 584.1 | 358.3 | 1.63× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 3,000.0 | 1.63× faster |
| expm1 | 3 elements | 239.5 | 146.5 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 550.0 | 1.64× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 2,200.0 | 1.64× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,800.0 | 7,200.0 | 1.64× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 590.0 | 360.0 | 1.64× faster |
| log10 | 3 elements | 247.5 | 151.0 | 1.64× faster |
| log1p | 1,024 elements | 5,035.0 | 3,069.0 | 1.64× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 6,400.0 | 1.64× faster |
| log1p | 3 elements | 242.0 | 147.5 | 1.64× faster |
| arcsin | 3 elements | 242.0 | 147.5 | 1.64× faster |
| multiply | 3 elements | 254.2 | 154.8 | 1.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 2,800.0 | 1.64× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 700.0 | 1.64× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 700.0 | 1.64× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 700.0 | 1.64× faster |
| arctan | 3 elements | 235.5 | 143.0 | 1.65× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,920.0 | 4,200.0 | 1.65× faster |
| 2D vector addition | pre-existing rows | 264.9 | 160.7 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 2,000.0 | 1.65× faster |
| add | 3 elements | 255.4 | 154.6 | 1.65× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 690.0 | 1.65× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 2,300.0 | 1.65× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 2,300.0 | 1.65× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 230.0 | 1.65× faster |
| Output reuse: prod | 512 × 3, float64 | 4,300.0 | 2,600.0 | 1.65× faster |
| mod | 3 elements | 254.4 | 153.7 | 1.66× faster |
| Output reuse: abs | 512 × 3, float64 | 480.0 | 290.0 | 1.66× faster |
| integer add | 1,024 elements, int64 | 468.5 | 283.0 | 1.66× faster |
| remainder | 3 elements | 254.0 | 153.1 | 1.66× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,340.0 | 4,420.0 | 1.66× faster |
| fmin.different | 3 elements | 239.0 | 143.5 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 6,300.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| Arguments: transpose axes | 8 × 3, float64 | 450.0 | 270.0 | 1.67× faster |
| take | 1,024 elements | 1,435.5 | 859.5 | 1.67× faster |
| operator.left shift | 1,024 elements | 560.1 | 335.1 | 1.67× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,540.0 | 6,300.0 | 1.67× faster |
| imag | 3 elements | 210.0 | 125.5 | 1.67× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,490.0 | 890.0 | 1.67× faster |
| exp | 3 elements | 237.0 | 141.5 | 1.67× faster |
| Arguments: take clip | 8 × 3, float64 | 840.0 | 500.0 | 1.68× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,309.1 | 779.1 | 1.68× faster |
| Output reuse: invert | 512 × 3, int64 | 605.0 | 360.0 | 1.68× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,550.0 | 920.0 | 1.68× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 5,400.0 | 1.69× faster |
| Array method: all | 1,024 elements | 789.9 | 468.4 | 1.69× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,350.0 | 800.0 | 1.69× faster |
| ceil | 1,024 elements | 380.3 | 225.3 | 1.69× faster |
| arcsinh | 1,024 elements | 6,972.0 | 4,129.5 | 1.69× faster |
| integer operator.greater equal | 1,024 elements, int64 | 460.7 | 272.8 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,550.0 | 2,100.0 | 1.69× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,300.0 | 1.69× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.0 | 3,120.0 | 1.69× faster |
| log2 | 3 elements | 240.5 | 142.0 | 1.69× faster |
| Output reuse: sign | 8 × 3, float64 | 305.0 | 180.0 | 1.69× faster |
| integer operator.not equal | 1,024 elements, int64 | 462.0 | 272.2 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 850.0 | 500.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 850.0 | 500.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 850.0 | 500.0 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| copy | 1,024 elements | 474.5 | 279.0 | 1.70× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.0 | 335.0 | 1.70× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 630.0 | 370.0 | 1.70× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,900.0 | 6,400.0 | 1.70× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,400.0 | 1.70× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,750.0 | 2,200.0 | 1.70× faster |
| log | 3 elements | 240.5 | 141.0 | 1.71× faster |
| Output reuse: sqrt | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| Output reuse: isinf | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| atleast 2d | 1,024 elements | 369.5 | 216.5 | 1.71× faster |
| 3D vector subtraction | pre-existing rows | 281.3 | 164.8 | 1.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,050.0 | 1,200.0 | 1.71× faster |
| not equal | 1,024 elements | 462.8 | 270.6 | 1.71× faster |
| log2 | 1,024 elements | 3,683.5 | 2,152.5 | 1.71× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 890.0 | 520.0 | 1.71× faster |
| bincount | 1,024 elements | 1,256.5 | 733.0 | 1.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| mod | 1,024 elements | 4,873.8 | 2,836.7 | 1.72× faster |
| Output reuse: negative | 512 × 3, float64 | 490.0 | 285.0 | 1.72× faster |
| array split | 1,024 elements | 4,444.0 | 2,582.5 | 1.72× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,400.0 | 1.72× faster |
| operator.right shift | 1,024 elements | 577.4 | 334.3 | 1.73× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 2,200.0 | 1.73× faster |
| Output reuse: tan | 8 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,920.0 | 1,109.9 | 1.73× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 6,700.0 | 1.73× faster |
| Output reuse: conjugate | 8 × 3, float64 | 295.0 | 170.0 | 1.74× faster |
| 2D vector subtraction | pre-existing rows | 265.8 | 153.1 | 1.74× faster |
| signbit | 3 elements | 235.5 | 135.5 | 1.74× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 400.0 | 230.0 | 1.74× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,360.0 | 4,230.0 | 1.74× faster |
| arctan2 | 3 elements | 256.8 | 147.4 | 1.74× faster |
| diagonal | 1 × 3 | 496.0 | 283.5 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,050.0 | 600.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,450.0 | 1,400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,250.0 | 3,000.0 | 1.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| Output reuse: log10 | 8 × 3, float64 | 420.0 | 240.0 | 1.75× faster |
| logical and | 1,024 elements | 757.6 | 432.8 | 1.75× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.0 | 2,630.0 | 1.75× faster |
| true divide | 3 elements | 236.0 | 134.4 | 1.76× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 510.0 | 290.0 | 1.76× faster |
| rint | 1,024 elements | 439.0 | 249.5 | 1.76× faster |
| Output reuse: power | 8 × 3, float64 | 590.0 | 335.0 | 1.76× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 2,100.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 2,100.0 | 1.76× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,220.0 | 3,530.0 | 1.76× faster |
| remainder | 1,024 elements | 5,142.9 | 2,918.3 | 1.76× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,780.0 | 16,314.9 | 1.76× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 1,700.0 | 1.76× faster |
| Output reuse: signbit | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: less | 512 × 3, float64 | 600.0 | 340.0 | 1.76× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,605.5 | 11,090.0 | 1.77× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 650.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,150.0 | 650.0 | 1.77× faster |
| divide | 3 elements | 249.5 | 141.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 2,200.0 | 1.77× faster |
| Output reuse: arccos | 8 × 3, float64 | 390.0 | 220.0 | 1.77× faster |
| prod | 1,024 elements | 2,267.5 | 1,277.0 | 1.78× faster |
| diagonal | 32 × 32 | 502.0 | 282.5 | 1.78× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| sin out | 8 elements | 320.0 | 180.0 | 1.78× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 450.0 | 1.78× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 315.0 | 1.78× faster |
| integer operator.add | 1,024 elements, int64 | 508.2 | 285.4 | 1.78× faster |
| isinf | 3 elements | 245.0 | 137.5 | 1.78× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,100.0 | 2,300.0 | 1.78× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 280.0 | 1.79× faster |
| Output reuse: greater equal | 512 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| Array method: astype | 3 elements | 223.2 | 124.8 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,900.0 | 1.79× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,570.0 | 3,110.0 | 1.79× faster |
| Arguments: take wrap | 8 × 3, float64 | 860.0 | 480.0 | 1.79× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,500.0 | 5,300.0 | 1.79× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 2,900.0 | 1.79× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,300.0 | 6,300.0 | 1.79× faster |
| 3D vector component-wise multiplication | pre-existing rows | 278.2 | 154.9 | 1.80× faster |
| arcsin | 1,024 elements | 4,112.5 | 2,287.5 | 1.80× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,700.0 | 5,950.0 | 1.80× faster |
| isfinite | 3 elements | 246.5 | 137.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| Arguments: astype dtype | 8 × 3, float64 | 270.0 | 150.0 | 1.80× faster |
| arange | 3 elements | 271.4 | 150.6 | 1.80× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,650.0 | 5,900.0 | 1.81× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,300.0 | 5,700.0 | 1.81× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,300.0 | 6,250.0 | 1.81× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,200.3 | 2,322.0 | 1.81× faster |
| Output reuse: cos | 8 × 3, float64 | 380.0 | 210.0 | 1.81× faster |
| isnan | 3 elements | 247.0 | 136.5 | 1.81× faster |
| logical or | 1,024 elements | 793.4 | 438.4 | 1.81× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,300.0 | 1.81× faster |
| absolute | 1,024 elements | 373.7 | 206.3 | 1.81× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,600.0 | 1.81× faster |
| sqrt out | 8 elements | 290.0 | 160.0 | 1.81× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,600.0 | 1.81× faster |
| integer floor divide | 3 elements, int64 | 238.6 | 131.6 | 1.81× faster |
| tan | 3 elements | 218.3 | 120.4 | 1.81× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,800.0 | 6,500.0 | 1.82× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,900.0 | 6,000.0 | 1.82× faster |
| abs | 1,024 elements | 374.5 | 206.1 | 1.82× faster |
| right shift | 3 elements | 240.9 | 132.5 | 1.82× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 400.0 | 220.0 | 1.82× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 165.0 | 1.82× faster |
| Output reuse: equal | 512 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| Output reuse: less equal | 512 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| Output reuse: greater | 512 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| 3D vector addition | pre-existing rows | 279.0 | 153.3 | 1.82× faster |
| copy | 3 elements | 309.5 | 170.0 | 1.82× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 30,955.0 | 17,000.0 | 1.82× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,200.0 | 6,700.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 2,800.0 | 1.82× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 510.0 | 280.0 | 1.82× faster |
| frombuffer | 1,024 elements | 219.5 | 120.5 | 1.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,700.0 | 1.82× faster |
| Output reuse: floor | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: fabs | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| operator.divmod | 3 elements | 565.8 | 310.2 | 1.82× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 6,300.0 | 1.83× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,200.0 | 2,300.0 | 1.83× faster |
| atleast 2d | 3 elements | 378.0 | 207.0 | 1.83× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 2,900.0 | 1.83× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 2,900.0 | 1.83× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,300.0 | 1.83× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,300.0 | 1.83× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,000.0 | 6,000.0 | 1.83× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,000.0 | 6,000.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,200.0 | 6,100.0 | 1.84× faster |
| logical xor | 3 elements | 249.0 | 135.5 | 1.84× faster |
| integer power | 3 elements, int64 | 239.5 | 130.3 | 1.84× faster |
| split | 1,024 elements | 4,925.5 | 2,679.0 | 1.84× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 6,200.0 | 1.84× faster |
| integer divmod | 3 elements, int64 | 536.6 | 291.1 | 1.84× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 650.0 | 1.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,350.0 | 1.85× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,150.0 | 1,700.0 | 1.85× faster |
| ndim | 3 elements | 159.5 | 86.0 | 1.85× faster |
| integer true divide | 1,024 elements, int64 | 1,229.9 | 662.6 | 1.86× faster |
| integer negative | 1,024 elements, int64 | 397.6 | 214.2 | 1.86× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 700.0 | 1.86× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 210.0 | 1.86× faster |
| Output reuse: floor divide | 8 × 3, float64 | 520.0 | 280.0 | 1.86× faster |
| Arguments: unique options | 512 elements | 16,490.0 | 8,870.0 | 1.86× faster |
| column stack | 1,024 elements | 1,750.5 | 941.0 | 1.86× faster |
| Output reuse: tan | 512 × 3, float64 | 5,830.0 | 3,130.0 | 1.86× faster |
| interp.periodic | 1,024 elements | 24,846.0 | 13,330.0 | 1.86× faster |
| frombuffer | 3 elements | 223.0 | 119.5 | 1.87× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,200.0 | 6,000.0 | 1.87× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,650.0 | 5,700.0 | 1.87× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,420.0 | 760.0 | 1.87× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 860.0 | 460.0 | 1.87× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,600.0 | 6,200.0 | 1.87× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,600.0 | 6,200.0 | 1.87× faster |
| floor | 3 elements | 215.3 | 115.0 | 1.87× faster |
| Arguments: tobytes order | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| invert | 1,024 elements | 447.8 | 238.8 | 1.88× faster |
| floor divide | 3 elements | 269.0 | 143.3 | 1.88× faster |
| exp | 1,024 elements | 3,213.5 | 1,710.0 | 1.88× faster |
| logical or | 3 elements | 249.3 | 132.6 | 1.88× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,700.0 | 1.88× faster |
| Output reuse: ceil | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 1,750.0 | 1.89× faster |
| ceil | 3 elements | 218.0 | 115.5 | 1.89× faster |
| ndim | 1,024 elements | 160.5 | 85.0 | 1.89× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 870.0 | 460.0 | 1.89× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,230.0 | 650.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| Output reuse: take | 8 × 3, float64 | 1,175.0 | 620.0 | 1.90× faster |
| array split | 3 elements | 3,847.0 | 2,025.5 | 1.90× faster |
| logical not | 1,024 elements | 684.9 | 360.6 | 1.90× faster |
| Output reuse: any | 512 × 3, float64 | 5,085.0 | 2,670.0 | 1.90× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,190.0 | 14,795.0 | 1.91× faster |
| bitwise or | 3 elements | 240.5 | 126.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| iscomplexobj | 1,024 elements | 197.0 | 103.0 | 1.91× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,150.0 | 600.0 | 1.92× faster |
| Output reuse: sinh | 8 × 3, float64 | 460.0 | 240.0 | 1.92× faster |
| round.decimals | 1,024 elements | 2,762.5 | 1,441.0 | 1.92× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,250.0 | 1.92× faster |
| bitwise xor | 3 elements | 239.3 | 124.6 | 1.92× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 260.0 | 1.92× faster |
| 2D vector component-wise multiplication | pre-existing rows | 297.1 | 154.4 | 1.92× faster |
| squeeze | 1 × 16 × 64 | 232.0 | 120.5 | 1.93× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,350.0 | 1.93× faster |
| Output reuse: take | 512 × 3, float64 | 2,080.0 | 1,080.0 | 1.93× faster |
| integer abs | 1,024 elements, int64 | 444.3 | 230.5 | 1.93× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| Output reuse: vecdot | 8 × 3, float64 | 560.0 | 290.0 | 1.93× faster |
| arccos | 3 elements | 219.7 | 113.7 | 1.93× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 600.0 | 310.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,600.0 | 1.94× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,290.0 | 1,180.0 | 1.94× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 5,700.0 | 1.95× faster |
| integer pow | 3 elements, int64 | 240.7 | 123.6 | 1.95× faster |
| integer not equal | 3 elements, int64 | 242.9 | 124.5 | 1.95× faster |
| Output reuse: fmax | 512 × 3, float64 | 840.0 | 430.0 | 1.95× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,525.0 | 780.0 | 1.96× faster |
| Output reuse: all | 512 × 3, float64 | 5,810.0 | 2,970.0 | 1.96× faster |
| 2D vector component-wise division | pre-existing rows | 265.8 | 135.6 | 1.96× faster |
| integer greater | 3 elements, int64 | 242.7 | 123.8 | 1.96× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,100.0 | 7,700.0 | 1.96× faster |
| Output reuse: remainder | 8 × 3, float64 | 510.0 | 260.0 | 1.96× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,750.0 | 1,400.0 | 1.96× faster |
| unravel index | 3 elements | 530.5 | 270.0 | 1.96× faster |
| bitwise invert | 3 elements | 213.1 | 108.4 | 1.97× faster |
| hypot | 3 elements | 250.2 | 127.2 | 1.97× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,000.0 | 6,100.0 | 1.97× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 6,300.0 | 1.97× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,150.0 | 1,600.0 | 1.97× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,150.0 | 1,600.0 | 1.97× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,150.0 | 1,600.0 | 1.97× faster |
| Output reuse: not equal | 512 × 3, float64 | 650.0 | 330.0 | 1.97× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,785.0 | 8,510.0 | 1.97× faster |
| Output reuse: fmin | 512 × 3, float64 | 850.0 | 430.0 | 1.98× faster |
| integer negative | 3 elements, int64 | 216.3 | 109.3 | 1.98× faster |
| integer greater equal | 3 elements, int64 | 255.3 | 129.0 | 1.98× faster |
| Output reuse: clip | 512 × 3, float64 | 1,920.0 | 970.0 | 1.98× faster |
| normalize | 1,024 elements | 1,866.7 | 942.4 | 1.98× faster |
| left shift | 3 elements | 248.5 | 125.3 | 1.98× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,825.0 | 920.0 | 1.98× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,379.9 | 14,770.0 | 1.99× faster |
| minimum | 3 elements | 248.4 | 124.7 | 1.99× faster |
| integer less equal | 3 elements, int64 | 260.4 | 130.7 | 1.99× faster |
| integer absolute | 1,024 elements, int64 | 436.7 | 219.1 | 1.99× faster |
| equal | 3 elements | 246.5 | 123.6 | 1.99× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,200.0 | 6,100.0 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,600.0 | 5,800.0 | 2.00× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,800.0 | 6,400.0 | 2.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,350.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,100.0 | 550.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 900.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Output reuse: fmax | 8 × 3, float64 | 440.0 | 220.0 | 2.00× faster |
| Output reuse: fmin | 8 × 3, float64 | 440.0 | 220.0 | 2.00× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 250.0 | 2.00× faster |
| logical and | 3 elements | 251.8 | 125.8 | 2.00× faster |
| sin | 3 elements | 230.1 | 114.3 | 2.01× faster |
| maximum | 3 elements | 265.8 | 132.0 | 2.01× faster |
| integer positive | 3 elements, int64 | 216.5 | 107.5 | 2.01× faster |
| cos | 3 elements | 230.2 | 114.2 | 2.02× faster |
| 3D vector component-wise division | pre-existing rows | 260.8 | 129.3 | 2.02× faster |
| integer less | 3 elements, int64 | 252.4 | 125.1 | 2.02× faster |
| linalg.norm | 1,024 elements | 1,256.9 | 622.6 | 2.02× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,300.0 | 2.02× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 379.0 | 187.5 | 2.02× faster |
| integer positive | 1,024 elements, int64 | 441.9 | 218.5 | 2.02× faster |
| not equal | 3 elements | 251.4 | 124.2 | 2.02× faster |
| greater equal | 3 elements | 252.9 | 124.8 | 2.03× faster |
| integer equal | 3 elements, int64 | 254.2 | 125.4 | 2.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 10,200.0 | 2.03× faster |
| integer remainder | 3 elements, int64 | 244.3 | 120.3 | 2.03× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,240.0 | 610.0 | 2.03× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,835.0 | 2,870.0 | 2.03× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,850.0 | 1,400.0 | 2.04× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,850.0 | 1,400.0 | 2.04× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,400.0 | 2.04× faster |
| bitwise and | 3 elements | 255.2 | 125.3 | 2.04× faster |
| integer multiply | 3 elements, int64 | 252.8 | 124.0 | 2.04× faster |
| sign | 3 elements | 219.8 | 107.5 | 2.04× faster |
| Output reuse: amax | 512 × 3, float64 | 8,480.0 | 4,140.0 | 2.05× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,300.0 | 6,000.0 | 2.05× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| Output reuse: right shift | 512 × 3, int64 | 820.0 | 400.0 | 2.05× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 5,900.0 | 2.05× faster |
| expm1 | 1,024 elements | 3,871.0 | 1,886.5 | 2.05× faster |
| integer add | 3 elements, int64 | 243.8 | 118.7 | 2.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,350.0 | 6,000.0 | 2.06× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,950.0 | 5,800.0 | 2.06× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,600.0 | 6,600.0 | 2.06× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,300.0 | 1,600.0 | 2.06× faster |
| Output reuse: left shift | 512 × 3, int64 | 825.0 | 400.0 | 2.06× faster |
| logical not | 3 elements | 234.9 | 113.8 | 2.06× faster |
| tan | 1,024 elements | 4,365.2 | 2,114.1 | 2.06× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,600.0 | 14,809.9 | 2.07× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| Array protocol: pickle | 3 int64 elements | 4,059.9 | 1,962.8 | 2.07× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,000.0 | 5,800.0 | 2.07× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,470.0 | 710.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| integer absolute | 3 elements, int64 | 225.5 | 108.8 | 2.07× faster |
| copysign | 1,024 elements | 755.5 | 364.5 | 2.07× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,350.0 | 2.07× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,350.0 | 2.07× faster |
| sqrt | 3 elements | 225.9 | 108.8 | 2.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,350.0 | 650.0 | 2.08× faster |
| operator.left shift | 3 elements | 269.4 | 129.7 | 2.08× faster |
| less equal | 3 elements | 260.1 | 124.9 | 2.08× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,250.0 | 600.0 | 2.08× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| split | 3 elements | 4,416.5 | 2,119.5 | 2.08× faster |
| integer operator.not equal | 3 elements, int64 | 263.9 | 126.6 | 2.08× faster |
| integer maximum | 3 elements, int64 | 241.1 | 115.6 | 2.09× faster |
| integer operator.positive | 3 elements, int64 | 230.7 | 110.6 | 2.09× faster |
| invert | 3 elements | 224.9 | 107.8 | 2.09× faster |
| integer subtract | 3 elements, int64 | 246.4 | 118.0 | 2.09× faster |
| bitwise not | 3 elements | 225.0 | 107.7 | 2.09× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,750.0 | 6,100.0 | 2.09× faster |
| integer minimum | 3 elements, int64 | 239.8 | 114.7 | 2.09× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,900.0 | 3,300.0 | 2.09× faster |
| less | 3 elements | 261.5 | 125.0 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,400.0 | 2,100.0 | 2.10× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 2,100.0 | 2.10× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 440.0 | 210.0 | 2.10× faster |
| positive | 3 elements | 226.6 | 108.0 | 2.10× faster |
| operator.floordiv | 3 elements | 265.4 | 126.4 | 2.10× faster |
| in-place left shift | 1,024 elements | 1,050.0 | 500.0 | 2.10× faster |
| integer operator.power | 3 elements, int64 | 273.3 | 130.0 | 2.10× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 32,720.0 | 15,560.0 | 2.10× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 2,800.0 | 2.11× faster |
| integer operator.equal | 3 elements, int64 | 265.2 | 125.8 | 2.11× faster |
| iscomplex | 1,024 elements | 463.0 | 219.5 | 2.11× faster |
| greater | 3 elements | 264.5 | 124.8 | 2.12× faster |
| integer operator.bitwise or | 3 elements, int64 | 264.6 | 124.7 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 850.0 | 400.0 | 2.12× faster |
| in-place right shift | 3 elements | 850.0 | 400.0 | 2.12× faster |
| integer abs | 3 elements, int64 | 223.2 | 105.0 | 2.13× faster |
| integer operator.greater | 3 elements, int64 | 264.9 | 124.5 | 2.13× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,900.0 | 2,300.0 | 2.13× faster |
| column stack | 3 elements | 1,133.5 | 531.5 | 2.13× faster |
| integer mod | 3 elements, int64 | 258.4 | 120.9 | 2.14× faster |
| isscalar | 1,024 elements | 533.5 | 249.5 | 2.14× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,000.0 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,400.0 | 2.14× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,030.0 | 480.0 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,350.0 | 2.15× faster |
| Output reuse: divide | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,120.0 | 520.0 | 2.15× faster |
| integer operator.negative | 3 elements, int64 | 233.5 | 108.4 | 2.15× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,035.0 | 480.0 | 2.16× faster |
| bitwise not | 1,024 elements | 451.6 | 209.4 | 2.16× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 410.0 | 190.0 | 2.16× faster |
| 3D vector absolute value | pre-existing rows | 232.0 | 107.5 | 2.16× faster |
| isscalar | 3 elements | 531.0 | 246.0 | 2.16× faster |
| integer operator.invert | 3 elements, int64 | 230.7 | 106.7 | 2.16× faster |
| operator.xor | 3 elements | 270.6 | 125.1 | 2.16× faster |
| absolute | 3 elements | 220.9 | 102.1 | 2.16× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,850.0 | 4,550.0 | 2.16× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| integer operator.less equal | 3 elements, int64 | 271.3 | 125.2 | 2.17× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,700.0 | 2.18× faster |
| vstack | 1,024 elements | 1,685.5 | 773.5 | 2.18× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,050.0 | 5,070.0 | 2.18× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 2,200.0 | 2.18× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,800.0 | 2,200.0 | 2.18× faster |
| integer operator.less | 3 elements, int64 | 274.7 | 125.7 | 2.19× faster |
| integer operator.subtract | 3 elements, int64 | 268.7 | 122.9 | 2.19× faster |
| 2D vector absolute value | pre-existing rows | 233.8 | 106.9 | 2.19× faster |
| integer operator.invert | 1,024 elements, int64 | 453.4 | 207.2 | 2.19× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,300.0 | 2.19× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,300.0 | 2.19× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,300.0 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,100.0 | 4,600.0 | 2.20× faster |
| iscomplexobj | 3 elements | 224.0 | 102.0 | 2.20× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 6,100.0 | 2.20× faster |
| abs | 3 elements | 233.5 | 106.2 | 2.20× faster |
| size | 3 elements | 199.0 | 90.5 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: add | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| integer operator.positive | 1,024 elements, int64 | 481.3 | 218.4 | 2.20× faster |
| iscomplex | 3 elements | 410.0 | 186.0 | 2.20× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,850.0 | 2,200.0 | 2.20× faster |
| size | 1,024 elements | 198.5 | 90.0 | 2.21× faster |
| eye | 32 × 32 | 1,011.0 | 457.5 | 2.21× faster |
| integer operator.bitwise and | 3 elements, int64 | 279.5 | 126.4 | 2.21× faster |
| negative | 3 elements | 229.4 | 103.7 | 2.21× faster |
| integer operator.absolute | 1,024 elements, int64 | 454.4 | 205.4 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,400.0 | 4,700.0 | 2.21× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| Output reuse: hypot | 8 × 3, float64 | 510.0 | 230.0 | 2.22× faster |
| arccos | 1,024 elements | 4,280.9 | 1,925.5 | 2.22× faster |
| Output reuse: minimum | 8 × 3, float64 | 445.0 | 200.0 | 2.23× faster |
| nonzero | 3 elements | 412.0 | 185.0 | 2.23× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 2,200.0 | 2.23× faster |
| full | 1,024 elements | 742.0 | 333.0 | 2.23× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| integer operator.greater equal | 3 elements, int64 | 279.3 | 125.2 | 2.23× faster |
| Arguments: prod dtype | 512 × 3, float64 | 6,675.0 | 2,990.0 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,400.0 | 4,650.0 | 2.24× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,230.0 | 7,255.0 | 2.24× faster |
| operator.right shift | 3 elements | 283.1 | 125.9 | 2.25× faster |
| diag | 32 elements | 1,031.0 | 458.5 | 2.25× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,800.0 | 4,800.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,150.0 | 1,400.0 | 2.25× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| real | 3 elements | 157.5 | 70.0 | 2.25× faster |
| bitwise invert | 1,024 elements | 470.4 | 208.9 | 2.25× faster |
| real | 1,024 elements | 156.5 | 69.5 | 2.25× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,770.0 | 1,230.0 | 2.25× faster |
| integer operator.absolute | 3 elements, int64 | 231.6 | 102.4 | 2.26× faster |
| Output reuse: copysign | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 9,300.0 | 2.27× faster |
| Array method: min | 1,024 elements | 488.9 | 215.4 | 2.27× faster |
| integer operator.add | 3 elements, int64 | 264.9 | 116.5 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.0 | 4,300.0 | 2.28× faster |
| Arguments: index range | 512 × 3, float64 | 17,060.0 | 7,470.0 | 2.28× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| Output reuse: subtract | 8 × 3, float64 | 435.0 | 190.0 | 2.29× faster |
| Output reuse: cos | 512 × 3, float64 | 5,530.0 | 2,410.0 | 2.29× faster |
| Output reuse: stack | 512 × 3, float64 | 4,995.0 | 2,175.0 | 2.30× faster |
| integer operator.remainder | 3 elements, int64 | 270.9 | 117.9 | 2.30× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| unravel index | 1,024 elements | 1,824.0 | 792.0 | 2.30× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,050.0 | 4,350.0 | 2.31× faster |
| Array method: max | 1,024 elements | 470.8 | 203.7 | 2.31× faster |
| Output reuse: multiply | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: maximum | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| integer operator.multiply | 3 elements, int64 | 270.7 | 116.8 | 2.32× faster |
| repeat | 1,024 elements | 1,865.5 | 803.0 | 2.32× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 8,300.0 | 2.33× faster |
| 3D vector unary plus | pre-existing rows | 243.6 | 104.7 | 2.33× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,350.0 | 5,300.0 | 2.33× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,000.0 | 3,000.0 | 2.33× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,050.0 | 450.0 | 2.33× faster |
| around.decimals | 3 elements | 1,600.0 | 683.0 | 2.34× faster |
| Output reuse: round | 8 × 3, float64 | 750.0 | 320.0 | 2.34× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,100.0 | 4,300.0 | 2.35× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,700.0 | 2,000.0 | 2.35× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,700.0 | 2,000.0 | 2.35× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,350.0 | 1,000.0 | 2.35× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D vector unary plus | pre-existing rows | 247.0 | 104.6 | 2.36× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,440.0 | 2,720.0 | 2.37× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 1,900.0 | 2.37× faster |
| Output reuse: equal | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| 2D vector negation | pre-existing rows | 236.8 | 99.9 | 2.37× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,550.0 | 2.39× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,100.0 | 460.0 | 2.39× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,890.0 | 790.0 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,550.0 | 1,900.0 | 2.39× faster |
| log10 | 1,024 elements | 5,365.0 | 2,238.5 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 750.0 | 2.40× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,890.0 | 3,285.0 | 2.40× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,130.0 | 470.0 | 2.40× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,300.0 | 5,100.0 | 2.41× faster |
| result type | 3 elements | 164.4 | 68.1 | 2.41× faster |
| round.decimals | 3 elements | 1,662.5 | 688.0 | 2.42× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 950.0 | 2.42× faster |
| Arguments: tobytes order | 512 × 3, float64 | 800.0 | 330.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| eye | 2 × 2 | 748.0 | 307.5 | 2.43× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,900.0 | 5,300.0 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| vstack | 3 elements | 1,344.0 | 550.5 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,350.0 | 2.44× faster |
| Output reuse: less | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: greater | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 7,800.0 | 2.45× faster |
| Arguments: unique equal nan | 512 elements | 6,930.0 | 2,830.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,950.0 | 1,200.0 | 2.46× faster |
| ones | 1,024 elements | 768.7 | 312.5 | 2.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,045.0 | 830.0 | 2.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,450.0 | 1,400.0 | 2.46× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,440.0 | 990.0 | 2.46× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,110.0 | 450.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,950.0 | 1,600.0 | 2.47× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,600.0 | 5,100.0 | 2.47× faster |
| conjugate | 1,024 elements | 679.0 | 274.5 | 2.47× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,660.0 | 3,095.0 | 2.47× faster |
| cos | 1,024 elements | 4,239.4 | 1,712.3 | 2.48× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,900.0 | 4,800.0 | 2.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,200.0 | 2,900.0 | 2.48× faster |
| 3D vector negation | pre-existing rows | 250.6 | 100.9 | 2.48× faster |
| random.rand | 3 elements | 432.5 | 174.0 | 2.49× faster |
| searchsorted | 1,024 elements | 9,321.0 | 3,744.5 | 2.49× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,700.0 | 5,100.0 | 2.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,750.0 | 1,100.0 | 2.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,250.0 | 900.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| Output reuse: not equal | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| Array method: prod | 3 elements | 433.0 | 173.0 | 2.50× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,730.0 | 690.0 | 2.51× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,360.0 | 540.0 | 2.52× faster |
| result type | 1,024 elements | 171.8 | 68.2 | 2.52× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 4,200.0 | 2.52× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,400.0 | 4,900.0 | 2.53× faster |
| sin | 1,024 elements | 4,023.6 | 1,589.8 | 2.53× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,050.0 | 5,149.5 | 2.53× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,300.0 | 2.54× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,930.0 | 760.0 | 2.54× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,550.0 | 610.0 | 2.54× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,100.0 | 2,400.0 | 2.54× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 2,400.0 | 2.54× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| where(condition): 2d | 512 × 2 | 4,140.0 | 1,625.0 | 2.55× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,760.0 | 690.0 | 2.55× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 4,150.0 | 2.55× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,755.0 | 1,470.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,800.0 | 5,000.0 | 2.56× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,050.0 | 410.0 | 2.56× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,050.0 | 800.0 | 2.56× faster |
| full like | 1,024 elements | 965.5 | 376.0 | 2.57× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,570.0 | 1,390.0 | 2.57× faster |
| sort | 3 elements, non-monotonic | 584.5 | 227.5 | 2.57× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 17,000.0 | 6,600.0 | 2.58× faster |
| positive | 1,024 elements | 612.1 | 236.5 | 2.59× faster |
| Output reuse: greater equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| bool | scalar 1,024 | 182.5 | 70.5 | 2.59× faster |
| reshape | 1,024 elements | 503.5 | 194.5 | 2.59× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,850.0 | 1,100.0 | 2.59× faster |
| bool | scalar 3 | 184.0 | 71.0 | 2.59× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,750.0 | 3,760.0 | 2.59× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| sinh | 1,024 elements | 6,474.5 | 2,489.0 | 2.60× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 2,300.0 | 2.61× faster |
| shape | 3 elements | 183.0 | 70.0 | 2.61× faster |
| Output reuse: amin | 512 × 3, float64 | 8,735.0 | 3,340.0 | 2.62× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| diag | 3 elements | 895.0 | 342.0 | 2.62× faster |
| Output reuse: less equal | 8 × 3, float64 | 445.0 | 170.0 | 2.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,250.0 | 2,000.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,300.0 | 2,400.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,265.0 | 2,005.0 | 2.63× faster |
| arctan2 | 1,024 elements | 8,384.3 | 3,191.0 | 2.63× faster |
| array equiv | 1,024 elements | 1,362.0 | 518.0 | 2.63× faster |
| shape | 1,024 elements | 183.0 | 69.5 | 2.63× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,800.0 | 5,600.0 | 2.64× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,190.0 | 450.0 | 2.64× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,650.0 | 1,000.0 | 2.65× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 382.4 | 143.8 | 2.66× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,200.0 | 1,950.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,500.0 | 5,800.0 | 2.67× faster |
| Output reuse: conjugate | 512 × 3, float64 | 830.0 | 310.0 | 2.68× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 740.0 | 275.0 | 2.69× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 299.0 | 111.0 | 2.69× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| diff | 1,024 elements | 1,823.5 | 674.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 850.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| Arguments: reshape copy | 8 × 3, float64 | 815.0 | 300.0 | 2.72× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,185.0 | 1,535.0 | 2.73× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,695.0 | 620.0 | 2.73× faster |
| sin out | 512 elements | 2,245.0 | 820.0 | 2.74× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,840.0 | 670.0 | 2.75× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,840.0 | 670.0 | 2.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| Output reuse: sin | 512 × 3, float64 | 5,870.0 | 2,130.0 | 2.76× faster |
| array equal | 1,024 elements | 1,154.5 | 418.5 | 2.76× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,180.0 | 790.0 | 2.76× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,800.0 | 2,100.0 | 2.76× faster |
| nonzero | 1,024 elements | 2,299.0 | 832.0 | 2.76× faster |
| transpose | 16 × 64 | 316.5 | 114.5 | 2.76× faster |
| outer | 1,024 elements | 6,463.0 | 2,338.0 | 2.76× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 650.0 | 2.77× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 650.0 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,300.0 | 5,500.0 | 2.78× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,600.0 | 5,600.0 | 2.79× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,950.0 | 700.0 | 2.79× faster |
| transpose | 1 × 3 | 319.5 | 114.5 | 2.79× faster |
| Arguments: interp period | 512 elements | 9,570.0 | 3,420.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,100.0 | 5,750.0 | 2.80× faster |
| Output reuse: positive | 512 × 3, float64 | 840.0 | 300.0 | 2.80× faster |
| Array method: max | 3 elements | 367.7 | 131.2 | 2.80× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,280.0 | 810.0 | 2.81× faster |
| Output reuse: stack | 8 × 3, float64 | 1,690.0 | 600.0 | 2.82× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,200.0 | 780.0 | 2.82× faster |
| stack | 1,024 elements | 1,760.7 | 623.6 | 2.82× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,800.0 | 2,050.0 | 2.83× faster |
| array equiv | 3 elements | 1,049.0 | 369.0 | 2.84× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,400.0 | 5,400.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| reshape | 3 elements | 501.5 | 175.5 | 2.86× faster |
| Output reuse: prod | 8 × 3, float64 | 1,260.0 | 440.0 | 2.86× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,400.0 | 2.88× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,400.0 | 5,700.0 | 2.88× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,450.0 | 850.0 | 2.88× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,199.5 | 5,600.0 | 2.89× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,950.0 | 2,400.0 | 2.90× faster |
| divmod | 3 elements | 580.5 | 199.9 | 2.90× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,400.0 | 5,300.0 | 2.91× faster |
| Array method: any | 3 elements | 716.0 | 245.5 | 2.92× faster |
| Array method: min | 3 elements | 382.1 | 130.6 | 2.93× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,100.0 | 1,400.0 | 2.93× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,100.0 | 1,400.0 | 2.93× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,768.0 | 7,407.0 | 2.94× faster |
| flatnonzero | 1,024 elements | 2,634.5 | 894.0 | 2.95× faster |
| identity | 32 × 32 | 1,392.5 | 472.0 | 2.95× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,250.0 | 2,450.0 | 2.96× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,255.0 | 760.0 | 2.97× faster |
| Output reuse: clip | 8 × 3, float64 | 1,425.0 | 480.0 | 2.97× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,275.0 | 9,170.0 | 2.97× faster |
| count nonzero | 3 elements | 223.5 | 75.0 | 2.98× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| Arguments: index range | 8 × 3, float64 | 1,440.0 | 480.0 | 3.00× faster |
| nanmax | 1,024 elements, finite/NaN | 1,842.5 | 614.0 | 3.00× faster |
| Array method: sum | 1,024 elements | 532.2 | 177.3 | 3.00× faster |
| intp | scalar 3 | 211.0 | 70.0 | 3.01× faster |
| random.randint | 1,024 elements | 9,080.5 | 3,012.0 | 3.01× faster |
| nanmin | 1,024 elements, finite/NaN | 1,856.0 | 614.5 | 3.02× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,250.0 | 2,400.0 | 3.02× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,540.0 | 9,110.0 | 3.02× faster |
| squared distance | 1,024 elements | 1,322.5 | 436.0 | 3.03× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,100.0 | 1,350.0 | 3.04× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,490.0 | 490.0 | 3.04× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,400.0 | 3.04× faster |
| Output reuse: all | 8 × 3, float64 | 1,310.0 | 430.0 | 3.05× faster |
| array equal | 3 elements | 845.5 | 277.5 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| Array protocol: repr | 1,024 int64 elements | 17,473.0 | 5,731.2 | 3.05× faster |
| int64 | scalar 3 | 212.5 | 69.5 | 3.06× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 29,420.0 | 9,605.0 | 3.06× faster |
| intp | scalar 1,024 | 213.0 | 69.5 | 3.06× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,750.0 | 2,200.0 | 3.07× faster |
| broadcast arrays | 1,024 elements | 920.5 | 300.0 | 3.07× faster |
| trace | 32 × 32 | 759.5 | 247.0 | 3.07× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| int64 | scalar 1,024 | 214.0 | 69.5 | 3.08× faster |
| trace | 1 × 3 | 750.0 | 243.5 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,850.0 | 600.0 | 3.08× faster |
| 2D vector addition | indexed row, tuple as left operand | 504.8 | 163.7 | 3.08× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,800.0 | 2,200.0 | 3.09× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,670.0 | 540.0 | 3.09× faster |
| ravel multi index | 3 elements | 657.5 | 212.5 | 3.09× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| all | 1,024 elements | 1,331.8 | 429.4 | 3.10× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,830.0 | 590.0 | 3.10× faster |
| fliplr | 1,024 elements | 274.5 | 88.5 | 3.10× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,925.0 | 620.0 | 3.10× faster |
| diff | 3 elements | 1,375.0 | 442.0 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,550.0 | 2,100.0 | 3.12× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,340.0 | 750.0 | 3.12× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,300.0 | 3.13× faster |
| Output reuse: amax | 8 × 3, float64 | 1,380.0 | 440.0 | 3.14× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,790.0 | 570.0 | 3.14× faster |
| fliplr | 3 elements | 276.5 | 88.0 | 3.14× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,100.0 | 3.14× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,100.0 | 3.14× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,550.0 | 2,400.0 | 3.15× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 850.0 | 270.0 | 3.15× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 502.5 | 159.6 | 3.15× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 505.7 | 160.6 | 3.15× faster |
| frombuffer.offset | 3 elements | 412.5 | 131.0 | 3.15× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| flatnonzero | 3 elements | 756.5 | 239.5 | 3.16× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 850.0 | 3.18× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 850.0 | 3.18× faster |
| Output reuse: amin | 8 × 3, float64 | 1,400.0 | 440.0 | 3.18× faster |
| Arguments: ones like shape | 8 × 3, float64 | 860.0 | 270.0 | 3.19× faster |
| ones like | 1,024 elements | 1,057.5 | 332.0 | 3.19× faster |
| linspace | 1,024 elements | 3,125.2 | 980.4 | 3.19× faster |
| Output reuse: any | 8 × 3, float64 | 1,340.0 | 420.0 | 3.19× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 522.1 | 163.6 | 3.19× faster |
| linspace: dtype=float64 | 512 samples | 3,310.0 | 1,035.0 | 3.20× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| isneginf | 1,024 elements | 1,227.5 | 383.5 | 3.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,900.0 | 2,150.0 | 3.21× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 610.0 | 190.0 | 3.21× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,030.0 | 320.0 | 3.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| Arguments: full like shape | 8 × 3, float64 | 870.0 | 270.0 | 3.22× faster |
| Array protocol: iter | 3 int64 elements | 476.7 | 147.9 | 3.22× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,450.0 | 2,000.0 | 3.23× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,300.0 | 3.23× faster |
| mean function: out | 512 × 4 × 3, float64 | 29,385.0 | 9,060.0 | 3.24× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,800.0 | 2,400.0 | 3.25× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| Arguments: searchsorted right | 512 elements | 780.0 | 240.0 | 3.25× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,080.0 | 640.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 950.0 | 3.26× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,200.0 | 1,900.0 | 3.26× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,450.0 | 750.0 | 3.27× faster |
| frombuffer.offset | 1,024 elements | 428.0 | 131.0 | 3.27× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,050.0 | 320.0 | 3.28× faster |
| stack | 3 elements | 1,298.1 | 395.4 | 3.28× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 850.0 | 3.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,600.0 | 2,000.0 | 3.30× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 526.9 | 159.6 | 3.30× faster |
| cumprod | 1,024 elements | 4,402.9 | 1,332.3 | 3.30× faster |
| full like | 3 elements | 642.0 | 194.0 | 3.31× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,200.0 | 3.32× faster |
| Array protocol: iter | 1,024 int64 elements | 23,195.0 | 6,987.7 | 3.32× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,160.0 | 650.0 | 3.32× faster |
| broadcast arrays | 3 elements | 919.5 | 276.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 900.0 | 3.33× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 538.0 | 161.3 | 3.34× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,350.0 | 1,000.0 | 3.35× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 495.5 | 147.8 | 3.35× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,350.0 | 700.0 | 3.36× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,400.0 | 2,200.0 | 3.36× faster |
| where | 1,024 elements | 1,054.1 | 313.3 | 3.36× faster |
| linspace: dtype=int64 | 512 samples | 3,940.0 | 1,170.0 | 3.37× faster |
| Output reuse: sum | 512 × 3, float64 | 4,740.0 | 1,405.0 | 3.37× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,430.0 | 3,980.0 | 3.37× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 511.9 | 151.7 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 420.8 | 123.5 | 3.41× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,150.0 | 630.0 | 3.41× faster |
| radians | 1,024 elements | 1,188.0 | 348.0 | 3.41× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| moveaxis | 16 × 64 | 2,028.0 | 593.5 | 3.42× faster |
| hstack | 1,024 elements | 1,302.6 | 381.1 | 3.42× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,500.0 | 1,900.0 | 3.42× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,260.0 | 660.0 | 3.42× faster |
| identity | 2 × 2 | 1,148.0 | 334.0 | 3.44× faster |
| meshgrid | two 32-element vectors | 7,843.5 | 2,280.5 | 3.44× faster |
| 2D vector subtraction | existing row, tuple as left operand | 430.3 | 125.1 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 532.7 | 154.5 | 3.45× faster |
| 3D vector addition | indexed row, tuple as left operand | 561.9 | 162.8 | 3.45× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 550.0 | 3.45× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 534.9 | 154.8 | 3.46× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,800.0 | 520.0 | 3.46× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,800.0 | 520.0 | 3.46× faster |
| take | 3 elements | 677.0 | 195.5 | 3.46× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,115.0 | 610.0 | 3.47× faster |
| 2D vector addition | indexed row, tuple as right operand | 534.7 | 154.0 | 3.47× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 800.0 | 230.0 | 3.48× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 425.6 | 122.3 | 3.48× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 429.6 | 123.4 | 3.48× faster |
| moveaxis | 1 × 3 | 2,062.5 | 591.5 | 3.49× faster |
| Array method: any | 1,024 elements | 881.0 | 252.5 | 3.49× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,200.0 | 3.50× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,680.0 | 480.0 | 3.50× faster |
| Array method: sum | 3 elements | 367.7 | 105.0 | 3.50× faster |
| matmul | 3 elements | 467.1 | 133.2 | 3.51× faster |
| argmax | 1,024 elements | 1,074.0 | 306.0 | 3.51× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,055.0 | 585.0 | 3.51× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 526.7 | 149.0 | 3.53× faster |
| degrees | 1,024 elements | 1,189.4 | 336.4 | 3.54× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 445.8 | 125.9 | 3.54× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,200.0 | 1,750.0 | 3.54× faster |
| rad2deg | 1,024 elements | 1,192.9 | 336.3 | 3.55× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 541.6 | 152.3 | 3.56× faster |
| deg2rad | 1,024 elements | 1,192.9 | 335.3 | 3.56× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,860.0 | 800.0 | 3.57× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,860.0 | 520.0 | 3.58× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,200.0 | 3.58× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 557.0 | 155.4 | 3.58× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,870.0 | 800.0 | 3.59× faster |
| 3D vector subtraction | existing row, tuple as left operand | 451.3 | 125.6 | 3.59× faster |
| Output reuse: radians | 512 × 3, float64 | 1,690.0 | 470.0 | 3.60× faster |
| full | 3 elements | 475.0 | 132.0 | 3.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| distance | 1,024 elements | 1,743.2 | 484.1 | 3.60× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 424.6 | 117.0 | 3.63× faster |
| linspace: retstep=True | 512 samples | 3,050.0 | 840.0 | 3.63× faster |
| Arguments: searchsorted right | 8 elements | 765.0 | 210.0 | 3.64× faster |
| integer true divide | 3 elements, int64 | 530.5 | 145.5 | 3.65× faster |
| vecdot | 3 elements | 414.5 | 113.5 | 3.65× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,175.0 | 3,330.0 | 3.66× faster |
| 3D vector addition | indexed row, tuple as right operand | 558.3 | 152.2 | 3.67× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,690.0 | 730.0 | 3.68× faster |
| where | 3 elements | 510.6 | 138.2 | 3.69× faster |
| zeros like: dtype=bool | 512 elements | 850.0 | 230.0 | 3.70× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,660.0 | 1,530.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,875.0 | 4,020.0 | 3.70× faster |
| ix  | 1,024 elements | 1,726.2 | 465.3 | 3.71× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,020.0 | 1,350.0 | 3.72× faster |
| linspace: dtype=bool | 512 samples | 3,610.0 | 970.0 | 3.72× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,350.0 | 900.0 | 3.72× faster |
| 2D vector addition | existing row, tuple as right operand | 438.6 | 117.3 | 3.74× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 800.0 | 3.75× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,690.0 | 450.0 | 3.76× faster |
| Output reuse: argmin | 8 × 3, float64 | 790.0 | 210.0 | 3.76× faster |
| around | 1,024 elements | 952.0 | 253.0 | 3.76× faster |
| rollaxis | 16 × 64 | 499.5 | 132.0 | 3.78× faster |
| Output reuse: argmax | 8 × 3, float64 | 795.0 | 210.0 | 3.79× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,820.0 | 480.0 | 3.79× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,290.0 | 340.0 | 3.79× faster |
| 2D vector addition | existing row, tuple as left operand | 450.5 | 118.7 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,130.0 | 560.0 | 3.80× faster |
| 3D vector addition | existing row, tuple as right operand | 447.3 | 117.6 | 3.80× faster |
| broadcast shapes | 1,024 elements | 899.0 | 236.0 | 3.81× faster |
| rollaxis | 1 × 3 | 504.0 | 132.0 | 3.82× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 466.0 | 121.8 | 3.83× faster |
| 2D vector subtraction | existing row, tuple as right operand | 450.0 | 117.2 | 3.84× faster |
| repeat | 3 elements | 641.0 | 166.5 | 3.85× faster |
| 3D vector addition | existing row, tuple as left operand | 462.0 | 119.5 | 3.87× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,475.0 | 2,450.0 | 3.87× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 457.0 | 118.0 | 3.87× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,325.0 | 600.0 | 3.88× faster |
| integer operator.matmul | 3 elements, int64 | 459.1 | 118.4 | 3.88× faster |
| Arguments: std correction | 512 × 3, float64 | 14,775.0 | 3,810.0 | 3.88× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,360.0 | 350.0 | 3.89× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,840.0 | 730.0 | 3.89× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| zeros like: dtype=float | 8 elements | 780.0 | 200.0 | 3.90× faster |
| coplanar | 1,024 points | 730,503.2 | 186,864.9 | 3.91× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,315.0 | 1,355.0 | 3.92× faster |
| integer divide | 3 elements, int64 | 547.7 | 139.3 | 3.93× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,025.0 | 3,820.0 | 3.93× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 470.9 | 119.7 | 3.93× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,150.0 | 800.0 | 3.94× faster |
| Output reuse: std | 512 × 3, float64 | 15,630.0 | 3,955.0 | 3.95× faster |
| zeros like: dtype=float | 512 elements | 950.0 | 240.0 | 3.96× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,220.0 | 560.0 | 3.96× faster |
| Output reuse: cumsum | 512 × 3, float64 | 5,000.0 | 1,260.0 | 3.97× faster |
| zeros like: dtype=bool | 8 elements | 795.0 | 200.0 | 3.98× faster |
| interp.unordered | 3 elements | 591.0 | 148.5 | 3.98× faster |
| 3D vector subtraction | existing row, tuple as right operand | 469.7 | 118.0 | 3.98× faster |
| integer operator.true divide | 3 elements, int64 | 552.5 | 138.8 | 3.98× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 950.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 950.0 | 4.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 1,000.0 | 4.00× faster |
| zeros like: dtype=int | 8 elements | 800.0 | 200.0 | 4.00× faster |
| zeros like: dtype=int | 512 elements | 960.0 | 240.0 | 4.00× faster |
| Output reuse: cumprod | 512 × 3, float64 | 5,020.0 | 1,250.0 | 4.02× faster |
| interp | 3 elements | 592.0 | 147.0 | 4.03× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,370.0 | 340.0 | 4.03× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,365.0 | 3,550.0 | 4.05× faster |
| isposinf | 1,024 elements | 1,560.0 | 385.0 | 4.05× faster |
| matmul | 1,024 elements | 896.5 | 219.2 | 4.09× faster |
| expand dims | 1,024 elements | 1,177.0 | 286.5 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| round | 1,024 elements | 851.9 | 207.2 | 4.11× faster |
| expand dims | 3 elements | 1,193.5 | 290.0 | 4.12× faster |
| broadcast shapes | 3 elements | 976.0 | 236.5 | 4.13× faster |
| ix  | 3 elements | 1,731.1 | 419.4 | 4.13× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,030.0 | 1,700.0 | 4.14× faster |
| broadcast to | 3 elements | 1,602.0 | 386.5 | 4.14× faster |
| clip | 1,024 elements | 1,646.2 | 395.1 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| broadcast to | 1,024 elements | 1,619.5 | 385.5 | 4.20× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,375.0 | 1,040.0 | 4.21× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,420.0 | 810.0 | 4.22× faster |
| Output reuse: mean | 512 × 3, float64 | 5,940.0 | 1,405.0 | 4.23× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,440.0 | 810.0 | 4.25× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,420.0 | 3,395.0 | 4.25× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,350.0 | 550.0 | 4.27× faster |
| linspace: endpoint=False | 512 samples | 2,870.0 | 670.0 | 4.28× faster |
| Output reuse: var | 512 × 3, float64 | 15,110.0 | 3,525.0 | 4.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,950.0 | 900.0 | 4.39× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,990.0 | 900.0 | 4.43× faster |
| meshgrid | two 3-element vectors | 7,225.0 | 1,617.5 | 4.47× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,090.0 | 6,060.0 | 4.47× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 800.0 | 4.50× faster |
| cumsum | 1,024 elements | 4,773.0 | 1,059.5 | 4.50× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,570.0 | 570.0 | 4.51× faster |
| argwhere | 1,024 elements | 3,479.4 | 771.0 | 4.51× faster |
| Arguments: var correction | 512 × 3, float64 | 15,325.0 | 3,380.0 | 4.53× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,020.0 | 5,950.0 | 4.54× faster |
| operator.matmul | 3 elements | 446.0 | 98.0 | 4.55× faster |
| 2D vector cross product | pre-existing rows | 335.7 | 73.1 | 4.59× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,300.0 | 500.0 | 4.60× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,205.0 | 910.0 | 4.62× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,770.0 | 380.0 | 4.66× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,750.0 | 800.0 | 4.69× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,720.0 | 1,000.0 | 4.72× faster |
| 2D vector dot product | pre-existing rows | 362.0 | 76.6 | 4.73× faster |
| ptp | 1,024 elements | 1,655.5 | 350.0 | 4.73× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| array | 1,024 elements | 18,429.0 | 3,866.5 | 4.77× faster |
| 3D vector dot product | pre-existing rows | 370.9 | 77.8 | 4.77× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,830.0 | 590.0 | 4.80× faster |
| Array method: all | 3 elements | 610.9 | 126.6 | 4.83× faster |
| operator.matmul | 1,024 elements | 877.0 | 180.5 | 4.86× faster |
| dot | 3 elements | 357.3 | 72.8 | 4.91× faster |
| Output reuse: logical and | 8 × 3, float64 | 985.0 | 200.0 | 4.92× faster |
| Output reuse: logical xor | 8 × 3, float64 | 970.0 | 195.0 | 4.97× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 7,000.0 | 1,400.0 | 5.00× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,780.0 | 355.0 | 5.01× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,020.0 | 600.0 | 5.03× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,765.0 | 350.0 | 5.04× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,649.9 | 5,020.0 | 5.11× faster |
| squared length | 1,024 elements | 830.0 | 160.5 | 5.17× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,040.0 | 200.0 | 5.20× faster |
| Output reuse: isneginf | 8 × 3, float64 | 860.0 | 165.0 | 5.21× faster |
| std | 1,024 elements | 6,108.0 | 1,166.5 | 5.24× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,880.0 | 550.0 | 5.24× faster |
| dot | 1,024 elements | 839.2 | 159.8 | 5.25× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,560.0 | 5,050.0 | 5.26× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,000.0 | 190.0 | 5.26× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,000.0 | 1,710.0 | 5.26× faster |
| Array method: mean | 1,024 elements | 1,663.5 | 316.0 | 5.26× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,835.0 | 5,085.0 | 5.28× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 2,010.0 | 380.0 | 5.29× faster |
| around | 3 elements | 725.5 | 137.0 | 5.30× faster |
| ones | 3 elements | 541.4 | 102.2 | 5.30× faster |
| inner | 1,024 elements | 942.0 | 177.5 | 5.31× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,495.0 | 4,980.0 | 5.32× faster |
| inner | 3 elements | 483.0 | 90.5 | 5.34× faster |
| ravel multi index | 1,024 elements | 3,787.0 | 701.5 | 5.40× faster |
| hstack | 3 elements | 910.2 | 168.5 | 5.40× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,360.0 | 250.0 | 5.44× faster |
| ones like | 3 elements | 760.5 | 137.0 | 5.55× faster |
| Array method: mean | 3 elements | 1,425.0 | 256.5 | 5.56× faster |
| 3D vector squared length | pre-existing rows | 411.9 | 73.4 | 5.61× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,700.0 | 480.0 | 5.62× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,920.0 | 340.0 | 5.65× faster |
| diagflat | 32 elements | 2,818.5 | 499.0 | 5.65× faster |
| 2D vector squared length | pre-existing rows | 413.0 | 73.0 | 5.66× faster |
| outer | 3 elements | 1,116.0 | 195.5 | 5.71× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,225.0 | 1,260.0 | 5.73× faster |
| amax | 1,024 elements | 1,017.4 | 177.1 | 5.74× faster |
| amin | 1,024 elements | 1,016.5 | 173.9 | 5.85× faster |
| zeros like | 1,024 elements | 960.6 | 163.6 | 5.87× faster |
| unique: return index | 8 elements | 2,820.0 | 480.0 | 5.88× faster |
| argmin | 1,024 elements | 1,093.0 | 186.0 | 5.88× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,020.0 | 1,690.0 | 5.93× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,055.0 | 1,690.0 | 5.95× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,670.0 | 280.0 | 5.96× faster |
| searchsorted | 3 elements | 677.0 | 113.5 | 5.96× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,340.0 | 1,730.0 | 5.98× faster |
| isclose | 1,024 elements | 10,720.5 | 1,789.0 | 5.99× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| squared length | 3 elements | 414.1 | 69.0 | 6.00× faster |
| argsort | 3 elements, non-monotonic | 913.5 | 152.0 | 6.01× faster |
| Output reuse: sum | 8 × 3, float64 | 1,330.0 | 220.0 | 6.05× faster |
| isneginf | 3 elements | 828.0 | 136.0 | 6.09× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,040.0 | 170.0 | 6.12× faster |
| Array protocol: contains | 1,024 int64 elements | 1,243.0 | 202.7 | 6.13× faster |
| linspace: dtype=int64 | 8 samples | 3,265.0 | 530.0 | 6.16× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,110.0 | 180.0 | 6.17× faster |
| tile | 1,024 elements | 2,292.0 | 367.5 | 6.24× faster |
| sum | 1,024 elements | 1,113.8 | 177.7 | 6.27× faster |
| diagflat | 3 elements | 2,527.5 | 394.5 | 6.41× faster |
| round | 3 elements | 711.8 | 110.8 | 6.42× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,285.0 | 200.0 | 6.42× faster |
| random.uniform | 3 elements | 1,325.0 | 205.0 | 6.46× faster |
| linspace: dtype=float64 | 8 samples | 2,875.0 | 440.0 | 6.53× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,200.0 | 1,100.0 | 6.55× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,050.0 | 160.0 | 6.56× faster |
| argmax | 3 elements | 803.5 | 122.0 | 6.59× faster |
| cumsum | 3 elements | 1,014.5 | 153.5 | 6.61× faster |
| zeros like | 3 elements | 675.5 | 101.6 | 6.65× faster |
| indices | 2 × 2 | 1,731.5 | 260.0 | 6.66× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,750.0 | 1,000.0 | 6.75× faster |
| linspace: dtype=bool | 8 samples | 3,090.0 | 450.0 | 6.87× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,000.0 | 6.90× faster |
| allclose | 1,024 elements | 12,009.5 | 1,730.5 | 6.94× faster |
| argmin | 3 elements | 852.0 | 121.5 | 7.01× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,270.0 | 180.0 | 7.06× faster |
| Arguments: interp period | 8 elements | 5,880.0 | 830.0 | 7.08× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,100.0 | 1,000.0 | 7.10× faster |
| linspace: retstep=True | 8 samples | 2,630.0 | 370.0 | 7.11× faster |
| interp.periodic | 3 elements | 6,147.0 | 856.5 | 7.18× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| linspace: endpoint=False | 8 samples | 2,450.0 | 340.0 | 7.21× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,750.0 | 240.0 | 7.29× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,950.0 | 950.0 | 7.32× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,410.0 | 190.0 | 7.42× faster |
| nansum | 1,024 elements, finite/NaN | 4,517.0 | 599.5 | 7.53× faster |
| isposinf | 3 elements | 1,059.5 | 139.5 | 7.59× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,600.0 | 1,000.0 | 7.60× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 900.0 | 7.67× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,900.0 | 900.0 | 7.67× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,770.0 | 230.0 | 7.70× faster |
| ptp | 3 elements | 1,370.5 | 177.0 | 7.74× faster |
| fabs | 1,024 elements | 2,181.0 | 279.5 | 7.80× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,400.0 | 800.0 | 8.00× faster |
| interp.unordered | 1,024 elements | 46,135.0 | 5,735.0 | 8.04× faster |
| any | 3 elements | 1,170.5 | 145.5 | 8.04× faster |
| cumprod | 3 elements | 963.7 | 119.6 | 8.06× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,400.0 | 900.0 | 8.22× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 800.0 | 8.25× faster |
| squared distance | 3 elements | 631.6 | 75.8 | 8.33× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,700.0 | 800.0 | 8.38× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,750.0 | 800.0 | 8.44× faster |
| roll | 1,024 elements | 4,617.5 | 546.0 | 8.46× faster |
| clip | 3 elements | 1,321.0 | 153.6 | 8.60× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,820.0 | 210.0 | 8.67× faster |
| mean | 1,024 elements | 1,928.5 | 220.0 | 8.77× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,200.0 | 700.0 | 8.86× faster |
| sum | 3 elements | 994.2 | 111.9 | 8.88× faster |
| 2D vector squared distance | pre-existing rows | 650.5 | 73.2 | 8.89× faster |
| 3D vector squared distance | pre-existing rows | 656.1 | 72.5 | 9.05× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,450.0 | 270.0 | 9.07× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| cross | 1,024 × 3 | 16,971.0 | 1,829.9 | 9.27× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,340.0 | 250.0 | 9.36× faster |
| prod | 3 elements | 961.5 | 102.5 | 9.38× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 650.0 | 9.38× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,410.0 | 890.0 | 9.45× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,080.0 | 325.0 | 9.48× faster |
| unique: axis=0, return counts | 512 × 2 | 135,810.0 | 14,250.0 | 9.53× faster |
| 3D vector length (norm) | pre-existing rows | 792.9 | 83.0 | 9.55× faster |
| any | 1,024 elements | 1,396.5 | 146.0 | 9.57× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,640.0 | 170.0 | 9.65× faster |
| linalg.norm | 3 elements | 754.6 | 78.1 | 9.66× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,800.0 | 700.0 | 9.71× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,800.0 | 700.0 | 9.71× faster |
| 2D vector length (norm) | pre-existing rows | 811.6 | 83.3 | 9.74× faster |
| nansum | 3 elements, finite/NaN | 2,304.5 | 236.5 | 9.74× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,850.0 | 700.0 | 9.79× faster |
| 3D vector distance | pre-existing rows | 1,056.9 | 108.0 | 9.79× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 192,334.9 | 19,520.0 | 9.85× faster |
| unique: axis=0, return index | 512 × 2 | 141,709.9 | 14,345.0 | 9.88× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,500.0 | 650.0 | 10.00× faster |
| amax | 3 elements | 906.0 | 89.4 | 10.13× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 149,329.9 | 14,540.0 | 10.27× faster |
| Output reuse: mean | 8 × 3, float64 | 2,380.0 | 230.0 | 10.35× faster |
| distance | 3 elements | 1,120.6 | 107.0 | 10.47× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,300.0 | 600.0 | 10.50× faster |
| mean | 3 elements | 1,661.5 | 155.5 | 10.68× faster |
| amin | 3 elements | 953.1 | 87.9 | 10.84× faster |
| 2D vector distance | pre-existing rows | 1,106.9 | 101.7 | 10.88× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,010.0 | 180.0 | 11.17× faster |
| unique: return counts | 8 elements | 5,080.0 | 450.0 | 11.29× faster |
| normalize | 3 elements | 1,165.7 | 102.8 | 11.34× faster |
| linalg.det | 3 × 3 | 1,478.4 | 129.5 | 11.42× faster |
| determinant | 3 × 3 | 1,461.7 | 127.9 | 11.43× faster |
| random.randint | 3 elements | 2,773.5 | 240.0 | 11.56× faster |
| 3D vector normalization | pre-existing rows | 1,250.6 | 106.9 | 11.70× faster |
| tile | 3 elements | 1,965.0 | 167.5 | 11.73× faster |
| 2D vector normalization | pre-existing rows | 1,242.0 | 105.6 | 11.76× faster |
| roll | 3 elements | 4,247.5 | 357.5 | 11.88× faster |
| Arguments: unique equal nan | 8 elements | 5,015.0 | 420.0 | 11.94× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,760.0 | 220.0 | 12.55× faster |
| Output reuse: std | 8 × 3, float64 | 5,550.0 | 440.0 | 12.61× faster |
| all | 3 elements | 1,161.1 | 91.5 | 12.69× faster |
| linspace | 3 elements | 2,543.0 | 200.0 | 12.71× faster |
| Output reuse: var | 8 × 3, float64 | 5,525.0 | 430.0 | 12.85× faster |
| Arguments: unique options | 8 elements | 8,805.0 | 680.0 | 12.95× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,615.0 | 660.0 | 13.05× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,840.0 | 580.0 | 13.52× faster |
| argwhere | 3 elements | 1,619.6 | 119.2 | 13.59× faster |
| nanmax | 3 elements, finite/NaN | 1,666.0 | 110.5 | 15.08× faster |
| Arguments: var correction | 8 × 3, float64 | 5,395.0 | 350.0 | 15.41× faster |
| nanmin | 3 elements, finite/NaN | 1,671.5 | 107.5 | 15.55× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,755.0 | 370.0 | 15.55× faster |
| Arguments: std correction | 8 × 3, float64 | 5,690.0 | 350.0 | 16.26× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,374.9 | 330.0 | 16.29× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,030.0 | 370.0 | 16.30× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,695.0 | 345.0 | 16.51× faster |
| Array protocol: contains | 3 int64 elements | 1,070.0 | 64.6 | 16.56× faster |
| std | 3 elements | 5,139.0 | 241.0 | 21.32× faster |
| unique | 3 elements | 4,800.0 | 222.2 | 21.60× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,515.0 | 800.0 | 24.39× faster |
| unique: axis=0, return index | 8 × 2 | 16,020.0 | 620.0 | 25.84× faster |
| coplanar | 4 points | 13,553.0 | 510.0 | 26.57× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,855.0 | 800.0 | 27.32× faster |
| unique: axis=0, return counts | 8 × 2 | 18,295.0 | 620.0 | 29.51× faster |
| isclose | 3 elements | 8,416.5 | 281.0 | 29.95× faster |
| allclose | 3 elements | 9,845.5 | 148.0 | 66.52× faster |
| cross | 3 elements | 10,941.0 | 103.1 | 106.12× faster |
| 3D vector cross product | pre-existing rows | 11,461.0 | 103.6 | 110.63× faster |
| Array protocol: repr | 3 int64 elements | 12,831.0 | 104.5 | 122.78× faster |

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

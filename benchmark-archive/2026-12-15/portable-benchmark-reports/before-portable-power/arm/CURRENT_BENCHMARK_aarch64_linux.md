# nvarray full benchmark (aarch64, linux)

**2026-12-15 11:41 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **2.20× faster** · Average nvarray vs NumPy: **3.85× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 3 elements | 65.0 | 69.5 | 1.07× slower |
| Array method: tobytes **NumPy wins** | 1,024 elements | 210.2 | 218.8 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 67.0 | 69.0 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 66.0 | 67.5 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 66.5 | 68.0 | 1.02× slower |
| Array protocol: len | 1,024 int64 elements | 53.4 | 53.4 | same speed |
| Array protocol: len | 3 int64 elements | 56.2 | 55.9 | 1.01× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,218.0 | 1,177.9 | 1.03× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 71,254.0 | 67,599.5 | 1.05× faster |
| Array method: tolist | 3 elements | 134.7 | 127.5 | 1.06× faster |
| Array method: tolist | 1,024 elements | 16,325.0 | 15,353.0 | 1.06× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,750.0 | 1.09× faster |
| Array method: tobytes | 3 elements | 96.8 | 87.4 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 89,183.5 | 80,449.0 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,129.0 | 63,894.5 | 1.11× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,536.5 | 51,514.0 | 1.12× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 144.5 | 128.5 | 1.12× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Array protocol: reversed | 3 int64 elements | 280.1 | 246.6 | 1.14× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 2,500.0 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,446.5 | 1,243.5 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,400.0 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 221.0 | 188.5 | 1.17× faster |
| Array method: transpose | 1,024 elements | 193.0 | 164.5 | 1.17× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,130.0 | 10,885.0 | 1.21× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 4,100.0 | 1.22× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,950.0 | 2,400.0 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,050.0 | 4,100.0 | 1.23× faster |
| Array method: prod | 1,024 elements | 1,657.0 | 1,331.5 | 1.24× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 800.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 400.0 | 1.25× faster |
| zeros | 1,024 elements | 205.2 | 164.1 | 1.25× faster |
| Array method: transpose | 3 elements | 204.0 | 163.0 | 1.25× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 3,750.0 | 1.25× faster |
| Array method: reshape | 1,024 elements | 176.6 | 140.9 | 1.25× faster |
| Output reuse: sqrt | 512 × 3, float64 | 840.0 | 670.0 | 1.25× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,055.0 | 840.0 | 1.26× faster |
| sign | 1,024 elements | 690.8 | 548.7 | 1.26× faster |
| empty | 1,024 elements | 146.6 | 116.3 | 1.26× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,105.0 | 10,270.0 | 1.28× faster |
| unique | 1,024 elements | 8,139.0 | 6,369.2 | 1.28× faster |
| Output reuse: sign | 512 × 3, float64 | 1,010.0 | 790.0 | 1.28× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,500.0 | 1.28× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 3,900.0 | 1.28× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| in-place power | 1,024 elements | 900.0 | 700.0 | 1.29× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,410.0 | 10,400.0 | 1.29× faster |
| Arguments: fromiter count | 512 Python integers | 7,330.0 | 5,680.0 | 1.29× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 2,400.0 | 1.29× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 2,000.0 | 1.30× faster |
| Array method: ravel | 3 elements | 119.8 | 92.1 | 1.30× faster |
| Array method: ravel | 1,024 elements | 118.5 | 90.8 | 1.31× faster |
| interp | 1,024 elements | 3,588.5 | 2,746.0 | 1.31× faster |
| integer remainder | 1,024 elements, int64 | 1,624.0 | 1,239.4 | 1.31× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,150.0 | 2,400.0 | 1.31× faster |
| Output reuse: isnan | 512 × 3, float64 | 460.0 | 350.0 | 1.31× faster |
| integer mod | 1,024 elements, int64 | 1,623.0 | 1,230.4 | 1.32× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,341.0 | 1,014.1 | 1.32× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,850.0 | 2,150.0 | 1.33× faster |
| nvarray | 3 elements | 135.0 | 101.8 | 1.33× faster |
| sqrt | 1,024 elements | 577.3 | 433.1 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,260.0 | 945.0 | 1.33× faster |
| arctan | 1,024 elements | 3,452.0 | 2,585.5 | 1.34× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,644.5 | 1,231.0 | 1.34× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,045.0 | 780.0 | 1.34× faster |
| true divide | 1,024 elements | 462.3 | 344.5 | 1.34× faster |
| Output reuse: isinf | 512 × 3, float64 | 470.0 | 350.0 | 1.34× faster |
| minimum | 1,024 elements | 438.4 | 325.8 | 1.35× faster |
| arange | 1,024 elements | 622.6 | 462.3 | 1.35× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 230.0 | 1.35× faster |
| divide | 1,024 elements | 476.4 | 352.1 | 1.35× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 950.0 | 1.37× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 2,400.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 550.0 | 400.0 | 1.38× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,600.0 | 1.38× faster |
| in-place power | 3 elements | 550.0 | 400.0 | 1.38× faster |
| Output reuse: divmod | 8 × 3, float64 | 800.0 | 580.0 | 1.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,100.0 | 1.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 6,800.0 | 1.38× faster |
| log2 | 1,024 elements | 3,654.5 | 2,639.5 | 1.38× faster |
| log | 1,024 elements | 3,661.5 | 2,644.5 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 650.0 | 1.38× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 650.0 | 1.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 6,800.0 | 1.40× faster |
| add | 1,024 elements | 453.3 | 324.3 | 1.40× faster |
| count nonzero | 1,024 elements | 507.0 | 362.5 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| maximum | 1,024 elements | 453.9 | 323.4 | 1.40× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,165.0 | 830.0 | 1.40× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 220.0 | 1.41× faster |
| subtract | 1,024 elements | 449.7 | 318.0 | 1.41× faster |
| random.seed | seed value | 1,346.5 | 951.0 | 1.42× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,600.0 | 9,600.0 | 1.42× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,435.0 | 5,240.0 | 1.42× faster |
| hypot | 1,024 elements | 4,453.2 | 3,123.8 | 1.43× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.0 | 3,700.0 | 1.43× faster |
| multiply | 1,024 elements | 459.4 | 321.7 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| where(condition): 1d | 8 elements | 300.0 | 210.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 700.0 | 490.0 | 1.43× faster |
| logical xor | 1,024 elements | 855.9 | 598.8 | 1.43× faster |
| nvarray | 1,024 elements | 213.6 | 149.0 | 1.43× faster |
| operator.floordiv | 1,024 elements | 1,242.4 | 865.8 | 1.43× faster |
| integer floor divide | 1,024 elements, int64 | 1,181.7 | 823.3 | 1.44× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 890.0 | 620.0 | 1.44× faster |
| arctan2 | 1,024 elements | 8,396.7 | 5,845.9 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 800.0 | 1.44× faster |
| Output reuse: log | 8 × 3, float64 | 360.0 | 250.0 | 1.44× faster |
| fromiter | 1,024 elements | 13,463.0 | 9,331.0 | 1.44× faster |
| Arguments: bincount weights | 8 elements | 390.0 | 270.0 | 1.44× faster |
| zeros | 3 elements | 130.1 | 90.0 | 1.45× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,530.0 | 4,510.0 | 1.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 2,000.0 | 1.45× faster |
| Arguments: fromiter count | 8 Python integers | 580.0 | 400.0 | 1.45× faster |
| sqrt out | 512 elements | 480.0 | 330.0 | 1.45× faster |
| concatenate | 3 elements | 401.0 | 275.5 | 1.46× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 2,400.0 | 1.46× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| Array method: reshape | 3 elements | 176.6 | 120.1 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,900.0 | 1.47× faster |
| divmod | 1,024 elements | 5,494.5 | 3,726.6 | 1.47× faster |
| operator.divmod | 1,024 elements | 1,989.7 | 1,348.4 | 1.48× faster |
| Output reuse: logical not | 8 × 3, float64 | 310.0 | 210.0 | 1.48× faster |
| Arguments: transpose axes | 8 × 3, float64 | 430.0 | 290.0 | 1.48× faster |
| integer greater equal | 1,024 elements, int64 | 399.4 | 267.3 | 1.49× faster |
| atleast 1d | 3 elements | 205.0 | 137.0 | 1.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,270.0 | 3,520.0 | 1.50× faster |
| atleast 1d | 1,024 elements | 204.5 | 136.5 | 1.50× faster |
| arcsin | 1,024 elements | 4,102.5 | 2,737.5 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,050.0 | 700.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 750.0 | 500.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 360.0 | 240.0 | 1.50× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 780.0 | 520.0 | 1.50× faster |
| concatenate | 1,024 elements | 698.5 | 465.5 | 1.50× faster |
| integer divmod | 1,024 elements, int64 | 1,899.9 | 1,264.3 | 1.50× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,430.0 | 4,270.0 | 1.51× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,230.0 | 3,470.0 | 1.51× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 6,100.0 | 1.51× faster |
| array | 3 elements | 218.7 | 145.0 | 1.51× faster |
| empty | 3 elements | 131.6 | 87.0 | 1.51× faster |
| squeeze | 1 × 3 | 231.5 | 153.0 | 1.51× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,560.0 | 3,670.0 | 1.51× faster |
| Output reuse: trunc | 512 × 3, float64 | 485.0 | 320.0 | 1.52× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,963.6 | 1,951.1 | 1.52× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 790.0 | 520.0 | 1.52× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 790.0 | 520.0 | 1.52× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,820.0 | 3,830.0 | 1.52× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,675.0 | 1,760.0 | 1.52× faster |
| Array method: all | 1,024 elements | 774.8 | 509.7 | 1.52× faster |
| integer less | 1,024 elements, int64 | 400.8 | 263.1 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| integer equal | 1,024 elements, int64 | 395.7 | 259.6 | 1.52× faster |
| integer greater | 1,024 elements, int64 | 416.3 | 273.1 | 1.52× faster |
| flip | 3 elements | 356.0 | 233.5 | 1.52× faster |
| Output reuse: square | 8 × 3, float64 | 290.0 | 190.0 | 1.53× faster |
| float64 | scalar 3 | 123.0 | 80.5 | 1.53× faster |
| flip | 1,024 elements | 353.0 | 231.0 | 1.53× faster |
| greater | 1,024 elements | 408.3 | 267.0 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 3,400.0 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 3,400.0 | 1.53× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,270.0 | 830.0 | 1.53× faster |
| Output reuse: square | 512 × 3, float64 | 490.0 | 320.0 | 1.53× faster |
| float64 | scalar 1,024 | 123.5 | 80.5 | 1.53× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,200.0 | 7,300.0 | 1.53× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| equal | 1,024 elements | 402.9 | 261.7 | 1.54× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 8,700.0 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 2,400.0 | 1.54× faster |
| less equal | 1,024 elements | 406.3 | 263.4 | 1.54× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,020.0 | 1,955.0 | 1.54× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 850.0 | 550.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,200.0 | 1.55× faster |
| radians | 3 elements | 224.3 | 145.0 | 1.55× faster |
| add | 3 elements | 243.4 | 157.3 | 1.55× faster |
| Output reuse: abs | 512 × 3, float64 | 465.0 | 300.0 | 1.55× faster |
| isinf | 1,024 elements | 363.5 | 234.5 | 1.55× faster |
| mod | 3 elements | 249.3 | 160.8 | 1.55× faster |
| multiply | 3 elements | 243.7 | 157.0 | 1.55× faster |
| integer less equal | 1,024 elements, int64 | 425.9 | 274.2 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 450.0 | 1.56× faster |
| isnan | 1,024 elements | 363.5 | 233.5 | 1.56× faster |
| greater equal | 1,024 elements | 404.4 | 259.6 | 1.56× faster |
| Output reuse: subtract | 512 × 3, float64 | 670.0 | 430.0 | 1.56× faster |
| Output reuse: multiply | 512 × 3, float64 | 670.0 | 430.0 | 1.56× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,700.0 | 1.56× faster |
| Output reuse: isfinite | 512 × 3, float64 | 460.0 | 295.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 2,050.0 | 1.56× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,600.0 | 7,425.0 | 1.56× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,600.0 | 1.56× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,850.0 | 2,460.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| var | 1,024 elements | 5,900.0 | 3,766.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| power | 1,024 elements | 6,847.3 | 4,368.9 | 1.57× faster |
| deg2rad | 3 elements | 226.4 | 144.4 | 1.57× faster |
| Arguments: transpose axes | 512 × 3, float64 | 455.0 | 290.0 | 1.57× faster |
| Array method: astype | 1,024 elements | 459.0 | 292.3 | 1.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| degrees | 3 elements | 216.3 | 137.2 | 1.58× faster |
| remainder | 3 elements | 262.5 | 166.4 | 1.58× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,310.0 | 830.0 | 1.58× faster |
| Output reuse: trunc | 8 × 3, float64 | 300.0 | 190.0 | 1.58× faster |
| Arguments: take clip | 512 × 3, float64 | 1,945.0 | 1,230.0 | 1.58× faster |
| rad2deg | 3 elements | 217.0 | 137.1 | 1.58× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| Output reuse: arcsin | 8 × 3, float64 | 380.0 | 240.0 | 1.58× faster |
| around.decimals | 1,024 elements | 2,128.0 | 1,343.5 | 1.58× faster |
| integer operator.greater | 1,024 elements, int64 | 414.2 | 261.2 | 1.59× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 730.0 | 460.0 | 1.59× faster |
| Output reuse: log2 | 8 × 3, float64 | 365.0 | 230.0 | 1.59× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,000.0 | 3,150.0 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,800.0 | 6,800.0 | 1.59× faster |
| sin out | 512 elements | 2,240.0 | 1,410.0 | 1.59× faster |
| array split | 1,024 elements | 4,459.5 | 2,805.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 2,200.0 | 1.59× faster |
| Output reuse: signbit | 512 × 3, float64 | 430.0 | 270.0 | 1.59× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,150.0 | 3,860.0 | 1.59× faster |
| Arguments: astype dtype | 512 × 3, float64 | 590.0 | 370.0 | 1.59× faster |
| iterable | 1,024 elements | 112.5 | 70.5 | 1.60× faster |
| integer operator.greater equal | 1,024 elements, int64 | 439.7 | 275.3 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| Output reuse: round | 512 × 3, float64 | 945.0 | 590.0 | 1.60× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,900.0 | 6,800.0 | 1.60× faster |
| Output reuse: power | 512 × 3, float64 | 10,660.0 | 6,650.0 | 1.60× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,800.0 | 1.60× faster |
| Array method: copy | 1,024 elements | 314.8 | 196.3 | 1.60× faster |
| integer operator.equal | 1,024 elements, int64 | 420.2 | 262.0 | 1.60× faster |
| Output reuse: log1p | 8 × 3, float64 | 385.0 | 240.0 | 1.60× faster |
| Output reuse: add | 512 × 3, float64 | 690.0 | 430.0 | 1.60× faster |
| integer operator.less | 1,024 elements, int64 | 415.9 | 259.1 | 1.61× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,360.0 | 1,470.0 | 1.61× faster |
| Array method: copy | 3 elements | 171.5 | 106.7 | 1.61× faster |
| var | 3 elements | 5,065.5 | 3,149.0 | 1.61× faster |
| less | 1,024 elements | 419.6 | 260.5 | 1.61× faster |
| random.rand | 1,024 elements | 3,911.5 | 2,427.5 | 1.61× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,530.0 | 4,670.0 | 1.61× faster |
| integer operator.less equal | 1,024 elements, int64 | 444.2 | 275.4 | 1.61× faster |
| indices | 32 × 32 | 2,362.0 | 1,463.0 | 1.61× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 650.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| Array protocol: unpickle | 3 int64 elements | 2,560.6 | 1,584.8 | 1.62× faster |
| pow | 3 elements | 259.3 | 160.1 | 1.62× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,280.0 | 790.0 | 1.62× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,800.0 | 1.62× faster |
| frombuffer.writable | 3 elements | 186.0 | 114.5 | 1.62× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,600.0 | 1.62× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 1,600.0 | 1.62× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,600.0 | 1,600.0 | 1.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| Arguments: take clip | 8 × 3, float64 | 780.0 | 480.0 | 1.62× faster |
| floor divide | 1,024 elements | 4,825.1 | 2,963.9 | 1.63× faster |
| Output reuse: minimum | 512 × 3, float64 | 880.0 | 540.0 | 1.63× faster |
| iterable | 3 elements | 112.5 | 69.0 | 1.63× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,300.0 | 5,700.0 | 1.63× faster |
| Output reuse: negative | 512 × 3, float64 | 490.0 | 300.0 | 1.63× faster |
| Output reuse: floor | 512 × 3, float64 | 490.0 | 300.0 | 1.63× faster |
| Output reuse: ceil | 512 × 3, float64 | 490.0 | 300.0 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 550.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,600.0 | 2,200.0 | 1.64× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,300.0 | 6,900.0 | 1.64× faster |
| Array method: flatten | 3 elements | 176.5 | 107.6 | 1.64× faster |
| pow | 1,024 elements | 6,791.3 | 4,140.1 | 1.64× faster |
| mod | 1,024 elements | 4,874.5 | 2,971.2 | 1.64× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,150.0 | 700.0 | 1.64× faster |
| Output reuse: maximum | 512 × 3, float64 | 880.0 | 535.0 | 1.64× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,050.0 | 5,500.0 | 1.65× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 340.0 | 1.65× faster |
| bitwise and | 1,024 elements | 472.4 | 286.6 | 1.65× faster |
| Output reuse: take | 8 × 3, float64 | 1,090.0 | 660.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 2,300.0 | 1.65× faster |
| where(condition): 2d | 8 × 2 | 480.0 | 290.0 | 1.66× faster |
| Output reuse: rint | 512 × 3, float64 | 480.0 | 290.0 | 1.66× faster |
| not equal | 1,024 elements | 439.3 | 265.4 | 1.66× faster |
| remainder | 1,024 elements | 4,869.8 | 2,940.3 | 1.66× faster |
| frombuffer.writable | 1,024 elements | 195.5 | 118.0 | 1.66× faster |
| bincount | 3 elements | 255.5 | 154.0 | 1.66× faster |
| Arguments: bincount weights | 512 elements | 990.0 | 595.0 | 1.66× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,440.1 | 4,470.0 | 1.66× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,225.0 | 4,340.0 | 1.66× faster |
| integer subtract | 1,024 elements, int64 | 478.0 | 287.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 5,700.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 6,900.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| Arguments: empty like shape | 8 × 3, float64 | 350.0 | 210.0 | 1.67× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| Output reuse: exp | 8 × 3, float64 | 350.0 | 210.0 | 1.67× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,500.0 | 9,290.0 | 1.67× faster |
| Array method: flatten | 1,024 elements | 327.7 | 196.4 | 1.67× faster |
| power | 3 elements | 269.7 | 161.6 | 1.67× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 6,950.0 | 1.67× faster |
| log1p | 1,024 elements | 4,986.5 | 2,987.0 | 1.67× faster |
| left shift | 1,024 elements | 502.4 | 300.8 | 1.67× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,540.0 | 920.0 | 1.67× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.0 | 340.0 | 1.68× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 479.4 | 285.2 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 2,200.0 | 1.68× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| fmin | 1,024 elements | 449.5 | 267.0 | 1.68× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 481.9 | 285.5 | 1.69× faster |
| integer not equal | 1,024 elements, int64 | 439.8 | 260.3 | 1.69× faster |
| floor divide | 3 elements | 250.0 | 147.9 | 1.69× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 2,300.0 | 1.70× faster |
| subtract | 3 elements | 255.6 | 150.5 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 850.0 | 500.0 | 1.70× faster |
| Output reuse: divide | 512 × 3, float64 | 740.0 | 435.0 | 1.70× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 5,700.0 | 1.70× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,400.0 | 1.70× faster |
| fmax | 1,024 elements | 452.0 | 265.0 | 1.71× faster |
| round.decimals | 1,024 elements | 2,204.0 | 1,291.0 | 1.71× faster |
| 2D vector subtraction | pre-existing rows | 266.6 | 156.0 | 1.71× faster |
| operator.xor | 1,024 elements | 509.5 | 298.1 | 1.71× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,950.0 | 6,400.0 | 1.71× faster |
| right shift | 1,024 elements | 576.7 | 336.8 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,450.0 | 1.72× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 290.0 | 1.72× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,950.0 | 1,130.0 | 1.73× faster |
| Output reuse: tan | 8 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| Output reuse: log10 | 8 × 3, float64 | 415.0 | 240.0 | 1.73× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,350.0 | 6,550.0 | 1.73× faster |
| take | 1,024 elements | 1,415.5 | 816.5 | 1.73× faster |
| Output reuse: logical not | 512 × 3, float64 | 980.0 | 565.0 | 1.73× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 590.0 | 340.0 | 1.74× faster |
| bitwise or | 1,024 elements | 520.4 | 299.8 | 1.74× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,900.0 | 1.74× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,950.0 | 6,300.0 | 1.74× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,000.0 | 6,900.0 | 1.74× faster |
| Arguments: take wrap | 8 × 3, float64 | 800.0 | 460.0 | 1.74× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 400.0 | 230.0 | 1.74× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,500.0 | 1.75× faster |
| vecdot | 1,024 elements | 862.5 | 494.0 | 1.75× faster |
| bitwise xor | 1,024 elements | 502.1 | 287.2 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| sqrt out | 8 elements | 280.0 | 160.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| Output reuse: sqrt | 8 × 3, float64 | 280.0 | 160.0 | 1.75× faster |
| integer operator.not equal | 1,024 elements, int64 | 471.7 | 269.2 | 1.75× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,300.0 | 1.75× faster |
| trunc | 1,024 elements | 391.5 | 223.0 | 1.76× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 510.0 | 290.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 2,100.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 2,100.0 | 1.76× faster |
| operator.left shift | 1,024 elements | 528.8 | 299.8 | 1.76× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 3,000.0 | 1.77× faster |
| logical and | 1,024 elements | 757.6 | 428.5 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| logical or | 1,024 elements | 749.4 | 423.3 | 1.77× faster |
| integer minimum | 1,024 elements, int64 | 424.5 | 239.7 | 1.77× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,345.0 | 2,449.0 | 1.77× faster |
| Output reuse: greater | 512 × 3, float64 | 630.0 | 355.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,550.0 | 2,000.0 | 1.77× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 6,800.0 | 1.78× faster |
| integer maximum | 1,024 elements, int64 | 429.5 | 241.2 | 1.78× faster |
| 3D vector subtraction | pre-existing rows | 266.2 | 149.4 | 1.78× faster |
| Output reuse: clip | 512 × 3, float64 | 1,800.0 | 1,010.0 | 1.78× faster |
| prod | 1,024 elements | 2,327.0 | 1,305.5 | 1.78× faster |
| isfinite | 1,024 elements | 353.5 | 198.0 | 1.79× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,250.0 | 700.0 | 1.79× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 280.0 | 1.79× faster |
| Output reuse: greater equal | 512 × 3, float64 | 625.0 | 350.0 | 1.79× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,200.0 | 2,350.0 | 1.79× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 420.0 | 235.0 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,900.0 | 1.79× faster |
| exp | 1,024 elements | 3,160.0 | 1,763.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 1,450.0 | 1.79× faster |
| 2D vector addition | pre-existing rows | 266.7 | 148.3 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,800.0 | 1,000.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 3,000.0 | 1.80× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,500.0 | 1.80× faster |
| Output reuse: equal | 512 × 3, float64 | 630.0 | 350.0 | 1.80× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,600.0 | 3,100.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 2,100.0 | 1.81× faster |
| Output reuse: sin | 8 × 3, float64 | 380.0 | 210.0 | 1.81× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,600.0 | 5,300.0 | 1.81× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,300.0 | 1.81× faster |
| ceil | 1,024 elements | 389.1 | 214.7 | 1.81× faster |
| integer operator.multiply | 1,024 elements, int64 | 642.5 | 354.5 | 1.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,600.0 | 1.81× faster |
| Output reuse: floor | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: ceil | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: invert | 8 × 3, int64 | 290.0 | 160.0 | 1.81× faster |
| signbit | 1,024 elements | 336.0 | 185.0 | 1.82× faster |
| 3D vector addition | pre-existing rows | 272.3 | 149.9 | 1.82× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 2,200.0 | 1.82× faster |
| fabs | 3 elements | 237.5 | 130.5 | 1.82× faster |
| integer operator.subtract | 1,024 elements, int64 | 507.5 | 278.8 | 1.82× faster |
| floor | 1,024 elements | 371.8 | 204.2 | 1.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,700.0 | 1.82× faster |
| Output reuse: sign | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: isnan | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 229.2 | 125.6 | 1.82× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,720.0 | 4,230.0 | 1.83× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,200.0 | 2,300.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,150.0 | 1.83× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,200.0 | 1.83× faster |
| logical xor | 3 elements | 245.8 | 134.5 | 1.83× faster |
| Output reuse: less | 512 × 3, float64 | 640.0 | 350.0 | 1.83× faster |
| Output reuse: less equal | 512 × 3, float64 | 640.0 | 350.0 | 1.83× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,300.0 | 1.83× faster |
| integer true divide | 1,024 elements, int64 | 1,208.9 | 660.3 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,750.0 | 1,500.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 6,600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 550.0 | 300.0 | 1.83× faster |
| trunc | 3 elements | 241.5 | 131.5 | 1.84× faster |
| integer multiply | 1,024 elements, int64 | 647.3 | 351.9 | 1.84× faster |
| divide | 3 elements | 237.0 | 128.8 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,500.0 | 1,900.0 | 1.84× faster |
| Output reuse: abs | 8 × 3, float64 | 295.0 | 160.0 | 1.84× faster |
| Output reuse: rint | 8 × 3, float64 | 295.0 | 160.0 | 1.84× faster |
| true divide | 3 elements | 237.9 | 129.0 | 1.84× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,700.0 | 5,800.0 | 1.84× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,200.0 | 3,900.0 | 1.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| integer operator.power | 1,024 elements, int64 | 1,500.3 | 812.2 | 1.85× faster |
| fmin.different | 1,024 elements | 430.5 | 233.0 | 1.85× faster |
| copysign | 3 elements | 259.0 | 140.0 | 1.85× faster |
| logical and | 3 elements | 247.8 | 133.9 | 1.85× faster |
| fromiter | 3 elements | 442.5 | 239.0 | 1.85× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 2,700.0 | 1.85× faster |
| sin out | 8 elements | 315.0 | 170.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 2,100.0 | 1.86× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: floor divide | 8 × 3, float64 | 520.0 | 280.0 | 1.86× faster |
| absolute | 1,024 elements | 365.3 | 196.5 | 1.86× faster |
| operator.right shift | 1,024 elements | 585.5 | 314.7 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,450.0 | 1.86× faster |
| rint | 1,024 elements | 404.5 | 217.0 | 1.86× faster |
| Output reuse: tan | 512 × 3, float64 | 5,800.0 | 3,110.0 | 1.86× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,935.0 | 16,050.0 | 1.87× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| Output reuse: vecdot | 8 × 3, float64 | 560.0 | 300.0 | 1.87× faster |
| square | 1,024 elements | 398.0 | 213.0 | 1.87× faster |
| integer pow | 1,024 elements, int64 | 1,508.4 | 806.6 | 1.87× faster |
| ndim | 1,024 elements | 159.0 | 85.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,550.0 | 1.87× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,500.0 | 5,600.0 | 1.88× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,250.0 | 1,200.0 | 1.88× faster |
| Output reuse: isfinite | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: signbit | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| integer divmod | 3 elements, int64 | 542.9 | 289.5 | 1.88× faster |
| Output reuse: isinf | 8 × 3, float64 | 310.0 | 165.0 | 1.88× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 940.0 | 500.0 | 1.88× faster |
| hypot | 3 elements | 244.6 | 130.1 | 1.88× faster |
| Output reuse: fabs | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,550.0 | 5,600.0 | 1.88× faster |
| arange | 3 elements | 272.1 | 144.4 | 1.88× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 2,700.0 | 1.89× faster |
| 2D vector component-wise multiplication | pre-existing rows | 280.6 | 148.4 | 1.89× faster |
| Output reuse: fmax | 512 × 3, float64 | 870.0 | 460.0 | 1.89× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,500.0 | 5,550.0 | 1.89× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,600.0 | 5,600.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| ndim | 3 elements | 160.0 | 84.5 | 1.89× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,000.0 | 5,800.0 | 1.90× faster |
| 3D vector component-wise multiplication | pre-existing rows | 284.4 | 149.9 | 1.90× faster |
| integer divide | 1,024 elements, int64 | 1,204.1 | 634.4 | 1.90× faster |
| log10 | 1,024 elements | 5,209.5 | 2,743.5 | 1.90× faster |
| Output reuse: cos | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| Output reuse: arccos | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| logical not | 1,024 elements | 670.7 | 352.5 | 1.90× faster |
| fmax | 3 elements | 289.5 | 152.0 | 1.90× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,400.0 | 6,500.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| operator.divmod | 3 elements | 578.6 | 302.9 | 1.91× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,250.0 | 1,700.0 | 1.91× faster |
| Output reuse: fmin | 512 × 3, float64 | 880.0 | 460.0 | 1.91× faster |
| rint | 3 elements | 242.0 | 126.5 | 1.91× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 5,800.0 | 1.91× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,900.0 | 1.92× faster |
| fmin | 3 elements | 272.0 | 142.0 | 1.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| logical or | 3 elements | 248.6 | 129.7 | 1.92× faster |
| square | 3 elements | 242.5 | 126.5 | 1.92× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,795.0 | 16,030.0 | 1.92× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 260.0 | 1.92× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 260.0 | 1.92× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,200.0 | 5,300.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,350.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 2,800.0 | 1.93× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,400.0 | 1.93× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,140.0 | 4,220.0 | 1.93× faster |
| Output reuse: invert | 512 × 3, int64 | 560.0 | 290.0 | 1.93× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,425.0 | 15,220.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,500.0 | 1.93× faster |
| unique: return counts | 512 elements | 7,565.0 | 3,910.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| Arguments: tobytes order | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: cos | 512 × 3, float64 | 5,525.0 | 2,850.0 | 1.94× faster |
| expm1 | 1,024 elements | 3,848.5 | 1,983.5 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,700.0 | 1.94× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,850.0 | 6,600.0 | 1.95× faster |
| random.uniform | 1,024 elements | 4,831.0 | 2,479.0 | 1.95× faster |
| empty like | 3 elements | 209.5 | 107.5 | 1.95× faster |
| Output reuse: power | 8 × 3, float64 | 585.0 | 300.0 | 1.95× faster |
| integer power | 1,024 elements, int64 | 1,503.9 | 771.0 | 1.95× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 645.0 | 330.0 | 1.95× faster |
| arctan | 3 elements | 238.5 | 122.0 | 1.95× faster |
| less equal | 3 elements | 248.7 | 127.0 | 1.96× faster |
| exp | 3 elements | 241.0 | 123.0 | 1.96× faster |
| log | 3 elements | 242.0 | 123.5 | 1.96× faster |
| integer not equal | 3 elements, int64 | 245.7 | 125.3 | 1.96× faster |
| frombuffer | 3 elements | 231.5 | 118.0 | 1.96× faster |
| Output reuse: remainder | 8 × 3, float64 | 520.0 | 265.0 | 1.96× faster |
| Array protocol: pickle | 3 int64 elements | 3,875.2 | 1,974.3 | 1.96× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 580.0 | 1.97× faster |
| Output reuse: expm1 | 512 × 3, float64 | 6,145.0 | 3,120.0 | 1.97× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 367.5 | 186.5 | 1.97× faster |
| Output reuse: not equal | 512 × 3, float64 | 690.0 | 350.0 | 1.97× faster |
| log10 | 3 elements | 243.5 | 123.5 | 1.97× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,245.2 | 631.2 | 1.97× faster |
| Output reuse: sin | 512 × 3, float64 | 5,860.0 | 2,970.0 | 1.97× faster |
| ceil | 3 elements | 229.5 | 115.7 | 1.98× faster |
| integer floor divide | 3 elements, int64 | 241.7 | 121.8 | 1.98× faster |
| integer negative | 1,024 elements, int64 | 376.6 | 189.7 | 1.99× faster |
| copy | 1,024 elements | 453.5 | 228.0 | 1.99× faster |
| maximum | 3 elements | 248.5 | 124.9 | 1.99× faster |
| cos | 3 elements | 218.7 | 109.9 | 1.99× faster |
| normalize | 1,024 elements | 1,851.5 | 930.1 | 1.99× faster |
| floor | 3 elements | 217.8 | 109.4 | 1.99× faster |
| log1p | 3 elements | 244.0 | 122.5 | 1.99× faster |
| abs | 1,024 elements | 374.6 | 187.7 | 2.00× faster |
| expm1 | 3 elements | 249.5 | 125.0 | 2.00× faster |
| split | 1,024 elements | 4,886.0 | 2,447.5 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,600.0 | 5,800.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,350.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,350.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 650.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 550.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Output reuse: sinh | 8 × 3, float64 | 440.0 | 220.0 | 2.00× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,940.0 | 970.0 | 2.00× faster |
| Output reuse: left shift | 512 × 3, int64 | 780.0 | 390.0 | 2.00× faster |
| log2 | 3 elements | 243.5 | 121.5 | 2.00× faster |
| linalg.norm | 1,024 elements | 1,204.2 | 600.5 | 2.01× faster |
| not equal | 3 elements | 247.5 | 123.4 | 2.01× faster |
| atleast 2d | 1,024 elements | 390.5 | 194.5 | 2.01× faster |
| bitwise xor | 3 elements | 240.8 | 119.9 | 2.01× faster |
| arctan2 | 3 elements | 257.1 | 127.9 | 2.01× faster |
| frombuffer | 1,024 elements | 231.5 | 115.0 | 2.01× faster |
| bitwise or | 3 elements | 244.1 | 121.0 | 2.02× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,320.0 | 1,150.0 | 2.02× faster |
| integer pow | 3 elements, int64 | 240.7 | 119.3 | 2.02× faster |
| Array method: min | 1,024 elements | 494.2 | 244.8 | 2.02× faster |
| arcsin | 3 elements | 246.5 | 122.0 | 2.02× faster |
| atleast 2d | 3 elements | 391.0 | 193.5 | 2.02× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 890.0 | 440.0 | 2.02× faster |
| integer greater | 3 elements, int64 | 242.4 | 119.7 | 2.03× faster |
| Output reuse: right shift | 512 × 3, int64 | 790.0 | 390.0 | 2.03× faster |
| greater equal | 3 elements | 260.5 | 128.5 | 2.03× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,095.0 | 540.0 | 2.03× faster |
| minimum | 3 elements | 246.9 | 121.7 | 2.03× faster |
| Array method: astype | 3 elements | 232.5 | 114.5 | 2.03× faster |
| interp.periodic | 1,024 elements | 26,411.0 | 13,004.0 | 2.03× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,250.0 | 1,600.0 | 2.03× faster |
| integer less | 3 elements, int64 | 245.9 | 120.9 | 2.03× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 895.0 | 440.0 | 2.03× faster |
| bitwise and | 3 elements | 254.9 | 125.2 | 2.04× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,300.0 | 2.04× faster |
| column stack | 1,024 elements | 1,654.5 | 811.0 | 2.04× faster |
| bincount | 1,024 elements | 1,318.0 | 646.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,900.0 | 2,400.0 | 2.04× faster |
| integer power | 3 elements, int64 | 243.0 | 119.0 | 2.04× faster |
| integer operator.add | 1,024 elements, int64 | 498.5 | 243.9 | 2.04× faster |
| integer equal | 3 elements, int64 | 244.7 | 119.6 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 2,100.0 | 2.05× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,290.0 | 630.0 | 2.05× faster |
| left shift | 3 elements | 243.8 | 119.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 2,000.0 | 2.05× faster |
| 3D vector component-wise division | pre-existing rows | 258.0 | 125.8 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,900.0 | 2.05× faster |
| greater | 3 elements | 251.3 | 122.4 | 2.05× faster |
| integer mod | 3 elements, int64 | 254.6 | 123.9 | 2.05× faster |
| less | 3 elements | 251.0 | 122.1 | 2.06× faster |
| Array method: max | 1,024 elements | 480.9 | 233.5 | 2.06× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,320.0 | 15,175.0 | 2.06× faster |
| array split | 3 elements | 3,865.5 | 1,871.0 | 2.07× faster |
| right shift | 3 elements | 256.6 | 124.2 | 2.07× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| integer greater equal | 3 elements, int64 | 245.4 | 118.7 | 2.07× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,550.0 | 2,200.0 | 2.07× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,000.0 | 5,800.0 | 2.07× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,000.0 | 5,800.0 | 2.07× faster |
| diagonal | 1 × 3 | 523.5 | 253.0 | 2.07× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,700.0 | 5,650.0 | 2.07× faster |
| integer add | 1,024 elements, int64 | 488.4 | 235.8 | 2.07× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| integer multiply | 3 elements, int64 | 244.7 | 118.1 | 2.07× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,050.0 | 3,400.0 | 2.07× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,350.0 | 2.07× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,350.0 | 2.07× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,900.0 | 5,700.0 | 2.09× faster |
| integer remainder | 3 elements, int64 | 243.8 | 116.7 | 2.09× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 460.0 | 220.0 | 2.09× faster |
| 2D vector component-wise division | pre-existing rows | 259.9 | 124.2 | 2.09× faster |
| Output reuse: take | 512 × 3, float64 | 2,030.0 | 970.0 | 2.09× faster |
| bitwise invert | 3 elements | 218.7 | 104.5 | 2.09× faster |
| integer operator.greater equal | 3 elements, int64 | 265.2 | 126.6 | 2.09× faster |
| arcsinh | 3 elements | 253.5 | 121.0 | 2.10× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,050.0 | 500.0 | 2.10× faster |
| integer positive | 3 elements, int64 | 219.0 | 104.1 | 2.10× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 2,800.0 | 2.11× faster |
| integer operator.negative | 1,024 elements, int64 | 393.5 | 186.7 | 2.11× faster |
| integer add | 3 elements, int64 | 254.3 | 120.6 | 2.11× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,455.0 | 690.0 | 2.11× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,540.0 | 730.0 | 2.11× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,800.0 | 2.11× faster |
| diagonal | 32 × 32 | 533.5 | 252.0 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,700.0 | 2.12× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,970.0 | 3,760.0 | 2.12× faster |
| equal | 3 elements | 260.2 | 122.7 | 2.12× faster |
| integer negative | 3 elements, int64 | 218.9 | 103.1 | 2.12× faster |
| integer less equal | 3 elements, int64 | 261.7 | 123.2 | 2.12× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 850.0 | 400.0 | 2.12× faster |
| integer absolute | 3 elements, int64 | 215.9 | 101.6 | 2.13× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 5,500.0 | 2.13× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 2,300.0 | 2.13× faster |
| invert | 3 elements | 213.9 | 100.3 | 2.13× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,500.0 | 2.13× faster |
| signbit | 3 elements | 240.0 | 112.5 | 2.13× faster |
| tan | 1,024 elements | 4,388.7 | 2,055.0 | 2.14× faster |
| tan | 3 elements | 220.5 | 103.2 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| size | 1,024 elements | 200.5 | 93.5 | 2.14× faster |
| Output reuse: divide | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| size | 3 elements | 199.0 | 92.5 | 2.15× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,130.0 | 525.0 | 2.15× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,300.0 | 5,700.0 | 2.16× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 410.0 | 190.0 | 2.16× faster |
| integer maximum | 3 elements, int64 | 238.6 | 110.4 | 2.16× faster |
| integer subtract | 3 elements, int64 | 244.5 | 113.0 | 2.16× faster |
| fmin.different | 3 elements | 243.5 | 112.5 | 2.16× faster |
| isscalar | 3 elements | 525.0 | 242.5 | 2.16× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| integer minimum | 3 elements, int64 | 252.3 | 116.4 | 2.17× faster |
| operator.right shift | 3 elements | 267.3 | 123.3 | 2.17× faster |
| isfinite | 3 elements | 245.0 | 113.0 | 2.17× faster |
| logical not | 3 elements | 218.6 | 100.8 | 2.17× faster |
| isinf | 3 elements | 244.0 | 112.5 | 2.17× faster |
| bitwise not | 3 elements | 215.9 | 99.3 | 2.17× faster |
| isscalar | 1,024 elements | 529.5 | 243.5 | 2.17× faster |
| sin | 3 elements | 228.6 | 105.0 | 2.18× faster |
| integer operator.power | 3 elements, int64 | 259.1 | 119.0 | 2.18× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,000.0 | 5,500.0 | 2.18× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,100.0 | 2.18× faster |
| positive | 3 elements | 217.3 | 99.5 | 2.18× faster |
| squeeze | 1 × 16 × 64 | 231.5 | 106.0 | 2.18× faster |
| operator.floordiv | 3 elements | 265.2 | 121.3 | 2.19× faster |
| copy | 3 elements | 301.0 | 137.5 | 2.19× faster |
| empty like | 1,024 elements | 231.0 | 105.5 | 2.19× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,050.0 | 2.19× faster |
| sinh | 3 elements | 264.0 | 120.5 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,300.0 | 4,700.0 | 2.19× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,500.0 | 5,700.0 | 2.19× faster |
| isnan | 3 elements | 247.0 | 112.5 | 2.20× faster |
| integer operator.equal | 3 elements, int64 | 268.1 | 122.0 | 2.20× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,100.0 | 5,500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: add | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| negative | 1,024 elements | 413.9 | 187.0 | 2.21× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| integer operator.not equal | 3 elements, int64 | 266.4 | 120.1 | 2.22× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 5,500.0 | 2.22× faster |
| sign | 3 elements | 219.4 | 98.8 | 2.22× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| integer operator.bitwise or | 3 elements, int64 | 265.2 | 118.7 | 2.23× faster |
| Output reuse: stack | 512 × 3, float64 | 4,720.0 | 2,110.0 | 2.24× faster |
| integer abs | 3 elements, int64 | 216.1 | 96.6 | 2.24× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,700.0 | 2,100.0 | 2.24× faster |
| integer operator.less | 3 elements, int64 | 266.4 | 118.8 | 2.24× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,650.0 | 2.24× faster |
| integer operator.less equal | 3 elements, int64 | 267.6 | 119.3 | 2.24× faster |
| operator.xor | 3 elements | 267.3 | 119.1 | 2.24× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,350.0 | 600.0 | 2.25× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,900.0 | 4,400.0 | 2.25× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,350.0 | 600.0 | 2.25× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,200.0 | 2.25× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 800.0 | 2.25× faster |
| sqrt | 3 elements | 212.8 | 94.5 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,500.0 | 4,200.0 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,500.0 | 4,200.0 | 2.26× faster |
| arccos | 3 elements | 230.6 | 101.9 | 2.26× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Output reuse: multiply | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Output reuse: minimum | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Output reuse: fmin | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| 3D vector unary plus | pre-existing rows | 234.6 | 103.3 | 2.27× faster |
| operator.left shift | 3 elements | 271.4 | 119.3 | 2.27× faster |
| integer operator.greater | 3 elements, int64 | 278.4 | 122.3 | 2.28× faster |
| 3D vector absolute value | pre-existing rows | 216.2 | 94.6 | 2.29× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,900.0 | 5,200.0 | 2.29× faster |
| integer operator.remainder | 3 elements, int64 | 265.7 | 116.0 | 2.29× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,750.0 | 1,200.0 | 2.29× faster |
| split | 3 elements | 4,410.0 | 1,922.0 | 2.29× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| abs | 3 elements | 229.1 | 99.6 | 2.30× faster |
| searchsorted | 1,024 elements | 9,146.5 | 3,973.5 | 2.30× faster |
| negative | 3 elements | 217.7 | 94.4 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| absolute | 3 elements | 218.8 | 94.7 | 2.31× faster |
| sin | 1,024 elements | 3,932.3 | 1,699.5 | 2.31× faster |
| Output reuse: subtract | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: hypot | 8 × 3, float64 | 510.0 | 220.0 | 2.32× faster |
| integer operator.add | 3 elements, int64 | 264.8 | 114.2 | 2.32× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,550.0 | 2.32× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,550.0 | 2.32× faster |
| Output reuse: exp | 512 × 3, float64 | 4,860.0 | 2,090.0 | 2.33× faster |
| integer abs | 1,024 elements, int64 | 434.1 | 186.6 | 2.33× faster |
| integer operator.absolute | 3 elements, int64 | 231.5 | 99.5 | 2.33× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,095.0 | 470.0 | 2.33× faster |
| integer positive | 1,024 elements, int64 | 453.3 | 194.3 | 2.33× faster |
| integer operator.multiply | 3 elements, int64 | 266.9 | 114.4 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 600.0 | 2.33× faster |
| integer operator.negative | 3 elements, int64 | 239.2 | 102.5 | 2.33× faster |
| copysign | 1,024 elements | 702.5 | 301.0 | 2.33× faster |
| Array method: max | 3 elements | 360.5 | 154.1 | 2.34× faster |
| 2D vector absolute value | pre-existing rows | 217.6 | 93.0 | 2.34× faster |
| Output reuse: fmax | 8 × 3, float64 | 445.0 | 190.0 | 2.34× faster |
| bitwise not | 1,024 elements | 447.0 | 190.4 | 2.35× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,350.0 | 1,000.0 | 2.35× faster |
| Arguments: tobytes order | 512 × 3, float64 | 800.0 | 340.0 | 2.35× faster |
| integer absolute | 1,024 elements, int64 | 458.2 | 194.7 | 2.35× faster |
| integer operator.bitwise and | 3 elements, int64 | 281.3 | 119.5 | 2.35× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| Output reuse: copysign | 8 × 3, float64 | 425.0 | 180.0 | 2.36× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 470.0 | 2.36× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,300.0 | 5,200.0 | 2.37× faster |
| integer operator.subtract | 3 elements, int64 | 266.7 | 112.7 | 2.37× faster |
| invert | 1,024 elements | 447.3 | 188.9 | 2.37× faster |
| Output reuse: maximum | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| integer operator.positive | 3 elements, int64 | 230.9 | 97.3 | 2.37× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| result type | 1,024 elements | 165.5 | 69.4 | 2.38× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,400.0 | 2.39× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,050.0 | 440.0 | 2.39× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,375.0 | 990.0 | 2.40× faster |
| integer operator.invert | 3 elements, int64 | 234.1 | 97.5 | 2.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,100.0 | 1,700.0 | 2.41× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,200.0 | 2.42× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 750.0 | 310.0 | 2.42× faster |
| 2D vector unary plus | pre-existing rows | 245.3 | 101.3 | 2.42× faster |
| Array method: min | 3 elements | 352.7 | 145.6 | 2.42× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,110.0 | 870.0 | 2.43× faster |
| result type | 3 elements | 168.1 | 69.3 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,915.0 | 1,200.0 | 2.43× faster |
| integer operator.absolute | 1,024 elements, int64 | 448.0 | 183.8 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 4,100.0 | 2.44× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,350.0 | 2.44× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,350.0 | 2.44× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,900.0 | 2,000.0 | 2.45× faster |
| Output reuse: round | 8 × 3, float64 | 785.0 | 320.0 | 2.45× faster |
| bool | scalar 3 | 184.0 | 75.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 4,350.0 | 2.46× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,550.0 | 630.0 | 2.46× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| integer operator.invert | 1,024 elements, int64 | 454.0 | 184.4 | 2.46× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,270.0 | 515.0 | 2.47× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,200.0 | 1,700.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,700.0 | 1,900.0 | 2.47× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,450.0 | 3,000.0 | 2.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,100.0 | 1,650.0 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,200.0 | 4,100.0 | 2.49× faster |
| vstack | 1,024 elements | 1,666.5 | 669.5 | 2.49× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,600.0 | 640.0 | 2.50× faster |
| bitwise invert | 1,024 elements | 474.1 | 189.5 | 2.50× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 8,080.0 | 3,220.0 | 2.51× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,300.0 | 4,900.0 | 2.51× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,540.0 | 1,410.0 | 2.51× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,105.0 | 440.0 | 2.51× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,900.0 | 5,100.0 | 2.53× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,900.0 | 4,700.0 | 2.53× faster |
| integer operator.positive | 1,024 elements, int64 | 474.3 | 187.3 | 2.53× faster |
| repeat | 1,024 elements | 1,891.5 | 745.5 | 2.54× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,300.0 | 2.54× faster |
| column stack | 3 elements | 1,119.5 | 440.0 | 2.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,200.0 | 4,000.0 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,700.0 | 3,800.0 | 2.55× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,000.0 | 4,700.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| Output reuse: greater | 8 × 3, float64 | 435.0 | 170.0 | 2.56× faster |
| unravel index | 1,024 elements | 1,900.5 | 742.0 | 2.56× faster |
| where(condition): 2d | 512 × 2 | 4,105.0 | 1,600.0 | 2.57× faster |
| arcsinh | 1,024 elements | 6,900.5 | 2,685.5 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,955.0 | 760.0 | 2.57× faster |
| Array method: prod | 3 elements | 443.5 | 172.0 | 2.58× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 850.0 | 2.59× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 850.0 | 2.59× faster |
| Output reuse: equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: not equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: less equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,150.0 | 830.0 | 2.59× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,850.0 | 1,100.0 | 2.59× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 2,300.0 | 2.61× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,300.0 | 2.62× faster |
| shape | 3 elements | 182.0 | 69.5 | 2.62× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,205.0 | 460.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 2,400.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,000.0 | 2.62× faster |
| shape | 1,024 elements | 183.0 | 69.5 | 2.63× faster |
| Output reuse: sum | 512 × 3, float64 | 4,740.0 | 1,800.0 | 2.63× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 4,100.0 | 2.63× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| bool | scalar 1,024 | 196.5 | 74.5 | 2.64× faster |
| Arguments: unique equal nan | 512 elements | 6,890.0 | 2,610.0 | 2.64× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 4,050.0 | 2.64× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,140.0 | 810.0 | 2.64× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,200.0 | 2.64× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 4,200.0 | 2.64× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,110.0 | 420.0 | 2.64× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,110.0 | 420.0 | 2.64× faster |
| array equiv | 1,024 elements | 1,296.5 | 490.5 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,500.0 | 1,700.0 | 2.65× faster |
| Output reuse: less | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| Output reuse: greater equal | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| unravel index | 3 elements | 548.5 | 206.5 | 2.66× faster |
| 3D vector negation | pre-existing rows | 246.6 | 92.5 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,270.0 | 850.0 | 2.67× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 4,000.0 | 2.68× faster |
| Arguments: index range | 512 × 3, float64 | 17,045.0 | 6,370.0 | 2.68× faster |
| diag | 32 elements | 980.0 | 366.0 | 2.68× faster |
| cos | 1,024 elements | 4,471.7 | 1,667.2 | 2.68× faster |
| full | 1,024 elements | 714.5 | 266.0 | 2.69× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,100.0 | 5,600.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| intp | scalar 1,024 | 213.5 | 79.0 | 2.70× faster |
| nonzero | 3 elements | 411.0 | 151.5 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,140.0 | 420.0 | 2.71× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,820.0 | 670.0 | 2.72× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,850.0 | 680.0 | 2.72× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,600.0 | 950.0 | 2.74× faster |
| Arguments: reshape copy | 8 × 3, float64 | 795.0 | 290.0 | 2.74× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,975.0 | 1,450.0 | 2.74× faster |
| array equal | 1,024 elements | 1,097.5 | 400.0 | 2.74× faster |
| arccos | 1,024 elements | 4,347.0 | 1,583.5 | 2.75× faster |
| ones | 1,024 elements | 777.1 | 282.9 | 2.75× faster |
| round.decimals | 3 elements | 1,613.0 | 587.0 | 2.75× faster |
| vstack | 3 elements | 1,291.5 | 470.0 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,850.0 | 5,400.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D vector negation | pre-existing rows | 249.9 | 90.8 | 2.75× faster |
| around.decimals | 3 elements | 1,613.0 | 584.0 | 2.76× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,100.0 | 2,200.0 | 2.77× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,830.0 | 1,380.0 | 2.78× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 284.5 | 102.5 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,500.0 | 4,500.0 | 2.78× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,750.0 | 1,700.0 | 2.79× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,600.0 | 4,500.0 | 2.80× faster |
| sinh | 1,024 elements | 6,419.0 | 2,284.0 | 2.81× faster |
| Output reuse: stack | 8 × 3, float64 | 1,660.0 | 590.0 | 2.81× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 5,400.0 | 2.81× faster |
| outer | 1,024 elements | 6,423.0 | 2,277.5 | 2.82× faster |
| divmod | 3 elements | 594.2 | 210.3 | 2.83× faster |
| Output reuse: positive | 512 × 3, float64 | 820.0 | 290.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,230.0 | 780.0 | 2.86× faster |
| Output reuse: std | 512 × 3, float64 | 14,645.0 | 5,120.0 | 2.86× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,600.0 | 4,400.0 | 2.86× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,900.0 | 5,200.0 | 2.87× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,200.0 | 5,300.0 | 2.87× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| stack | 1,024 elements | 1,789.1 | 621.7 | 2.88× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,678.0 | 7,528.3 | 2.88× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 11,080.0 | 3,840.0 | 2.89× faster |
| transpose | 16 × 64 | 306.0 | 106.0 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| nanmin | 1,024 elements, finite/NaN | 1,769.5 | 612.5 | 2.89× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,200.0 | 4,200.0 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| count nonzero | 3 elements | 221.5 | 76.0 | 2.91× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,750.0 | 600.0 | 2.92× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,300.0 | 2,500.0 | 2.92× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,900.0 | 5,100.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,525.0 | 520.0 | 2.93× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,750.0 | 2,300.0 | 2.93× faster |
| full like | 1,024 elements | 872.5 | 297.0 | 2.94× faster |
| nonzero | 1,024 elements | 2,286.0 | 777.0 | 2.94× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 409.0 | 138.7 | 2.95× faster |
| all | 1,024 elements | 1,390.5 | 470.0 | 2.96× faster |
| Array method: any | 3 elements | 715.5 | 241.0 | 2.97× faster |
| Arguments: interp period | 512 elements | 9,925.0 | 3,340.0 | 2.97× faster |
| matmul | 3 elements | 451.5 | 151.5 | 2.98× faster |
| array equiv | 3 elements | 1,043.5 | 349.5 | 2.99× faster |
| Output reuse: clip | 8 × 3, float64 | 1,435.0 | 480.0 | 2.99× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 6,450.0 | 2.99× faster |
| diag | 3 elements | 765.5 | 255.5 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| transpose | 1 × 3 | 317.0 | 105.5 | 3.00× faster |
| nanmax | 1,024 elements, finite/NaN | 1,936.5 | 643.0 | 3.01× faster |
| squared distance | 1,024 elements | 1,257.8 | 417.4 | 3.01× faster |
| int64 | scalar 3 | 211.5 | 70.0 | 3.02× faster |
| eye | 32 × 32 | 1,041.0 | 344.5 | 3.02× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,100.0 | 690.0 | 3.04× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| Array protocol: iter | 3 int64 elements | 454.0 | 148.8 | 3.05× faster |
| Array protocol: iter | 1,024 int64 elements | 22,426.0 | 7,348.2 | 3.05× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 850.0 | 3.06× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,000.0 | 6,200.0 | 3.06× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,840.0 | 600.0 | 3.07× faster |
| Array protocol: repr | 1,024 int64 elements | 17,618.5 | 5,736.3 | 3.07× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,150.0 | 700.0 | 3.07× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| intp | scalar 3 | 217.0 | 70.5 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,200.0 | 3.09× faster |
| eye | 2 × 2 | 753.0 | 243.5 | 3.09× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,100.0 | 3.10× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| int64 | scalar 1,024 | 215.5 | 69.5 | 3.10× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,200.0 | 4,900.0 | 3.10× faster |
| Array method: sum | 1,024 elements | 528.4 | 170.0 | 3.11× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,810.0 | 4,760.0 | 3.11× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,050.0 | 1,300.0 | 3.12× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,050.0 | 3.12× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 800.0 | 3.12× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,300.0 | 3.13× faster |
| Arguments: std correction | 512 × 3, float64 | 14,820.0 | 4,710.0 | 3.15× faster |
| flatnonzero | 1,024 elements | 2,642.5 | 839.5 | 3.15× faster |
| diff | 1,024 elements | 1,613.5 | 512.0 | 3.15× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,250.0 | 2,300.0 | 3.15× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 190.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| random.randint | 1,024 elements | 8,715.0 | 2,747.0 | 3.17× faster |
| positive | 1,024 elements | 605.4 | 190.8 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,300.0 | 3.17× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,000.0 | 4,700.0 | 3.19× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,050.0 | 640.0 | 3.20× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 504.5 | 157.5 | 3.20× faster |
| Output reuse: sinh | 512 × 3, float64 | 10,260.0 | 3,200.0 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| random.rand | 3 elements | 401.5 | 125.0 | 3.21× faster |
| stack | 3 elements | 1,316.3 | 409.6 | 3.21× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| isneginf | 1,024 elements | 1,114.5 | 345.5 | 3.23× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 650.0 | 3.23× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 507.2 | 156.9 | 3.23× faster |
| 2D vector addition | indexed row, tuple as left operand | 509.0 | 157.2 | 3.24× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,100.0 | 3.24× faster |
| Output reuse: mean | 512 × 3, float64 | 5,870.0 | 1,810.0 | 3.24× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,240.0 | 690.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,930.0 | 590.0 | 3.27× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 550.0 | 3.27× faster |
| trace | 32 × 32 | 763.0 | 232.5 | 3.28× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,950.0 | 3.28× faster |
| reshape | 3 elements | 576.0 | 175.0 | 3.29× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 519.5 | 157.5 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,000.0 | 3.30× faster |
| linspace: dtype=float64 | 512 samples | 3,485.0 | 1,055.0 | 3.30× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,200.0 | 4,900.0 | 3.31× faster |
| argmax | 1,024 elements | 1,108.0 | 335.0 | 3.31× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,150.0 | 650.0 | 3.31× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,630.0 | 4,720.0 | 3.31× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,200.0 | 3.32× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,200.0 | 3.32× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,600.0 | 4,700.0 | 3.32× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 514.6 | 155.0 | 3.32× faster |
| ix  | 1,024 elements | 1,667.8 | 501.5 | 3.33× faster |
| sort | 3 elements, non-monotonic | 606.5 | 182.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,050.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,275.0 | 380.0 | 3.36× faster |
| Arguments: index range | 8 × 3, float64 | 1,510.0 | 450.0 | 3.36× faster |
| trace | 1 × 3 | 751.5 | 223.5 | 3.36× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,035.0 | 605.0 | 3.36× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 950.0 | 3.37× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 507.4 | 150.6 | 3.37× faster |
| cumprod | 1,024 elements | 4,647.9 | 1,377.2 | 3.37× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,050.0 | 1,200.0 | 3.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| 3D vector addition | indexed row, tuple as left operand | 520.6 | 153.4 | 3.39× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 850.0 | 3.41× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,150.0 | 1,800.0 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,850.0 | 2,000.0 | 3.43× faster |
| array equal | 3 elements | 937.0 | 273.5 | 3.43× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,400.0 | 700.0 | 3.43× faster |
| fliplr | 1,024 elements | 276.0 | 80.5 | 3.43× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,820.0 | 530.0 | 3.43× faster |
| Array method: sum | 3 elements | 368.3 | 107.0 | 3.44× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,100.0 | 900.0 | 3.44× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 534.4 | 155.1 | 3.45× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,810.0 | 525.0 | 3.45× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,450.0 | 1,000.0 | 3.45× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 6,000.0 | 3.45× faster |
| reshape | 1,024 elements | 666.5 | 193.0 | 3.45× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 6,100.0 | 3.46× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,100.0 | 2,050.0 | 3.46× faster |
| 2D vector addition | indexed row, tuple as right operand | 514.8 | 148.5 | 3.47× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,100.0 | 605.0 | 3.47× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 525.1 | 150.4 | 3.49× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 513.3 | 147.0 | 3.49× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 2,000.0 | 3.50× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,135.0 | 610.0 | 3.50× faster |
| fliplr | 3 elements | 283.5 | 80.5 | 3.52× faster |
| frombuffer.offset | 3 elements | 407.0 | 115.5 | 3.52× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,745.0 | 1,345.0 | 3.53× faster |
| linspace: dtype=int64 | 512 samples | 4,215.0 | 1,190.0 | 3.54× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| Output reuse: argmin | 8 × 3, float64 | 780.0 | 220.0 | 3.55× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,720.0 | 485.0 | 3.55× faster |
| broadcast arrays | 1,024 elements | 908.0 | 256.0 | 3.55× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,100.0 | 310.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| Array method: any | 1,024 elements | 861.5 | 242.0 | 3.56× faster |
| frombuffer.offset | 1,024 elements | 415.0 | 116.5 | 3.56× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,740.0 | 1,325.0 | 3.58× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,150.0 | 600.0 | 3.58× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| Arguments: full like shape | 8 × 3, float64 | 900.0 | 250.0 | 3.60× faster |
| 3D vector addition | indexed row, tuple as right operand | 531.3 | 147.3 | 3.61× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,250.0 | 900.0 | 3.61× faster |
| vecdot | 3 elements | 401.5 | 111.0 | 3.62× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,150.0 | 1,700.0 | 3.62× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 419.1 | 115.7 | 3.62× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 534.7 | 147.5 | 3.63× faster |
| broadcast arrays | 3 elements | 915.5 | 252.5 | 3.63× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,865.0 | 790.0 | 3.63× faster |
| Output reuse: argmax | 8 × 3, float64 | 780.0 | 215.0 | 3.63× faster |
| identity | 32 × 32 | 1,382.5 | 380.0 | 3.64× faster |
| Arguments: ones like shape | 8 × 3, float64 | 910.0 | 250.0 | 3.64× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,130.0 | 310.0 | 3.65× faster |
| ix  | 3 elements | 1,630.9 | 445.9 | 3.66× faster |
| integer divide | 3 elements, int64 | 519.6 | 141.9 | 3.66× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,200.0 | 600.0 | 3.67× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 551.7 | 150.4 | 3.67× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 537.7 | 146.4 | 3.67× faster |
| moveaxis | 16 × 64 | 2,024.5 | 550.0 | 3.68× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.0 | 575.0 | 3.69× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,030.0 | 1,360.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,000.0 | 2,430.1 | 3.70× faster |
| moveaxis | 1 × 3 | 2,043.0 | 551.5 | 3.70× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 815.0 | 220.0 | 3.70× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,600.0 | 700.0 | 3.71× faster |
| integer operator.matmul | 3 elements, int64 | 461.7 | 124.3 | 3.71× faster |
| flatnonzero | 3 elements | 768.5 | 206.5 | 3.72× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,050.0 | 1,355.0 | 3.73× faster |
| linspace: dtype=bool | 512 samples | 3,810.0 | 1,020.0 | 3.74× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| linspace: retstep=True | 512 samples | 3,230.0 | 860.0 | 3.76× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 905.0 | 240.0 | 3.77× faster |
| Arguments: searchsorted right | 512 elements | 830.0 | 220.0 | 3.77× faster |
| integer true divide | 3 elements, int64 | 520.6 | 137.9 | 3.78× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 548.1 | 145.1 | 3.78× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| where | 1,024 elements | 1,082.9 | 284.5 | 3.81× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,050.0 | 800.0 | 3.81× faster |
| hstack | 1,024 elements | 1,363.8 | 356.3 | 3.83× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 443.8 | 115.7 | 3.84× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 432.8 | 112.7 | 3.84× faster |
| distance | 1,024 elements | 1,804.9 | 469.3 | 3.85× faster |
| Arguments: searchsorted right | 8 elements | 750.0 | 195.0 | 3.85× faster |
| Output reuse: var | 512 × 3, float64 | 14,205.0 | 3,690.0 | 3.85× faster |
| broadcast shapes | 1,024 elements | 897.5 | 233.0 | 3.85× faster |
| where | 3 elements | 532.1 | 137.5 | 3.87× faster |
| ravel multi index | 3 elements | 650.5 | 168.0 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D vector subtraction | existing row, tuple as left operand | 431.1 | 111.1 | 3.88× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,360.0 | 350.0 | 3.89× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,360.0 | 350.0 | 3.89× faster |
| 2D vector addition | existing row, tuple as right operand | 428.9 | 110.3 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,955.0 | 1,530.0 | 3.89× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 450.1 | 115.6 | 3.89× faster |
| deg2rad | 1,024 elements | 1,186.5 | 304.7 | 3.89× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,755.0 | 450.0 | 3.90× faster |
| ones like | 1,024 elements | 1,092.5 | 280.0 | 3.90× faster |
| radians | 1,024 elements | 1,190.3 | 304.2 | 3.91× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,920.0 | 490.0 | 3.92× faster |
| Output reuse: radians | 512 × 3, float64 | 1,770.0 | 450.0 | 3.93× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,649.5 | 2,950.0 | 3.95× faster |
| matmul | 1,024 elements | 930.3 | 234.9 | 3.96× faster |
| meshgrid | two 32-element vectors | 8,206.5 | 2,069.5 | 3.97× faster |
| broadcast shapes | 3 elements | 906.5 | 228.5 | 3.97× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,300.0 | 4,100.0 | 3.98× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,275.0 | 320.0 | 3.98× faster |
| diff | 3 elements | 1,436.5 | 360.5 | 3.98× faster |
| 2D vector addition | existing row, tuple as left operand | 450.9 | 112.9 | 3.99× faster |
| Output reuse: amax | 512 × 3, float64 | 8,475.0 | 2,120.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,410.0 | 600.0 | 4.02× faster |
| integer operator.true divide | 3 elements, int64 | 535.4 | 133.2 | 4.02× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 4,000.0 | 4.03× faster |
| 3D vector subtraction | existing row, tuple as left operand | 451.9 | 112.2 | 4.03× faster |
| 3D vector addition | existing row, tuple as left operand | 454.3 | 112.7 | 4.03× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 3,000.0 | 4.03× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,900.0 | 2,950.0 | 4.03× faster |
| Array method: all | 3 elements | 615.8 | 151.9 | 4.05× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,500.0 | 370.0 | 4.05× faster |
| isposinf | 1,024 elements | 1,409.0 | 346.0 | 4.07× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,650.0 | 650.0 | 4.08× faster |
| rollaxis | 16 × 64 | 503.5 | 123.5 | 4.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,500.0 | 1,100.0 | 4.09× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,010.0 | 980.0 | 4.09× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,215.0 | 1,030.0 | 4.09× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 436.9 | 106.7 | 4.09× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,050.0 | 500.0 | 4.10× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 3D vector addition | existing row, tuple as right operand | 478.6 | 116.1 | 4.12× faster |
| rollaxis | 1 × 3 | 510.0 | 123.5 | 4.13× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,830.0 | 685.0 | 4.13× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,920.0 | 6,995.0 | 4.13× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 458.8 | 110.6 | 4.15× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,710.0 | 410.0 | 4.17× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,275.0 | 545.0 | 4.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 461.5 | 109.8 | 4.20× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,965.0 | 1,655.0 | 4.21× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| take | 3 elements | 717.5 | 169.5 | 4.23× faster |
| 2D vector subtraction | existing row, tuple as right operand | 463.7 | 109.5 | 4.23× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,270.0 | 3,365.0 | 4.24× faster |
| 3D vector subtraction | existing row, tuple as right operand | 473.4 | 111.6 | 4.24× faster |
| identity | 2 × 2 | 1,119.0 | 263.0 | 4.25× faster |
| Output reuse: prod | 512 × 3, float64 | 4,315.0 | 1,010.0 | 4.27× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,280.0 | 760.0 | 4.32× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,360.0 | 1,010.0 | 4.32× faster |
| zeros like: dtype=bool | 8 elements | 800.0 | 185.0 | 4.32× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| ptp | 1,024 elements | 1,537.0 | 354.0 | 4.34× faster |
| Arguments: var correction | 512 × 3, float64 | 14,635.0 | 3,365.0 | 4.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,800.0 | 1,100.0 | 4.36× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 473.4 | 108.1 | 4.38× faster |
| unique: return index | 512 elements | 9,035.0 | 2,060.0 | 4.39× faster |
| zeros like: dtype=int | 8 elements | 790.0 | 180.0 | 4.39× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,800.0 | 410.0 | 4.39× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,750.0 | 850.0 | 4.41× faster |
| broadcast to | 3 elements | 1,613.0 | 365.0 | 4.42× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 30,775.0 | 6,950.0 | 4.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| zeros like | 1,024 elements | 910.2 | 205.1 | 4.44× faster |
| round | 1,024 elements | 828.3 | 186.4 | 4.44× faster |
| zeros like: dtype=float | 8 elements | 800.0 | 180.0 | 4.44× faster |
| zeros like: dtype=bool | 512 elements | 845.0 | 190.0 | 4.45× faster |
| expand dims | 1,024 elements | 1,184.5 | 266.0 | 4.45× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 850.0 | 4.47× faster |
| cumsum | 1,024 elements | 4,500.5 | 1,005.0 | 4.48× faster |
| full like | 3 elements | 608.5 | 135.5 | 4.49× faster |
| expand dims | 3 elements | 1,198.0 | 266.5 | 4.50× faster |
| Arguments: var ddof | 512 × 3, float64 | 15,205.0 | 3,375.0 | 4.51× faster |
| rad2deg | 1,024 elements | 1,181.8 | 262.2 | 4.51× faster |
| clip | 1,024 elements | 1,625.8 | 360.7 | 4.51× faster |
| linspace: endpoint=False | 512 samples | 3,020.0 | 670.0 | 4.51× faster |
| argwhere | 1,024 elements | 3,475.3 | 770.7 | 4.51× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,690.0 | 1,030.0 | 4.55× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,095.0 | 5,940.0 | 4.56× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,690.0 | 370.0 | 4.57× faster |
| 2D vector cross product | pre-existing rows | 332.6 | 72.6 | 4.58× faster |
| interp.unordered | 3 elements | 558.0 | 121.5 | 4.59× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,300.0 | 500.0 | 4.60× faster |
| operator.matmul | 3 elements | 449.0 | 97.0 | 4.63× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,280.0 | 490.0 | 4.65× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,650.0 | 2,500.0 | 4.66× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,630.0 | 560.0 | 4.70× faster |
| around | 1,024 elements | 939.5 | 199.5 | 4.71× faster |
| degrees | 1,024 elements | 1,244.2 | 262.9 | 4.73× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| broadcast to | 1,024 elements | 1,614.0 | 339.5 | 4.75× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 28,525.0 | 5,990.0 | 4.76× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,765.0 | 370.0 | 4.77× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,580.0 | 330.0 | 4.79× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,500.0 | 2,400.0 | 4.79× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,445.0 | 510.0 | 4.79× faster |
| dot | 3 elements | 353.5 | 73.5 | 4.81× faster |
| interp | 3 elements | 546.0 | 113.5 | 4.81× faster |
| operator.matmul | 1,024 elements | 865.5 | 179.0 | 4.84× faster |
| repeat | 3 elements | 640.5 | 132.0 | 4.85× faster |
| array | 1,024 elements | 18,595.0 | 3,787.1 | 4.91× faster |
| 2D vector dot product | pre-existing rows | 360.9 | 73.4 | 4.92× faster |
| meshgrid | two 3-element vectors | 7,214.5 | 1,454.5 | 4.96× faster |
| Output reuse: logical or | 8 × 3, float64 | 950.0 | 190.0 | 5.00× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,000.0 | 1,800.0 | 5.00× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,905.0 | 980.0 | 5.01× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,660.0 | 930.0 | 5.01× faster |
| determinant | 32 × 32 | 6,276.1 | 1,249.3 | 5.02× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,420.0 | 680.0 | 5.03× faster |
| inner | 3 elements | 478.5 | 95.0 | 5.04× faster |
| inner | 1,024 elements | 943.0 | 187.0 | 5.04× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,010.0 | 200.0 | 5.05× faster |
| dot | 1,024 elements | 792.5 | 156.9 | 5.05× faster |
| zeros like: dtype=float | 512 elements | 960.0 | 190.0 | 5.05× faster |
| squared length | 1,024 elements | 822.5 | 161.9 | 5.08× faster |
| zeros like: dtype=int | 512 elements | 970.0 | 190.0 | 5.11× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,835.0 | 1,330.0 | 5.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| 3D vector dot product | pre-existing rows | 380.6 | 74.0 | 5.14× faster |
| amax | 1,024 elements | 1,014.0 | 196.0 | 5.17× faster |
| full | 3 elements | 532.0 | 102.5 | 5.19× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,050.0 | 200.0 | 5.25× faster |
| Output reuse: isneginf | 8 × 3, float64 | 840.0 | 160.0 | 5.25× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,890.0 | 360.0 | 5.25× faster |
| amin | 1,024 elements | 1,020.2 | 193.9 | 5.26× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,645.0 | 500.0 | 5.29× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,540.0 | 480.0 | 5.29× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,125.0 | 590.0 | 5.30× faster |
| Array method: mean | 1,024 elements | 1,562.0 | 294.5 | 5.30× faster |
| std | 1,024 elements | 6,329.5 | 1,183.5 | 5.35× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 16,100.0 | 3,000.0 | 5.37× faster |
| Output reuse: sum | 8 × 3, float64 | 1,305.0 | 240.0 | 5.44× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,275.0 | 1,330.0 | 5.47× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,040.0 | 190.0 | 5.47× faster |
| squared length | 3 elements | 388.4 | 70.6 | 5.50× faster |
| linalg.det | 32 × 32 | 6,563.2 | 1,186.7 | 5.53× faster |
| hstack | 3 elements | 929.7 | 168.0 | 5.53× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,275.0 | 230.0 | 5.54× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,885.0 | 340.0 | 5.54× faster |
| 3D vector squared length | pre-existing rows | 392.2 | 70.2 | 5.59× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,920.0 | 340.0 | 5.65× faster |
| Output reuse: amin | 512 × 3, float64 | 8,490.0 | 1,490.0 | 5.70× faster |
| Output reuse: prod | 8 × 3, float64 | 1,260.0 | 220.0 | 5.73× faster |
| 2D vector squared length | pre-existing rows | 396.6 | 69.2 | 5.73× faster |
| Array protocol: contains | 1,024 int64 elements | 1,178.0 | 204.4 | 5.76× faster |
| Array method: mean | 3 elements | 1,389.5 | 241.0 | 5.77× faster |
| argmin | 1,024 elements | 1,102.5 | 191.0 | 5.77× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,790.0 | 480.0 | 5.81× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,935.0 | 2,910.0 | 5.82× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,935.0 | 1,870.0 | 5.85× faster |
| ones | 3 elements | 545.6 | 93.0 | 5.87× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,120.0 | 190.0 | 5.89× faster |
| Output reuse: all | 8 × 3, float64 | 1,300.0 | 220.0 | 5.91× faster |
| ravel multi index | 1,024 elements | 3,923.5 | 662.0 | 5.93× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,195.0 | 1,720.0 | 5.93× faster |
| diagflat | 32 elements | 2,552.0 | 430.0 | 5.93× faster |
| Output reuse: any | 8 × 3, float64 | 1,310.0 | 220.0 | 5.95× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| Arguments: unique options | 512 elements | 17,520.0 | 2,910.0 | 6.02× faster |
| Output reuse: amax | 8 × 3, float64 | 1,385.0 | 230.0 | 6.02× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,660.0 | 440.0 | 6.05× faster |
| isclose | 1,024 elements | 10,513.0 | 1,736.5 | 6.05× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,710.0 | 440.0 | 6.16× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,910.0 | 310.0 | 6.16× faster |
| Output reuse: amin | 8 × 3, float64 | 1,395.0 | 225.0 | 6.20× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,770.0 | 285.0 | 6.21× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,690.0 | 1,720.0 | 6.22× faster |
| sum | 1,024 elements | 1,135.8 | 181.4 | 6.26× faster |
| unique: return index | 8 elements | 2,930.0 | 460.0 | 6.37× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,280.0 | 200.0 | 6.40× faster |
| linspace: dtype=int64 | 8 samples | 3,475.0 | 540.0 | 6.44× faster |
| argmax | 3 elements | 811.5 | 126.0 | 6.44× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,235.0 | 2,180.0 | 6.53× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,050.0 | 160.0 | 6.56× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,420.0 | 4,320.0 | 6.58× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,250.0 | 190.0 | 6.58× faster |
| linspace: dtype=float64 | 8 samples | 3,030.0 | 460.0 | 6.59× faster |
| around | 3 elements | 747.0 | 113.0 | 6.61× faster |
| argmin | 3 elements | 821.5 | 123.5 | 6.65× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,160.0 | 4,070.0 | 6.67× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,070.0 | 160.0 | 6.69× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,470.0 | 810.0 | 6.75× faster |
| random.uniform | 3 elements | 1,089.0 | 161.0 | 6.76× faster |
| argsort | 3 elements, non-monotonic | 947.5 | 137.5 | 6.89× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,000.0 | 6.90× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,000.0 | 6.90× faster |
| ones like | 3 elements | 769.0 | 111.0 | 6.93× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,745.0 | 250.0 | 6.98× faster |
| round | 3 elements | 671.2 | 95.7 | 7.01× faster |
| searchsorted | 3 elements | 645.5 | 92.0 | 7.02× faster |
| linspace | 1,024 elements | 3,345.1 | 473.6 | 7.06× faster |
| allclose | 1,024 elements | 12,384.0 | 1,745.0 | 7.10× faster |
| linspace: dtype=bool | 8 samples | 3,270.0 | 460.0 | 7.11× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,280.0 | 180.0 | 7.11× faster |
| Arguments: interp period | 8 elements | 5,780.0 | 810.0 | 7.14× faster |
| tile | 1,024 elements | 2,242.0 | 312.5 | 7.17× faster |
| linspace: retstep=True | 8 samples | 2,800.0 | 390.0 | 7.18× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,985.0 | 1,805.0 | 7.19× faster |
| linspace: endpoint=False | 8 samples | 2,580.0 | 355.0 | 7.27× faster |
| outer | 3 elements | 1,091.5 | 150.0 | 7.28× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,750.0 | 240.0 | 7.29× faster |
| ptp | 3 elements | 1,357.5 | 185.5 | 7.32× faster |
| zeros like | 3 elements | 677.4 | 92.5 | 7.32× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,090.0 | 3,660.0 | 7.40× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,700.0 | 900.0 | 7.44× faster |
| diagflat | 3 elements | 2,321.0 | 311.5 | 7.45× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 27,130.0 | 3,640.0 | 7.45× faster |
| isneginf | 3 elements | 835.0 | 111.5 | 7.49× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 900.0 | 7.56× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 950.0 | 7.58× faster |
| interp.unordered | 1,024 elements | 44,975.5 | 5,932.5 | 7.58× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,600.0 | 1,000.0 | 7.60× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,700.0 | 1,000.0 | 7.70× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,565.0 | 3,435.0 | 7.73× faster |
| cumprod | 3 elements | 941.9 | 121.7 | 7.74× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,560.0 | 3,430.0 | 7.74× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,400.0 | 180.0 | 7.78× faster |
| any | 3 elements | 1,205.0 | 152.5 | 7.90× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,555.0 | 3,470.0 | 7.94× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 800.0 | 8.00× faster |
| nansum | 1,024 elements, finite/NaN | 4,334.0 | 541.5 | 8.00× faster |
| cumsum | 3 elements | 1,021.0 | 127.5 | 8.01× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,640.0 | 3,440.0 | 8.03× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,300.0 | 900.0 | 8.11× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| prod | 3 elements | 999.5 | 122.0 | 8.19× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 800.0 | 8.25× faster |
| amax | 3 elements | 905.1 | 109.6 | 8.26× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,830.0 | 220.0 | 8.32× faster |
| squared distance | 3 elements | 646.4 | 77.2 | 8.37× faster |
| amin | 3 elements | 903.5 | 107.7 | 8.39× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,300.0 | 270.0 | 8.52× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| sum | 3 elements | 946.3 | 109.5 | 8.64× faster |
| 2D vector squared distance | pre-existing rows | 642.6 | 74.3 | 8.65× faster |
| 3D vector squared distance | pre-existing rows | 641.5 | 73.6 | 8.72× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 800.0 | 8.75× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,890.0 | 215.0 | 8.79× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,600.0 | 750.0 | 8.80× faster |
| mean | 1,024 elements | 1,870.0 | 212.5 | 8.80× faster |
| any | 1,024 elements | 1,350.5 | 152.5 | 8.86× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,950.0 | 220.0 | 8.86× faster |
| indices | 2 × 2 | 1,670.0 | 185.0 | 9.03× faster |
| cross | 1,024 × 3 | 16,301.0 | 1,796.6 | 9.07× faster |
| clip | 3 elements | 1,313.8 | 144.0 | 9.12× faster |
| isposinf | 3 elements | 1,028.0 | 112.5 | 9.14× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,325.0 | 250.0 | 9.30× faster |
| interp.periodic | 3 elements | 5,889.0 | 616.5 | 9.55× faster |
| Output reuse: any | 512 × 3, float64 | 5,160.0 | 540.0 | 9.56× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 700.0 | 9.57× faster |
| Output reuse: mean | 8 × 3, float64 | 2,330.0 | 240.0 | 9.71× faster |
| fabs | 1,024 elements | 2,143.5 | 220.5 | 9.72× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,750.0 | 180.0 | 9.72× faster |
| roll | 1,024 elements | 4,523.5 | 461.5 | 9.80× faster |
| all | 3 elements | 1,126.8 | 113.9 | 9.89× faster |
| linalg.norm | 3 elements | 796.5 | 80.2 | 9.93× faster |
| 3D vector distance | pre-existing rows | 1,044.4 | 105.1 | 9.94× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 600.0 | 10.00× faster |
| 3D vector length (norm) | pre-existing rows | 802.3 | 80.2 | 10.00× faster |
| distance | 3 elements | 1,050.2 | 104.9 | 10.01× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 9,015.0 | 900.0 | 10.02× faster |
| 2D vector length (norm) | pre-existing rows | 803.3 | 80.0 | 10.04× faster |
| 2D vector distance | pre-existing rows | 1,088.7 | 105.2 | 10.35× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,250.0 | 700.0 | 10.36× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,980.0 | 180.0 | 11.00× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,241.0 | 1,839.5 | 11.00× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,650.0 | 600.0 | 11.08× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,230.0 | 290.0 | 11.14× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,700.0 | 600.0 | 11.17× faster |
| mean | 3 elements | 1,685.0 | 149.0 | 11.31× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,716.5 | 1,734.5 | 11.37× faster |
| determinant | 3 × 3 | 1,489.4 | 130.7 | 11.40× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,450.0 | 650.0 | 11.46× faster |
| nansum | 3 elements, finite/NaN | 2,333.5 | 203.5 | 11.47× faster |
| Output reuse: std | 8 × 3, float64 | 5,510.0 | 480.0 | 11.48× faster |
| linalg.det | 3 × 3 | 1,510.1 | 130.5 | 11.57× faster |
| Output reuse: all | 512 × 3, float64 | 5,815.0 | 500.0 | 11.63× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,755.0 | 230.0 | 11.98× faster |
| linspace | 3 elements | 2,440.2 | 200.8 | 12.15× faster |
| Output reuse: var | 8 × 3, float64 | 5,190.0 | 425.0 | 12.21× faster |
| unique: return counts | 8 elements | 5,290.0 | 425.0 | 12.45× faster |
| Arguments: unique equal nan | 8 elements | 4,900.0 | 380.0 | 12.89× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,430.0 | 2,100.0 | 13.06× faster |
| mean method: out | 512 × 4 × 3, float64 | 29,280.0 | 2,235.0 | 13.10× faster |
| random.randint | 3 elements | 2,725.0 | 205.5 | 13.26× faster |
| normalize | 3 elements | 1,207.5 | 90.5 | 13.34× faster |
| argwhere | 3 elements | 1,548.6 | 116.0 | 13.35× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,295.0 | 620.0 | 13.38× faster |
| 3D vector normalization | pre-existing rows | 1,228.9 | 91.2 | 13.47× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,075.0 | 2,060.0 | 13.63× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,770.0 | 620.0 | 14.15× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 29,180.0 | 2,055.0 | 14.20× faster |
| 2D vector normalization | pre-existing rows | 1,304.1 | 90.6 | 14.39× faster |
| roll | 3 elements | 4,246.0 | 286.5 | 14.82× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,400.0 | 360.0 | 15.00× faster |
| tile | 3 elements | 1,965.0 | 130.0 | 15.12× faster |
| nanmin | 3 elements, finite/NaN | 1,631.5 | 107.5 | 15.18× faster |
| Arguments: unique options | 8 elements | 8,895.0 | 585.0 | 15.21× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,665.0 | 370.0 | 15.31× faster |
| nanmax | 3 elements, finite/NaN | 1,650.5 | 107.5 | 15.35× faster |
| Array protocol: contains | 3 int64 elements | 1,025.7 | 64.5 | 15.90× faster |
| sum method: out | 512 × 4 × 3, float64 | 27,040.0 | 1,690.0 | 16.00× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 27,320.0 | 1,670.0 | 16.36× faster |
| Arguments: var correction | 8 × 3, float64 | 5,615.0 | 340.0 | 16.51× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,690.0 | 340.0 | 16.74× faster |
| Arguments: std correction | 8 × 3, float64 | 5,900.0 | 350.0 | 16.86× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,825.0 | 1,580.0 | 16.98× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,570.0 | 1,560.0 | 17.03× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,360.0 | 310.0 | 17.29× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,235.0 | 850.0 | 19.10× faster |
| unique | 3 elements | 4,900.0 | 232.6 | 21.07× faster |
| std | 3 elements | 5,445.0 | 211.5 | 25.74× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,755.0 | 700.0 | 28.22× faster |
| unique: axis=0, return index | 8 × 2 | 15,895.0 | 510.0 | 31.17× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 151,720.0 | 4,760.0 | 31.87× faster |
| unique: axis=0, return counts | 512 × 2 | 136,630.0 | 4,250.0 | 32.15× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,045.0 | 680.0 | 32.42× faster |
| unique: axis=0, return counts | 8 × 2 | 18,050.0 | 530.0 | 34.06× faster |
| isclose | 3 elements | 8,503.0 | 241.5 | 35.21× faster |
| unique: axis=0, return index | 512 × 2 | 141,864.9 | 3,880.0 | 36.56× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 195,800.0 | 5,310.0 | 36.87× faster |
| allclose | 3 elements | 9,615.0 | 140.5 | 68.43× faster |
| cross | 3 elements | 11,029.0 | 93.7 | 117.71× faster |
| Array protocol: repr | 3 int64 elements | 12,961.5 | 106.6 | 121.59× faster |
| 3D vector cross product | pre-existing rows | 11,437.0 | 93.8 | 121.93× faster |
| coplanar | 4 points | 13,544.0 | 50.5 | 268.20× faster |
| coplanar | 1,024 points | 708,617.0 | 1,050.5 | 674.55× faster |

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

# nvarray full benchmark (aarch64, linux)

**2026-12-15 17:35 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1988/1997**
Median nvarray vs NumPy: **2.23× faster** · Average nvarray vs NumPy: **3.85× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Array method: transpose **NumPy wins** | 3 elements | 179.0 | 218.0 | 1.22× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 66.0 | 69.5 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 66.5 | 69.0 | 1.04× slower |
| Array method: tolist **NumPy wins** | 3 elements | 128.0 | 132.6 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 66.0 | 68.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 67.0 | 69.0 | 1.03× slower |
| Array protocol: len | 3 int64 elements | 53.4 | 53.4 | same speed |
| Array protocol: len | 1,024 int64 elements | 56.3 | 56.3 | same speed |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 140.0 | same speed |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 73,485.0 | 69,294.5 | 1.06× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 88,566.0 | 83,406.0 | 1.06× faster |
| Array method: tolist | 1,024 elements | 17,211.5 | 16,170.0 | 1.06× faster |
| Array method: tobytes | 1,024 elements | 218.7 | 205.4 | 1.06× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,443.0 | 53,892.0 | 1.08× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,277.3 | 1,171.0 | 1.09× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 72,601.5 | 66,535.0 | 1.09× faster |
| Array protocol: reversed | 3 int64 elements | 282.1 | 256.6 | 1.10× faster |
| Array method: tobytes | 3 elements | 101.8 | 92.0 | 1.11× faster |
| Arguments: asarray copy | 8 × 3, float64 | 145.0 | 130.0 | 1.12× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 144.5 | 126.5 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,400.0 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,400.0 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,400.0 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,442.9 | 1,227.8 | 1.18× faster |
| interp | 1,024 elements | 3,537.0 | 2,961.0 | 1.19× faster |
| Array method: transpose | 1,024 elements | 189.0 | 158.0 | 1.20× faster |
| Output reuse: sqrt | 512 × 3, float64 | 790.0 | 660.0 | 1.20× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,500.0 | 1.20× faster |
| zeros | 1,024 elements | 209.7 | 174.4 | 1.20× faster |
| Array method: tolist.rows | 3 × 3 float64 | 246.5 | 204.5 | 1.21× faster |
| Output reuse: sign | 512 × 3, float64 | 970.0 | 800.0 | 1.21× faster |
| fromiter | 1,024 elements | 13,495.0 | 11,086.5 | 1.22× faster |
| Arguments: fromiter count | 512 Python integers | 6,955.0 | 5,670.0 | 1.23× faster |
| flip | 1,024 elements | 358.0 | 291.5 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: asarray copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,780.0 | 11,145.0 | 1.24× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 995.0 | 800.0 | 1.24× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,840.0 | 11,100.0 | 1.25× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 800.0 | 1.25× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Array method: prod | 1,024 elements | 1,686.0 | 1,344.0 | 1.25× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 7,700.0 | 1.26× faster |
| Array method: reshape | 1,024 elements | 177.4 | 140.1 | 1.27× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 14,135.0 | 11,140.0 | 1.27× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 350.0 | 1.29× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 350.0 | 1.29× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 2,400.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 650.0 | 500.0 | 1.30× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,040.0 | 800.0 | 1.30× faster |
| Array method: ravel | 1,024 elements | 113.9 | 87.6 | 1.30× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 7,300.0 | 1.30× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 2,450.0 | 1.31× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| squeeze | 1 × 3 | 229.0 | 175.0 | 1.31× faster |
| integer mod | 1,024 elements, int64 | 1,628.2 | 1,242.9 | 1.31× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,200.0 | 1.32× faster |
| concatenate | 3 elements | 402.0 | 304.5 | 1.32× faster |
| Array method: ravel | 3 elements | 114.9 | 86.8 | 1.32× faster |
| multiply | 1,024 elements | 453.5 | 341.9 | 1.33× faster |
| nvarray | 3 elements | 129.1 | 97.3 | 1.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| add | 1,024 elements | 440.0 | 328.2 | 1.34× faster |
| empty | 1,024 elements | 149.1 | 111.2 | 1.34× faster |
| hypot | 1,024 elements | 4,259.7 | 3,168.8 | 1.34× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 230.0 | 1.35× faster |
| divide | 1,024 elements | 460.8 | 341.6 | 1.35× faster |
| sqrt | 1,024 elements | 582.2 | 431.3 | 1.35× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,700.0 | 2,000.0 | 1.35× faster |
| in-place mod | 1,024 elements | 2,300.0 | 1,700.0 | 1.35× faster |
| zeros | 3 elements | 129.3 | 95.5 | 1.35× faster |
| maximum | 1,024 elements | 467.7 | 345.4 | 1.35× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 950.0 | 700.0 | 1.36× faster |
| in-place power | 1,024 elements | 950.0 | 700.0 | 1.36× faster |
| minimum | 1,024 elements | 441.7 | 324.3 | 1.36× faster |
| nvarray | 1,024 elements | 202.0 | 148.3 | 1.36× faster |
| true divide | 1,024 elements | 462.2 | 339.2 | 1.36× faster |
| unique | 1,024 elements | 8,214.5 | 6,021.1 | 1.36× faster |
| arange | 1,024 elements | 655.0 | 479.9 | 1.36× faster |
| sign | 1,024 elements | 710.7 | 520.2 | 1.37× faster |
| subtract | 1,024 elements | 439.4 | 320.8 | 1.37× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,750.0 | 2,000.0 | 1.38× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 550.0 | 400.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 550.0 | 400.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 550.0 | 400.0 | 1.38× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 2,100.0 | 1.38× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 650.0 | 1.38× faster |
| count nonzero | 1,024 elements | 504.5 | 364.0 | 1.39× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,249.5 | 900.0 | 1.39× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,412.1 | 1,014.6 | 1.39× faster |
| atleast 1d | 1,024 elements | 202.0 | 145.0 | 1.39× faster |
| operator.divmod | 1,024 elements | 1,909.2 | 1,369.3 | 1.39× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 6,800.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 350.0 | 250.0 | 1.40× faster |
| integer remainder | 1,024 elements, int64 | 1,747.2 | 1,246.3 | 1.40× faster |
| Array method: reshape | 3 elements | 168.6 | 120.2 | 1.40× faster |
| Output reuse: divmod | 8 × 3, float64 | 800.0 | 570.0 | 1.40× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,727.6 | 1,229.7 | 1.40× faster |
| sqrt out | 512 elements | 480.0 | 340.0 | 1.41× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,350.0 | 955.0 | 1.41× faster |
| integer floor divide | 1,024 elements, int64 | 1,188.8 | 840.8 | 1.41× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| concatenate | 1,024 elements | 697.0 | 492.0 | 1.42× faster |
| random.seed | seed value | 1,374.5 | 966.5 | 1.42× faster |
| flip | 3 elements | 354.0 | 248.5 | 1.42× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,465.0 | 5,240.0 | 1.42× faster |
| atleast 1d | 3 elements | 204.5 | 143.5 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| logical xor | 1,024 elements | 853.7 | 595.5 | 1.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 2,300.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 800.0 | 1.44× faster |
| remainder | 3 elements | 250.7 | 174.2 | 1.44× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 2,500.0 | 1.44× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,970.0 | 3,450.0 | 1.44× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 215.0 | 1.44× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 550.0 | 1.45× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 550.0 | 1.45× faster |
| empty | 3 elements | 128.9 | 88.4 | 1.46× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| var | 3 elements | 4,756.5 | 3,242.5 | 1.47× faster |
| arctan | 1,024 elements | 3,397.5 | 2,315.5 | 1.47× faster |
| divmod | 1,024 elements | 5,206.9 | 3,538.4 | 1.47× faster |
| isinf | 1,024 elements | 362.0 | 246.0 | 1.47× faster |
| Arguments: bincount weights | 8 elements | 390.0 | 265.0 | 1.47× faster |
| array | 3 elements | 229.8 | 156.0 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,900.0 | 1.47× faster |
| operator.floordiv | 1,024 elements | 1,211.3 | 821.6 | 1.47× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 900.0 | 610.0 | 1.48× faster |
| where(condition): 1d | 8 elements | 310.0 | 210.0 | 1.48× faster |
| Output reuse: logical not | 8 × 3, float64 | 310.0 | 210.0 | 1.48× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,810.0 | 2,580.0 | 1.48× faster |
| greater equal | 1,024 elements | 407.5 | 274.7 | 1.48× faster |
| var | 1,024 elements | 5,545.5 | 3,736.5 | 1.48× faster |
| Output reuse: subtract | 512 × 3, float64 | 640.0 | 430.0 | 1.49× faster |
| integer divmod | 1,024 elements, int64 | 1,885.0 | 1,265.9 | 1.49× faster |
| less | 1,024 elements | 407.0 | 273.1 | 1.49× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,748.4 | 1,843.3 | 1.49× faster |
| isnan | 1,024 elements | 366.0 | 245.0 | 1.49× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 740.0 | 495.0 | 1.49× faster |
| random.rand | 1,024 elements | 3,783.0 | 2,529.5 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 2,000.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,050.0 | 700.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,350.0 | 900.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Arguments: transpose axes | 8 × 3, float64 | 420.0 | 280.0 | 1.50× faster |
| Arguments: astype dtype | 512 × 3, float64 | 570.0 | 380.0 | 1.50× faster |
| Output reuse: square | 512 × 3, float64 | 480.0 | 320.0 | 1.50× faster |
| Output reuse: add | 512 × 3, float64 | 645.0 | 430.0 | 1.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,010.0 | 3,330.0 | 1.50× faster |
| Output reuse: multiply | 512 × 3, float64 | 640.0 | 424.9 | 1.51× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 285.0 | 1.51× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,920.0 | 1,935.0 | 1.51× faster |
| float64 | scalar 1,024 | 122.5 | 81.0 | 1.51× faster |
| pow | 1,024 elements | 7,211.8 | 4,763.5 | 1.51× faster |
| mod | 3 elements | 249.6 | 164.8 | 1.51× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 3,300.0 | 1.52× faster |
| integer less | 1,024 elements, int64 | 396.1 | 261.4 | 1.52× faster |
| integer equal | 1,024 elements, int64 | 396.2 | 261.0 | 1.52× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 790.0 | 520.0 | 1.52× faster |
| Array method: astype | 1,024 elements | 461.6 | 303.8 | 1.52× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 10,200.0 | 1.52× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 700.0 | 460.0 | 1.52× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,860.0 | 3,850.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| power | 1,024 elements | 6,814.1 | 4,465.0 | 1.53× faster |
| Output reuse: square | 8 × 3, float64 | 290.0 | 190.0 | 1.53× faster |
| integer greater | 1,024 elements, int64 | 400.3 | 262.2 | 1.53× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,839.9 | 3,825.0 | 1.53× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,165.0 | 4,690.0 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 3,400.0 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 3,400.0 | 1.53× faster |
| pow | 3 elements | 267.3 | 174.7 | 1.53× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,450.0 | 1,600.0 | 1.53× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,230.0 | 1,455.0 | 1.53× faster |
| bincount | 3 elements | 241.5 | 157.5 | 1.53× faster |
| integer greater equal | 1,024 elements, int64 | 404.9 | 263.9 | 1.53× faster |
| float64 | scalar 3 | 123.0 | 80.0 | 1.54× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 650.0 | 1.54× faster |
| Arguments: fromiter count | 8 Python integers | 600.0 | 390.0 | 1.54× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 800.0 | 520.0 | 1.54× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 800.0 | 520.0 | 1.54× faster |
| integer less equal | 1,024 elements, int64 | 404.6 | 262.7 | 1.54× faster |
| rad2deg | 3 elements | 222.0 | 143.9 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,200.0 | 1.55× faster |
| frombuffer.writable | 1,024 elements | 185.0 | 119.5 | 1.55× faster |
| Output reuse: trunc | 512 × 3, float64 | 480.0 | 310.0 | 1.55× faster |
| frombuffer.writable | 3 elements | 186.0 | 120.0 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 450.0 | 1.56× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 450.0 | 1.56× faster |
| Arguments: take clip | 512 × 3, float64 | 1,945.0 | 1,250.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,450.0 | 2,200.0 | 1.57× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,240.0 | 790.0 | 1.57× faster |
| subtract | 3 elements | 243.1 | 154.8 | 1.57× faster |
| indices | 32 × 32 | 2,376.5 | 1,513.0 | 1.57× faster |
| greater | 1,024 elements | 409.6 | 260.7 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,690.0 | 1,710.0 | 1.57× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,180.0 | 750.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,800.0 | 3,050.0 | 1.57× faster |
| Output reuse: signbit | 512 × 3, float64 | 425.0 | 270.0 | 1.57× faster |
| Output reuse: round | 512 × 3, float64 | 945.0 | 599.9 | 1.58× faster |
| fmax | 1,024 elements | 447.5 | 283.0 | 1.58× faster |
| Array method: copy | 3 elements | 180.6 | 114.2 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 5,800.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,000.0 | 7,550.0 | 1.59× faster |
| deg2rad | 3 elements | 230.5 | 144.9 | 1.59× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,095.0 | 4,460.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 2,200.0 | 1.59× faster |
| Arguments: empty like shape | 8 × 3, float64 | 350.0 | 220.0 | 1.59× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,290.0 | 810.0 | 1.59× faster |
| Arguments: bincount weights | 512 elements | 940.0 | 590.0 | 1.59× faster |
| Array method: all | 1,024 elements | 782.4 | 491.0 | 1.59× faster |
| integer operator.greater | 1,024 elements, int64 | 423.6 | 265.6 | 1.59× faster |
| Array method: copy | 1,024 elements | 329.9 | 206.7 | 1.60× faster |
| integer operator.less equal | 1,024 elements, int64 | 416.0 | 260.6 | 1.60× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,325.0 | 830.0 | 1.60× faster |
| multiply | 3 elements | 258.9 | 161.9 | 1.60× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,800.0 | 3,000.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| Output reuse: log1p | 8 × 3, float64 | 400.0 | 250.0 | 1.60× faster |
| Output reuse: floor | 512 × 3, float64 | 480.0 | 300.0 | 1.60× faster |
| degrees | 3 elements | 221.4 | 138.3 | 1.60× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,800.0 | 1.60× faster |
| mod | 1,024 elements | 5,148.7 | 3,210.9 | 1.60× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,465.0 | 9,640.0 | 1.60× faster |
| integer operator.equal | 1,024 elements, int64 | 439.4 | 273.6 | 1.61× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,900.0 | 3,050.0 | 1.61× faster |
| add | 3 elements | 252.0 | 156.7 | 1.61× faster |
| Output reuse: log2 | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| Output reuse: arctan | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| round.decimals | 1,024 elements | 2,148.5 | 1,335.0 | 1.61× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,900.0 | 1.61× faster |
| trunc | 1,024 elements | 381.0 | 236.5 | 1.61× faster |
| equal | 1,024 elements | 422.4 | 262.1 | 1.61× faster |
| operator.xor | 1,024 elements | 496.6 | 307.6 | 1.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 2,100.0 | 1.62× faster |
| 3D vector subtraction | pre-existing rows | 264.9 | 163.5 | 1.62× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,800.0 | 1.62× faster |
| Output reuse: isfinite | 512 × 3, float64 | 470.0 | 290.0 | 1.62× faster |
| fmin | 1,024 elements | 450.5 | 277.5 | 1.62× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,600.0 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 390.0 | 240.0 | 1.62× faster |
| Output reuse: log | 8 × 3, float64 | 375.0 | 230.0 | 1.63× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,900.0 | 1.63× faster |
| Array method: flatten | 1,024 elements | 322.9 | 197.8 | 1.63× faster |
| integer operator.not equal | 1,024 elements, int64 | 461.6 | 282.6 | 1.63× faster |
| vecdot | 1,024 elements | 866.5 | 530.0 | 1.63× faster |
| 3D vector component-wise multiplication | pre-existing rows | 266.4 | 162.9 | 1.64× faster |
| integer operator.greater equal | 1,024 elements, int64 | 449.0 | 274.4 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 550.0 | 1.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,800.0 | 1,100.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 550.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 550.0 | 1.64× faster |
| integer operator.less | 1,024 elements, int64 | 428.1 | 261.6 | 1.64× faster |
| Array method: flatten | 3 elements | 180.9 | 110.4 | 1.64× faster |
| Output reuse: trunc | 8 × 3, float64 | 295.0 | 180.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 460.0 | 280.0 | 1.64× faster |
| iterable | 3 elements | 115.0 | 70.0 | 1.64× faster |
| power | 3 elements | 274.3 | 166.7 | 1.65× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 610.0 | 370.0 | 1.65× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,700.0 | 1.65× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 570.0 | 1.65× faster |
| Output reuse: divide | 512 × 3, float64 | 710.0 | 430.0 | 1.65× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 6,350.0 | 1.65× faster |
| fromiter | 3 elements | 437.0 | 264.0 | 1.66× faster |
| iterable | 1,024 elements | 116.0 | 70.0 | 1.66× faster |
| trunc | 3 elements | 237.0 | 143.0 | 1.66× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 480.5 | 289.6 | 1.66× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 480.1 | 289.1 | 1.66× faster |
| Array protocol: unpickle | 3 int64 elements | 2,544.0 | 1,531.5 | 1.66× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,800.0 | 7,100.0 | 1.66× faster |
| floor divide | 1,024 elements | 4,993.4 | 3,004.3 | 1.66× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,340.0 | 4,410.0 | 1.66× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| around.decimals | 1,024 elements | 2,219.5 | 1,330.5 | 1.67× faster |
| log1p | 1,024 elements | 4,972.0 | 2,979.0 | 1.67× faster |
| prod | 1,024 elements | 2,202.0 | 1,319.0 | 1.67× faster |
| less equal | 1,024 elements | 437.5 | 261.5 | 1.67× faster |
| log2 | 1,024 elements | 3,615.0 | 2,158.5 | 1.67× faster |
| radians | 3 elements | 234.5 | 140.0 | 1.68× faster |
| isfinite | 1,024 elements | 348.0 | 207.5 | 1.68× faster |
| not equal | 1,024 elements | 441.5 | 263.0 | 1.68× faster |
| integer multiply | 1,024 elements, int64 | 615.4 | 366.2 | 1.68× faster |
| remainder | 1,024 elements | 4,944.4 | 2,940.1 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 2,200.0 | 1.68× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 6,600.0 | 1.68× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| sin out | 8 elements | 320.0 | 190.0 | 1.68× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,550.0 | 920.0 | 1.68× faster |
| Output reuse: minimum | 512 × 3, float64 | 860.0 | 510.0 | 1.69× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,350.0 | 800.0 | 1.69× faster |
| fmax | 3 elements | 266.0 | 157.5 | 1.69× faster |
| left shift | 1,024 elements | 538.9 | 319.0 | 1.69× faster |
| Output reuse: negative | 512 × 3, float64 | 490.0 | 290.0 | 1.69× faster |
| Output reuse: rint | 512 × 3, float64 | 490.0 | 290.0 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,549.5 | 2,100.0 | 1.69× faster |
| Arguments: empty like shape | 512 × 3, float64 | 355.0 | 210.0 | 1.69× faster |
| atleast 2d | 3 elements | 375.5 | 222.0 | 1.69× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| integer subtract | 1,024 elements, int64 | 478.9 | 282.9 | 1.69× faster |
| square | 3 elements | 236.5 | 139.5 | 1.70× faster |
| arcsinh | 1,024 elements | 6,887.5 | 4,062.5 | 1.70× faster |
| Output reuse: log | 512 × 3, float64 | 5,290.0 | 3,120.0 | 1.70× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,290.0 | 3,120.0 | 1.70× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 2,300.0 | 1.70× faster |
| Output reuse: arcsin | 8 × 3, float64 | 390.0 | 230.0 | 1.70× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 330.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 850.0 | 500.0 | 1.70× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D vector subtraction | pre-existing rows | 263.3 | 154.7 | 1.70× faster |
| integer not equal | 1,024 elements, int64 | 458.2 | 269.0 | 1.70× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,400.0 | 1.70× faster |
| Output reuse: maximum | 512 × 3, float64 | 870.0 | 510.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 2,050.0 | 1.71× faster |
| 3D vector addition | pre-existing rows | 279.9 | 163.9 | 1.71× faster |
| take | 1,024 elements | 1,427.0 | 833.0 | 1.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,800.0 | 1,050.0 | 1.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| bitwise or | 1,024 elements | 522.7 | 304.5 | 1.72× faster |
| bitwise and | 1,024 elements | 522.9 | 304.6 | 1.72× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 5,300.0 | 1.72× faster |
| floor divide | 3 elements | 251.7 | 146.5 | 1.72× faster |
| Output reuse: take | 8 × 3, float64 | 1,100.0 | 640.0 | 1.72× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,400.0 | 1.72× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,332.8 | 2,514.8 | 1.72× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,289.9 | 4,230.0 | 1.72× faster |
| 2D vector component-wise multiplication | pre-existing rows | 278.5 | 161.6 | 1.72× faster |
| fmin.different | 1,024 elements | 424.0 | 246.0 | 1.72× faster |
| fabs | 3 elements | 237.0 | 137.5 | 1.72× faster |
| where(condition): 2d | 8 × 2 | 500.0 | 290.0 | 1.72× faster |
| copysign | 3 elements | 258.0 | 149.5 | 1.73× faster |
| Arguments: take clip | 8 × 3, float64 | 820.0 | 475.0 | 1.73× faster |
| array split | 1,024 elements | 4,487.5 | 2,599.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 2,200.0 | 1.73× faster |
| integer minimum | 1,024 elements, int64 | 428.7 | 248.0 | 1.73× faster |
| fmin | 3 elements | 265.5 | 153.5 | 1.73× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,850.0 | 2,800.0 | 1.73× faster |
| log | 1,024 elements | 3,644.0 | 2,103.0 | 1.73× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,319.9 | 16,295.0 | 1.74× faster |
| 2D vector addition | pre-existing rows | 281.9 | 162.2 | 1.74× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,070.0 | 1,190.0 | 1.74× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 3,100.0 | 1.74× faster |
| signbit | 1,024 elements | 338.5 | 194.0 | 1.74× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,700.0 | 6,700.0 | 1.75× faster |
| square | 1,024 elements | 388.0 | 222.0 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,050.0 | 600.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,250.0 | 3,000.0 | 1.75× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 2,800.0 | 1.75× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,450.0 | 1,400.0 | 1.75× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| Output reuse: expm1 | 8 × 3, float64 | 385.0 | 220.0 | 1.75× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 500.0 | 285.0 | 1.75× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 285.0 | 1.75× faster |
| Output reuse: sqrt | 8 × 3, float64 | 290.0 | 165.0 | 1.76× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,530.0 | 5,990.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 2,100.0 | 1.76× faster |
| operator.left shift | 1,024 elements | 562.6 | 319.0 | 1.76× faster |
| bitwise xor | 1,024 elements | 536.0 | 303.9 | 1.76× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,500.0 | 1.77× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 3,000.0 | 1.77× faster |
| logical and | 1,024 elements | 751.5 | 425.2 | 1.77× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,400.0 | 6,450.0 | 1.77× faster |
| right shift | 1,024 elements | 560.1 | 316.8 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| true divide | 3 elements | 236.8 | 133.7 | 1.77× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,325.0 | 4,130.0 | 1.77× faster |
| logical or | 1,024 elements | 750.0 | 422.5 | 1.78× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 450.0 | 1.78× faster |
| Arguments: take wrap | 8 × 3, float64 | 800.0 | 450.0 | 1.78× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,400.0 | 6,400.0 | 1.78× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,850.0 | 1,600.0 | 1.78× faster |
| Output reuse: log10 | 8 × 3, float64 | 410.0 | 230.0 | 1.78× faster |
| operator.right shift | 1,024 elements | 564.7 | 316.6 | 1.78× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 235.3 | 131.6 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,900.0 | 1.79× faster |
| atleast 2d | 1,024 elements | 377.0 | 210.5 | 1.79× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 600.0 | 335.0 | 1.79× faster |
| integer operator.subtract | 1,024 elements, int64 | 507.2 | 283.0 | 1.79× faster |
| Output reuse: sign | 8 × 3, float64 | 305.0 | 170.0 | 1.79× faster |
| integer operator.multiply | 1,024 elements, int64 | 638.5 | 355.7 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,600.0 | 2,000.0 | 1.80× faster |
| Output reuse: cos | 8 × 3, float64 | 370.0 | 205.0 | 1.80× faster |
| diagonal | 1 × 3 | 520.0 | 287.5 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 2,100.0 | 1.81× faster |
| integer maximum | 1,024 elements, int64 | 436.7 | 241.1 | 1.81× faster |
| rint | 1,024 elements | 398.5 | 220.0 | 1.81× faster |
| Output reuse: clip | 512 × 3, float64 | 1,830.0 | 1,010.0 | 1.81× faster |
| empty like | 3 elements | 207.5 | 114.5 | 1.81× faster |
| sqrt out | 8 elements | 290.0 | 160.0 | 1.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,600.0 | 1.81× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| arcsinh | 3 elements | 255.0 | 140.5 | 1.81× faster |
| arcsin | 1,024 elements | 4,083.0 | 2,248.0 | 1.82× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 2,200.0 | 1.82× faster |
| Output reuse: less | 512 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| Output reuse: greater | 512 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| Output reuse: greater equal | 512 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| arctan2 | 3 elements | 261.2 | 143.6 | 1.82× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,100.0 | 6,100.0 | 1.82× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,100.0 | 6,100.0 | 1.82× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,650.0 | 5,300.0 | 1.82× faster |
| Array method: astype | 3 elements | 219.8 | 120.7 | 1.82× faster |
| divide | 3 elements | 240.3 | 131.9 | 1.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,150.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,150.0 | 1.83× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 420.0 | 230.0 | 1.83× faster |
| ceil | 1,024 elements | 378.2 | 207.1 | 1.83× faster |
| random.uniform | 1,024 elements | 4,719.0 | 2,579.5 | 1.83× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,300.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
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
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: sinh | 8 × 3, float64 | 440.0 | 240.0 | 1.83× faster |
| integer pow | 1,024 elements, int64 | 1,490.8 | 813.0 | 1.83× faster |
| integer add | 1,024 elements, int64 | 475.7 | 258.9 | 1.84× faster |
| ndim | 3 elements | 160.0 | 87.0 | 1.84× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 515.0 | 280.0 | 1.84× faster |
| Output reuse: exp | 512 × 3, float64 | 4,620.0 | 2,510.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| diagonal | 32 × 32 | 524.0 | 284.0 | 1.85× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 650.0 | 1.85× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| copy | 1,024 elements | 451.5 | 244.5 | 1.85× faster |
| Output reuse: less equal | 512 × 3, float64 | 610.0 | 330.0 | 1.85× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 555.0 | 300.0 | 1.85× faster |
| Output reuse: tan | 512 × 3, float64 | 5,810.0 | 3,140.0 | 1.85× faster |
| linalg.norm | 1,024 elements | 1,204.7 | 650.8 | 1.85× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 2,700.0 | 1.85× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,300.0 | 6,100.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,150.0 | 1,700.0 | 1.85× faster |
| sinh | 3 elements | 252.0 | 136.0 | 1.85× faster |
| exp | 1,024 elements | 3,146.5 | 1,698.0 | 1.85× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 6,200.0 | 1.85× faster |
| frombuffer | 1,024 elements | 219.0 | 118.0 | 1.86× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 700.0 | 1.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: floor divide | 8 × 3, float64 | 520.0 | 280.0 | 1.86× faster |
| integer divmod | 3 elements, int64 | 565.8 | 304.4 | 1.86× faster |
| frombuffer | 3 elements | 219.5 | 118.0 | 1.86× faster |
| log10 | 3 elements | 241.0 | 129.5 | 1.86× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,100.0 | 2,200.0 | 1.86× faster |
| Output reuse: equal | 512 × 3, float64 | 615.0 | 330.0 | 1.86× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,210.0 | 3,330.0 | 1.86× faster |
| ndim | 1,024 elements | 160.5 | 86.0 | 1.87× faster |
| rint | 3 elements | 244.5 | 131.0 | 1.87× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| bincount | 1,024 elements | 1,252.0 | 670.5 | 1.87× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 860.0 | 460.0 | 1.87× faster |
| operator.divmod | 3 elements | 567.2 | 303.0 | 1.87× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,600.0 | 1.88× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: floor | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: ceil | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: isfinite | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: signbit | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: invert | 8 × 3, int64 | 300.0 | 160.0 | 1.88× faster |
| split | 1,024 elements | 5,011.5 | 2,660.5 | 1.88× faster |
| floor | 1,024 elements | 388.5 | 206.1 | 1.89× faster |
| arcsin | 3 elements | 240.5 | 127.5 | 1.89× faster |
| logical xor | 3 elements | 249.4 | 131.9 | 1.89× faster |
| arange | 3 elements | 269.1 | 142.2 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| unique: return counts | 512 elements | 7,300.0 | 3,855.0 | 1.89× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,800.0 | 5,700.0 | 1.89× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,200.0 | 5,900.0 | 1.90× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,420.0 | 16,020.0 | 1.90× faster |
| 3D vector component-wise division | pre-existing rows | 258.7 | 136.2 | 1.90× faster |
| Output reuse: vecdot | 8 × 3, float64 | 570.0 | 300.0 | 1.90× faster |
| Output reuse: tan | 8 × 3, float64 | 390.0 | 205.0 | 1.90× faster |
| integer true divide | 1,024 elements, int64 | 1,209.4 | 635.5 | 1.90× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 378.0 | 198.5 | 1.90× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 2,100.0 | 1.90× faster |
| Output reuse: arccos | 8 × 3, float64 | 400.0 | 210.0 | 1.90× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,600.0 | 6,600.0 | 1.91× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,200.0 | 2,200.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| Output reuse: not equal | 512 × 3, float64 | 650.0 | 340.0 | 1.91× faster |
| interp.periodic | 1,024 elements | 24,928.0 | 13,019.0 | 1.91× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,299.5 | 5,900.0 | 1.92× faster |
| logical or | 3 elements | 247.0 | 128.9 | 1.92× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| integer floor divide | 3 elements, int64 | 244.2 | 127.4 | 1.92× faster |
| maximum | 3 elements | 248.1 | 129.4 | 1.92× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,900.0 | 6,700.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 2,700.0 | 1.93× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,350.0 | 1.93× faster |
| Output reuse: remainder | 8 × 3, float64 | 520.0 | 270.0 | 1.93× faster |
| integer power | 1,024 elements, int64 | 1,492.3 | 773.9 | 1.93× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,800.0 | 5,600.0 | 1.93× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,400.0 | 2,800.0 | 1.93× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 890.0 | 460.0 | 1.93× faster |
| Arguments: tobytes order | 8 × 3, float64 | 300.0 | 155.0 | 1.94× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,220.0 | 630.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: isnan | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: fabs | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| signbit | 3 elements | 232.5 | 120.0 | 1.94× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,650.0 | 1.94× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 13,200.0 | 6,800.0 | 1.94× faster |
| Output reuse: fmin | 512 × 3, float64 | 855.0 | 440.0 | 1.94× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,300.0 | 5,300.0 | 1.94× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,500.0 | 1,800.0 | 1.94× faster |
| logical not | 1,024 elements | 676.9 | 347.8 | 1.95× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,200.0 | 5,750.0 | 1.95× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| log2 | 3 elements | 241.0 | 123.5 | 1.95× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,100.0 | 2,100.0 | 1.95× faster |
| log1p | 3 elements | 249.0 | 127.5 | 1.95× faster |
| array split | 3 elements | 3,897.5 | 1,995.5 | 1.95× faster |
| abs | 1,024 elements | 369.7 | 189.2 | 1.95× faster |
| Output reuse: fmax | 512 × 3, float64 | 860.0 | 440.0 | 1.95× faster |
| arctan | 3 elements | 244.5 | 125.0 | 1.96× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,233.8 | 630.7 | 1.96× faster |
| integer operator.power | 1,024 elements, int64 | 1,512.0 | 772.3 | 1.96× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 940.0 | 480.0 | 1.96× faster |
| integer power | 3 elements, int64 | 248.2 | 126.7 | 1.96× faster |
| log | 3 elements | 241.5 | 123.0 | 1.96× faster |
| integer negative | 1,024 elements, int64 | 379.9 | 193.4 | 1.96× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 580.0 | 1.97× faster |
| normalize | 1,024 elements | 1,876.0 | 954.1 | 1.97× faster |
| expm1 | 3 elements | 249.0 | 126.5 | 1.97× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,150.0 | 1,600.0 | 1.97× faster |
| exp | 3 elements | 239.5 | 121.5 | 1.97× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,450.0 | 5,300.0 | 1.97× faster |
| ceil | 3 elements | 222.2 | 112.6 | 1.97× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 16,000.0 | 8,100.0 | 1.98× faster |
| left shift | 3 elements | 245.0 | 124.0 | 1.98× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,900.0 | 5,500.0 | 1.98× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 5,600.0 | 1.98× faster |
| bitwise and | 3 elements | 261.3 | 131.8 | 1.98× faster |
| equal | 3 elements | 255.5 | 128.6 | 1.99× faster |
| hypot | 3 elements | 245.4 | 123.5 | 1.99× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,810.0 | 910.0 | 1.99× faster |
| squeeze | 1 × 16 × 64 | 240.0 | 120.5 | 1.99× faster |
| integer remainder | 3 elements, int64 | 252.6 | 126.8 | 1.99× faster |
| Array protocol: pickle | 3 int64 elements | 3,930.2 | 1,972.3 | 1.99× faster |
| fmin.different | 3 elements | 241.5 | 121.0 | 2.00× faster |
| minimum | 3 elements | 247.0 | 123.7 | 2.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,800.0 | 5,900.0 | 2.00× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,200.0 | 6,100.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,350.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 6,200.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 660.0 | 330.0 | 2.00× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 250.0 | 2.00× faster |
| Output reuse: invert | 512 × 3, int64 | 580.0 | 290.0 | 2.00× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,479.9 | 15,215.0 | 2.00× faster |
| Array method: max | 1,024 elements | 490.2 | 244.4 | 2.01× faster |
| integer divide | 1,024 elements, int64 | 1,274.4 | 635.2 | 2.01× faster |
| absolute | 1,024 elements | 408.9 | 203.7 | 2.01× faster |
| floor | 3 elements | 232.5 | 115.8 | 2.01× faster |
| right shift | 3 elements | 243.4 | 121.0 | 2.01× faster |
| logical and | 3 elements | 246.6 | 122.5 | 2.01× faster |
| copy | 3 elements | 302.0 | 150.0 | 2.01× faster |
| integer less equal | 3 elements, int64 | 246.5 | 122.3 | 2.02× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,300.0 | 6,100.0 | 2.02× faster |
| integer mod | 3 elements, int64 | 255.1 | 126.3 | 2.02× faster |
| empty like | 1,024 elements | 231.5 | 114.5 | 2.02× faster |
| Array method: min | 1,024 elements | 499.8 | 247.2 | 2.02× faster |
| integer pow | 3 elements, int64 | 249.7 | 123.0 | 2.03× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 32,520.0 | 16,010.0 | 2.03× faster |
| integer less | 3 elements, int64 | 242.4 | 119.3 | 2.03× faster |
| integer operator.add | 1,024 elements, int64 | 482.9 | 237.5 | 2.03× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,050.0 | 1,500.0 | 2.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,750.0 | 10,200.0 | 2.03× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,600.0 | 5,700.0 | 2.04× faster |
| greater equal | 3 elements | 248.9 | 122.3 | 2.04× faster |
| negative | 1,024 elements | 390.4 | 191.8 | 2.04× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,850.0 | 1,400.0 | 2.04× faster |
| integer operator.negative | 1,024 elements, int64 | 407.7 | 200.2 | 2.04× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 1,350.0 | 2.04× faster |
| integer not equal | 3 elements, int64 | 244.6 | 120.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 2,600.0 | 2.04× faster |
| column stack | 1,024 elements | 1,709.5 | 838.5 | 2.04× faster |
| bitwise xor | 3 elements | 250.5 | 122.8 | 2.04× faster |
| Output reuse: left shift | 8 × 3, int64 | 510.0 | 250.0 | 2.04× faster |
| integer greater equal | 3 elements, int64 | 256.4 | 125.6 | 2.04× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,250.0 | 6,000.0 | 2.04× faster |
| less equal | 3 elements | 261.9 | 128.2 | 2.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,700.0 | 2,300.0 | 2.04× faster |
| integer add | 3 elements, int64 | 243.9 | 119.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 2,000.0 | 2.05× faster |
| Output reuse: left shift | 512 × 3, int64 | 800.0 | 390.0 | 2.05× faster |
| Output reuse: right shift | 512 × 3, int64 | 800.0 | 390.0 | 2.05× faster |
| integer equal | 3 elements, int64 | 244.4 | 119.1 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,900.0 | 2.05× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,700.0 | 5,700.0 | 2.05× faster |
| Output reuse: power | 512 × 3, float64 | 10,170.0 | 4,950.0 | 2.05× faster |
| greater | 3 elements | 262.8 | 127.5 | 2.06× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| isnan | 3 elements | 247.0 | 119.5 | 2.07× faster |
| size | 1,024 elements | 200.5 | 97.0 | 2.07× faster |
| 2D vector component-wise division | pre-existing rows | 258.0 | 124.8 | 2.07× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,800.0 | 2,800.0 | 2.07× faster |
| bitwise or | 3 elements | 256.5 | 123.8 | 2.07× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,200.0 | 5,400.0 | 2.07× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,350.0 | 2.07× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,350.0 | 2.07× faster |
| integer multiply | 3 elements, int64 | 241.4 | 116.3 | 2.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,620.0 | 780.0 | 2.08× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,060.0 | 510.0 | 2.08× faster |
| integer greater | 3 elements, int64 | 245.7 | 118.2 | 2.08× faster |
| integer negative | 3 elements, int64 | 221.6 | 106.5 | 2.08× faster |
| tan | 3 elements | 223.2 | 107.2 | 2.08× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,250.0 | 600.0 | 2.08× faster |
| Output reuse: take | 512 × 3, float64 | 2,065.0 | 990.0 | 2.09× faster |
| less | 3 elements | 253.0 | 121.1 | 2.09× faster |
| arccos | 3 elements | 226.9 | 108.4 | 2.09× faster |
| tan | 1,024 elements | 4,411.0 | 2,106.0 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,400.0 | 2,100.0 | 2.10× faster |
| isinf | 3 elements | 245.5 | 117.0 | 2.10× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,050.0 | 500.0 | 2.10× faster |
| split | 3 elements | 4,407.5 | 2,098.0 | 2.10× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,350.0 | 5,400.0 | 2.10× faster |
| in-place floor divide | 1,024 elements | 1,900.0 | 900.0 | 2.11× faster |
| integer subtract | 3 elements, int64 | 246.0 | 116.3 | 2.12× faster |
| sin | 3 elements | 225.9 | 106.7 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| cos | 3 elements | 225.4 | 106.4 | 2.12× faster |
| integer minimum | 3 elements, int64 | 249.2 | 117.6 | 2.12× faster |
| isfinite | 3 elements | 249.0 | 117.5 | 2.12× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,600.0 | 6,400.0 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 850.0 | 400.0 | 2.12× faster |
| invert | 3 elements | 222.7 | 104.8 | 2.12× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| integer operator.not equal | 3 elements, int64 | 267.4 | 125.2 | 2.14× faster |
| integer operator.remainder | 3 elements, int64 | 262.1 | 122.7 | 2.14× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 2,200.0 | 2.14× faster |
| integer operator.bitwise and | 3 elements, int64 | 268.7 | 125.7 | 2.14× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,840.0 | 2,730.0 | 2.14× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,000.0 | 2.14× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,000.0 | 5,600.0 | 2.14× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| expm1 | 1,024 elements | 3,966.5 | 1,848.0 | 2.15× faster |
| Output reuse: power | 8 × 3, float64 | 580.0 | 270.0 | 2.15× faster |
| integer operator.bitwise or | 3 elements, int64 | 280.8 | 130.7 | 2.15× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,450.0 | 1,140.0 | 2.15× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,950.0 | 2,300.0 | 2.15× faster |
| integer operator.power | 3 elements, int64 | 260.0 | 120.8 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,300.0 | 5,700.0 | 2.16× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 410.0 | 190.0 | 2.16× faster |
| integer operator.greater | 3 elements, int64 | 274.6 | 127.1 | 2.16× faster |
| logical not | 3 elements | 224.8 | 104.0 | 2.16× faster |
| isscalar | 1,024 elements | 530.5 | 245.0 | 2.17× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,040.0 | 480.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| operator.left shift | 3 elements | 269.6 | 124.3 | 2.17× faster |
| not equal | 3 elements | 261.5 | 120.5 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,000.0 | 4,600.0 | 2.17× faster |
| isscalar | 3 elements | 530.5 | 244.0 | 2.17× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,699.5 | 1,700.0 | 2.18× faster |
| integer maximum | 3 elements, int64 | 242.6 | 111.2 | 2.18× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,600.0 | 4,400.0 | 2.18× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,100.0 | 2.18× faster |
| bitwise not | 3 elements | 222.1 | 101.4 | 2.19× faster |
| integer positive | 3 elements, int64 | 220.0 | 100.4 | 2.19× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,400.0 | 5,200.0 | 2.19× faster |
| bitwise invert | 3 elements | 223.1 | 101.7 | 2.19× faster |
| operator.xor | 3 elements | 267.5 | 121.8 | 2.20× faster |
| operator.right shift | 3 elements | 265.6 | 120.9 | 2.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| Output reuse: add | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| Output reuse: multiply | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| integer operator.less equal | 3 elements, int64 | 266.8 | 121.2 | 2.20× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,080.0 | 490.0 | 2.20× faster |
| positive | 3 elements | 221.8 | 100.6 | 2.20× faster |
| integer operator.less | 3 elements, int64 | 262.7 | 119.1 | 2.21× faster |
| operator.floordiv | 3 elements | 265.0 | 119.4 | 2.22× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,350.0 | 2.22× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,000.0 | 450.0 | 2.22× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,350.0 | 6,000.0 | 2.23× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,300.0 | 5,500.0 | 2.24× faster |
| copysign | 1,024 elements | 703.0 | 314.0 | 2.24× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 9,400.0 | 2.24× faster |
| integer operator.greater equal | 3 elements, int64 | 280.3 | 124.8 | 2.25× faster |
| integer absolute | 3 elements, int64 | 228.7 | 101.7 | 2.25× faster |
| integer abs | 3 elements, int64 | 222.2 | 98.8 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,350.0 | 600.0 | 2.25× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,150.0 | 1,400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| Output reuse: stack | 512 × 3, float64 | 4,750.0 | 2,110.0 | 2.25× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,560.0 | 690.0 | 2.26× faster |
| integer abs | 1,024 elements, int64 | 443.7 | 196.2 | 2.26× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,750.0 | 2,100.0 | 2.26× faster |
| Output reuse: subtract | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Output reuse: divide | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| integer positive | 1,024 elements, int64 | 440.7 | 194.7 | 2.26× faster |
| negative | 3 elements | 229.1 | 101.0 | 2.27× faster |
| sqrt | 3 elements | 216.0 | 95.2 | 2.27× faster |
| size | 3 elements | 201.0 | 88.5 | 2.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 1,100.0 | 2.27× faster |
| Output reuse: hypot | 8 × 3, float64 | 500.0 | 220.0 | 2.27× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,830.0 | 1,244.9 | 2.27× faster |
| integer operator.equal | 3 elements, int64 | 273.5 | 120.3 | 2.27× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,100.0 | 5,750.0 | 2.28× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,800.0 | 2,100.0 | 2.29× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,800.0 | 2,100.0 | 2.29× faster |
| Output reuse: cos | 512 × 3, float64 | 5,510.0 | 2,410.0 | 2.29× faster |
| 2D vector absolute value | pre-existing rows | 216.3 | 94.6 | 2.29× faster |
| integer operator.subtract | 3 elements, int64 | 266.4 | 116.3 | 2.29× faster |
| integer absolute | 1,024 elements, int64 | 460.5 | 200.8 | 2.29× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,100.0 | 4,400.0 | 2.30× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,950.0 | 5,200.0 | 2.30× faster |
| sign | 3 elements | 234.4 | 101.8 | 2.30× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,575.0 | 3,285.0 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,700.0 | 4,200.0 | 2.31× faster |
| vstack | 1,024 elements | 1,605.0 | 694.5 | 2.31× faster |
| Output reuse: minimum | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| 3D vector absolute value | pre-existing rows | 231.2 | 99.8 | 2.32× faster |
| integer operator.invert | 1,024 elements, int64 | 459.0 | 198.1 | 2.32× faster |
| integer operator.multiply | 3 elements, int64 | 267.1 | 115.2 | 2.32× faster |
| Arguments: tobytes order | 512 × 3, float64 | 790.0 | 340.0 | 2.32× faster |
| Output reuse: fmax | 8 × 3, float64 | 430.0 | 185.0 | 2.32× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 8,300.0 | 2.33× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,025.0 | 4,730.0 | 2.33× faster |
| 3D vector unary plus | pre-existing rows | 233.3 | 100.0 | 2.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,150.0 | 5,200.0 | 2.34× faster |
| bitwise not | 1,024 elements | 451.4 | 192.4 | 2.35× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,100.0 | 4,300.0 | 2.35× faster |
| 2D vector unary plus | pre-existing rows | 234.2 | 99.7 | 2.35× faster |
| invert | 1,024 elements | 468.5 | 199.0 | 2.35× faster |
| arccos | 1,024 elements | 4,503.1 | 1,910.5 | 2.36× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| bitwise invert | 1,024 elements | 454.2 | 192.4 | 2.36× faster |
| result type | 3 elements | 164.9 | 69.8 | 2.36× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,100.0 | 2.36× faster |
| Output reuse: maximum | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| result type | 1,024 elements | 165.1 | 69.7 | 2.37× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,350.0 | 2.37× faster |
| column stack | 3 elements | 1,166.0 | 491.5 | 2.37× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,430.0 | 2,710.0 | 2.37× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| Output reuse: fmin | 8 × 3, float64 | 440.0 | 185.0 | 2.38× faster |
| absolute | 3 elements | 233.7 | 98.0 | 2.38× faster |
| Output reuse: round | 8 × 3, float64 | 740.0 | 310.0 | 2.39× faster |
| around.decimals | 3 elements | 1,556.0 | 650.0 | 2.39× faster |
| abs | 3 elements | 226.0 | 94.4 | 2.39× faster |
| Array method: prod | 3 elements | 425.5 | 177.5 | 2.40× faster |
| log10 | 1,024 elements | 5,245.0 | 2,187.5 | 2.40× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,080.0 | 450.0 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,600.0 | 1,500.0 | 2.40× faster |
| unravel index | 3 elements | 540.0 | 225.0 | 2.40× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,500.0 | 5,200.0 | 2.40× faster |
| integer operator.absolute | 3 elements, int64 | 235.6 | 98.0 | 2.40× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,000.0 | 830.0 | 2.41× faster |
| integer operator.invert | 3 elements, int64 | 238.6 | 98.9 | 2.41× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,600.0 | 1,900.0 | 2.42× faster |
| integer operator.positive | 1,024 elements, int64 | 462.9 | 190.8 | 2.43× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| searchsorted | 1,024 elements | 9,125.5 | 3,754.0 | 2.43× faster |
| integer operator.add | 3 elements, int64 | 278.6 | 114.5 | 2.43× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,000.0 | 7,800.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| Output reuse: copysign | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Array method: max | 3 elements | 362.9 | 148.2 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| integer operator.absolute | 1,024 elements, int64 | 457.5 | 186.3 | 2.46× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,950.0 | 1,200.0 | 2.46× faster |
| array equiv | 1,024 elements | 1,265.5 | 514.5 | 2.46× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,300.0 | 5,000.0 | 2.46× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 17,100.0 | 6,950.0 | 2.46× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| repeat | 1,024 elements | 1,855.0 | 753.5 | 2.46× faster |
| round.decimals | 3 elements | 1,625.0 | 659.5 | 2.46× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,450.0 | 1,400.0 | 2.46× faster |
| nonzero | 3 elements | 412.0 | 167.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,200.0 | 1,700.0 | 2.47× faster |
| cos | 1,024 elements | 4,206.0 | 1,699.5 | 2.47× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,270.0 | 510.0 | 2.49× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 8,100.0 | 3,249.5 | 2.49× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 4,250.0 | 2.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,750.0 | 1,100.0 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| diag | 32 elements | 967.5 | 386.5 | 2.50× faster |
| integer operator.negative | 3 elements, int64 | 249.5 | 99.6 | 2.51× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,570.0 | 1,420.0 | 2.51× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,840.0 | 730.0 | 2.52× faster |
| full | 1,024 elements | 714.5 | 283.0 | 2.52× faster |
| 2D vector negation | pre-existing rows | 235.4 | 93.2 | 2.53× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,450.0 | 970.0 | 2.53× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 13,400.0 | 5,300.0 | 2.53× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 13,400.0 | 5,300.0 | 2.53× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,150.0 | 850.0 | 2.53× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,400.0 | 4,900.0 | 2.53× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,190.0 | 470.0 | 2.53× faster |
| 3D vector negation | pre-existing rows | 239.1 | 94.4 | 2.53× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,090.0 | 430.0 | 2.53× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| bool | scalar 3 | 181.5 | 71.5 | 2.54× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,600.0 | 630.0 | 2.54× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 2,400.0 | 2.54× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,060.0 | 810.0 | 2.54× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,860.0 | 730.0 | 2.55× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,200.0 | 4,000.0 | 2.55× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 8,130.0 | 3,185.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| Output reuse: greater equal | 8 × 3, float64 | 435.0 | 170.0 | 2.56× faster |
| vstack | 3 elements | 1,260.0 | 491.0 | 2.57× faster |
| array equal | 1,024 elements | 1,074.5 | 418.5 | 2.57× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 745.0 | 290.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| where(condition): 2d | 512 × 2 | 4,115.0 | 1,600.0 | 2.57× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 4,300.0 | 2.58× faster |
| Output reuse: equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: not equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: less equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,850.0 | 1,100.0 | 2.59× faster |
| Array method: min | 3 elements | 415.9 | 160.3 | 2.59× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,090.0 | 420.0 | 2.60× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,200.0 | 4,700.0 | 2.60× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,500.0 | 2.60× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 3,800.0 | 2.61× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,900.0 | 3,800.0 | 2.61× faster |
| diag | 3 elements | 754.5 | 289.5 | 2.61× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,070.0 | 410.0 | 2.61× faster |
| bool | scalar 1,024 | 185.5 | 71.0 | 2.61× faster |
| unravel index | 1,024 elements | 1,915.0 | 732.5 | 2.61× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,330.0 | 890.0 | 2.62× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,100.0 | 420.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,655.0 | 630.0 | 2.63× faster |
| shape | 1,024 elements | 183.5 | 69.5 | 2.64× faster |
| Output reuse: less | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| Output reuse: greater | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| arctan2 | 1,024 elements | 8,400.4 | 3,170.8 | 2.65× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,650.0 | 1,000.0 | 2.65× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 281.0 | 106.0 | 2.65× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 750.0 | 2.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 750.0 | 2.67× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,320.0 | 870.0 | 2.67× faster |
| in-place right shift | 3 elements | 800.0 | 300.0 | 2.67× faster |
| Arguments: index range | 512 × 3, float64 | 17,025.0 | 6,360.0 | 2.68× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,440.0 | 910.0 | 2.68× faster |
| transpose | 1 × 3 | 307.5 | 114.5 | 2.69× faster |
| divmod | 3 elements | 539.0 | 200.7 | 2.69× faster |
| Arguments: reshape copy | 8 × 3, float64 | 780.0 | 290.0 | 2.69× faster |
| sinh | 1,024 elements | 6,478.5 | 2,400.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,945.0 | 1,460.0 | 2.70× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,760.0 | 1,390.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 700.0 | 2.71× faster |
| array equiv | 3 elements | 1,020.0 | 375.0 | 2.72× faster |
| sin | 1,024 elements | 3,966.4 | 1,457.3 | 2.72× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,450.0 | 900.0 | 2.72× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,760.0 | 3,580.0 | 2.73× faster |
| transpose | 16 × 64 | 311.0 | 114.0 | 2.73× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,650.0 | 1,700.0 | 2.74× faster |
| sin out | 512 elements | 2,250.0 | 820.0 | 2.74× faster |
| Output reuse: sin | 512 × 3, float64 | 5,860.0 | 2,135.0 | 2.74× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,400.0 | 5,600.0 | 2.75× faster |
| full like | 1,024 elements | 845.5 | 306.5 | 2.76× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,700.0 | 1,700.0 | 2.76× faster |
| Arguments: unique equal nan | 512 elements | 7,415.0 | 2,680.0 | 2.77× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 650.0 | 2.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,550.0 | 5,600.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| integer operator.positive | 3 elements, int64 | 277.2 | 99.6 | 2.78× faster |
| Array protocol: iter | 3 int64 elements | 442.2 | 158.8 | 2.78× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| Array method: any | 3 elements | 720.5 | 258.5 | 2.79× faster |
| ones | 1,024 elements | 829.9 | 297.2 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,100.0 | 5,400.0 | 2.80× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,175.0 | 420.0 | 2.80× faster |
| nonzero | 1,024 elements | 2,286.5 | 817.0 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,600.0 | 4,500.0 | 2.80× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| outer | 1,024 elements | 6,389.5 | 2,276.0 | 2.81× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,200.0 | 6,100.0 | 2.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,100.0 | 1,450.0 | 2.83× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,300.0 | 4,700.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| count nonzero | 3 elements | 223.0 | 78.5 | 2.84× faster |
| diff | 1,024 elements | 1,614.5 | 565.5 | 2.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| sort | 3 elements, non-monotonic | 569.5 | 199.0 | 2.86× faster |
| Output reuse: stack | 8 × 3, float64 | 1,695.0 | 590.0 | 2.87× faster |
| nanmax | 1,024 elements, finite/NaN | 1,780.0 | 619.0 | 2.88× faster |
| shape | 3 elements | 198.5 | 69.0 | 2.88× faster |
| eye | 2 × 2 | 784.5 | 272.0 | 2.88× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| Arguments: interp period | 512 elements | 9,610.0 | 3,320.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,100.0 | 2,100.0 | 2.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,100.0 | 2,100.0 | 2.90× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 383.3 | 131.8 | 2.91× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| Output reuse: positive | 512 × 3, float64 | 845.0 | 290.0 | 2.91× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,420.0 | 830.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| nanmin | 1,024 elements, finite/NaN | 1,803.5 | 615.0 | 2.93× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 850.0 | 2.94× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,950.0 | 1,000.0 | 2.95× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,050.0 | 5,100.0 | 2.95× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,400.0 | 4,200.0 | 2.95× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,400.0 | 4,200.0 | 2.95× faster |
| trace | 32 × 32 | 759.0 | 257.0 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,500.0 | 2,200.0 | 2.95× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,300.0 | 2.96× faster |
| stack | 1,024 elements | 1,812.8 | 613.1 | 2.96× faster |
| squared distance | 1,024 elements | 1,291.8 | 435.5 | 2.97× faster |
| flatnonzero | 3 elements | 739.5 | 248.5 | 2.98× faster |
| Output reuse: clip | 8 × 3, float64 | 1,430.0 | 480.0 | 2.98× faster |
| all | 1,024 elements | 1,326.9 | 443.6 | 2.99× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,950.0 | 650.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| flatnonzero | 1,024 elements | 2,637.0 | 876.5 | 3.01× faster |
| reshape | 1,024 elements | 587.0 | 195.0 | 3.01× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,570.0 | 520.0 | 3.02× faster |
| array equal | 3 elements | 839.5 | 277.5 | 3.03× faster |
| intp | scalar 3 | 212.5 | 70.0 | 3.04× faster |
| Array method: sum | 1,024 elements | 520.6 | 171.2 | 3.04× faster |
| trace | 1 × 3 | 748.5 | 245.5 | 3.05× faster |
| intp | scalar 1,024 | 215.0 | 70.5 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 2,000.0 | 3.05× faster |
| eye | 32 × 32 | 1,120.5 | 366.0 | 3.06× faster |
| isneginf | 1,024 elements | 1,087.5 | 355.0 | 3.06× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,930.0 | 630.0 | 3.06× faster |
| fliplr | 1,024 elements | 323.5 | 105.5 | 3.07× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,450.0 | 2,100.0 | 3.07× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| fliplr | 3 elements | 317.0 | 103.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 491.2 | 158.8 | 3.09× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 2,350.0 | 3.11× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| int64 | scalar 1,024 | 218.0 | 70.0 | 3.11× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,150.0 | 690.0 | 3.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,550.0 | 2,100.0 | 3.12× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,050.0 | 3.12× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 8,300.0 | 2,650.0 | 3.13× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,230.0 | 710.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,050.0 | 3.14× faster |
| int64 | scalar 3 | 220.0 | 70.0 | 3.14× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,450.0 | 2,050.0 | 3.15× faster |
| random.randint | 1,024 elements | 8,755.5 | 2,782.0 | 3.15× faster |
| positive | 1,024 elements | 611.4 | 194.1 | 3.15× faster |
| matmul | 3 elements | 470.2 | 149.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,050.0 | 3.17× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,500.0 | 5,200.0 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,300.0 | 3.17× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,190.0 | 690.0 | 3.17× faster |
| frombuffer.offset | 3 elements | 409.5 | 129.0 | 3.17× faster |
| Array protocol: reversed | 1,024 int64 elements | 22,777.0 | 7,171.7 | 3.18× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,600.0 | 4,900.0 | 3.18× faster |
| ix  | 1,024 elements | 1,655.4 | 519.0 | 3.19× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| reshape | 3 elements | 579.5 | 181.0 | 3.20× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 610.0 | 190.0 | 3.21× faster |
| stack | 3 elements | 1,330.4 | 413.3 | 3.22× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,940.0 | 600.0 | 3.23× faster |
| frombuffer.offset | 1,024 elements | 419.0 | 129.5 | 3.24× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,270.0 | 700.0 | 3.24× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,949.5 | 600.0 | 3.25× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,200.0 | 1,900.0 | 3.26× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,200.0 | 3.27× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,400.0 | 4,700.0 | 3.28× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,400.0 | 4,700.0 | 3.28× faster |
| Array protocol: iter | 1,024 int64 elements | 23,105.0 | 7,034.6 | 3.28× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,085.0 | 330.0 | 3.29× faster |
| random.rand | 3 elements | 431.0 | 131.0 | 3.29× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,810.0 | 550.0 | 3.29× faster |
| linspace: dtype=float64 | 512 samples | 3,330.0 | 1,010.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,650.0 | 800.0 | 3.31× faster |
| Array protocol: repr | 1,024 int64 elements | 18,896.0 | 5,703.6 | 3.31× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 8,300.0 | 2,500.0 | 3.32× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,160.0 | 650.0 | 3.32× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 512.5 | 154.0 | 3.33× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 509.8 | 153.1 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,500.0 | 1,050.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,800.0 | 540.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 504.9 | 151.3 | 3.34× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,350.0 | 2,200.0 | 3.34× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 505.9 | 151.0 | 3.35× faster |
| 2D vector addition | indexed row, tuple as left operand | 509.2 | 151.7 | 3.36× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,050.0 | 2,100.0 | 3.36× faster |
| Arguments: index range | 8 × 3, float64 | 1,545.0 | 460.0 | 3.36× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,280.0 | 380.0 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,050.0 | 1,200.0 | 3.38× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 509.6 | 150.7 | 3.38× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 516.8 | 152.6 | 3.39× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,450.0 | 1,900.0 | 3.39× faster |
| broadcast arrays | 3 elements | 931.5 | 274.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D vector addition | indexed row, tuple as right operand | 507.7 | 149.1 | 3.41× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,090.0 | 320.0 | 3.41× faster |
| cumprod | 1,024 elements | 4,485.9 | 1,316.7 | 3.41× faster |
| Array method: any | 1,024 elements | 872.5 | 256.0 | 3.41× faster |
| moveaxis | 16 × 64 | 1,990.0 | 583.5 | 3.41× faster |
| argmax | 1,024 elements | 1,050.5 | 308.0 | 3.41× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 2,050.0 | 3.41× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 522.6 | 153.0 | 3.42× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,850.0 | 2,000.0 | 3.43× faster |
| diff | 3 elements | 1,364.5 | 397.5 | 3.43× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,750.0 | 800.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,450.0 | 1,000.0 | 3.45× faster |
| broadcast arrays | 1,024 elements | 949.0 | 275.0 | 3.45× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| identity | 32 × 32 | 1,384.5 | 400.5 | 3.46× faster |
| Output reuse: std | 512 × 3, float64 | 16,865.0 | 4,865.0 | 3.47× faster |
| Output reuse: sum | 512 × 3, float64 | 5,930.0 | 1,710.0 | 3.47× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 499.8 | 144.1 | 3.47× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,250.0 | 1,800.0 | 3.47× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 950.0 | 3.47× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,950.0 | 2,000.0 | 3.48× faster |
| moveaxis | 1 × 3 | 2,023.5 | 582.0 | 3.48× faster |
| integer operator.matmul | 3 elements, int64 | 453.8 | 130.3 | 3.48× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 552.7 | 158.2 | 3.49× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,100.0 | 600.0 | 3.50× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 527.0 | 150.1 | 3.51× faster |
| linspace: dtype=int64 | 512 samples | 4,230.0 | 1,200.0 | 3.52× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 426.7 | 121.0 | 3.53× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| 3D vector addition | indexed row, tuple as right operand | 529.6 | 149.2 | 3.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| Arguments: full like shape | 8 × 3, float64 | 860.0 | 240.0 | 3.58× faster |
| Arguments: std dtype | 512 × 3, float64 | 17,740.0 | 4,950.0 | 3.58× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,700.0 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,700.0 | 3.59× faster |
| ones like | 1,024 elements | 1,018.0 | 283.5 | 3.59× faster |
| ravel multi index | 3 elements | 627.0 | 174.5 | 3.59× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,800.0 | 500.0 | 3.60× faster |
| meshgrid | two 32-element vectors | 7,860.0 | 2,177.5 | 3.61× faster |
| vecdot | 3 elements | 402.5 | 111.5 | 3.61× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,130.0 | 590.0 | 3.61× faster |
| Arguments: std correction | 512 × 3, float64 | 16,934.9 | 4,690.0 | 3.61× faster |
| Arguments: std ddof | 512 × 3, float64 | 17,085.0 | 4,730.0 | 3.61× faster |
| 3D vector addition | indexed row, tuple as left operand | 548.1 | 151.3 | 3.62× faster |
| Array method: sum | 3 elements | 386.1 | 106.5 | 3.63× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 420.2 | 115.9 | 3.63× faster |
| ix  | 3 elements | 1,658.2 | 456.2 | 3.63× faster |
| where | 3 elements | 485.8 | 133.6 | 3.64× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 419.3 | 115.3 | 3.64× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,825.0 | 500.0 | 3.65× faster |
| 2D vector subtraction | existing row, tuple as right operand | 422.1 | 115.6 | 3.65× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,200.0 | 600.0 | 3.67× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,920.0 | 795.0 | 3.67× faster |
| Output reuse: radians | 512 × 3, float64 | 1,690.0 | 460.0 | 3.67× faster |
| Arguments: searchsorted right | 512 elements | 790.0 | 215.0 | 3.67× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 555.5 | 150.9 | 3.68× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 425.7 | 115.6 | 3.68× faster |
| Output reuse: argmin | 8 × 3, float64 | 775.0 | 210.0 | 3.69× faster |
| Output reuse: argmax | 8 × 3, float64 | 775.0 | 210.0 | 3.69× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 443.6 | 120.1 | 3.69× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,255.0 | 610.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| Arguments: searchsorted right | 8 elements | 740.0 | 200.0 | 3.70× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,110.0 | 570.0 | 3.70× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,040.0 | 1,360.0 | 3.71× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 890.0 | 240.0 | 3.71× faster |
| integer divide | 3 elements, int64 | 516.9 | 139.3 | 3.71× faster |
| Arguments: ones like shape | 8 × 3, float64 | 930.0 | 250.0 | 3.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| 3D vector subtraction | existing row, tuple as left operand | 439.9 | 117.7 | 3.74× faster |
| linspace: dtype=bool | 512 samples | 3,630.0 | 970.0 | 3.74× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 430.0 | 114.9 | 3.74× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,060.0 | 1,350.0 | 3.75× faster |
| integer true divide | 3 elements, int64 | 522.0 | 139.0 | 3.76× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 435.8 | 116.0 | 3.76× faster |
| linspace: retstep=True | 512 samples | 3,270.0 | 870.0 | 3.76× faster |
| hstack | 1,024 elements | 1,373.7 | 364.9 | 3.76× faster |
| broadcast shapes | 1,024 elements | 888.5 | 236.0 | 3.76× faster |
| rollaxis | 1 × 3 | 503.0 | 133.5 | 3.77× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,750.0 | 1,260.0 | 3.77× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,850.0 | 490.0 | 3.78× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,760.0 | 1,260.0 | 3.78× faster |
| identity | 2 × 2 | 1,114.0 | 294.5 | 3.78× faster |
| rollaxis | 16 × 64 | 503.5 | 133.0 | 3.79× faster |
| where | 1,024 elements | 1,057.6 | 279.3 | 3.79× faster |
| 2D vector subtraction | existing row, tuple as left operand | 444.2 | 117.2 | 3.79× faster |
| 2D vector addition | existing row, tuple as left operand | 442.0 | 116.4 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,920.0 | 1,555.0 | 3.81× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,050.0 | 800.0 | 3.81× faster |
| deg2rad | 1,024 elements | 1,187.1 | 307.6 | 3.86× faster |
| take | 3 elements | 708.5 | 183.5 | 3.86× faster |
| 3D vector subtraction | existing row, tuple as right operand | 445.8 | 115.2 | 3.87× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,100.0 | 800.0 | 3.88× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 3D vector addition | existing row, tuple as right operand | 442.4 | 113.7 | 3.89× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,700.0 | 3,000.0 | 3.90× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 3,000.0 | 3.90× faster |
| broadcast shapes | 3 elements | 914.5 | 234.0 | 3.91× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 860.0 | 220.0 | 3.91× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,030.0 | 2,310.0 | 3.91× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,369.9 | 350.0 | 3.91× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,370.0 | 350.0 | 3.91× faster |
| zeros like: dtype=bool | 8 elements | 785.0 | 200.0 | 3.92× faster |
| isposinf | 1,024 elements | 1,394.5 | 355.0 | 3.93× faster |
| matmul | 1,024 elements | 881.8 | 224.4 | 3.93× faster |
| 2D vector addition | existing row, tuple as right operand | 452.4 | 115.1 | 3.93× faster |
| expand dims | 3 elements | 1,170.0 | 295.0 | 3.97× faster |
| integer operator.true divide | 3 elements, int64 | 532.3 | 133.9 | 3.98× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 457.7 | 115.0 | 3.98× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,760.0 | 440.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 2,400.0 | 599.5 | 4.00× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,965.0 | 990.0 | 4.01× faster |
| distance | 1,024 elements | 1,848.4 | 460.3 | 4.02× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 3,000.0 | 4.03× faster |
| 3D vector addition | existing row, tuple as left operand | 468.0 | 115.7 | 4.04× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,500.0 | 370.0 | 4.05× faster |
| expand dims | 1,024 elements | 1,193.5 | 294.0 | 4.06× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,890.0 | 710.0 | 4.07× faster |
| radians | 1,024 elements | 1,249.9 | 305.6 | 4.09× faster |
| full | 3 elements | 476.5 | 116.5 | 4.09× faster |
| Output reuse: mean | 512 × 3, float64 | 7,010.0 | 1,710.0 | 4.10× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 950.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,920.0 | 6,965.0 | 4.15× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| full like | 3 elements | 606.5 | 145.5 | 4.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| broadcast to | 3 elements | 1,605.0 | 382.5 | 4.20× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 30,775.0 | 7,325.0 | 4.20× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,065.0 | 1,675.0 | 4.22× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| Output reuse: amax | 512 × 3, float64 | 8,495.0 | 2,010.0 | 4.23× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 850.0 | 4.24× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,865.0 | 440.0 | 4.24× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,420.0 | 570.0 | 4.25× faster |
| ptp | 1,024 elements | 1,585.0 | 373.0 | 4.25× faster |
| broadcast to | 1,024 elements | 1,684.0 | 396.0 | 4.25× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,220.0 | 990.0 | 4.26× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,365.0 | 320.0 | 4.27× faster |
| Array method: all | 3 elements | 639.7 | 149.8 | 4.27× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,480.0 | 810.0 | 4.30× faster |
| clip | 1,024 elements | 1,650.4 | 381.0 | 4.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| round | 1,024 elements | 876.3 | 201.6 | 4.35× faster |
| cumsum | 1,024 elements | 4,413.0 | 1,012.5 | 4.36× faster |
| 2D vector cross product | pre-existing rows | 333.1 | 76.4 | 4.36× faster |
| operator.matmul | 3 elements | 432.0 | 98.5 | 4.39× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,330.0 | 530.0 | 4.40× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,365.0 | 5,990.0 | 4.40× faster |
| unique: return index | 512 elements | 8,975.0 | 2,030.0 | 4.42× faster |
| zeros like: dtype=float | 8 elements | 800.0 | 180.0 | 4.44× faster |
| around | 1,024 elements | 908.0 | 203.5 | 4.46× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 7,600.0 | 1,700.0 | 4.47× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| Output reuse: prod | 512 × 3, float64 | 4,320.0 | 960.0 | 4.50× faster |
| linspace: endpoint=False | 512 samples | 3,050.0 | 675.0 | 4.52× faster |
| zeros like: dtype=bool | 512 elements | 860.0 | 190.0 | 4.53× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,575.0 | 6,275.0 | 4.55× faster |
| zeros like: dtype=int | 8 elements | 820.0 | 180.0 | 4.56× faster |
| meshgrid | two 3-element vectors | 7,415.5 | 1,618.5 | 4.58× faster |
| repeat | 3 elements | 637.0 | 139.0 | 4.58× faster |
| 3D vector dot product | pre-existing rows | 354.7 | 77.1 | 4.60× faster |
| interp.unordered | 3 elements | 590.5 | 128.0 | 4.61× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,730.0 | 1,020.0 | 4.64× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,470.0 | 530.0 | 4.66× faster |
| Output reuse: var | 512 × 3, float64 | 16,305.0 | 3,490.0 | 4.67× faster |
| interp | 3 elements | 551.5 | 118.0 | 4.67× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,700.0 | 2,500.0 | 4.68× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,700.0 | 2,500.0 | 4.68× faster |
| 2D vector dot product | pre-existing rows | 359.8 | 76.8 | 4.68× faster |
| argwhere | 1,024 elements | 3,452.4 | 736.7 | 4.69× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,690.0 | 360.0 | 4.69× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,780.0 | 375.0 | 4.75× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,605.0 | 970.0 | 4.75× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| degrees | 1,024 elements | 1,199.6 | 250.9 | 4.78× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 6,700.0 | 1,400.0 | 4.79× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 6,700.0 | 1,400.0 | 4.79× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 6,700.0 | 1,400.0 | 4.79× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 6,700.0 | 1,400.0 | 4.79× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,580.0 | 330.0 | 4.79× faster |
| rad2deg | 1,024 elements | 1,266.4 | 263.5 | 4.81× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,310.0 | 480.0 | 4.81× faster |
| dot | 1,024 elements | 795.5 | 164.8 | 4.83× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,740.0 | 980.0 | 4.84× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,330.0 | 480.0 | 4.85× faster |
| Array method: mean | 1,024 elements | 1,544.5 | 317.5 | 4.86× faster |
| operator.matmul | 1,024 elements | 868.0 | 178.0 | 4.88× faster |
| Arguments: var ddof | 512 × 3, float64 | 16,505.0 | 3,355.0 | 4.92× faster |
| Arguments: var correction | 512 × 3, float64 | 16,504.9 | 3,335.0 | 4.95× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,000.0 | 200.0 | 5.00× faster |
| std | 1,024 elements | 5,977.0 | 1,194.5 | 5.00× faster |
| inner | 3 elements | 478.5 | 95.5 | 5.01× faster |
| zeros like: dtype=int | 512 elements | 980.0 | 195.0 | 5.03× faster |
| Output reuse: logical xor | 8 × 3, float64 | 980.0 | 195.0 | 5.03× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,060.0 | 210.0 | 5.05× faster |
| inner | 1,024 elements | 933.0 | 184.5 | 5.06× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 7,100.0 | 1,400.0 | 5.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 7,100.0 | 1,400.0 | 5.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 6,600.0 | 1,300.0 | 5.08× faster |
| linalg.det | 32 × 32 | 6,270.8 | 1,230.4 | 5.10× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| determinant | 32 × 32 | 6,266.0 | 1,217.5 | 5.15× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 6,700.0 | 1,300.0 | 5.15× faster |
| dot | 3 elements | 379.6 | 73.4 | 5.17× faster |
| array | 1,024 elements | 19,817.0 | 3,813.9 | 5.20× faster |
| zeros like: dtype=float | 512 elements | 990.0 | 190.0 | 5.21× faster |
| Arguments: var dtype | 512 × 3, float64 | 17,325.0 | 3,320.0 | 5.22× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,910.0 | 365.0 | 5.23× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,470.0 | 660.0 | 5.26× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,000.0 | 190.0 | 5.26× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 15,800.0 | 3,000.0 | 5.27× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,045.0 | 1,710.0 | 5.29× faster |
| amin | 1,024 elements | 1,091.3 | 205.1 | 5.32× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,555.0 | 480.0 | 5.32× faster |
| amax | 1,024 elements | 1,040.9 | 193.9 | 5.37× faster |
| squared length | 1,024 elements | 829.3 | 154.4 | 5.37× faster |
| 2D vector squared length | pre-existing rows | 392.2 | 72.9 | 5.38× faster |
| 3D vector squared length | pre-existing rows | 390.2 | 72.4 | 5.39× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| hstack | 3 elements | 908.4 | 167.3 | 5.43× faster |
| Output reuse: isneginf | 8 × 3, float64 | 870.0 | 160.0 | 5.44× faster |
| Array method: mean | 3 elements | 1,389.5 | 255.5 | 5.44× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,725.0 | 500.0 | 5.45× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,860.0 | 340.0 | 5.47× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,860.0 | 340.0 | 5.47× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,250.0 | 590.0 | 5.51× faster |
| ones | 3 elements | 549.0 | 98.4 | 5.58× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,295.0 | 230.0 | 5.63× faster |
| argmin | 1,024 elements | 1,062.0 | 188.5 | 5.63× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,580.0 | 1,875.0 | 5.64× faster |
| Output reuse: prod | 8 × 3, float64 | 1,250.0 | 220.0 | 5.68× faster |
| diagflat | 32 elements | 2,552.0 | 446.5 | 5.72× faster |
| Array protocol: contains | 1,024 int64 elements | 1,169.0 | 204.4 | 5.72× faster |
| interp.unordered | 1,024 elements | 42,963.0 | 7,500.5 | 5.73× faster |
| isclose | 1,024 elements | 10,215.5 | 1,769.5 | 5.77× faster |
| Arguments: unique options | 512 elements | 16,580.0 | 2,870.0 | 5.78× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,680.0 | 1,320.0 | 5.82× faster |
| Output reuse: sum | 8 × 3, float64 | 1,340.0 | 230.0 | 5.83× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,705.0 | 1,825.0 | 5.87× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,160.0 | 2,920.0 | 5.88× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,725.0 | 1,820.0 | 5.89× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 3,010.0 | 510.0 | 5.90× faster |
| squared length | 3 elements | 413.5 | 69.6 | 5.94× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,080.0 | 180.0 | 6.00× faster |
| Output reuse: amax | 8 × 3, float64 | 1,380.0 | 230.0 | 6.00× faster |
| Output reuse: amin | 512 × 3, float64 | 8,480.0 | 1,410.0 | 6.01× faster |
| ravel multi index | 1,024 elements | 3,903.0 | 646.0 | 6.04× faster |
| around | 3 elements | 722.0 | 119.0 | 6.07× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,880.0 | 470.0 | 6.13× faster |
| Output reuse: all | 8 × 3, float64 | 1,295.0 | 210.0 | 6.17× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,475.0 | 2,180.0 | 6.18× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,850.0 | 460.0 | 6.20× faster |
| zeros like | 1,024 elements | 912.9 | 147.2 | 6.20× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 8,100.0 | 1,300.0 | 6.23× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 8,100.0 | 1,300.0 | 6.23× faster |
| argmax | 3 elements | 765.5 | 122.5 | 6.25× faster |
| linspace: dtype=int64 | 8 samples | 3,490.0 | 555.0 | 6.29× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,965.0 | 1,260.0 | 6.32× faster |
| Output reuse: any | 8 × 3, float64 | 1,330.0 | 210.0 | 6.33× faster |
| Output reuse: amin | 8 × 3, float64 | 1,395.0 | 220.0 | 6.34× faster |
| unique: return index | 8 elements | 2,840.0 | 445.0 | 6.38× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,280.0 | 200.0 | 6.40× faster |
| ones like | 3 elements | 767.0 | 119.0 | 6.45× faster |
| argmin | 3 elements | 793.5 | 122.5 | 6.48× faster |
| diagflat | 3 elements | 2,275.0 | 351.0 | 6.48× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,260.0 | 810.0 | 6.49× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,250.0 | 500.0 | 6.50× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,080.0 | 320.0 | 6.50× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 6,080.0 | 930.0 | 6.54× faster |
| random.uniform | 3 elements | 1,139.0 | 173.5 | 6.56× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,250.0 | 1,100.0 | 6.59× faster |
| searchsorted | 3 elements | 640.0 | 97.0 | 6.60× faster |
| outer | 3 elements | 1,094.5 | 165.5 | 6.61× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,790.0 | 270.0 | 6.63× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,070.0 | 160.0 | 6.69× faster |
| argsort | 3 elements, non-monotonic | 946.5 | 141.5 | 6.69× faster |
| tile | 1,024 elements | 2,234.5 | 327.0 | 6.83× faster |
| isneginf | 3 elements | 804.0 | 117.5 | 6.84× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,200.0 | 1,050.0 | 6.86× faster |
| sum | 1,024 elements | 1,194.4 | 174.0 | 6.86× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 8,250.0 | 1,200.0 | 6.88× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,000.0 | 6.90× faster |
| zeros like | 3 elements | 688.7 | 99.7 | 6.91× faster |
| allclose | 1,024 elements | 11,489.0 | 1,651.5 | 6.96× faster |
| linspace | 1,024 elements | 3,294.9 | 473.2 | 6.96× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,115.0 | 160.0 | 6.97× faster |
| round | 3 elements | 678.1 | 97.2 | 6.98× faster |
| any | 3 elements | 1,179.0 | 168.5 | 7.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,700.0 | 1,100.0 | 7.00× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,339.9 | 190.0 | 7.05× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.0 | 950.0 | 7.05× faster |
| linspace: dtype=bool | 8 samples | 3,110.0 | 440.0 | 7.07× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,800.0 | 1,100.0 | 7.09× faster |
| linspace: dtype=float64 | 8 samples | 3,050.0 | 430.0 | 7.09× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,280.0 | 180.0 | 7.11× faster |
| linspace: retstep=True | 8 samples | 2,810.0 | 390.0 | 7.21× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,340.0 | 1,710.0 | 7.22× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,425.0 | 3,660.0 | 7.22× faster |
| ptp | 3 elements | 1,476.0 | 203.5 | 7.25× faster |
| linspace: endpoint=False | 8 samples | 2,620.0 | 360.0 | 7.28× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,300.0 | 1,000.0 | 7.30× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,300.0 | 1,000.0 | 7.30× faster |
| Arguments: interp period | 8 elements | 5,860.0 | 800.0 | 7.33× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,790.0 | 240.0 | 7.46× faster |
| cumsum | 3 elements | 1,018.0 | 135.0 | 7.54× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 26,395.0 | 3,460.0 | 7.63× faster |
| cumprod | 3 elements | 943.4 | 123.4 | 7.65× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,760.0 | 230.0 | 7.65× faster |
| prod | 3 elements | 969.0 | 126.5 | 7.66× faster |
| nansum | 1,024 elements, finite/NaN | 4,342.5 | 566.5 | 7.67× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,360.0 | 3,619.9 | 7.83× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 28,410.0 | 3,610.0 | 7.87× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,569.9 | 3,490.0 | 7.90× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 800.0 | 8.00× faster |
| any | 1,024 elements | 1,362.5 | 170.0 | 8.01× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,914.9 | 3,475.0 | 8.03× faster |
| indices | 2 × 2 | 1,684.5 | 208.5 | 8.08× faster |
| 2D vector squared distance | pre-existing rows | 619.0 | 76.6 | 8.08× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,159.9 | 3,470.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| 3D vector squared distance | pre-existing rows | 622.9 | 76.6 | 8.13× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,550.0 | 800.0 | 8.19× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,500.0 | 180.0 | 8.33× faster |
| mean | 1,024 elements | 1,842.5 | 220.5 | 8.36× faster |
| amin | 3 elements | 923.5 | 108.3 | 8.53× faster |
| amax | 3 elements | 934.5 | 109.2 | 8.56× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,810.0 | 210.0 | 8.62× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 29,704.9 | 3,440.0 | 8.64× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,949.5 | 800.0 | 8.69× faster |
| sum | 3 elements | 959.2 | 110.1 | 8.71× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 700.0 | 8.71× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 800.0 | 8.75× faster |
| isposinf | 3 elements | 1,040.0 | 118.0 | 8.81× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,100.0 | 800.0 | 8.88× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,100.0 | 800.0 | 8.88× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,890.0 | 210.0 | 9.00× faster |
| cross | 1,024 × 3 | 16,258.0 | 1,789.0 | 9.09× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| squared distance | 3 elements | 660.1 | 72.1 | 9.16× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,015.0 | 220.0 | 9.16× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,500.0 | 700.0 | 9.29× faster |
| clip | 3 elements | 1,344.4 | 144.5 | 9.30× faster |
| fabs | 1,024 elements | 2,145.5 | 229.0 | 9.37× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,350.0 | 250.0 | 9.40× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,600.0 | 700.0 | 9.43× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,360.0 | 250.0 | 9.44× faster |
| 2D vector length (norm) | pre-existing rows | 765.7 | 80.8 | 9.48× faster |
| 3D vector length (norm) | pre-existing rows | 761.1 | 79.4 | 9.59× faster |
| all | 3 elements | 1,135.0 | 118.3 | 9.59× faster |
| Output reuse: any | 512 × 3, float64 | 4,910.0 | 510.0 | 9.63× faster |
| 2D vector distance | pre-existing rows | 1,058.9 | 109.8 | 9.64× faster |
| 3D vector distance | pre-existing rows | 1,055.8 | 108.6 | 9.72× faster |
| roll | 1,024 elements | 4,568.0 | 469.5 | 9.73× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,675.0 | 170.0 | 9.85× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,500.0 | 850.0 | 10.00× faster |
| Output reuse: mean | 8 × 3, float64 | 2,385.0 | 235.0 | 10.15× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 600.0 | 10.17× faster |
| interp.periodic | 3 elements | 9,349.5 | 916.5 | 10.20× faster |
| nansum | 3 elements, finite/NaN | 2,308.5 | 225.0 | 10.26× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,200.0 | 700.0 | 10.29× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,090.0 | 300.0 | 10.30× faster |
| linalg.norm | 3 elements | 817.4 | 78.6 | 10.40× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,300.0 | 700.0 | 10.43× faster |
| distance | 3 elements | 1,075.6 | 103.1 | 10.43× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,702.0 | 1,863.0 | 10.58× faster |
| Output reuse: all | 512 × 3, float64 | 5,025.0 | 475.0 | 10.58× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 7,450.0 | 700.0 | 10.64× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| mean | 3 elements | 1,684.5 | 156.0 | 10.80× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,030.0 | 180.0 | 11.28× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,709.5 | 1,737.0 | 11.35× faster |
| determinant | 3 × 3 | 1,535.7 | 129.2 | 11.89× faster |
| random.randint | 3 elements | 2,769.5 | 232.0 | 11.94× faster |
| Output reuse: var | 8 × 3, float64 | 5,330.0 | 440.0 | 12.11× faster |
| linalg.det | 3 × 3 | 1,566.5 | 129.2 | 12.12× faster |
| unique: return counts | 8 elements | 5,105.0 | 420.0 | 12.15× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,830.0 | 230.0 | 12.30× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 25,865.0 | 2,100.0 | 12.32× faster |
| mean method: out | 512 × 4 × 3, float64 | 25,829.9 | 2,090.0 | 12.36× faster |
| linspace | 3 elements | 2,589.8 | 209.5 | 12.36× faster |
| 3D vector normalization | pre-existing rows | 1,204.8 | 97.1 | 12.41× faster |
| Output reuse: std | 8 × 3, float64 | 5,600.0 | 450.0 | 12.44× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,760.0 | 2,170.0 | 12.79× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,804.9 | 2,170.0 | 12.81× faster |
| normalize | 3 elements | 1,180.4 | 91.7 | 12.87× faster |
| 2D vector normalization | pre-existing rows | 1,197.5 | 91.9 | 13.03× faster |
| argwhere | 3 elements | 1,533.0 | 115.9 | 13.23× faster |
| roll | 3 elements | 4,234.0 | 317.5 | 13.34× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,925.0 | 580.0 | 13.66× faster |
| Arguments: unique equal nan | 8 elements | 5,420.0 | 390.0 | 13.90× faster |
| tile | 3 elements | 1,949.0 | 140.0 | 13.92× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,900.0 | 620.0 | 14.35× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 24,305.0 | 1,600.0 | 15.19× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,470.0 | 360.0 | 15.19× faster |
| Arguments: unique options | 8 elements | 8,895.0 | 580.0 | 15.34× faster |
| Array protocol: contains | 3 int64 elements | 1,013.8 | 64.9 | 15.62× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,184.9 | 1,610.0 | 15.64× faster |
| nanmax | 3 elements, finite/NaN | 1,713.5 | 109.0 | 15.72× faster |
| nanmin | 3 elements, finite/NaN | 1,734.5 | 110.0 | 15.77× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,250.0 | 1,660.0 | 15.81× faster |
| Arguments: var correction | 8 × 3, float64 | 5,740.0 | 360.0 | 15.94× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,160.0 | 1,640.0 | 15.95× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,775.0 | 360.0 | 16.04× faster |
| Arguments: std correction | 8 × 3, float64 | 6,020.0 | 345.0 | 17.45× faster |
| Arguments: std dtype | 8 × 3, float64 | 6,000.0 | 340.0 | 17.65× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,660.0 | 310.0 | 18.26× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,235.0 | 810.0 | 20.04× faster |
| unique | 3 elements | 4,700.0 | 221.8 | 21.19× faster |
| std | 3 elements | 5,144.5 | 225.0 | 22.86× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,125.0 | 730.0 | 30.31× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,335.0 | 670.0 | 30.35× faster |
| unique: axis=0, return index | 8 × 2 | 16,155.0 | 520.0 | 31.07× faster |
| unique: axis=0, return counts | 512 × 2 | 136,509.9 | 4,285.0 | 31.86× faster |
| isclose | 3 elements | 8,386.5 | 262.5 | 31.95× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 157,334.9 | 4,845.0 | 32.47× faster |
| unique: axis=0, return counts | 8 × 2 | 18,170.0 | 530.0 | 34.28× faster |
| unique: axis=0, return index | 512 × 2 | 141,504.9 | 3,870.0 | 36.56× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 202,004.9 | 5,070.0 | 39.84× faster |
| allclose | 3 elements | 9,630.0 | 156.0 | 61.73× faster |
| 3D vector cross product | pre-existing rows | 11,067.0 | 101.1 | 109.47× faster |
| Array protocol: repr | 3 int64 elements | 13,777.5 | 113.8 | 121.07× faster |
| cross | 3 elements | 11,651.0 | 95.3 | 122.26× faster |
| coplanar | 4 points | 13,482.5 | 52.5 | 256.81× faster |
| coplanar | 1,024 points | 694,046.8 | 992.0 | 699.64× faster |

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

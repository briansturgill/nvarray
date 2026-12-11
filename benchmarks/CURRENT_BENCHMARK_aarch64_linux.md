# nvarray full benchmark (aarch64, linux)

**2026-12-11 08:44 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1993/1997**
Median nvarray vs NumPy: **2.15× faster** · Average nvarray vs NumPy: **3.71× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 3 elements | 66.0 | 69.5 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 66.0 | 69.0 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 66.0 | 69.0 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 67.0 | 70.0 | 1.04× slower |
| Array protocol: len | 1,024 int64 elements | 53.8 | 53.7 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 56.2 | 56.0 | 1.00× faster |
| zeros | 1,024 elements | 211.9 | 209.6 | 1.01× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,212.1 | 1,186.2 | 1.02× faster |
| Array method: tolist | 3 elements | 127.1 | 123.8 | 1.03× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 85,265.5 | 82,659.5 | 1.03× faster |
| empty | 1,024 elements | 142.0 | 136.7 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 213.4 | 204.1 | 1.05× faster |
| Array method: tolist | 1,024 elements | 16,813.5 | 15,871.0 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 73,455.0 | 69,320.0 | 1.06× faster |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: asarray copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 550.0 | 500.0 | 1.10× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 70,984.5 | 64,064.0 | 1.11× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,379.2 | 1,241.5 | 1.11× faster |
| Array method: tolist.rows | 3 × 3 float64 | 229.0 | 205.0 | 1.12× faster |
| Array method: tobytes | 3 elements | 100.0 | 89.1 | 1.12× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Array method: transpose | 3 elements | 188.5 | 167.0 | 1.13× faster |
| Output reuse: sqrt | 512 × 3, float64 | 795.0 | 700.0 | 1.14× faster |
| power | 1,024 elements | 6,815.4 | 5,992.9 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,147.0 | 51,079.0 | 1.14× faster |
| pow | 1,024 elements | 6,815.4 | 5,970.5 | 1.14× faster |
| nvarray | 1,024 elements | 204.3 | 177.6 | 1.15× faster |
| Array method: transpose | 1,024 elements | 184.5 | 160.0 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 268.1 | 231.2 | 1.16× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 151.0 | 130.0 | 1.16× faster |
| zeros | 3 elements | 128.6 | 108.6 | 1.18× faster |
| concatenate | 3 elements | 390.5 | 329.0 | 1.19× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 600.0 | 500.0 | 1.20× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 500.0 | 1.20× faster |
| fromiter | 1,024 elements | 13,453.0 | 11,174.0 | 1.20× faster |
| Output reuse: sign | 512 × 3, float64 | 960.0 | 790.0 | 1.22× faster |
| add | 1,024 elements | 432.7 | 353.4 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,010.0 | 10,555.0 | 1.23× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 2,100.0 | 1.24× faster |
| maximum | 1,024 elements | 437.7 | 352.5 | 1.24× faster |
| empty | 3 elements | 124.2 | 99.9 | 1.24× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 7,800.0 | 1.24× faster |
| Array method: prod | 1,024 elements | 1,682.0 | 1,349.0 | 1.25× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 800.0 | 1.25× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| true divide | 1,024 elements | 478.8 | 382.8 | 1.25× faster |
| unique: return counts | 512 elements | 7,590.0 | 6,060.0 | 1.25× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,235.0 | 10,560.0 | 1.25× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,135.0 | 10,455.0 | 1.26× faster |
| minimum | 1,024 elements | 437.2 | 347.8 | 1.26× faster |
| divide | 1,024 elements | 461.4 | 363.5 | 1.27× faster |
| sqrt | 1,024 elements | 604.0 | 474.2 | 1.27× faster |
| subtract | 1,024 elements | 439.9 | 344.4 | 1.28× faster |
| interp | 1,024 elements | 3,277.5 | 2,560.5 | 1.28× faster |
| sign | 1,024 elements | 689.9 | 538.7 | 1.28× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| in-place power | 1,024 elements | 900.0 | 700.0 | 1.29× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 350.0 | 1.29× faster |
| nvarray | 3 elements | 128.2 | 99.6 | 1.29× faster |
| integer pow | 1,024 elements, int64 | 1,481.5 | 1,145.9 | 1.29× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 850.0 | 1.29× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,700.0 | 1.29× faster |
| integer power | 1,024 elements, int64 | 1,481.4 | 1,144.1 | 1.29× faster |
| Arguments: empty like shape | 512 × 3, float64 | 350.0 | 270.0 | 1.30× faster |
| concatenate | 1,024 elements | 702.5 | 540.5 | 1.30× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| Array method: reshape | 1,024 elements | 165.6 | 126.6 | 1.31× faster |
| multiply | 1,024 elements | 445.5 | 340.1 | 1.31× faster |
| integer operator.power | 1,024 elements, int64 | 1,510.1 | 1,149.6 | 1.31× faster |
| Output reuse: isnan | 512 × 3, float64 | 460.0 | 350.0 | 1.31× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,200.0 | 1.32× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 7,200.0 | 1.32× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,350.0 | 1,020.0 | 1.32× faster |
| integer multiply | 1,024 elements, int64 | 614.1 | 463.3 | 1.33× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 970.0 | 730.0 | 1.33× faster |
| isinf | 1,024 elements | 362.5 | 272.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 800.0 | 600.0 | 1.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 2,100.0 | 1.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 2,100.0 | 1.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 450.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 450.0 | 1.33× faster |
| Array method: copy | 1,024 elements | 308.3 | 231.2 | 1.33× faster |
| arange | 1,024 elements | 649.2 | 486.5 | 1.33× faster |
| isnan | 1,024 elements | 365.0 | 273.5 | 1.33× faster |
| Array method: ravel | 1,024 elements | 114.4 | 85.5 | 1.34× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 980.0 | 730.0 | 1.34× faster |
| hypot | 1,024 elements | 4,241.9 | 3,159.4 | 1.34× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 780.0 | 580.0 | 1.34× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 700.0 | 1.36× faster |
| Arguments: empty like shape | 8 × 3, float64 | 340.0 | 250.0 | 1.36× faster |
| where(condition): 1d | 8 elements | 300.0 | 220.0 | 1.36× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 220.0 | 1.36× faster |
| bincount | 3 elements | 241.5 | 177.0 | 1.36× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,451.6 | 1,062.6 | 1.37× faster |
| squeeze | 1 × 3 | 240.0 | 175.5 | 1.37× faster |
| Array method: flatten | 1,024 elements | 313.2 | 228.9 | 1.37× faster |
| unique | 1,024 elements | 8,620.8 | 6,292.5 | 1.37× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| Arguments: astype dtype | 512 × 3, float64 | 550.0 | 400.0 | 1.38× faster |
| flip | 3 elements | 344.5 | 250.0 | 1.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,100.0 | 1.38× faster |
| Array method: ravel | 3 elements | 117.8 | 85.3 | 1.38× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,770.9 | 2,004.0 | 1.38× faster |
| integer operator.multiply | 1,024 elements, int64 | 627.6 | 453.6 | 1.38× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 650.0 | 1.38× faster |
| greater | 1,024 elements | 407.5 | 293.5 | 1.39× faster |
| trunc | 1,024 elements | 390.0 | 279.5 | 1.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 750.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| flip | 1,024 elements | 348.0 | 248.0 | 1.40× faster |
| atleast 1d | 3 elements | 204.5 | 145.5 | 1.41× faster |
| Arguments: fromiter count | 512 Python integers | 6,940.0 | 4,930.0 | 1.41× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 690.0 | 490.0 | 1.41× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,000.0 | 7,100.0 | 1.41× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,000.0 | 7,100.0 | 1.41× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 220.0 | 1.41× faster |
| count nonzero | 1,024 elements | 511.0 | 362.5 | 1.41× faster |
| Arguments: fromiter count | 8 Python integers | 550.0 | 390.0 | 1.41× faster |
| atleast 1d | 1,024 elements | 206.0 | 146.0 | 1.41× faster |
| integer floor divide | 1,024 elements, int64 | 1,185.7 | 839.7 | 1.41× faster |
| divmod | 1,024 elements | 5,215.4 | 3,684.8 | 1.42× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,400.0 | 1.42× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| Arguments: bincount weights | 8 elements | 390.0 | 275.0 | 1.42× faster |
| logical xor | 1,024 elements | 857.4 | 603.6 | 1.42× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 370.0 | 260.0 | 1.42× faster |
| fmax | 1,024 elements | 459.5 | 322.5 | 1.42× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 700.0 | 490.0 | 1.43× faster |
| var | 3 elements | 4,757.0 | 3,329.5 | 1.43× faster |
| integer maximum | 1,024 elements, int64 | 453.6 | 317.4 | 1.43× faster |
| fmin | 1,024 elements | 456.0 | 319.0 | 1.43× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,440.0 | 5,190.0 | 1.43× faster |
| var | 1,024 elements | 5,538.5 | 3,854.0 | 1.44× faster |
| arctan | 1,024 elements | 3,404.5 | 2,360.0 | 1.44× faster |
| Array method: astype | 1,024 elements | 476.9 | 330.5 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 900.0 | 1.44× faster |
| Output reuse: divmod | 8 × 3, float64 | 810.0 | 560.0 | 1.45× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,195.0 | 1,515.0 | 1.45× faster |
| operator.floordiv | 1,024 elements | 1,220.8 | 841.8 | 1.45× faster |
| random.seed | seed value | 1,382.0 | 951.5 | 1.45× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 2,200.0 | 1.45× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 2,200.0 | 1.45× faster |
| sqrt out | 512 elements | 480.0 | 330.0 | 1.45× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,100.0 | 1.45× faster |
| integer minimum | 1,024 elements, int64 | 440.4 | 302.7 | 1.45× faster |
| fmin.different | 1,024 elements | 420.5 | 289.0 | 1.46× faster |
| square | 1,024 elements | 389.5 | 266.5 | 1.46× faster |
| trunc | 3 elements | 242.0 | 165.5 | 1.46× faster |
| indices | 32 × 32 | 2,335.0 | 1,593.5 | 1.47× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| Output reuse: isfinite | 512 × 3, float64 | 440.0 | 300.0 | 1.47× faster |
| less equal | 1,024 elements | 403.1 | 274.5 | 1.47× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 3,200.0 | 1.47× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 320.0 | 1.47× faster |
| integer operator.less | 1,024 elements, int64 | 419.7 | 285.7 | 1.47× faster |
| Array method: copy | 3 elements | 176.9 | 120.3 | 1.47× faster |
| integer operator.less equal | 1,024 elements, int64 | 419.5 | 285.0 | 1.47× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 3,600.0 | 1.47× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 3,600.0 | 1.47× faster |
| integer greater | 1,024 elements, int64 | 397.9 | 269.9 | 1.47× faster |
| integer equal | 1,024 elements, int64 | 418.0 | 283.1 | 1.48× faster |
| integer less equal | 1,024 elements, int64 | 398.8 | 270.0 | 1.48× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,590.0 | 2,430.0 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,300.0 | 1.48× faster |
| Output reuse: rint | 512 × 3, float64 | 460.0 | 310.0 | 1.48× faster |
| signbit | 1,024 elements | 328.0 | 221.0 | 1.48× faster |
| round.decimals | 1,024 elements | 2,142.5 | 1,443.0 | 1.48× faster |
| equal | 1,024 elements | 402.7 | 271.1 | 1.49× faster |
| square | 3 elements | 234.0 | 157.5 | 1.49× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,900.0 | 1,950.0 | 1.49× faster |
| Arguments: take clip | 512 × 3, float64 | 1,875.0 | 1,260.0 | 1.49× faster |
| empty like | 1,024 elements | 231.5 | 155.5 | 1.49× faster |
| isfinite | 1,024 elements | 352.0 | 236.0 | 1.49× faster |
| integer mod | 1,024 elements, int64 | 1,612.9 | 1,080.7 | 1.49× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,240.0 | 830.0 | 1.49× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,990.0 | 3,340.0 | 1.49× faster |
| integer greater equal | 1,024 elements, int64 | 407.1 | 272.4 | 1.49× faster |
| subtract | 3 elements | 244.9 | 163.8 | 1.50× faster |
| integer remainder | 1,024 elements, int64 | 1,613.5 | 1,078.8 | 1.50× faster |
| greater equal | 1,024 elements | 405.7 | 271.2 | 1.50× faster |
| bitwise or | 1,024 elements | 458.7 | 306.5 | 1.50× faster |
| radians | 3 elements | 224.8 | 149.9 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,050.0 | 700.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 2,600.0 | 1.50× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,050.0 | 700.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 750.0 | 500.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 900.0 | 600.0 | 1.50× faster |
| Output reuse: subtract | 512 × 3, float64 | 630.0 | 420.0 | 1.50× faster |
| Output reuse: power | 512 × 3, float64 | 10,110.0 | 6,740.0 | 1.50× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 780.0 | 520.0 | 1.50× faster |
| degrees | 3 elements | 214.9 | 143.2 | 1.50× faster |
| rad2deg | 3 elements | 215.6 | 143.6 | 1.50× faster |
| Array method: reshape | 3 elements | 165.4 | 110.1 | 1.50× faster |
| integer less | 1,024 elements, int64 | 407.7 | 271.0 | 1.50× faster |
| array | 3 elements | 220.7 | 146.7 | 1.50× faster |
| fabs | 3 elements | 238.0 | 158.0 | 1.51× faster |
| Array method: flatten | 3 elements | 172.2 | 114.3 | 1.51× faster |
| bitwise and | 1,024 elements | 462.1 | 306.7 | 1.51× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,500.0 | 3,650.0 | 1.51× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,550.0 | 2,350.0 | 1.51× faster |
| Output reuse: add | 512 × 3, float64 | 650.0 | 430.0 | 1.51× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,638.8 | 1,084.1 | 1.51× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,100.0 | 8,000.0 | 1.51× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,840.0 | 3,860.0 | 1.51× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 478.5 | 316.1 | 1.51× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,650.0 | 1.52× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 3,100.0 | 1.52× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 3,100.0 | 1.52× faster |
| less | 1,024 elements | 410.1 | 270.1 | 1.52× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 270.0 | 1.52× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,000.0 | 7,900.0 | 1.52× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,200.0 | 790.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 2,500.0 | 1.52× faster |
| Output reuse: radians | 8 × 3, float64 | 320.0 | 210.0 | 1.52× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,120.0 | 4,670.0 | 1.52× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,245.0 | 3,440.0 | 1.52× faster |
| operator.divmod | 1,024 elements | 1,972.3 | 1,293.2 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,500.0 | 3,600.0 | 1.53× faster |
| integer operator.equal | 1,024 elements, int64 | 414.6 | 271.2 | 1.53× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 780.0 | 510.0 | 1.53× faster |
| deg2rad | 3 elements | 217.1 | 141.9 | 1.53× faster |
| vecdot | 1,024 elements | 850.0 | 555.5 | 1.53× faster |
| iterable | 1,024 elements | 111.0 | 72.5 | 1.53× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 3,200.0 | 1.53× faster |
| iterable | 3 elements | 109.5 | 71.5 | 1.53× faster |
| rint | 1,024 elements | 387.5 | 253.0 | 1.53× faster |
| fromiter | 3 elements | 430.5 | 281.0 | 1.53× faster |
| integer operator.greater equal | 1,024 elements, int64 | 414.0 | 270.2 | 1.53× faster |
| bitwise xor | 1,024 elements | 467.8 | 305.1 | 1.53× faster |
| integer divmod | 1,024 elements, int64 | 1,982.2 | 1,292.3 | 1.53× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 2,150.0 | 1.53× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,890.0 | 3,830.0 | 1.54× faster |
| random.rand | 1,024 elements | 3,851.0 | 2,504.0 | 1.54× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 650.0 | 1.54× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 370.0 | 240.0 | 1.54× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 850.0 | 550.0 | 1.55× faster |
| float64 | scalar 3 | 124.5 | 80.5 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,250.0 | 2,100.0 | 1.55× faster |
| Output reuse: multiply | 512 × 3, float64 | 650.0 | 420.0 | 1.55× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 3,100.0 | 1.55× faster |
| Output reuse: abs | 512 × 3, float64 | 480.0 | 310.0 | 1.55× faster |
| Output reuse: trunc | 512 × 3, float64 | 480.0 | 310.0 | 1.55× faster |
| Output reuse: square | 8 × 3, float64 | 295.0 | 190.0 | 1.55× faster |
| float64 | scalar 1,024 | 125.0 | 80.5 | 1.55× faster |
| integer true divide | 1,024 elements, int64 | 1,202.7 | 774.3 | 1.55× faster |
| left shift | 1,024 elements | 515.4 | 331.7 | 1.55× faster |
| Array protocol: unpickle | 3 int64 elements | 2,453.0 | 1,578.1 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 2,250.0 | 1.56× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| Output reuse: round | 512 × 3, float64 | 950.0 | 610.0 | 1.56× faster |
| frombuffer.writable | 1,024 elements | 187.0 | 120.0 | 1.56× faster |
| Arguments: take clip | 8 × 3, float64 | 795.0 | 510.0 | 1.56× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 250.0 | 1.56× faster |
| integer operator.greater | 1,024 elements, int64 | 422.5 | 270.5 | 1.56× faster |
| empty like | 3 elements | 206.5 | 132.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| Output reuse: log2 | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| absolute | 1,024 elements | 373.2 | 237.7 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| add | 3 elements | 248.5 | 158.0 | 1.57× faster |
| fmin | 3 elements | 270.0 | 171.5 | 1.57× faster |
| Arguments: bincount weights | 512 elements | 930.0 | 590.0 | 1.58× faster |
| operator.xor | 1,024 elements | 480.3 | 304.6 | 1.58× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,330.0 | 4,640.0 | 1.58× faster |
| copysign | 3 elements | 260.0 | 164.5 | 1.58× faster |
| where(condition): 2d | 8 × 2 | 490.0 | 310.0 | 1.58× faster |
| mod | 1,024 elements | 4,891.1 | 3,094.3 | 1.58× faster |
| floor | 1,024 elements | 373.9 | 236.5 | 1.58× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 230.6 | 145.7 | 1.58× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,060.0 | 4,460.0 | 1.58× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 600.0 | 1.58× faster |
| power | 3 elements | 263.2 | 166.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| Output reuse: divide | 512 × 3, float64 | 700.0 | 440.0 | 1.59× faster |
| take | 1,024 elements | 1,370.0 | 860.5 | 1.59× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 7,600.0 | 1.59× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 270.0 | 1.59× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 9,200.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| frombuffer.writable | 3 elements | 191.5 | 119.5 | 1.60× faster |
| pow | 3 elements | 264.6 | 165.0 | 1.60× faster |
| Output reuse: arcsin | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| integer not equal | 1,024 elements, int64 | 456.1 | 283.4 | 1.61× faster |
| integer subtract | 1,024 elements, int64 | 496.1 | 308.2 | 1.61× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,280.0 | 3,280.0 | 1.61× faster |
| right shift | 1,024 elements | 543.4 | 337.5 | 1.61× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,900.0 | 1.61× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,800.0 | 1.61× faster |
| Arguments: transpose axes | 8 × 3, float64 | 435.0 | 270.0 | 1.61× faster |
| fmax | 3 elements | 273.5 | 169.5 | 1.61× faster |
| multiply | 3 elements | 255.6 | 158.4 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,550.0 | 2,200.0 | 1.61× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 5,700.0 | 1.61× faster |
| Array method: all | 1,024 elements | 779.8 | 483.1 | 1.61× faster |
| 2D vector addition | pre-existing rows | 264.3 | 163.7 | 1.61× faster |
| ceil | 1,024 elements | 382.2 | 236.5 | 1.62× faster |
| 2D vector subtraction | pre-existing rows | 265.3 | 164.1 | 1.62× faster |
| 3D vector subtraction | pre-existing rows | 267.4 | 165.3 | 1.62× faster |
| integer divide | 1,024 elements, int64 | 1,279.7 | 791.0 | 1.62× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,100.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 2,100.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 2,100.0 | 1.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,100.0 | 1.62× faster |
| floor divide | 1,024 elements | 4,877.8 | 3,009.3 | 1.62× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,600.0 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,320.0 | 810.0 | 1.63× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,800.0 | 6,000.0 | 1.63× faster |
| sinh | 3 elements | 252.5 | 154.5 | 1.63× faster |
| 3D vector addition | pre-existing rows | 267.1 | 163.4 | 1.63× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,325.0 | 810.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 2,200.0 | 1.64× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 528.6 | 322.9 | 1.64× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 590.0 | 360.0 | 1.64× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,000.0 | 3,050.0 | 1.64× faster |
| Output reuse: negative | 512 × 3, float64 | 500.0 | 305.0 | 1.64× faster |
| arcsinh | 3 elements | 255.0 | 155.5 | 1.64× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,850.0 | 6,000.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| log1p | 3 elements | 244.0 | 148.5 | 1.64× faster |
| log1p | 1,024 elements | 4,984.5 | 3,033.5 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,700.0 | 1.65× faster |
| Output reuse: minimum | 512 × 3, float64 | 840.0 | 510.0 | 1.65× faster |
| log2 | 1,024 elements | 3,608.0 | 2,189.0 | 1.65× faster |
| log2 | 3 elements | 237.5 | 144.0 | 1.65× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,900.0 | 6,000.0 | 1.65× faster |
| Output reuse: take | 8 × 3, float64 | 1,090.0 | 660.0 | 1.65× faster |
| rint | 3 elements | 237.0 | 143.5 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 2,300.0 | 1.65× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 690.0 | 1.65× faster |
| expm1 | 3 elements | 240.5 | 145.5 | 1.65× faster |
| mod | 3 elements | 255.5 | 154.4 | 1.65× faster |
| log10 | 3 elements | 248.0 | 149.5 | 1.66× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 365.0 | 220.0 | 1.66× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,800.0 | 7,100.0 | 1.66× faster |
| integer operator.not equal | 1,024 elements, int64 | 450.5 | 271.0 | 1.66× faster |
| logical or | 1,024 elements | 748.0 | 449.8 | 1.66× faster |
| remainder | 3 elements | 256.6 | 154.3 | 1.66× faster |
| arcsinh | 1,024 elements | 6,859.5 | 4,124.0 | 1.66× faster |
| remainder | 1,024 elements | 5,120.4 | 3,074.5 | 1.67× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 6,300.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 6,300.0 | 1.67× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,000.0 | 1,200.0 | 1.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 500.0 | 300.0 | 1.67× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 300.0 | 1.67× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 300.0 | 1.67× faster |
| Output reuse: maximum | 512 × 3, float64 | 850.0 | 510.0 | 1.67× faster |
| Output reuse: greater | 512 × 3, float64 | 600.0 | 360.0 | 1.67× faster |
| integer operator.negative | 1,024 elements, int64 | 383.8 | 230.1 | 1.67× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,535.0 | 920.0 | 1.67× faster |
| array split | 3 elements | 3,809.5 | 2,281.0 | 1.67× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 335.0 | 1.67× faster |
| prod | 1,024 elements | 2,176.0 | 1,300.5 | 1.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,350.0 | 2,000.0 | 1.68× faster |
| operator.left shift | 1,024 elements | 558.8 | 333.4 | 1.68× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.0 | 340.0 | 1.68× faster |
| arctan | 3 elements | 242.5 | 144.5 | 1.68× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,350.0 | 1,400.0 | 1.68× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 560.0 | 1.68× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 890.0 | 530.0 | 1.68× faster |
| copy | 1,024 elements | 465.0 | 276.5 | 1.68× faster |
| Output reuse: log | 8 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| arcsin | 3 elements | 247.5 | 147.0 | 1.68× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,600.0 | 5,700.0 | 1.68× faster |
| sin out | 8 elements | 320.0 | 190.0 | 1.68× faster |
| Output reuse: greater equal | 512 × 3, float64 | 590.0 | 350.0 | 1.69× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| Arguments: take wrap | 8 × 3, float64 | 810.0 | 480.0 | 1.69× faster |
| interp.periodic | 1,024 elements | 24,761.0 | 14,667.0 | 1.69× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| negative | 1,024 elements | 364.4 | 215.3 | 1.69× faster |
| Output reuse: log | 512 × 3, float64 | 5,565.0 | 3,285.0 | 1.69× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,460.0 | 9,120.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 2,300.0 | 1.70× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,200.0 | 6,600.0 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 1,650.0 | 1.70× faster |
| log | 3 elements | 241.0 | 142.0 | 1.70× faster |
| exp | 3 elements | 240.5 | 141.5 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,400.0 | 1.70× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 460.0 | 270.0 | 1.70× faster |
| log | 1,024 elements | 3,653.0 | 2,143.0 | 1.70× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,700.0 | 1.71× faster |
| Output reuse: trunc | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| Output reuse: signbit | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,450.0 | 1.71× faster |
| not equal | 1,024 elements | 469.7 | 274.6 | 1.71× faster |
| operator.right shift | 1,024 elements | 574.7 | 335.6 | 1.71× faster |
| integer negative | 1,024 elements, int64 | 370.7 | 216.4 | 1.71× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,110.0 | 4,150.0 | 1.71× faster |
| integer operator.subtract | 1,024 elements, int64 | 509.1 | 297.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| array split | 1,024 elements | 4,398.5 | 2,565.5 | 1.71× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,700.0 | 6,800.0 | 1.72× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,450.0 | 1.72× faster |
| ndim | 1,024 elements | 159.5 | 92.5 | 1.72× faster |
| signbit | 3 elements | 236.5 | 137.0 | 1.73× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 2,200.0 | 1.73× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 2,200.0 | 1.73× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 380.0 | 220.0 | 1.73× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| logical and | 1,024 elements | 751.6 | 434.7 | 1.73× faster |
| isfinite | 3 elements | 239.5 | 138.5 | 1.73× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,250.0 | 1,300.0 | 1.73× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 750.0 | 1.73× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 150.0 | 1.73× faster |
| atleast 2d | 3 elements | 380.5 | 219.5 | 1.73× faster |
| Output reuse: isinf | 8 × 3, float64 | 295.0 | 170.0 | 1.74× faster |
| isnan | 3 elements | 239.5 | 138.0 | 1.74× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 2,300.0 | 1.74× faster |
| fmin.different | 3 elements | 239.0 | 137.0 | 1.74× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.0 | 2,640.0 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 800.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,500.0 | 6,000.0 | 1.75× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,050.0 | 600.0 | 1.75× faster |
| divide | 3 elements | 238.1 | 135.7 | 1.75× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,520.0 | 5,985.0 | 1.76× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 2,900.0 | 1.76× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,900.0 | 1.76× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 2,900.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 2,100.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 2,100.0 | 1.76× faster |
| diagonal | 1 × 3 | 499.5 | 283.5 | 1.76× faster |
| floor | 3 elements | 216.2 | 122.6 | 1.76× faster |
| ndim | 3 elements | 160.5 | 91.0 | 1.76× faster |
| atleast 2d | 1,024 elements | 389.0 | 220.5 | 1.76× faster |
| Output reuse: floor | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: sign | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: isfinite | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: invert | 8 × 3, int64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: equal | 512 × 3, float64 | 600.0 | 340.0 | 1.76× faster |
| Output reuse: less | 512 × 3, float64 | 600.0 | 340.0 | 1.76× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 3,000.0 | 1.77× faster |
| isinf | 3 elements | 244.0 | 138.0 | 1.77× faster |
| true divide | 3 elements | 238.3 | 134.7 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,210.0 | 3,510.0 | 1.77× faster |
| arcsin | 1,024 elements | 4,043.0 | 2,285.0 | 1.77× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 620.0 | 350.0 | 1.77× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 550.0 | 310.0 | 1.77× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,650.0 | 6,000.0 | 1.77× faster |
| 3D vector component-wise multiplication | pre-existing rows | 279.2 | 157.1 | 1.78× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| integer add | 1,024 elements, int64 | 458.6 | 257.9 | 1.78× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,500.0 | 5,900.0 | 1.78× faster |
| logical not | 1,024 elements | 667.4 | 374.7 | 1.78× faster |
| Array method: astype | 3 elements | 222.5 | 124.8 | 1.78× faster |
| 2D vector component-wise multiplication | pre-existing rows | 277.5 | 155.6 | 1.78× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,800.0 | 6,050.0 | 1.79× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,000.0 | 5,600.0 | 1.79× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,250.0 | 700.0 | 1.79× faster |
| bincount | 1,024 elements | 1,247.0 | 697.5 | 1.79× faster |
| diagonal | 32 × 32 | 504.5 | 282.0 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,900.0 | 1.79× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,970.0 | 1,100.0 | 1.79× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 2,900.0 | 1.79× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,050.0 | 5,600.0 | 1.79× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,850.0 | 6,600.0 | 1.80× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,500.0 | 6,400.0 | 1.80× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,500.0 | 6,400.0 | 1.80× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,700.0 | 5,950.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| logical xor | 3 elements | 260.4 | 144.5 | 1.80× faster |
| Output reuse: log10 | 8 × 3, float64 | 415.0 | 230.0 | 1.80× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,247.3 | 2,353.6 | 1.80× faster |
| arange | 3 elements | 280.9 | 155.6 | 1.81× faster |
| integer divmod | 3 elements, int64 | 566.1 | 313.0 | 1.81× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,400.0 | 6,300.0 | 1.81× faster |
| abs | 1,024 elements | 376.4 | 208.0 | 1.81× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,600.0 | 5,300.0 | 1.81× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| floor divide | 3 elements | 253.7 | 139.9 | 1.81× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,900.0 | 6,000.0 | 1.82× faster |
| unravel index | 3 elements | 501.5 | 276.0 | 1.82× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,550.0 | 1,400.0 | 1.82× faster |
| sqrt out | 8 elements | 310.0 | 170.0 | 1.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,700.0 | 1.82× faster |
| Output reuse: sqrt | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: fabs | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| copy | 3 elements | 305.5 | 167.5 | 1.82× faster |
| exp | 1,024 elements | 3,169.0 | 1,737.5 | 1.82× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 6,300.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,150.0 | 1.83× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,750.0 | 1.83× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,665.0 | 16,190.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,000.0 | 6,000.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: sinh | 8 × 3, float64 | 440.0 | 240.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,250.0 | 1.84× faster |
| Arguments: tobytes order | 8 × 3, float64 | 295.0 | 160.0 | 1.84× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,150.0 | 5,500.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| Output reuse: less equal | 512 × 3, float64 | 610.0 | 330.0 | 1.85× faster |
| Output reuse: cos | 8 × 3, float64 | 370.0 | 200.0 | 1.85× faster |
| arctan2 | 3 elements | 269.0 | 145.3 | 1.85× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 270.0 | 1.85× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,300.0 | 6,100.0 | 1.85× faster |
| logical or | 3 elements | 253.0 | 136.4 | 1.85× faster |
| diag | 32 elements | 991.5 | 534.5 | 1.86× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 700.0 | 1.86× faster |
| Output reuse: tan | 8 × 3, float64 | 390.0 | 210.0 | 1.86× faster |
| bitwise not | 3 elements | 214.3 | 115.1 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,450.0 | 1.86× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,000.0 | 5,900.0 | 1.86× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,265.0 | 16,215.0 | 1.87× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,600.0 | 3,000.0 | 1.87× faster |
| ceil | 3 elements | 218.4 | 116.8 | 1.87× faster |
| operator.divmod | 3 elements | 568.8 | 304.1 | 1.87× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,800.0 | 6,300.0 | 1.87× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,250.0 | 6,000.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,600.0 | 1.88× faster |
| Output reuse: ceil | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: floor divide | 8 × 3, float64 | 525.0 | 280.0 | 1.88× faster |
| split | 1,024 elements | 4,955.0 | 2,642.5 | 1.88× faster |
| Output reuse: clip | 512 × 3, float64 | 1,840.0 | 980.0 | 1.88× faster |
| Output reuse: positive | 8 × 3, float64 | 310.0 | 165.0 | 1.88× faster |
| around.decimals | 1,024 elements | 2,550.0 | 1,357.0 | 1.88× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,227.5 | 652.3 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,700.0 | 1.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| frombuffer | 1,024 elements | 223.0 | 117.5 | 1.90× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 2,950.0 | 1.90× faster |
| Output reuse: tan | 512 × 3, float64 | 6,275.0 | 3,300.0 | 1.90× faster |
| random.uniform | 1,024 elements | 4,821.0 | 2,534.5 | 1.90× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,980.0 | 4,190.0 | 1.90× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,000.0 | 2,100.0 | 1.90× faster |
| Output reuse: arccos | 8 × 3, float64 | 400.0 | 210.0 | 1.90× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,050.0 | 1,600.0 | 1.91× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,050.0 | 1,600.0 | 1.91× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,220.0 | 640.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| tan | 3 elements | 220.6 | 115.5 | 1.91× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,500.0 | 6,000.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| frombuffer | 3 elements | 223.5 | 116.5 | 1.92× faster |
| hypot | 3 elements | 250.7 | 130.6 | 1.92× faster |
| integer operator.add | 1,024 elements, int64 | 491.0 | 255.7 | 1.92× faster |
| cos | 3 elements | 221.3 | 115.1 | 1.92× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 260.0 | 1.92× faster |
| sin | 3 elements | 220.8 | 114.8 | 1.92× faster |
| integer floor divide | 3 elements, int64 | 240.5 | 124.9 | 1.93× faster |
| column stack | 1,024 elements | 1,704.5 | 884.0 | 1.93× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,400.0 | 1.93× faster |
| bitwise xor | 3 elements | 241.2 | 124.8 | 1.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,500.0 | 1.93× faster |
| bitwise or | 3 elements | 241.7 | 125.0 | 1.93× faster |
| left shift | 3 elements | 243.4 | 125.8 | 1.93× faster |
| integer power | 3 elements, int64 | 241.0 | 124.5 | 1.94× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,650.0 | 14,800.0 | 1.94× faster |
| not equal | 3 elements | 256.0 | 132.2 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: abs | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| invert | 3 elements | 223.6 | 115.4 | 1.94× faster |
| integer pow | 3 elements, int64 | 242.3 | 125.0 | 1.94× faster |
| cos | 1,024 elements | 4,444.7 | 2,290.0 | 1.94× faster |
| maximum | 3 elements | 261.4 | 134.6 | 1.94× faster |
| normalize | 1,024 elements | 1,964.9 | 1,011.7 | 1.94× faster |
| arccos | 3 elements | 233.1 | 120.0 | 1.94× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 2,000.0 | 1.95× faster |
| sqrt | 3 elements | 212.0 | 108.5 | 1.95× faster |
| integer greater | 3 elements, int64 | 244.1 | 124.9 | 1.95× faster |
| integer negative | 3 elements, int64 | 217.4 | 111.2 | 1.96× faster |
| bitwise invert | 1,024 elements | 448.0 | 229.1 | 1.96× faster |
| logical and | 3 elements | 251.1 | 128.0 | 1.96× faster |
| Output reuse: remainder | 8 × 3, float64 | 530.0 | 270.0 | 1.96× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,750.0 | 1,400.0 | 1.96× faster |
| copysign | 1,024 elements | 708.5 | 360.5 | 1.97× faster |
| Output reuse: invert | 512 × 3, int64 | 570.0 | 290.0 | 1.97× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 865.0 | 440.0 | 1.97× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,810.0 | 920.0 | 1.97× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,150.0 | 1,600.0 | 1.97× faster |
| Output reuse: not equal | 512 × 3, float64 | 650.0 | 330.0 | 1.97× faster |
| equal | 3 elements | 260.7 | 132.1 | 1.97× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,300.0 | 7,750.0 | 1.97× faster |
| integer less | 3 elements, int64 | 247.4 | 125.3 | 1.97× faster |
| right shift | 3 elements | 246.5 | 124.8 | 1.98× faster |
| bitwise invert | 3 elements | 217.1 | 109.9 | 1.98× faster |
| integer less equal | 3 elements, int64 | 249.9 | 126.5 | 1.98× faster |
| Output reuse: fmin | 512 × 3, float64 | 850.0 | 430.0 | 1.98× faster |
| 3D vector component-wise division | pre-existing rows | 272.8 | 138.0 | 1.98× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 5,600.0 | 1.98× faster |
| 2D vector component-wise division | pre-existing rows | 272.2 | 137.3 | 1.98× faster |
| integer greater equal | 3 elements, int64 | 247.4 | 124.6 | 1.99× faster |
| integer positive | 3 elements, int64 | 215.3 | 108.3 | 1.99× faster |
| greater | 3 elements | 249.9 | 125.7 | 1.99× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 374.0 | 187.5 | 1.99× faster |
| positive | 3 elements | 215.7 | 108.1 | 2.00× faster |
| less equal | 3 elements | 251.1 | 125.8 | 2.00× faster |
| greater equal | 3 elements | 264.0 | 132.1 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,550.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,700.0 | 5,850.0 | 2.00× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,000.0 | 6,000.0 | 2.00× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,100.0 | 6,050.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 900.0 | 2.00× faster |
| in-place power | 3 elements | 600.0 | 300.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,500.0 | 750.0 | 2.00× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 860.0 | 430.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| Output reuse: fmax | 512 × 3, float64 | 860.0 | 430.0 | 2.00× faster |
| bitwise and | 3 elements | 254.0 | 126.8 | 2.00× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,580.0 | 14,760.0 | 2.00× faster |
| less | 3 elements | 256.9 | 128.1 | 2.01× faster |
| integer remainder | 3 elements, int64 | 241.6 | 120.4 | 2.01× faster |
| sign | 3 elements | 219.2 | 109.2 | 2.01× faster |
| logical not | 3 elements | 218.0 | 108.5 | 2.01× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,400.0 | 6,150.0 | 2.02× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,300.0 | 6,100.0 | 2.02× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,100.0 | 6,000.0 | 2.02× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,280.0 | 1,130.0 | 2.02× faster |
| integer abs | 3 elements, int64 | 214.1 | 105.9 | 2.02× faster |
| minimum | 3 elements | 261.0 | 128.9 | 2.02× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,830.0 | 2,870.0 | 2.03× faster |
| integer absolute | 3 elements, int64 | 216.6 | 106.6 | 2.03× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,400.0 | 6,100.0 | 2.03× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,200.0 | 6,000.0 | 2.03× faster |
| Output reuse: take | 512 × 3, float64 | 2,095.0 | 1,030.0 | 2.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,750.0 | 10,200.0 | 2.03× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,850.0 | 1,400.0 | 2.04× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,850.0 | 1,400.0 | 2.04× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,400.0 | 2.04× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,400.0 | 2.04× faster |
| integer mod | 3 elements, int64 | 244.8 | 120.2 | 2.04× faster |
| Array method: min | 1,024 elements | 478.4 | 234.5 | 2.04× faster |
| integer add | 3 elements, int64 | 244.0 | 119.6 | 2.04× faster |
| Array method: max | 1,024 elements | 479.8 | 235.0 | 2.04× faster |
| integer operator.bitwise and | 3 elements, int64 | 266.2 | 130.3 | 2.04× faster |
| linalg.norm | 1,024 elements | 1,262.3 | 617.5 | 2.04× faster |
| integer subtract | 3 elements, int64 | 243.8 | 119.2 | 2.05× faster |
| squeeze | 1 × 16 × 64 | 244.5 | 119.5 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 2,100.0 | 2.05× faster |
| Output reuse: sin | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| integer maximum | 3 elements, int64 | 239.9 | 117.0 | 2.05× faster |
| bitwise not | 1,024 elements | 463.7 | 226.0 | 2.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,900.0 | 2.05× faster |
| Output reuse: right shift | 512 × 3, int64 | 780.0 | 380.0 | 2.05× faster |
| integer multiply | 3 elements, int64 | 243.0 | 118.3 | 2.05× faster |
| integer not equal | 3 elements, int64 | 257.1 | 125.1 | 2.06× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,800.0 | 3,300.0 | 2.06× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 1,650.0 | 2.06× faster |
| integer positive | 1,024 elements, int64 | 439.1 | 212.6 | 2.07× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,500.0 | 2.07× faster |
| integer minimum | 3 elements, int64 | 242.7 | 117.4 | 2.07× faster |
| expm1 | 1,024 elements | 3,894.5 | 1,882.5 | 2.07× faster |
| tan | 1,024 elements | 4,389.4 | 2,120.5 | 2.07× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,950.0 | 4,800.0 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,350.0 | 2.07× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,350.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,500.0 | 6,500.0 | 2.08× faster |
| Output reuse: left shift | 512 × 3, int64 | 790.0 | 380.0 | 2.08× faster |
| size | 3 elements | 196.5 | 94.5 | 2.08× faster |
| size | 1,024 elements | 196.5 | 94.5 | 2.08× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 4,800.0 | 2.08× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,250.0 | 600.0 | 2.08× faster |
| integer equal | 3 elements, int64 | 260.8 | 125.1 | 2.08× faster |
| negative | 3 elements | 228.7 | 109.7 | 2.08× faster |
| integer operator.not equal | 3 elements, int64 | 263.5 | 125.9 | 2.09× faster |
| integer abs | 1,024 elements, int64 | 433.2 | 206.9 | 2.09× faster |
| isscalar | 1,024 elements | 526.5 | 251.0 | 2.10× faster |
| 3D vector absolute value | pre-existing rows | 216.9 | 103.4 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 31,085.0 | 14,800.0 | 2.10× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 400.0 | 190.0 | 2.11× faster |
| integer operator.power | 3 elements, int64 | 260.6 | 123.6 | 2.11× faster |
| column stack | 3 elements | 1,115.5 | 528.5 | 2.11× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,800.0 | 2.11× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 950.0 | 450.0 | 2.11× faster |
| integer absolute | 1,024 elements, int64 | 436.4 | 206.7 | 2.11× faster |
| integer operator.greater equal | 3 elements, int64 | 265.5 | 125.7 | 2.11× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,100.0 | 6,200.0 | 2.11× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,150.0 | 5,750.0 | 2.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,750.0 | 1,300.0 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,050.0 | 2.12× faster |
| Array protocol: pickle | 3 int64 elements | 3,882.4 | 1,831.5 | 2.12× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,060.0 | 500.0 | 2.12× faster |
| integer operator.bitwise or | 3 elements, int64 | 277.6 | 130.8 | 2.12× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,330.0 | 14,750.0 | 2.12× faster |
| operator.floordiv | 3 elements | 263.1 | 123.7 | 2.13× faster |
| abs | 3 elements | 219.7 | 102.9 | 2.14× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,700.0 | 2,200.0 | 2.14× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,200.0 | 2,900.0 | 2.14× faster |
| absolute | 3 elements | 219.8 | 102.8 | 2.14× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,000.0 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,400.0 | 2.14× faster |
| integer operator.positive | 1,024 elements, int64 | 452.6 | 211.2 | 2.14× faster |
| vstack | 1,024 elements | 1,609.0 | 750.0 | 2.15× faster |
| operator.xor | 3 elements | 265.4 | 123.7 | 2.15× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,400.0 | 2,050.0 | 2.15× faster |
| integer operator.greater | 3 elements, int64 | 270.9 | 126.1 | 2.15× faster |
| isscalar | 3 elements | 525.5 | 244.5 | 2.15× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,150.0 | 1,000.0 | 2.15× faster |
| Output reuse: add | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| Output reuse: divide | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| 2D vector unary plus | pre-existing rows | 235.0 | 109.2 | 2.15× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| operator.right shift | 3 elements | 266.2 | 123.3 | 2.16× faster |
| integer operator.negative | 3 elements, int64 | 234.0 | 108.2 | 2.16× faster |
| integer operator.invert | 1,024 elements, int64 | 450.5 | 208.3 | 2.16× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,050.0 | 485.0 | 2.16× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,200.0 | 2.17× faster |
| Output reuse: cos | 512 × 3, float64 | 5,515.0 | 2,540.0 | 2.17× faster |
| Output reuse: minimum | 8 × 3, float64 | 435.0 | 200.0 | 2.17× faster |
| integer operator.absolute | 1,024 elements, int64 | 468.6 | 215.4 | 2.18× faster |
| Output reuse: round | 8 × 3, float64 | 740.0 | 340.0 | 2.18× faster |
| operator.left shift | 3 elements | 271.5 | 124.3 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,050.0 | 4,600.0 | 2.18× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,579.9 | 3,460.0 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,300.0 | 4,700.0 | 2.19× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,300.0 | 2.19× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,500.0 | 5,700.0 | 2.19× faster |
| integer operator.invert | 3 elements, int64 | 235.4 | 107.3 | 2.19× faster |
| nonzero | 3 elements | 410.0 | 186.5 | 2.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: maximum | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| integer operator.positive | 3 elements, int64 | 232.2 | 105.5 | 2.20× faster |
| invert | 1,024 elements | 466.8 | 211.9 | 2.20× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,080.0 | 490.0 | 2.20× faster |
| Output reuse: fmin | 8 × 3, float64 | 430.0 | 195.0 | 2.21× faster |
| integer operator.absolute | 3 elements, int64 | 228.6 | 103.6 | 2.21× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,650.0 | 1,200.0 | 2.21× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,480.0 | 670.0 | 2.21× faster |
| integer operator.equal | 3 elements, int64 | 282.1 | 127.7 | 2.21× faster |
| Output reuse: copysign | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D vector absolute value | pre-existing rows | 229.7 | 103.5 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,000.0 | 4,500.0 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 4,500.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 450.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 450.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 450.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 450.0 | 2.22× faster |
| Output reuse: vecdot | 8 × 3, float64 | 690.0 | 310.0 | 2.23× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,600.0 | 4,300.0 | 2.23× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 6,000.0 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,500.0 | 4,250.0 | 2.24× faster |
| integer operator.less | 3 elements, int64 | 284.1 | 127.0 | 2.24× faster |
| integer operator.less equal | 3 elements, int64 | 283.2 | 126.5 | 2.24× faster |
| integer operator.multiply | 3 elements, int64 | 264.4 | 117.9 | 2.24× faster |
| 3D vector negation | pre-existing rows | 238.3 | 106.2 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 9,400.0 | 2.24× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 5,200.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| Output reuse: fmax | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,440.0 | 2,860.0 | 2.25× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,770.0 | 1,230.0 | 2.25× faster |
| 2D vector negation | pre-existing rows | 237.8 | 105.5 | 2.25× faster |
| full | 1,024 elements | 708.0 | 314.0 | 2.25× faster |
| Output reuse: hypot | 8 × 3, float64 | 520.0 | 230.0 | 2.26× faster |
| full like | 1,024 elements | 849.0 | 375.0 | 2.26× faster |
| Arguments: index range | 512 × 3, float64 | 17,015.0 | 7,510.0 | 2.27× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,700.0 | 750.0 | 2.27× faster |
| integer operator.remainder | 3 elements, int64 | 275.0 | 121.2 | 2.27× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,950.0 | 1,300.0 | 2.27× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,090.0 | 480.0 | 2.27× faster |
| integer operator.subtract | 3 elements, int64 | 268.8 | 118.0 | 2.28× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,105.0 | 485.0 | 2.28× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| in-place bitwise xor | 3 elements | 800.0 | 350.0 | 2.29× faster |
| integer operator.add | 3 elements, int64 | 269.3 | 117.7 | 2.29× faster |
| Output reuse: stack | 512 × 3, float64 | 4,760.0 | 2,080.0 | 2.29× faster |
| Output reuse: power | 8 × 3, float64 | 620.0 | 270.0 | 2.30× faster |
| unravel index | 1,024 elements | 1,814.5 | 789.5 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,035.0 | 450.0 | 2.30× faster |
| split | 3 elements | 4,893.0 | 2,123.0 | 2.30× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,600.0 | 2.31× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: subtract | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: not equal | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| unique: return index | 512 elements | 9,050.0 | 3,905.0 | 2.32× faster |
| eye | 32 × 32 | 1,048.5 | 451.5 | 2.32× faster |
| repeat | 1,024 elements | 1,865.5 | 803.0 | 2.32× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,010.0 | 4,730.0 | 2.33× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,799.5 | 1,200.0 | 2.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| log10 | 1,024 elements | 5,255.0 | 2,234.5 | 2.35× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 850.0 | 2.35× faster |
| diag | 3 elements | 745.0 | 316.5 | 2.35× faster |
| vstack | 3 elements | 1,255.5 | 532.0 | 2.36× faster |
| 3D vector unary plus | pre-existing rows | 249.0 | 105.5 | 2.36× faster |
| around.decimals | 3 elements | 1,568.5 | 664.5 | 2.36× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 470.0 | 2.36× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 1,900.0 | 2.37× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,900.0 | 2.37× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| arccos | 1,024 elements | 4,512.1 | 1,897.0 | 2.38× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,900.0 | 2,900.0 | 2.38× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,150.0 | 900.0 | 2.39× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,000.0 | 7,950.0 | 2.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,950.0 | 1,650.0 | 2.39× faster |
| searchsorted | 1,024 elements | 9,126.0 | 3,809.5 | 2.40× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| array equiv | 1,024 elements | 1,308.5 | 544.5 | 2.40× faster |
| Arguments: tobytes order | 512 × 3, float64 | 795.0 | 330.0 | 2.41× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| round.decimals | 3 elements | 1,642.0 | 679.0 | 2.42× faster |
| Output reuse: multiply | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,350.0 | 5,100.0 | 2.42× faster |
| result type | 3 elements | 166.3 | 68.5 | 2.43× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,900.0 | 4,900.0 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,020.0 | 420.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| result type | 1,024 elements | 173.7 | 71.5 | 2.43× faster |
| ones | 1,024 elements | 776.5 | 319.0 | 2.43× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,150.0 | 2.43× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,300.0 | 5,050.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 6,600.0 | 2.44× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| Output reuse: equal | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: less | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: less equal | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,350.0 | 8,300.0 | 2.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| array equal | 1,024 elements | 1,086.0 | 442.0 | 2.46× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,900.0 | 2,400.0 | 2.46× faster |
| bool | scalar 3 | 182.0 | 74.0 | 2.46× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,030.0 | 825.0 | 2.46× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,390.0 | 970.0 | 2.46× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,600.0 | 5,100.0 | 2.47× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,600.0 | 5,100.0 | 2.47× faster |
| Output reuse: greater equal | 8 × 3, float64 | 445.0 | 180.0 | 2.47× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,730.0 | 3,125.0 | 2.47× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,500.0 | 5,050.0 | 2.48× faster |
| Array method: max | 3 elements | 358.8 | 144.9 | 2.48× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,900.0 | 4,800.0 | 2.48× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,400.0 | 5,000.0 | 2.48× faster |
| bool | scalar 1,024 | 183.0 | 73.5 | 2.49× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,520.0 | 610.0 | 2.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 2,400.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 2,400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| Output reuse: greater | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| Arguments: reshape copy | 8 × 3, float64 | 780.0 | 310.0 | 2.52× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,550.0 | 1,410.0 | 2.52× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,550.0 | 1,400.0 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,300.0 | 2.54× faster |
| eye | 2 × 2 | 765.5 | 301.0 | 2.54× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,850.0 | 2,300.0 | 2.54× faster |
| Array method: prod | 3 elements | 449.0 | 176.5 | 2.54× faster |
| sort | 3 elements, non-monotonic | 576.5 | 226.5 | 2.55× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| sin out | 512 elements | 2,240.0 | 880.0 | 2.55× faster |
| random.rand | 3 elements | 439.5 | 172.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| Output reuse: sum | 512 × 3, float64 | 4,730.0 | 1,850.0 | 2.56× faster |
| Output reuse: sin | 512 × 3, float64 | 5,860.0 | 2,290.0 | 2.56× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,050.0 | 410.0 | 2.56× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,960.0 | 765.0 | 2.56× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,050.0 | 2.57× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,050.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,210.0 | 470.0 | 2.57× faster |
| shape | 1,024 elements | 181.5 | 70.5 | 2.57× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,350.0 | 1,300.0 | 2.58× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,560.0 | 1,380.0 | 2.58× faster |
| reshape | 1,024 elements | 503.0 | 194.5 | 2.59× faster |
| Array method: min | 3 elements | 363.0 | 140.1 | 2.59× faster |
| array equiv | 3 elements | 1,029.5 | 396.0 | 2.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,590.0 | 610.0 | 2.61× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,350.0 | 515.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| shape | 3 elements | 182.5 | 69.5 | 2.63× faster |
| sinh | 1,024 elements | 6,441.5 | 2,440.0 | 2.64× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,850.0 | 700.0 | 2.64× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,850.0 | 700.0 | 2.64× faster |
| Output reuse: positive | 512 × 3, float64 | 820.0 | 310.0 | 2.65× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,850.0 | 1,450.0 | 2.66× faster |
| Arguments: unique equal nan | 512 elements | 7,075.0 | 2,660.0 | 2.66× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,650.0 | 4,000.0 | 2.66× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,200.0 | 4,200.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,930.0 | 1,470.0 | 2.67× faster |
| transpose | 16 × 64 | 308.0 | 115.0 | 2.68× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 750.0 | 280.0 | 2.68× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,800.0 | 2.68× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,800.0 | 2.68× faster |
| transpose | 1 × 3 | 308.0 | 114.5 | 2.69× faster |
| arctan2 | 1,024 elements | 8,780.7 | 3,263.7 | 2.69× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 850.0 | 2.71× faster |
| outer | 1,024 elements | 6,355.5 | 2,345.5 | 2.71× faster |
| Array method: any | 3 elements | 719.5 | 265.5 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| diff | 1,024 elements | 1,621.0 | 596.5 | 2.72× faster |
| sin | 1,024 elements | 3,943.7 | 1,450.9 | 2.72× faster |
| divmod | 3 elements | 548.4 | 200.9 | 2.73× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,100.0 | 2,600.0 | 2.73× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,750.0 | 3,560.0 | 2.74× faster |
| nonzero | 1,024 elements | 2,290.5 | 833.0 | 2.75× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,000.0 | 4,000.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,450.0 | 5,600.0 | 2.76× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,050.0 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,200.0 | 5,500.0 | 2.76× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 650.0 | 2.77× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 650.0 | 2.77× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 401.7 | 145.0 | 2.77× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,100.0 | 4,000.0 | 2.77× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,860.0 | 670.0 | 2.78× faster |
| positive | 1,024 elements | 597.3 | 214.9 | 2.78× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 292.0 | 105.0 | 2.78× faster |
| stack | 1,024 elements | 1,810.2 | 650.1 | 2.78× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 805.0 | 2.80× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,885.0 | 670.0 | 2.81× faster |
| count nonzero | 3 elements | 226.5 | 80.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.0 | 5,400.0 | 2.83× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,340.0 | 820.0 | 2.85× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,700.0 | 5,500.0 | 2.85× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| Output reuse: clip | 8 × 3, float64 | 1,430.0 | 500.0 | 2.86× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 5,750.0 | 2.87× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,500.0 | 5,400.0 | 2.87× faster |
| array equal | 3 elements | 851.5 | 296.5 | 2.87× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,800.0 | 5,500.0 | 2.87× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,800.0 | 5,500.0 | 2.87× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,000.0 | 5,200.0 | 2.88× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 780.0 | 2.88× faster |
| Output reuse: stack | 8 × 3, float64 | 1,675.0 | 580.0 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| squared distance | 1,024 elements | 1,326.7 | 458.4 | 2.89× faster |
| trace | 32 × 32 | 744.0 | 257.0 | 2.89× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| isneginf | 1,024 elements | 1,114.5 | 382.5 | 2.91× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| ravel multi index | 3 elements | 619.0 | 211.5 | 2.93× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 1,400.0 | 2.93× faster |
| nanmax | 1,024 elements, finite/NaN | 1,798.0 | 613.5 | 2.93× faster |
| nanmin | 1,024 elements, finite/NaN | 1,807.0 | 615.5 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,650.0 | 900.0 | 2.94× faster |
| reshape | 3 elements | 518.5 | 175.5 | 2.95× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,250.0 | 1,100.0 | 2.95× faster |
| all | 1,024 elements | 1,384.2 | 467.1 | 2.96× faster |
| Arguments: interp period | 512 elements | 9,550.0 | 3,220.0 | 2.97× faster |
| identity | 32 × 32 | 1,427.5 | 479.0 | 2.98× faster |
| Array method: sum | 1,024 elements | 508.2 | 170.3 | 2.98× faster |
| intp | scalar 3 | 215.0 | 72.0 | 2.99× faster |
| int64 | scalar 1,024 | 214.0 | 71.5 | 2.99× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| Output reuse: std | 512 × 3, float64 | 14,749.9 | 4,910.0 | 3.00× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,327.0 | 7,077.8 | 3.01× faster |
| intp | scalar 1,024 | 217.0 | 72.0 | 3.01× faster |
| int64 | scalar 3 | 215.0 | 71.0 | 3.03× faster |
| flatnonzero | 1,024 elements | 2,721.0 | 898.5 | 3.03× faster |
| trace | 1 × 3 | 742.0 | 244.5 | 3.03× faster |
| Arguments: full like shape | 8 × 3, float64 | 850.0 | 280.0 | 3.04× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,300.0 | 2,400.0 | 3.04× faster |
| fliplr | 1,024 elements | 271.0 | 89.0 | 3.04× faster |
| Arguments: index range | 8 × 3, float64 | 1,439.9 | 470.0 | 3.06× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,900.0 | 2,250.0 | 3.07× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 845.0 | 275.0 | 3.07× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| Array protocol: iter | 1,024 int64 elements | 21,590.5 | 7,013.9 | 3.08× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,340.0 | 760.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 2,100.0 | 3.10× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,100.0 | 1,000.0 | 3.10× faster |
| flatnonzero | 3 elements | 761.5 | 245.0 | 3.11× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 508.3 | 162.8 | 3.12× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 800.0 | 3.12× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 610.0 | 195.0 | 3.13× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,300.0 | 3.13× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,910.0 | 610.0 | 3.13× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,750.0 | 2,150.0 | 3.14× faster |
| fliplr | 3 elements | 278.5 | 88.5 | 3.15× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,955.0 | 4,750.0 | 3.15× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| Arguments: unique options | 512 elements | 16,560.0 | 5,245.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| Arguments: std correction | 512 × 3, float64 | 14,960.0 | 4,720.0 | 3.17× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,650.0 | 520.0 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,300.0 | 3.17× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,300.0 | 2,300.0 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 2,300.0 | 3.17× faster |
| Output reuse: mean | 512 × 3, float64 | 5,890.0 | 1,855.0 | 3.18× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 850.0 | 3.18× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 850.0 | 3.18× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,860.0 | 585.0 | 3.18× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| frombuffer.offset | 1,024 elements | 416.5 | 130.5 | 3.19× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 487.6 | 152.1 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 1,900.0 | 3.21× faster |
| argmax | 1,024 elements | 1,041.5 | 324.0 | 3.21× faster |
| full like | 3 elements | 601.5 | 187.0 | 3.22× faster |
| Array protocol: iter | 3 int64 elements | 449.7 | 139.8 | 3.22× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,400.0 | 2,300.0 | 3.22× faster |
| ones like | 1,024 elements | 1,046.5 | 325.0 | 3.22× faster |
| Arguments: ones like shape | 8 × 3, float64 | 870.0 | 270.0 | 3.22× faster |
| random.randint | 1,024 elements | 9,188.5 | 2,845.0 | 3.23× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,110.0 | 650.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,950.0 | 600.0 | 3.25× faster |
| Array protocol: repr | 1,024 int64 elements | 17,707.5 | 5,438.0 | 3.26× faster |
| Array method: any | 1,024 elements | 894.5 | 274.5 | 3.26× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,350.0 | 3.26× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,200.0 | 1,900.0 | 3.26× faster |
| frombuffer.offset | 3 elements | 425.0 | 130.0 | 3.27× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,030.0 | 315.0 | 3.27× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,800.0 | 550.0 | 3.27× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,550.0 | 2,000.0 | 3.27× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 509.8 | 155.6 | 3.28× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,130.0 | 650.0 | 3.28× faster |
| linspace: dtype=float64 | 512 samples | 3,280.0 | 1,000.0 | 3.28× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,790.0 | 5,410.0 | 3.29× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,110.0 | 640.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,690.0 | 4,750.0 | 3.30× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,650.0 | 800.0 | 3.31× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 417.6 | 125.8 | 3.32× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,650.0 | 2,000.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,050.0 | 3.33× faster |
| Arguments: searchsorted right | 512 elements | 770.0 | 230.0 | 3.35× faster |
| 2D vector addition | indexed row, tuple as right operand | 511.6 | 152.7 | 3.35× faster |
| Array method: sum | 3 elements | 356.6 | 106.3 | 3.35× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,400.0 | 2,200.0 | 3.36× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,400.0 | 2,200.0 | 3.36× faster |
| matmul | 3 elements | 452.4 | 134.4 | 3.37× faster |
| moveaxis | 1 × 3 | 1,993.0 | 592.0 | 3.37× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,410.0 | 3,975.0 | 3.37× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| broadcast arrays | 3 elements | 948.5 | 280.5 | 3.38× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,300.0 | 3.38× faster |
| where | 3 elements | 487.4 | 143.9 | 3.39× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,050.0 | 900.0 | 3.39× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,050.0 | 900.0 | 3.39× faster |
| 2D vector subtraction | existing row, tuple as left operand | 430.8 | 126.8 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| stack | 3 elements | 1,399.3 | 411.0 | 3.40× faster |
| broadcast arrays | 1,024 elements | 928.0 | 272.0 | 3.41× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 529.9 | 155.2 | 3.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| linspace: dtype=int64 | 512 samples | 4,035.0 | 1,180.0 | 3.42× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,500.0 | 1,900.0 | 3.42× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,100.0 | 320.0 | 3.44× faster |
| diff | 3 elements | 1,405.0 | 408.5 | 3.44× faster |
| 2D vector addition | existing row, tuple as left operand | 431.8 | 125.5 | 3.44× faster |
| cumprod | 1,024 elements | 4,632.9 | 1,345.2 | 3.44× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,200.0 | 1,800.0 | 3.44× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| moveaxis | 16 × 64 | 2,035.5 | 590.0 | 3.45× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,830.0 | 530.0 | 3.45× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 530.2 | 153.5 | 3.45× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 530.1 | 153.3 | 3.46× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 436.9 | 126.3 | 3.46× faster |
| meshgrid | two 32-element vectors | 7,809.5 | 2,255.0 | 3.46× faster |
| identity | 2 × 2 | 1,119.5 | 323.0 | 3.47× faster |
| degrees | 1,024 elements | 1,182.2 | 339.8 | 3.48× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 546.3 | 156.6 | 3.49× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 550.3 | 157.6 | 3.49× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 436.2 | 124.9 | 3.49× faster |
| Output reuse: argmax | 8 × 3, float64 | 770.0 | 220.0 | 3.50× faster |
| 3D vector addition | indexed row, tuple as right operand | 534.7 | 152.6 | 3.50× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.0 | 610.0 | 3.51× faster |
| 2D vector subtraction | existing row, tuple as right operand | 435.8 | 124.1 | 3.51× faster |
| 2D vector addition | indexed row, tuple as left operand | 539.3 | 153.4 | 3.52× faster |
| Arguments: searchsorted right | 8 elements | 740.0 | 210.0 | 3.52× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,050.0 | 2,000.0 | 3.52× faster |
| take | 3 elements | 673.5 | 191.0 | 3.53× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 547.7 | 155.2 | 3.53× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 850.0 | 3.53× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,000.0 | 850.0 | 3.53× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 543.8 | 153.9 | 3.53× faster |
| 2D vector addition | existing row, tuple as right operand | 439.7 | 124.1 | 3.54× faster |
| isposinf | 1,024 elements | 1,362.5 | 384.5 | 3.54× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,750.0 | 1,340.0 | 3.54× faster |
| Output reuse: argmin | 8 × 3, float64 | 780.0 | 220.0 | 3.55× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 429.6 | 121.0 | 3.55× faster |
| deg2rad | 1,024 elements | 1,189.4 | 334.4 | 3.56× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,850.0 | 520.0 | 3.56× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,245.0 | 630.0 | 3.56× faster |
| 3D vector addition | existing row, tuple as left operand | 451.4 | 126.4 | 3.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,360.0 | 380.0 | 3.58× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 543.8 | 151.9 | 3.58× faster |
| rad2deg | 1,024 elements | 1,189.4 | 332.1 | 3.58× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,050.0 | 850.0 | 3.59× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 790.0 | 220.0 | 3.59× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,645.0 | 1,570.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 450.9 | 125.2 | 3.60× faster |
| full | 3 elements | 482.0 | 133.5 | 3.61× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 554.7 | 153.5 | 3.61× faster |
| 3D vector addition | indexed row, tuple as left operand | 559.4 | 154.6 | 3.62× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 1,050.0 | 3.62× faster |
| 3D vector addition | existing row, tuple as right operand | 451.1 | 124.5 | 3.62× faster |
| Output reuse: var | 512 × 3, float64 | 14,245.0 | 3,930.0 | 3.62× faster |
| 3D vector subtraction | existing row, tuple as left operand | 445.3 | 122.1 | 3.65× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,650.0 | 1,000.0 | 3.65× faster |
| where | 1,024 elements | 1,123.2 | 307.5 | 3.65× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 3,200.0 | 3.66× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,890.0 | 790.0 | 3.66× faster |
| 3D vector subtraction | existing row, tuple as right operand | 456.7 | 124.8 | 3.66× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,215.0 | 3,330.0 | 3.67× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,030.0 | 1,370.0 | 3.67× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,360.0 | 370.0 | 3.68× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,010.0 | 1,360.0 | 3.68× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.0 | 580.0 | 3.69× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,050.0 | 2,450.0 | 3.69× faster |
| linspace: retstep=True | 512 samples | 3,070.0 | 830.0 | 3.70× faster |
| vecdot | 3 elements | 412.5 | 111.5 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| distance | 1,024 elements | 1,780.3 | 480.9 | 3.70× faster |
| broadcast shapes | 1,024 elements | 875.0 | 234.5 | 3.73× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,270.0 | 340.0 | 3.74× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,685.0 | 450.0 | 3.74× faster |
| linspace: dtype=bool | 512 samples | 3,595.0 | 960.0 | 3.74× faster |
| integer divide | 3 elements, int64 | 546.6 | 145.9 | 3.75× faster |
| ix  | 1,024 elements | 1,664.0 | 444.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 800.0 | 3.75× faster |
| integer true divide | 3 elements, int64 | 519.5 | 138.5 | 3.75× faster |
| zeros like: dtype=bool | 8 elements | 790.0 | 210.0 | 3.76× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,780.0 | 1,270.0 | 3.76× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| zeros like: dtype=bool | 512 elements | 850.0 | 225.0 | 3.78× faster |
| rollaxis | 1 × 3 | 504.5 | 133.5 | 3.78× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,720.0 | 455.0 | 3.78× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,400.0 | 370.0 | 3.78× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 455.0 | 120.2 | 3.79× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,120.0 | 560.0 | 3.79× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 950.0 | 3.79× faster |
| repeat | 3 elements | 637.0 | 168.0 | 3.79× faster |
| around | 1,024 elements | 896.0 | 236.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,750.0 | 460.0 | 3.80× faster |
| Output reuse: radians | 512 × 3, float64 | 1,680.0 | 440.0 | 3.82× faster |
| broadcast shapes | 3 elements | 899.0 | 234.5 | 3.83× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,850.0 | 1,000.0 | 3.85× faster |
| rollaxis | 16 × 64 | 514.5 | 133.5 | 3.85× faster |
| hstack | 1,024 elements | 1,464.4 | 379.8 | 3.86× faster |
| radians | 1,024 elements | 1,235.5 | 320.4 | 3.86× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 444.3 | 115.2 | 3.86× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| interp.unordered | 3 elements | 551.5 | 142.0 | 3.88× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 443.4 | 114.1 | 3.89× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 950.0 | 3.89× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,700.0 | 3,000.0 | 3.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,700.0 | 1,200.0 | 3.92× faster |
| ix  | 3 elements | 1,676.1 | 426.6 | 3.93× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,150.0 | 800.0 | 3.94× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,550.0 | 900.0 | 3.94× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,700.0 | 3,200.0 | 3.97× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,230.0 | 560.0 | 3.98× faster |
| interp | 3 elements | 554.0 | 139.0 | 3.99× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| zeros like: dtype=float | 8 elements | 800.0 | 200.0 | 4.00× faster |
| integer operator.matmul | 3 elements, int64 | 470.5 | 117.4 | 4.01× faster |
| integer operator.true divide | 3 elements, int64 | 536.9 | 133.1 | 4.03× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,425.0 | 3,560.0 | 4.05× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,200.0 | 3,000.0 | 4.07× faster |
| Arguments: var correction | 512 × 3, float64 | 14,290.0 | 3,500.0 | 4.08× faster |
| matmul | 1,024 elements | 893.2 | 218.5 | 4.09× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 850.0 | 4.12× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,000.0 | 1,700.0 | 4.12× faster |
| broadcast to | 3 elements | 1,586.0 | 383.0 | 4.14× faster |
| round | 1,024 elements | 882.0 | 212.8 | 4.14× faster |
| broadcast to | 1,024 elements | 1,585.0 | 382.0 | 4.15× faster |
| zeros like: dtype=int | 8 elements | 790.0 | 190.0 | 4.16× faster |
| expand dims | 3 elements | 1,200.0 | 288.5 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,750.0 | 900.0 | 4.17× faster |
| Array method: all | 3 elements | 602.0 | 144.4 | 4.17× faster |
| cumsum | 1,024 elements | 4,421.0 | 1,059.0 | 4.17× faster |
| ptp | 1,024 elements | 1,571.5 | 376.0 | 4.18× faster |
| clip | 1,024 elements | 1,739.6 | 415.5 | 4.19× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,805.0 | 430.0 | 4.20× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,560.0 | 370.0 | 4.22× faster |
| zeros like: dtype=int | 512 elements | 970.0 | 230.0 | 4.22× faster |
| zeros like: dtype=float | 512 elements | 970.0 | 230.0 | 4.22× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,765.0 | 3,500.0 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,480.0 | 350.0 | 4.23× faster |
| Output reuse: amax | 512 × 3, float64 | 8,485.0 | 2,000.0 | 4.24× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,270.0 | 770.0 | 4.25× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,420.0 | 565.0 | 4.28× faster |
| argwhere | 1,024 elements | 3,505.1 | 813.4 | 4.31× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,320.0 | 770.0 | 4.31× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,600.0 | 600.0 | 4.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,690.0 | 390.0 | 4.33× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,370.0 | 6,070.0 | 4.34× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,975.0 | 910.0 | 4.37× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,390.0 | 1,000.0 | 4.39× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,000.0 | 910.0 | 4.40× faster |
| linspace: endpoint=False | 512 samples | 2,925.0 | 665.0 | 4.40× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| operator.matmul | 3 elements | 440.5 | 99.5 | 4.43× faster |
| meshgrid | two 3-element vectors | 7,170.0 | 1,612.5 | 4.45× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,705.0 | 1,050.0 | 4.48× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 800.0 | 4.50× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,415.0 | 535.0 | 4.51× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,120.0 | 6,000.0 | 4.52× faster |
| 3D vector dot product | pre-existing rows | 348.9 | 77.1 | 4.53× faster |
| 2D vector cross product | pre-existing rows | 347.0 | 76.4 | 4.54× faster |
| Output reuse: prod | 512 × 3, float64 | 4,320.0 | 950.0 | 4.55× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,300.0 | 500.0 | 4.60× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,670.0 | 360.0 | 4.64× faster |
| Output reuse: logical and | 8 × 3, float64 | 980.0 | 210.0 | 4.67× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,710.0 | 1,000.0 | 4.71× faster |
| array | 1,024 elements | 18,565.0 | 3,924.4 | 4.73× faster |
| dot | 3 elements | 350.3 | 73.5 | 4.77× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,435.0 | 510.0 | 4.77× faster |
| 2D vector dot product | pre-existing rows | 348.3 | 72.9 | 4.78× faster |
| expand dims | 1,024 elements | 1,378.5 | 288.5 | 4.78× faster |
| Output reuse: logical xor | 8 × 3, float64 | 980.0 | 205.0 | 4.78× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,720.0 | 985.0 | 4.79× faster |
| operator.matmul | 1,024 elements | 875.0 | 182.0 | 4.81× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,740.0 | 360.0 | 4.83× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,745.0 | 360.0 | 4.85× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,065.0 | 1,850.0 | 4.90× faster |
| Array method: mean | 1,024 elements | 1,575.5 | 320.5 | 4.92× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 750.0 | 4.93× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,970.0 | 1,410.0 | 4.94× faster |
| dot | 1,024 elements | 782.3 | 157.5 | 4.97× faster |
| hstack | 3 elements | 893.2 | 179.1 | 4.99× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,050.0 | 610.0 | 5.00× faster |
| std | 1,024 elements | 5,995.0 | 1,192.5 | 5.03× faster |
| diagflat | 32 elements | 2,526.5 | 500.5 | 5.05× faster |
| inner | 3 elements | 459.5 | 91.0 | 5.05× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,275.0 | 250.0 | 5.10× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,000.0 | 195.0 | 5.13× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,360.0 | 460.0 | 5.13× faster |
| linalg.det | 32 × 32 | 6,619.4 | 1,284.6 | 5.15× faster |
| determinant | 32 × 32 | 6,236.8 | 1,207.6 | 5.16× faster |
| inner | 1,024 elements | 890.5 | 170.5 | 5.22× faster |
| ones | 3 elements | 542.8 | 103.5 | 5.24× faster |
| 2D vector squared length | pre-existing rows | 398.6 | 75.8 | 5.26× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,900.0 | 360.0 | 5.28× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| zeros like | 1,024 elements | 911.9 | 172.5 | 5.29× faster |
| squared length | 1,024 elements | 867.1 | 163.2 | 5.31× faster |
| argmin | 1,024 elements | 1,040.5 | 194.5 | 5.35× faster |
| squared length | 3 elements | 395.1 | 73.7 | 5.36× faster |
| ravel multi index | 1,024 elements | 3,753.0 | 700.0 | 5.36× faster |
| around | 3 elements | 737.0 | 137.0 | 5.38× faster |
| 3D vector squared length | pre-existing rows | 399.6 | 74.0 | 5.40× faster |
| ones like | 3 elements | 750.0 | 138.0 | 5.43× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,615.0 | 480.0 | 5.45× faster |
| Array method: mean | 3 elements | 1,424.0 | 261.0 | 5.46× faster |
| outer | 3 elements | 1,082.0 | 198.0 | 5.46× faster |
| Output reuse: sum | 8 × 3, float64 | 1,315.0 | 240.0 | 5.48× faster |
| Output reuse: vecdot | 512 × 3, float64 | 9,545.0 | 1,730.0 | 5.52× faster |
| searchsorted | 3 elements | 637.5 | 115.5 | 5.52× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,270.0 | 1,315.0 | 5.53× faster |
| Output reuse: isneginf | 8 × 3, float64 | 950.0 | 170.0 | 5.59× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,910.0 | 340.0 | 5.62× faster |
| amax | 1,024 elements | 1,098.7 | 194.8 | 5.64× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,840.0 | 500.0 | 5.68× faster |
| isclose | 1,024 elements | 10,214.0 | 1,796.5 | 5.69× faster |
| random.uniform | 3 elements | 1,146.5 | 201.5 | 5.69× faster |
| amin | 1,024 elements | 1,106.6 | 194.1 | 5.70× faster |
| diagflat | 3 elements | 2,247.5 | 393.5 | 5.71× faster |
| where(condition): 2d | 512 × 2 | 9,215.0 | 1,610.0 | 5.72× faster |
| unique: return index | 8 elements | 2,930.0 | 510.0 | 5.75× faster |
| Output reuse: amax | 8 × 3, float64 | 1,380.0 | 240.0 | 5.75× faster |
| Array protocol: contains | 1,024 int64 elements | 1,195.2 | 207.6 | 5.76× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,160.0 | 200.0 | 5.80× faster |
| Output reuse: prod | 8 × 3, float64 | 1,280.0 | 220.0 | 5.82× faster |
| Output reuse: amin | 8 × 3, float64 | 1,400.0 | 240.0 | 5.83× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,700.0 | 460.0 | 5.87× faster |
| argmin | 3 elements | 766.0 | 130.0 | 5.89× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,715.0 | 290.0 | 5.91× faster |
| argsort | 3 elements, non-monotonic | 902.5 | 152.5 | 5.92× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,325.0 | 1,740.0 | 5.93× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,120.0 | 1,695.0 | 5.97× faster |
| round | 3 elements | 671.7 | 112.4 | 5.98× faster |
| Output reuse: amin | 512 × 3, float64 | 8,490.0 | 1,420.0 | 5.98× faster |
| argmax | 3 elements | 754.5 | 126.0 | 5.99× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,130.0 | 1,680.0 | 6.03× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 3,020.0 | 500.0 | 6.04× faster |
| Output reuse: all | 8 × 3, float64 | 1,340.0 | 220.0 | 6.09× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,100.0 | 180.0 | 6.11× faster |
| isneginf | 3 elements | 838.5 | 137.0 | 6.12× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,050.0 | 170.0 | 6.18× faster |
| linspace: dtype=int64 | 8 samples | 3,325.0 | 535.0 | 6.21× faster |
| linspace | 1,024 elements | 3,347.3 | 535.5 | 6.25× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,250.0 | 830.0 | 6.33× faster |
| tile | 1,024 elements | 2,321.5 | 366.5 | 6.33× faster |
| Output reuse: any | 8 × 3, float64 | 1,390.0 | 215.0 | 6.47× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,740.0 | 420.0 | 6.52× faster |
| linspace: dtype=float64 | 8 samples | 2,875.0 | 440.0 | 6.53× faster |
| cumsum | 3 elements | 1,024.0 | 156.5 | 6.54× faster |
| linspace: dtype=bool | 8 samples | 3,100.0 | 470.0 | 6.60× faster |
| sum | 1,024 elements | 1,121.4 | 169.4 | 6.62× faster |
| zeros like | 3 elements | 675.0 | 101.9 | 6.62× faster |
| indices | 2 × 2 | 1,718.0 | 257.0 | 6.68× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,440.0 | 3,880.0 | 6.81× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,160.0 | 170.0 | 6.82× faster |
| Arguments: interp period | 8 elements | 5,715.0 | 830.0 | 6.89× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,900.0 | 1,000.0 | 6.90× faster |
| ptp | 3 elements | 1,383.5 | 200.5 | 6.90× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,315.0 | 190.0 | 6.92× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,300.0 | 1,050.0 | 6.95× faster |
| allclose | 1,024 elements | 11,514.0 | 1,649.5 | 6.98× faster |
| any | 3 elements | 1,228.0 | 174.5 | 7.04× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,050.0 | 1,000.0 | 7.05× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,345.0 | 190.0 | 7.08× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,280.0 | 180.0 | 7.11× faster |
| interp.periodic | 3 elements | 5,624.0 | 790.5 | 7.11× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 950.0 | 7.16× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| linspace: retstep=True | 8 samples | 2,670.0 | 370.0 | 7.22× faster |
| nansum | 1,024 elements, finite/NaN | 4,355.5 | 603.0 | 7.22× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,810.0 | 250.0 | 7.24× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,250.0 | 1,000.0 | 7.25× faster |
| interp.unordered | 1,024 elements | 41,545.0 | 5,706.5 | 7.28× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,385.0 | 190.0 | 7.29× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,300.0 | 1,000.0 | 7.30× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 1,000.0 | 7.30× faster |
| linspace: endpoint=False | 8 samples | 2,500.0 | 340.0 | 7.35× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,755.0 | 3,460.0 | 7.44× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,745.0 | 3,450.0 | 7.46× faster |
| isposinf | 3 elements | 1,033.0 | 138.0 | 7.49× faster |
| prod | 3 elements | 958.5 | 127.5 | 7.52× faster |
| cumprod | 3 elements | 973.5 | 128.4 | 7.58× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,830.0 | 240.0 | 7.62× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,370.0 | 3,420.0 | 7.71× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,525.0 | 3,660.0 | 7.79× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,665.0 | 3,660.0 | 7.83× faster |
| any | 1,024 elements | 1,344.0 | 171.0 | 7.86× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,300.0 | 800.0 | 7.88× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,855.0 | 3,620.0 | 7.97× faster |
| fabs | 1,024 elements | 2,126.5 | 266.5 | 7.98× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 29,045.0 | 3,620.0 | 8.02× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,855.0 | 230.0 | 8.07× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 900.0 | 8.11× faster |
| 2D vector squared distance | pre-existing rows | 606.6 | 74.5 | 8.14× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,550.0 | 800.0 | 8.19× faster |
| squared distance | 3 elements | 620.1 | 75.7 | 8.19× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,000.0 | 850.0 | 8.24× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,820.0 | 220.0 | 8.27× faster |
| 3D vector squared distance | pre-existing rows | 637.7 | 75.9 | 8.40× faster |
| mean | 1,024 elements | 1,855.5 | 220.5 | 8.41× faster |
| roll | 1,024 elements | 4,504.0 | 529.0 | 8.51× faster |
| clip | 3 elements | 1,343.0 | 156.9 | 8.56× faster |
| amax | 3 elements | 948.6 | 110.1 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,400.0 | 850.0 | 8.71× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,920.0 | 220.0 | 8.73× faster |
| amin | 3 elements | 959.7 | 108.6 | 8.84× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,200.0 | 700.0 | 8.86× faster |
| cross | 1,024 × 3 | 16,393.0 | 1,817.4 | 9.02× faster |
| 2D vector length (norm) | pre-existing rows | 750.7 | 83.2 | 9.02× faster |
| 3D vector length (norm) | pre-existing rows | 750.3 | 82.8 | 9.06× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,350.0 | 700.0 | 9.07× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,300.0 | 800.0 | 9.12× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,345.0 | 250.0 | 9.38× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,360.0 | 250.0 | 9.44× faster |
| sum | 3 elements | 1,002.1 | 105.5 | 9.50× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,440.0 | 885.0 | 9.54× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,700.0 | 700.0 | 9.57× faster |
| linalg.norm | 3 elements | 795.7 | 83.1 | 9.58× faster |
| Output reuse: mean | 8 × 3, float64 | 2,350.0 | 240.0 | 9.79× faster |
| nansum | 3 elements, finite/NaN | 2,344.5 | 238.5 | 9.83× faster |
| Output reuse: any | 512 × 3, float64 | 4,919.9 | 500.0 | 9.84× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,900.0 | 700.0 | 9.86× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,070.0 | 310.0 | 9.90× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,685.0 | 170.0 | 9.91× faster |
| 2D vector distance | pre-existing rows | 1,099.0 | 108.4 | 10.14× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 600.0 | 10.17× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,708.5 | 1,920.0 | 10.26× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,200.0 | 600.0 | 10.33× faster |
| 3D vector distance | pre-existing rows | 1,093.6 | 105.8 | 10.34× faster |
| distance | 3 elements | 1,055.1 | 101.5 | 10.40× faster |
| mean | 3 elements | 1,669.5 | 158.0 | 10.57× faster |
| all | 3 elements | 1,183.9 | 111.5 | 10.62× faster |
| Output reuse: all | 512 × 3, float64 | 5,045.0 | 470.0 | 10.73× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,450.0 | 600.0 | 10.75× faster |
| unique: return counts | 8 elements | 5,365.0 | 495.0 | 10.84× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,776.5 | 1,679.5 | 11.18× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,015.0 | 180.0 | 11.19× faster |
| tile | 3 elements | 1,949.5 | 170.5 | 11.43× faster |
| random.randint | 3 elements | 2,764.0 | 240.5 | 11.49× faster |
| normalize | 3 elements | 1,180.3 | 102.6 | 11.50× faster |
| 3D vector normalization | pre-existing rows | 1,203.2 | 103.0 | 11.68× faster |
| 2D vector normalization | pre-existing rows | 1,203.5 | 102.5 | 11.74× faster |
| Output reuse: var | 8 × 3, float64 | 5,329.9 | 450.0 | 11.84× faster |
| Arguments: unique equal nan | 8 elements | 4,980.0 | 420.0 | 11.86× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,860.0 | 240.0 | 11.92× faster |
| linalg.det | 3 × 3 | 1,473.8 | 122.9 | 11.99× faster |
| Output reuse: std | 8 × 3, float64 | 5,650.0 | 470.0 | 12.02× faster |
| linspace | 3 elements | 2,512.6 | 204.8 | 12.27× faster |
| roll | 3 elements | 4,198.0 | 341.0 | 12.31× faster |
| Arguments: unique options | 8 elements | 8,660.0 | 680.0 | 12.74× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,380.0 | 2,140.0 | 12.79× faster |
| determinant | 3 × 3 | 1,570.1 | 122.6 | 12.81× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,885.0 | 2,160.0 | 12.91× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,245.0 | 710.0 | 13.02× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,810.0 | 590.0 | 13.24× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,860.0 | 2,100.0 | 13.27× faster |
| argwhere | 3 elements | 1,641.9 | 120.9 | 13.58× faster |
| mean method: out | 512 × 4 × 3, float64 | 29,435.0 | 2,105.0 | 13.98× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,525.0 | 370.0 | 14.93× faster |
| Arguments: var correction | 8 × 3, float64 | 5,470.0 | 360.0 | 15.19× faster |
| nanmax | 3 elements, finite/NaN | 1,692.5 | 111.0 | 15.25× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,830.0 | 380.0 | 15.34× faster |
| Array protocol: contains | 3 int64 elements | 1,000.6 | 64.7 | 15.47× faster |
| nanmin | 3 elements, finite/NaN | 1,682.0 | 108.5 | 15.50× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,840.0 | 1,630.0 | 15.85× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,685.0 | 350.0 | 16.24× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,735.0 | 1,580.0 | 16.29× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,405.0 | 330.0 | 16.38× faster |
| Arguments: std correction | 8 × 3, float64 | 5,785.0 | 350.0 | 16.53× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,630.0 | 1,580.0 | 16.85× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,360.0 | 1,530.0 | 17.23× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,205.0 | 800.0 | 20.26× faster |
| unique | 3 elements | 4,700.0 | 225.2 | 20.87× faster |
| std | 3 elements | 5,163.0 | 229.5 | 22.50× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 187,880.0 | 8,130.0 | 23.11× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 147,720.0 | 5,780.0 | 25.56× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,580.0 | 730.0 | 26.82× faster |
| unique: axis=0, return index | 8 × 2 | 17,019.9 | 580.0 | 29.34× faster |
| isclose | 3 elements | 8,405.0 | 283.5 | 29.65× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,670.0 | 750.0 | 30.23× faster |
| unique: axis=0, return counts | 512 × 2 | 133,880.0 | 4,350.0 | 30.78× faster |
| unique: axis=0, return counts | 8 × 2 | 18,620.0 | 560.0 | 33.25× faster |
| unique: axis=0, return index | 512 × 2 | 139,520.0 | 3,940.0 | 35.41× faster |
| allclose | 3 elements | 9,465.0 | 152.0 | 62.27× faster |
| 3D vector cross product | pre-existing rows | 11,048.5 | 110.3 | 100.17× faster |
| cross | 3 elements | 11,074.0 | 105.1 | 105.37× faster |
| Array protocol: repr | 3 int64 elements | 13,143.0 | 104.0 | 126.38× faster |
| coplanar | 4 points | 13,652.0 | 51.0 | 267.69× faster |
| coplanar | 1,024 points | 692,742.2 | 979.5 | 707.24× faster |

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

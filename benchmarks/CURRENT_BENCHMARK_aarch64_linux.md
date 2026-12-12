# nvarray full benchmark (aarch64, linux)

**2026-12-12 16:09 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **2.21× faster** · Average nvarray vs NumPy: **3.86× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 66.5 | 69.5 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 66.0 | 68.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 67.0 | 69.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 67.0 | 68.5 | 1.02× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 53.4 | 54.1 | 1.01× slower |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 140.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 56.4 | 56.3 | 1.00× faster |
| Array method: tolist | 3 elements | 128.5 | 126.8 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 223.4 | 213.6 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 73,676.0 | 70,092.5 | 1.05× faster |
| Array protocol: reversed | 3 int64 elements | 268.6 | 255.3 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 87,392.0 | 82,564.5 | 1.06× faster |
| Array method: tolist | 1,024 elements | 16,013.0 | 15,100.0 | 1.06× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,277.6 | 1,180.4 | 1.08× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,688.5 | 64,742.0 | 1.11× faster |
| Array method: tobytes | 3 elements | 97.7 | 88.0 | 1.11× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 135.0 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 135.0 | 1.11× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,295.0 | 1,160.0 | 1.12× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,123.0 | 51,742.5 | 1.12× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,397.2 | 1,239.7 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 222.0 | 194.5 | 1.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,450.0 | 1.14× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,400.0 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,400.0 | 1.17× faster |
| interp | 1,024 elements | 3,495.0 | 2,955.0 | 1.18× faster |
| Array method: transpose | 3 elements | 198.5 | 165.5 | 1.20× faster |
| Output reuse: sign | 512 × 3, float64 | 950.0 | 790.0 | 1.20× faster |
| fromiter | 1,024 elements | 13,445.5 | 11,141.5 | 1.21× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 2,400.0 | 1.21× faster |
| Output reuse: sqrt | 512 × 3, float64 | 800.0 | 660.0 | 1.21× faster |
| zeros | 1,024 elements | 200.8 | 165.4 | 1.21× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,450.0 | 11,070.0 | 1.21× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 370.0 | 1.22× faster |
| Array method: prod | 1,024 elements | 1,681.5 | 1,376.5 | 1.22× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 148.0 | 121.0 | 1.22× faster |
| Arguments: fromiter count | 512 Python integers | 7,315.0 | 5,975.0 | 1.22× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 980.0 | 800.0 | 1.22× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 7,700.0 | 1.23× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,085.0 | 10,555.0 | 1.24× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 7,800.0 | 1.24× faster |
| Array method: ravel | 3 elements | 114.5 | 91.7 | 1.25× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 800.0 | 1.25× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 800.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 400.0 | 1.25× faster |
| Array method: reshape | 1,024 elements | 168.1 | 133.1 | 1.26× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,200.0 | 10,430.0 | 1.27× faster |
| Output reuse: isnan | 512 × 3, float64 | 445.0 | 350.0 | 1.27× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,475.0 | 5,865.0 | 1.27× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,500.0 | 1.28× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,500.0 | 1.28× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| in-place power | 1,024 elements | 900.0 | 700.0 | 1.29× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 2,000.0 | 1.30× faster |
| divmod | 1,024 elements | 5,210.5 | 4,005.4 | 1.30× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,331.9 | 1,017.1 | 1.31× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,050.0 | 800.0 | 1.31× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,040.0 | 790.0 | 1.32× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 2,200.0 | 1.32× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,200.0 | 1.32× faster |
| sign | 1,024 elements | 688.6 | 520.4 | 1.32× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,650.0 | 1.33× faster |
| concatenate | 3 elements | 393.5 | 295.0 | 1.33× faster |
| divide | 1,024 elements | 485.4 | 363.3 | 1.34× faster |
| unique | 1,024 elements | 8,236.5 | 6,142.8 | 1.34× faster |
| squeeze | 1 × 3 | 235.5 | 175.5 | 1.34× faster |
| empty | 1,024 elements | 148.3 | 110.0 | 1.35× faster |
| subtract | 1,024 elements | 431.1 | 318.7 | 1.35× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 700.0 | 1.36× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 700.0 | 1.36× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| Array method: ravel | 1,024 elements | 119.1 | 87.6 | 1.36× faster |
| minimum | 1,024 elements | 439.1 | 322.8 | 1.36× faster |
| arange | 1,024 elements | 624.9 | 459.2 | 1.36× faster |
| maximum | 1,024 elements | 459.4 | 337.5 | 1.36× faster |
| true divide | 1,024 elements | 458.9 | 336.9 | 1.36× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,300.0 | 6,800.0 | 1.37× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| Output reuse: divmod | 8 × 3, float64 | 800.0 | 580.0 | 1.38× faster |
| Output reuse: signbit | 512 × 3, float64 | 400.0 | 290.0 | 1.38× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 2,100.0 | 1.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,100.0 | 1.38× faster |
| sqrt out | 512 elements | 470.0 | 340.0 | 1.38× faster |
| nvarray | 3 elements | 134.7 | 97.2 | 1.39× faster |
| multiply | 1,024 elements | 439.8 | 317.2 | 1.39× faster |
| Output reuse: isfinite | 512 × 3, float64 | 430.0 | 310.0 | 1.39× faster |
| atleast 1d | 3 elements | 203.5 | 146.5 | 1.39× faster |
| nvarray | 1,024 elements | 211.1 | 151.9 | 1.39× faster |
| flip | 3 elements | 345.5 | 248.5 | 1.39× faster |
| hypot | 1,024 elements | 4,304.7 | 3,092.7 | 1.39× faster |
| add | 1,024 elements | 458.8 | 329.6 | 1.39× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| flip | 1,024 elements | 348.5 | 248.5 | 1.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,550.0 | 6,800.0 | 1.40× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 850.0 | 1.41× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 850.0 | 1.41× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,250.0 | 2,300.0 | 1.41× faster |
| sqrt | 1,024 elements | 608.7 | 430.5 | 1.41× faster |
| empty | 3 elements | 123.2 | 86.9 | 1.42× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 780.0 | 550.0 | 1.42× faster |
| atleast 1d | 1,024 elements | 204.5 | 144.0 | 1.42× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 330.0 | 1.42× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,190.0 | 835.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,960.0 | 3,470.0 | 1.43× faster |
| var | 3 elements | 4,727.5 | 3,300.0 | 1.43× faster |
| count nonzero | 1,024 elements | 524.0 | 365.5 | 1.43× faster |
| zeros | 3 elements | 135.4 | 94.3 | 1.44× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 790.0 | 550.0 | 1.44× faster |
| logical xor | 1,024 elements | 855.9 | 595.2 | 1.44× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 360.0 | 250.0 | 1.44× faster |
| array | 3 elements | 217.4 | 150.9 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 900.0 | 1.44× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,240.0 | 1,550.0 | 1.45× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 550.0 | 1.45× faster |
| Output reuse: degrees | 8 × 3, float64 | 320.0 | 220.0 | 1.45× faster |
| integer floor divide | 1,024 elements, int64 | 1,189.7 | 817.3 | 1.46× faster |
| operator.divmod | 1,024 elements | 1,922.3 | 1,312.7 | 1.46× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 800.0 | 545.0 | 1.47× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 320.0 | 1.47× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,450.0 | 1.47× faster |
| Array method: reshape | 3 elements | 168.5 | 114.5 | 1.47× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,680.0 | 1,820.0 | 1.47× faster |
| arctan | 1,024 elements | 3,404.5 | 2,311.5 | 1.47× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,300.0 | 1.48× faster |
| integer greater equal | 1,024 elements, int64 | 403.1 | 272.5 | 1.48× faster |
| concatenate | 1,024 elements | 731.5 | 493.5 | 1.48× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 9,900.0 | 1.48× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 750.0 | 505.0 | 1.49× faster |
| integer divmod | 1,024 elements, int64 | 1,901.6 | 1,276.9 | 1.49× faster |
| operator.floordiv | 1,024 elements | 1,218.3 | 816.7 | 1.49× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,741.7 | 1,833.9 | 1.50× faster |
| var | 1,024 elements | 5,570.5 | 3,719.5 | 1.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,685.0 | 2,460.0 | 1.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,260.0 | 3,510.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,350.0 | 900.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 690.0 | 460.0 | 1.50× faster |
| Output reuse: add | 512 × 3, float64 | 690.0 | 460.0 | 1.50× faster |
| Output reuse: subtract | 512 × 3, float64 | 675.0 | 450.0 | 1.50× faster |
| integer greater | 1,024 elements, int64 | 408.8 | 272.5 | 1.50× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 6,100.0 | 1.51× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 285.0 | 1.51× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,250.0 | 1.51× faster |
| Output reuse: multiply | 512 × 3, float64 | 680.0 | 450.0 | 1.51× faster |
| Arguments: astype dtype | 512 × 3, float64 | 575.0 | 380.0 | 1.51× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,805.0 | 3,830.0 | 1.52× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 3,100.0 | 1.52× faster |
| integer less | 1,024 elements, int64 | 403.1 | 265.8 | 1.52× faster |
| random.seed | seed value | 1,443.0 | 951.0 | 1.52× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,855.0 | 3,850.0 | 1.52× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,940.0 | 1,930.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| Output reuse: logical not | 8 × 3, float64 | 320.0 | 210.0 | 1.52× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,185.0 | 4,700.0 | 1.53× faster |
| integer equal | 1,024 elements, int64 | 396.9 | 259.6 | 1.53× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,700.0 | 1.53× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,530.0 | 4,920.0 | 1.53× faster |
| integer remainder | 1,024 elements, int64 | 1,621.5 | 1,058.1 | 1.53× faster |
| integer mod | 1,024 elements, int64 | 1,705.6 | 1,112.4 | 1.53× faster |
| iterable | 3 elements | 112.0 | 73.0 | 1.53× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 650.0 | 1.54× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 650.0 | 1.54× faster |
| Arguments: fromiter count | 8 Python integers | 600.0 | 390.0 | 1.54× faster |
| float64 | scalar 1,024 | 125.5 | 81.5 | 1.54× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 940.0 | 610.0 | 1.54× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 305.0 | 1.54× faster |
| power | 3 elements | 266.3 | 172.8 | 1.54× faster |
| frombuffer.writable | 3 elements | 185.0 | 120.0 | 1.54× faster |
| integer minimum | 1,024 elements, int64 | 428.1 | 277.3 | 1.54× faster |
| integer operator.less | 1,024 elements, int64 | 421.7 | 272.6 | 1.55× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 3,100.0 | 1.55× faster |
| Array method: all | 1,024 elements | 784.9 | 506.6 | 1.55× faster |
| where(condition): 1d | 8 elements | 310.0 | 200.0 | 1.55× faster |
| integer maximum | 1,024 elements, int64 | 428.8 | 276.2 | 1.55× faster |
| float64 | scalar 3 | 125.0 | 80.5 | 1.55× faster |
| frombuffer.writable | 1,024 elements | 186.5 | 120.0 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,800.0 | 1.56× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,648.6 | 1,059.7 | 1.56× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,245.0 | 800.0 | 1.56× faster |
| Output reuse: round | 512 × 3, float64 | 965.0 | 620.0 | 1.56× faster |
| Arguments: bincount weights | 8 elements | 405.0 | 260.0 | 1.56× faster |
| random.rand | 1,024 elements | 3,856.5 | 2,475.5 | 1.56× faster |
| integer less equal | 1,024 elements, int64 | 402.3 | 258.1 | 1.56× faster |
| iterable | 1,024 elements | 111.5 | 71.5 | 1.56× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 390.0 | 250.0 | 1.56× faster |
| greater | 1,024 elements | 406.3 | 260.2 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,000.0 | 3,200.0 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,000.0 | 3,200.0 | 1.56× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 1,600.0 | 1.56× faster |
| isinf | 1,024 elements | 381.0 | 243.5 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,550.0 | 6,100.0 | 1.57× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| less | 1,024 elements | 408.7 | 260.8 | 1.57× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 5,800.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: radians | 8 × 3, float64 | 330.0 | 210.0 | 1.57× faster |
| remainder | 1,024 elements | 4,927.1 | 3,132.5 | 1.57× faster |
| integer operator.equal | 1,024 elements, int64 | 427.6 | 271.6 | 1.57× faster |
| less equal | 1,024 elements | 406.2 | 257.7 | 1.58× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 950.0 | 1.58× faster |
| Output reuse: square | 8 × 3, float64 | 300.0 | 190.0 | 1.58× faster |
| isnan | 1,024 elements | 382.0 | 241.5 | 1.58× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,250.0 | 790.0 | 1.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 950.0 | 600.0 | 1.58× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 950.0 | 600.0 | 1.58× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 950.0 | 600.0 | 1.58× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 6,000.0 | 1.58× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 2,400.0 | 1.58× faster |
| Arguments: bincount weights | 512 elements | 950.0 | 600.0 | 1.58× faster |
| rad2deg | 3 elements | 216.0 | 136.4 | 1.58× faster |
| remainder | 3 elements | 253.8 | 160.1 | 1.59× faster |
| Array method: copy | 1,024 elements | 312.1 | 196.7 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 2,200.0 | 1.59× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,290.0 | 810.0 | 1.59× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 2,950.0 | 1.59× faster |
| mod | 3 elements | 254.4 | 159.6 | 1.59× faster |
| Arguments: empty like shape | 8 × 3, float64 | 335.0 | 210.0 | 1.60× faster |
| degrees | 3 elements | 215.3 | 134.9 | 1.60× faster |
| Array method: copy | 3 elements | 173.4 | 108.5 | 1.60× faster |
| where(condition): 2d | 8 × 2 | 480.0 | 300.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,600.0 | 3,500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| pow | 3 elements | 263.6 | 164.7 | 1.60× faster |
| deg2rad | 3 elements | 219.6 | 136.7 | 1.61× faster |
| Arguments: transpose axes | 8 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| Output reuse: maximum | 512 × 3, float64 | 900.0 | 560.0 | 1.61× faster |
| Arguments: take clip | 512 × 3, float64 | 1,980.0 | 1,230.0 | 1.61× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,280.0 | 3,280.0 | 1.61× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,800.0 | 1.61× faster |
| equal | 1,024 elements | 423.1 | 262.3 | 1.61× faster |
| bincount | 3 elements | 252.5 | 156.5 | 1.61× faster |
| subtract | 3 elements | 242.5 | 150.3 | 1.61× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,700.0 | 1.61× faster |
| pow | 1,024 elements | 6,804.4 | 4,215.3 | 1.61× faster |
| integer operator.greater | 1,024 elements, int64 | 438.0 | 270.6 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 2,100.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 2,100.0 | 1.62× faster |
| integer not equal | 1,024 elements, int64 | 431.8 | 266.6 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,900.0 | 1.62× faster |
| Output reuse: rint | 512 × 3, float64 | 470.0 | 290.0 | 1.62× faster |
| Array method: astype | 1,024 elements | 472.9 | 291.5 | 1.62× faster |
| floor divide | 1,024 elements | 4,907.4 | 3,022.9 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| indices | 32 × 32 | 2,384.0 | 1,465.0 | 1.63× faster |
| Array method: flatten | 3 elements | 177.6 | 109.0 | 1.63× faster |
| Output reuse: divide | 512 × 3, float64 | 750.0 | 460.0 | 1.63× faster |
| sin out | 8 elements | 310.0 | 190.0 | 1.63× faster |
| power | 1,024 elements | 7,166.3 | 4,388.7 | 1.63× faster |
| Array method: flatten | 1,024 elements | 324.5 | 198.7 | 1.63× faster |
| Output reuse: negative | 512 × 3, float64 | 490.0 | 300.0 | 1.63× faster |
| Output reuse: logical not | 512 × 3, float64 | 980.0 | 600.0 | 1.63× faster |
| radians | 3 elements | 223.5 | 136.6 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 550.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 550.0 | 1.64× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| mod | 1,024 elements | 5,132.3 | 3,135.1 | 1.64× faster |
| greater equal | 1,024 elements | 424.7 | 259.4 | 1.64× faster |
| Output reuse: log1p | 8 × 3, float64 | 410.0 | 250.0 | 1.64× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,450.0 | 2,100.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| bitwise and | 1,024 elements | 492.3 | 299.6 | 1.64× faster |
| integer operator.greater equal | 1,024 elements, int64 | 426.3 | 259.4 | 1.64× faster |
| vecdot | 1,024 elements | 859.5 | 522.0 | 1.65× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,600.0 | 3,400.0 | 1.65× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 7,100.0 | 1.65× faster |
| Output reuse: minimum | 512 × 3, float64 | 890.0 | 540.0 | 1.65× faster |
| log1p | 1,024 elements | 4,948.0 | 3,001.5 | 1.65× faster |
| fabs | 3 elements | 230.0 | 139.5 | 1.65× faster |
| add | 3 elements | 259.7 | 157.4 | 1.65× faster |
| atleast 2d | 3 elements | 384.0 | 232.5 | 1.65× faster |
| take | 1,024 elements | 1,346.5 | 814.0 | 1.65× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 502.6 | 303.6 | 1.66× faster |
| fromiter | 3 elements | 435.5 | 263.0 | 1.66× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,320.0 | 4,410.0 | 1.66× faster |
| multiply | 3 elements | 252.6 | 151.6 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 6,300.0 | 1.67× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 6,300.0 | 1.67× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| integer subtract | 1,024 elements, int64 | 466.7 | 279.6 | 1.67× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,910.0 | 4,130.0 | 1.67× faster |
| round.decimals | 1,024 elements | 2,290.0 | 1,368.0 | 1.67× faster |
| fmax | 1,024 elements | 466.5 | 277.5 | 1.68× faster |
| Output reuse: exp | 8 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,800.0 | 7,600.0 | 1.68× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,530.0 | 9,220.0 | 1.68× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,550.0 | 920.0 | 1.68× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.0 | 3,130.0 | 1.69× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,500.0 | 1.69× faster |
| left shift | 1,024 elements | 504.8 | 298.5 | 1.69× faster |
| 3D vector component-wise multiplication | pre-existing rows | 266.0 | 157.2 | 1.69× faster |
| around.decimals | 1,024 elements | 2,237.0 | 1,322.0 | 1.69× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| integer operator.less equal | 1,024 elements, int64 | 442.0 | 260.9 | 1.69× faster |
| Output reuse: log | 8 × 3, float64 | 390.0 | 230.0 | 1.70× faster |
| Output reuse: log2 | 8 × 3, float64 | 390.0 | 230.0 | 1.70× faster |
| Output reuse: arctan | 8 × 3, float64 | 390.0 | 230.0 | 1.70× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,650.0 | 1.70× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,650.0 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| not equal | 1,024 elements | 438.5 | 257.9 | 1.70× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 5,700.0 | 1.70× faster |
| log2 | 1,024 elements | 3,656.5 | 2,148.0 | 1.70× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 5,400.0 | 1.70× faster |
| fmin | 1,024 elements | 469.5 | 275.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,050.0 | 1.71× faster |
| Output reuse: take | 8 × 3, float64 | 1,110.0 | 650.0 | 1.71× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 510.8 | 298.8 | 1.71× faster |
| atleast 2d | 1,024 elements | 381.0 | 222.5 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 480.0 | 280.0 | 1.71× faster |
| arcsinh | 1,024 elements | 6,917.0 | 4,023.5 | 1.72× faster |
| prod | 1,024 elements | 2,235.0 | 1,299.5 | 1.72× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,945.0 | 1,130.0 | 1.72× faster |
| Array protocol: unpickle | 3 int64 elements | 2,550.5 | 1,481.5 | 1.72× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,650.0 | 6,750.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 2,200.0 | 1.73× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.0 | 330.0 | 1.73× faster |
| bitwise xor | 1,024 elements | 491.2 | 284.1 | 1.73× faster |
| Arguments: take clip | 8 × 3, float64 | 830.0 | 480.0 | 1.73× faster |
| right shift | 1,024 elements | 543.1 | 314.0 | 1.73× faster |
| array split | 1,024 elements | 4,429.5 | 2,558.0 | 1.73× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| bitwise or | 1,024 elements | 520.2 | 299.6 | 1.74× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,000.0 | 2,300.0 | 1.74× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,000.0 | 2,300.0 | 1.74× faster |
| Output reuse: expm1 | 8 × 3, float64 | 400.0 | 230.0 | 1.74× faster |
| Output reuse: arcsin | 8 × 3, float64 | 400.0 | 230.0 | 1.74× faster |
| log | 1,024 elements | 3,673.5 | 2,106.0 | 1.74× faster |
| trunc | 3 elements | 242.5 | 139.0 | 1.74× faster |
| integer operator.subtract | 1,024 elements, int64 | 498.5 | 285.6 | 1.75× faster |
| copysign | 3 elements | 258.0 | 147.5 | 1.75× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,800.0 | 5,600.0 | 1.75× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| Output reuse: trunc | 8 × 3, float64 | 315.0 | 180.0 | 1.75× faster |
| fmax | 3 elements | 269.0 | 153.5 | 1.75× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 500.0 | 285.0 | 1.75× faster |
| integer operator.not equal | 1,024 elements, int64 | 454.9 | 258.7 | 1.76× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 2,900.0 | 1.76× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 510.0 | 290.0 | 1.76× faster |
| 2D vector subtraction | pre-existing rows | 264.3 | 150.1 | 1.76× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,950.0 | 6,200.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,000.0 | 5,650.0 | 1.77× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 505.0 | 285.0 | 1.77× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,472.3 | 2,523.3 | 1.77× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 2,200.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 2,200.0 | 1.77× faster |
| square | 3 elements | 242.0 | 136.5 | 1.77× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 5,300.0 | 1.77× faster |
| Output reuse: clip | 512 × 3, float64 | 1,810.0 | 1,020.0 | 1.77× faster |
| logical or | 1,024 elements | 748.3 | 421.1 | 1.78× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,600.0 | 3,150.0 | 1.78× faster |
| fmin | 3 elements | 267.0 | 150.0 | 1.78× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,850.0 | 1,600.0 | 1.78× faster |
| floor divide | 3 elements | 257.4 | 144.3 | 1.78× faster |
| integer operator.multiply | 1,024 elements, int64 | 634.5 | 355.7 | 1.78× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,250.0 | 700.0 | 1.79× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 625.0 | 350.0 | 1.79× faster |
| Output reuse: equal | 512 × 3, float64 | 625.0 | 350.0 | 1.79× faster |
| operator.right shift | 1,024 elements | 562.3 | 314.7 | 1.79× faster |
| 2D vector addition | pre-existing rows | 266.0 | 148.7 | 1.79× faster |
| 3D vector addition | pre-existing rows | 264.8 | 148.0 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,900.0 | 1.79× faster |
| divide | 3 elements | 237.0 | 132.3 | 1.79× faster |
| diagonal | 1 × 3 | 505.0 | 281.5 | 1.79× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,950.0 | 1.79× faster |
| integer multiply | 1,024 elements, int64 | 638.0 | 355.1 | 1.80× faster |
| 2D vector component-wise multiplication | pre-existing rows | 266.6 | 148.3 | 1.80× faster |
| operator.xor | 1,024 elements | 513.3 | 285.3 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,800.0 | 1,000.0 | 1.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,800.0 | 1,000.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| Output reuse: less equal | 512 × 3, float64 | 630.0 | 350.0 | 1.80× faster |
| Output reuse: greater equal | 512 × 3, float64 | 630.0 | 350.0 | 1.80× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,550.0 | 5,300.0 | 1.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,350.0 | 1,300.0 | 1.81× faster |
| trunc | 1,024 elements | 418.5 | 231.5 | 1.81× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 2,100.0 | 1.81× faster |
| sqrt out | 8 elements | 290.0 | 160.0 | 1.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,600.0 | 1.81× faster |
| Output reuse: invert | 8 × 3, int64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.0 | 2,540.0 | 1.81× faster |
| isfinite | 1,024 elements | 373.5 | 205.5 | 1.82× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 165.0 | 1.82× faster |
| fmin.different | 1,024 elements | 440.0 | 242.0 | 1.82× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,100.0 | 6,100.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 2,800.0 | 1.82× faster |
| ndim | 1,024 elements | 159.5 | 87.5 | 1.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,700.0 | 1.82× faster |
| Output reuse: sqrt | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: sign | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 6,300.0 | 1.83× faster |
| Arguments: take wrap | 8 × 3, float64 | 840.0 | 460.0 | 1.83× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 420.0 | 230.0 | 1.83× faster |
| Output reuse: less | 512 × 3, float64 | 640.0 | 350.0 | 1.83× faster |
| Output reuse: greater | 512 × 3, float64 | 640.0 | 350.0 | 1.83× faster |
| diagonal | 32 × 32 | 516.0 | 282.0 | 1.83× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,090.0 | 15,330.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,850.0 | 6,450.0 | 1.84× faster |
| integer pow | 1,024 elements, int64 | 1,487.1 | 809.2 | 1.84× faster |
| logical and | 1,024 elements | 775.3 | 421.7 | 1.84× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 228.9 | 124.5 | 1.84× faster |
| arcsin | 1,024 elements | 4,121.0 | 2,239.0 | 1.84× faster |
| Output reuse: abs | 8 × 3, float64 | 295.0 | 160.0 | 1.84× faster |
| operator.left shift | 1,024 elements | 550.1 | 298.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 850.0 | 460.0 | 1.85× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 610.0 | 330.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 2,000.0 | 1.85× faster |
| Output reuse: tan | 512 × 3, float64 | 5,810.0 | 3,140.0 | 1.85× faster |
| ndim | 3 elements | 161.0 | 87.0 | 1.85× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 2,700.0 | 1.85× faster |
| exp | 1,024 elements | 3,159.0 | 1,705.0 | 1.85× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 11,120.0 | 6,000.0 | 1.85× faster |
| arcsinh | 3 elements | 258.0 | 139.0 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 700.0 | 1.86× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,850.0 | 4,225.0 | 1.86× faster |
| true divide | 3 elements | 236.6 | 127.2 | 1.86× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,200.0 | 3,330.0 | 1.86× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,000.0 | 5,900.0 | 1.86× faster |
| 3D vector subtraction | pre-existing rows | 277.8 | 149.0 | 1.86× faster |
| frombuffer | 3 elements | 221.0 | 118.5 | 1.86× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| Output reuse: vecdot | 8 × 3, float64 | 560.0 | 300.0 | 1.87× faster |
| integer divmod | 3 elements, int64 | 564.2 | 302.0 | 1.87× faster |
| frombuffer | 1,024 elements | 220.5 | 118.0 | 1.87× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 6,100.0 | 1.87× faster |
| signbit | 1,024 elements | 357.0 | 191.0 | 1.87× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 860.0 | 460.0 | 1.87× faster |
| unique: return counts | 512 elements | 7,255.0 | 3,880.0 | 1.87× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 935.0 | 500.0 | 1.87× faster |
| ceil | 1,024 elements | 382.8 | 204.6 | 1.87× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,250.0 | 6,000.0 | 1.88× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,600.0 | 1.88× faster |
| Output reuse: rint | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| arctan2 | 3 elements | 265.0 | 141.2 | 1.88× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 610.0 | 325.0 | 1.88× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,900.0 | 5,800.0 | 1.88× faster |
| split | 1,024 elements | 4,873.5 | 2,591.5 | 1.88× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 5,900.0 | 1.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,450.0 | 1,300.0 | 1.88× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,500.0 | 6,100.0 | 1.89× faster |
| arange | 3 elements | 268.8 | 142.5 | 1.89× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,880.0 | 15,310.0 | 1.89× faster |
| sinh | 3 elements | 254.0 | 134.5 | 1.89× faster |
| Arguments: astype dtype | 8 × 3, float64 | 265.0 | 140.0 | 1.89× faster |
| logical xor | 3 elements | 258.7 | 136.6 | 1.89× faster |
| operator.divmod | 3 elements | 572.7 | 302.3 | 1.89× faster |
| Output reuse: invert | 512 × 3, int64 | 570.0 | 300.0 | 1.90× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,650.0 | 5,600.0 | 1.90× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 590.0 | 310.0 | 1.90× faster |
| Output reuse: tan | 8 × 3, float64 | 400.0 | 210.0 | 1.90× faster |
| integer divide | 1,024 elements, int64 | 1,209.7 | 634.9 | 1.91× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,600.0 | 6,600.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| integer true divide | 1,024 elements, int64 | 1,213.4 | 635.3 | 1.91× faster |
| Output reuse: log10 | 8 × 3, float64 | 440.0 | 230.0 | 1.91× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,100.0 | 5,800.0 | 1.91× faster |
| empty like | 3 elements | 212.5 | 111.0 | 1.91× faster |
| integer negative | 1,024 elements, int64 | 355.6 | 185.7 | 1.91× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,650.0 | 2,950.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| Output reuse: sinh | 8 × 3, float64 | 460.0 | 240.0 | 1.92× faster |
| rint | 3 elements | 234.0 | 122.0 | 1.92× faster |
| square | 1,024 elements | 418.5 | 218.0 | 1.92× faster |
| arcsin | 3 elements | 244.0 | 127.0 | 1.92× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 2,600.0 | 1.92× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 260.0 | 1.92× faster |
| floor | 1,024 elements | 389.5 | 202.5 | 1.92× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,700.0 | 6,600.0 | 1.92× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 2,650.0 | 1.92× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,200.0 | 5,300.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,350.0 | 1.93× faster |
| rint | 1,024 elements | 399.0 | 207.0 | 1.93× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,700.0 | 5,550.0 | 1.93× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,800.0 | 5,600.0 | 1.93× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 2,900.0 | 1.93× faster |
| copy | 1,024 elements | 463.5 | 240.0 | 1.93× faster |
| bincount | 1,024 elements | 1,267.0 | 655.5 | 1.93× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,500.0 | 1.93× faster |
| squeeze | 1 × 16 × 64 | 233.0 | 120.5 | 1.93× faster |
| random.uniform | 1,024 elements | 4,866.5 | 2,516.0 | 1.93× faster |
| Output reuse: fmax | 512 × 3, float64 | 890.0 | 460.0 | 1.93× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,550.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| Arguments: tobytes order | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: positive | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: floor | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: ceil | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: isnan | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: isfinite | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: signbit | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,244.8 | 641.5 | 1.94× faster |
| floor | 3 elements | 221.1 | 113.9 | 1.94× faster |
| Output reuse: not equal | 512 × 3, float64 | 680.0 | 350.0 | 1.94× faster |
| log1p | 3 elements | 246.0 | 126.5 | 1.94× faster |
| absolute | 1,024 elements | 378.7 | 194.6 | 1.95× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,000.0 | 5,650.0 | 1.95× faster |
| Array method: max | 1,024 elements | 457.0 | 234.7 | 1.95× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 7,800.0 | 1.95× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 585.0 | 1.95× faster |
| Output reuse: left shift | 512 × 3, int64 | 800.0 | 410.0 | 1.95× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,230.0 | 630.0 | 1.95× faster |
| integer power | 1,024 elements, int64 | 1,577.4 | 807.9 | 1.95× faster |
| Array method: min | 1,024 elements | 453.4 | 232.2 | 1.95× faster |
| log10 | 3 elements | 249.0 | 127.5 | 1.95× faster |
| logical not | 1,024 elements | 674.6 | 345.3 | 1.95× faster |
| integer add | 1,024 elements, int64 | 483.4 | 247.4 | 1.95× faster |
| Array method: transpose | 1,024 elements | 319.5 | 163.5 | 1.95× faster |
| logical or | 3 elements | 250.3 | 128.0 | 1.96× faster |
| left shift | 3 elements | 241.7 | 123.6 | 1.96× faster |
| Array method: astype | 3 elements | 233.4 | 119.3 | 1.96× faster |
| Output reuse: fmin | 512 × 3, float64 | 900.0 | 460.0 | 1.96× faster |
| abs | 1,024 elements | 388.6 | 198.5 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,350.0 | 1,200.0 | 1.96× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,350.0 | 1.96× faster |
| expm1 | 3 elements | 244.5 | 124.5 | 1.96× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 6,300.0 | 1.97× faster |
| bitwise xor | 3 elements | 239.4 | 121.6 | 1.97× faster |
| column stack | 1,024 elements | 1,661.0 | 842.5 | 1.97× faster |
| equal | 3 elements | 247.0 | 125.2 | 1.97× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,270.0 | 1,150.0 | 1.97× faster |
| log | 3 elements | 243.0 | 123.0 | 1.98× faster |
| bitwise and | 3 elements | 244.9 | 123.9 | 1.98× faster |
| Output reuse: remainder | 8 × 3, float64 | 535.0 | 270.0 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,950.0 | 5,500.0 | 1.99× faster |
| arctan | 3 elements | 243.0 | 122.0 | 1.99× faster |
| exp | 3 elements | 239.5 | 120.0 | 2.00× faster |
| integer power | 3 elements, int64 | 245.9 | 123.2 | 2.00× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,669.9 | 15,360.0 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 550.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 650.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 650.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 650.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,460.0 | 730.0 | 2.00× faster |
| Output reuse: cos | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: isinf | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| Output reuse: fabs | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 250.0 | 2.00× faster |
| interp.periodic | 1,024 elements | 25,330.5 | 12,664.0 | 2.00× faster |
| Array protocol: pickle | 3 int64 elements | 3,963.7 | 1,980.6 | 2.00× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 10,300.0 | 2.01× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,900.0 | 5,900.0 | 2.02× faster |
| integer floor divide | 3 elements, int64 | 252.9 | 125.3 | 2.02× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,300.0 | 2.02× faster |
| Output reuse: take | 512 × 3, float64 | 2,080.0 | 1,030.0 | 2.02× faster |
| log2 | 3 elements | 243.5 | 120.5 | 2.02× faster |
| greater equal | 3 elements | 251.6 | 124.5 | 2.02× faster |
| isfinite | 3 elements | 239.5 | 118.5 | 2.02× faster |
| Output reuse: arccos | 8 × 3, float64 | 425.0 | 210.0 | 2.02× faster |
| Output reuse: right shift | 512 × 3, int64 | 820.0 | 405.0 | 2.02× faster |
| array split | 3 elements | 4,071.5 | 2,010.5 | 2.03× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,750.0 | 5,800.0 | 2.03× faster |
| minimum | 3 elements | 247.7 | 121.9 | 2.03× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,105.0 | 15,300.0 | 2.03× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,050.0 | 1,500.0 | 2.03× faster |
| copy | 3 elements | 303.0 | 149.0 | 2.03× faster |
| Output reuse: floor divide | 8 × 3, float64 | 550.0 | 270.0 | 2.04× faster |
| linalg.norm | 1,024 elements | 1,207.3 | 591.1 | 2.04× faster |
| integer equal | 3 elements, int64 | 240.7 | 117.7 | 2.05× faster |
| integer mod | 3 elements, int64 | 240.6 | 117.6 | 2.05× faster |
| integer operator.power | 1,024 elements, int64 | 1,580.6 | 772.3 | 2.05× faster |
| Output reuse: sin | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,900.0 | 2.05× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,700.0 | 5,700.0 | 2.05× faster |
| integer operator.negative | 1,024 elements, int64 | 417.2 | 203.2 | 2.05× faster |
| tan | 3 elements | 217.1 | 105.7 | 2.05× faster |
| integer not equal | 3 elements, int64 | 253.5 | 123.4 | 2.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| integer less | 3 elements, int64 | 243.1 | 117.9 | 2.06× faster |
| isinf | 3 elements | 242.5 | 117.5 | 2.06× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,800.0 | 6,200.0 | 2.06× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,600.0 | 6,100.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| sin | 3 elements | 229.7 | 111.1 | 2.07× faster |
| signbit | 3 elements | 242.0 | 117.0 | 2.07× faster |
| logical and | 3 elements | 261.3 | 126.2 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,350.0 | 2.07× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,350.0 | 2.07× faster |
| normalize | 1,024 elements | 1,888.9 | 910.4 | 2.07× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| integer greater | 3 elements, int64 | 243.9 | 117.1 | 2.08× faster |
| isnan | 3 elements | 244.0 | 117.0 | 2.09× faster |
| not equal | 3 elements | 246.0 | 117.9 | 2.09× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,700.0 | 5,600.0 | 2.09× faster |
| expm1 | 1,024 elements | 3,868.0 | 1,851.0 | 2.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,500.0 | 6,450.0 | 2.09× faster |
| integer pow | 3 elements, int64 | 254.7 | 121.6 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,400.0 | 2,100.0 | 2.10× faster |
| hypot | 3 elements | 253.8 | 121.1 | 2.10× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,100.0 | 2.10× faster |
| cos | 3 elements | 220.3 | 105.0 | 2.10× faster |
| fmin.different | 3 elements | 245.5 | 117.0 | 2.10× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,050.0 | 500.0 | 2.10× faster |
| negative | 1,024 elements | 388.5 | 185.0 | 2.10× faster |
| in-place right shift | 1,024 elements | 1,050.0 | 500.0 | 2.10× faster |
| right shift | 3 elements | 252.9 | 120.4 | 2.10× faster |
| Output reuse: power | 512 × 3, float64 | 10,650.0 | 5,064.9 | 2.10× faster |
| isscalar | 1,024 elements | 532.0 | 253.0 | 2.10× faster |
| 2D vector component-wise division | pre-existing rows | 262.9 | 125.0 | 2.10× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,050.0 | 1,450.0 | 2.10× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 5,800.0 | 2.10× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,000.0 | 5,700.0 | 2.11× faster |
| less equal | 3 elements | 251.2 | 119.0 | 2.11× faster |
| integer operator.add | 1,024 elements, int64 | 498.2 | 235.9 | 2.11× faster |
| invert | 3 elements | 216.6 | 102.5 | 2.11× faster |
| less | 3 elements | 251.2 | 118.8 | 2.11× faster |
| tan | 1,024 elements | 4,455.1 | 2,106.4 | 2.12× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,750.0 | 1,300.0 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,700.0 | 2.12× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 850.0 | 2.12× faster |
| integer less equal | 3 elements, int64 | 248.7 | 117.4 | 2.12× faster |
| arccos | 3 elements | 221.9 | 104.6 | 2.12× faster |
| split | 3 elements | 4,364.5 | 2,057.0 | 2.12× faster |
| integer multiply | 3 elements, int64 | 250.0 | 117.8 | 2.12× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,800.0 | 3,200.0 | 2.12× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 850.0 | 400.0 | 2.12× faster |
| ceil | 3 elements | 228.1 | 107.3 | 2.13× faster |
| integer positive | 3 elements, int64 | 212.6 | 99.9 | 2.13× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,840.0 | 2,740.0 | 2.13× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,050.0 | 1,900.0 | 2.13× faster |
| isscalar | 3 elements | 533.0 | 250.0 | 2.13× faster |
| bitwise invert | 3 elements | 214.7 | 100.7 | 2.13× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,200.0 | 2,900.0 | 2.14× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,070.0 | 500.0 | 2.14× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 401.5 | 187.5 | 2.14× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,500.0 | 2,100.0 | 2.14× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,400.0 | 2.14× faster |
| Output reuse: stack | 512 × 3, float64 | 4,770.0 | 2,220.0 | 2.15× faster |
| size | 1,024 elements | 197.0 | 91.5 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| integer remainder | 3 elements, int64 | 241.4 | 112.0 | 2.16× faster |
| empty like | 1,024 elements | 239.5 | 111.0 | 2.16× faster |
| size | 3 elements | 197.5 | 91.5 | 2.16× faster |
| maximum | 3 elements | 259.8 | 120.3 | 2.16× faster |
| 3D vector component-wise division | pre-existing rows | 266.2 | 123.2 | 2.16× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| column stack | 3 elements | 1,135.5 | 524.0 | 2.17× faster |
| positive | 3 elements | 216.6 | 99.7 | 2.17× faster |
| greater | 3 elements | 256.4 | 118.0 | 2.17× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,150.0 | 2.17× faster |
| integer negative | 3 elements, int64 | 213.2 | 97.9 | 2.18× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,590.0 | 730.0 | 2.18× faster |
| bitwise or | 3 elements | 254.5 | 116.8 | 2.18× faster |
| integer add | 3 elements, int64 | 245.7 | 112.4 | 2.19× faster |
| bitwise not | 3 elements | 214.3 | 97.8 | 2.19× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,850.0 | 1,300.0 | 2.19× faster |
| integer greater equal | 3 elements, int64 | 257.4 | 117.4 | 2.19× faster |
| operator.xor | 3 elements | 267.0 | 121.7 | 2.19× faster |
| negative | 3 elements | 216.8 | 98.6 | 2.20× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| integer subtract | 3 elements, int64 | 246.8 | 112.0 | 2.20× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,200.0 | 2.21× faster |
| logical not | 3 elements | 220.1 | 99.6 | 2.21× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,200.0 | 4,600.0 | 2.22× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,000.0 | 5,400.0 | 2.22× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,350.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 450.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 450.0 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 4,400.0 | 2.23× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 6,000.0 | 2.23× faster |
| sign | 3 elements | 219.8 | 98.4 | 2.23× faster |
| integer operator.greater | 3 elements, int64 | 266.2 | 118.9 | 2.24× faster |
| operator.floordiv | 3 elements | 267.0 | 119.2 | 2.24× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,010.0 | 450.0 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 9,400.0 | 2.24× faster |
| integer operator.power | 3 elements, int64 | 275.9 | 122.8 | 2.25× faster |
| integer operator.equal | 3 elements, int64 | 265.9 | 118.3 | 2.25× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,350.0 | 600.0 | 2.25× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| integer abs | 3 elements, int64 | 213.0 | 94.5 | 2.25× faster |
| integer maximum | 3 elements, int64 | 242.4 | 107.5 | 2.25× faster |
| Arguments: tobytes order | 512 × 3, float64 | 790.0 | 350.0 | 2.26× faster |
| integer minimum | 3 elements, int64 | 254.2 | 112.3 | 2.26× faster |
| integer operator.greater equal | 3 elements, int64 | 266.7 | 117.8 | 2.26× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,800.0 | 5,650.0 | 2.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,800.0 | 5,200.0 | 2.27× faster |
| vstack | 1,024 elements | 1,612.5 | 710.5 | 2.27× faster |
| integer absolute | 3 elements, int64 | 215.5 | 94.9 | 2.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,500.0 | 5,500.0 | 2.27× faster |
| operator.left shift | 3 elements | 281.4 | 123.8 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,550.0 | 4,200.0 | 2.27× faster |
| integer operator.bitwise and | 3 elements, int64 | 282.9 | 124.4 | 2.27× faster |
| 3D vector unary plus | pre-existing rows | 233.7 | 102.5 | 2.28× faster |
| 2D vector absolute value | pre-existing rows | 219.2 | 96.1 | 2.28× faster |
| integer operator.not equal | 3 elements, int64 | 270.6 | 118.6 | 2.28× faster |
| 3D vector absolute value | pre-existing rows | 219.2 | 95.9 | 2.29× faster |
| operator.right shift | 3 elements | 266.7 | 116.6 | 2.29× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,900.0 | 5,200.0 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,500.0 | 4,150.0 | 2.29× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 435.0 | 190.0 | 2.29× faster |
| sqrt | 3 elements | 212.2 | 92.6 | 2.29× faster |
| Output reuse: cos | 512 × 3, float64 | 5,510.0 | 2,400.0 | 2.30× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 8,400.0 | 2.30× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,900.0 | 3,000.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,150.0 | 500.0 | 2.30× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,570.0 | 3,290.0 | 2.30× faster |
| integer operator.less equal | 3 elements, int64 | 286.1 | 124.2 | 2.30× faster |
| integer positive | 1,024 elements, int64 | 442.8 | 192.2 | 2.30× faster |
| unravel index | 1,024 elements | 1,809.5 | 784.5 | 2.31× faster |
| Output reuse: power | 8 × 3, float64 | 600.0 | 260.0 | 2.31× faster |
| Output reuse: round | 8 × 3, float64 | 740.0 | 320.0 | 2.31× faster |
| copysign | 1,024 elements | 721.0 | 310.0 | 2.33× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,605.0 | 4,980.0 | 2.33× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 600.0 | 2.33× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,260.0 | 540.0 | 2.33× faster |
| integer operator.positive | 3 elements, int64 | 241.7 | 103.3 | 2.34× faster |
| Output reuse: divide | 8 × 3, float64 | 445.0 | 190.0 | 2.34× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,450.0 | 2.34× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,815.0 | 1,200.0 | 2.35× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,700.0 | 2,000.0 | 2.35× faster |
| 2D vector unary plus | pre-existing rows | 233.3 | 98.9 | 2.36× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,040.0 | 440.0 | 2.36× faster |
| integer operator.less | 3 elements, int64 | 280.3 | 118.5 | 2.37× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 1,900.0 | 2.37× faster |
| Output reuse: subtract | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| invert | 1,024 elements | 445.7 | 187.5 | 2.38× faster |
| arccos | 1,024 elements | 4,333.9 | 1,822.3 | 2.38× faster |
| abs | 3 elements | 219.8 | 92.4 | 2.38× faster |
| bitwise not | 1,024 elements | 467.5 | 196.5 | 2.38× faster |
| where(condition): 2d | 512 × 2 | 4,170.0 | 1,750.0 | 2.38× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,300.0 | 965.0 | 2.38× faster |
| Array method: max | 3 elements | 358.7 | 150.3 | 2.39× faster |
| absolute | 3 elements | 231.5 | 97.0 | 2.39× faster |
| integer operator.positive | 1,024 elements, int64 | 484.9 | 202.9 | 2.39× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,565.0 | 1,490.0 | 2.39× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| result type | 3 elements | 164.7 | 68.6 | 2.40× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,395.0 | 995.0 | 2.41× faster |
| integer operator.bitwise or | 3 elements, int64 | 282.2 | 117.2 | 2.41× faster |
| log10 | 1,024 elements | 5,266.5 | 2,187.0 | 2.41× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,000.0 | 830.0 | 2.41× faster |
| integer operator.invert | 3 elements, int64 | 243.9 | 101.2 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,100.0 | 1,700.0 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,100.0 | 1,700.0 | 2.41× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 7,900.0 | 2.42× faster |
| Array method: min | 3 elements | 356.5 | 147.4 | 2.42× faster |
| integer operator.multiply | 3 elements, int64 | 270.9 | 112.0 | 2.42× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,670.0 | 3,170.0 | 2.42× faster |
| integer operator.add | 3 elements, int64 | 268.1 | 110.8 | 2.42× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,600.0 | 1,900.0 | 2.42× faster |
| Output reuse: add | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| Output reuse: multiply | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| Output reuse: fmax | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| diag | 32 elements | 947.0 | 391.0 | 2.42× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,590.0 | 2,720.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| Output reuse: minimum | 8 × 3, float64 | 450.0 | 185.0 | 2.43× faster |
| integer operator.remainder | 3 elements, int64 | 274.6 | 112.8 | 2.43× faster |
| bitwise invert | 1,024 elements | 469.9 | 192.7 | 2.44× faster |
| searchsorted | 1,024 elements | 9,151.5 | 3,752.5 | 2.44× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 6,600.0 | 2.44× faster |
| result type | 1,024 elements | 167.1 | 68.5 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,150.0 | 1,700.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| integer absolute | 1,024 elements, int64 | 474.2 | 193.9 | 2.45× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,100.0 | 2,900.0 | 2.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| Output reuse: hypot | 8 × 3, float64 | 540.0 | 220.0 | 2.45× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,300.0 | 1,750.0 | 2.46× faster |
| unravel index | 3 elements | 521.0 | 212.0 | 2.46× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,450.0 | 1,400.0 | 2.46× faster |
| round.decimals | 3 elements | 1,617.5 | 655.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,200.0 | 1,700.0 | 2.47× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| Output reuse: maximum | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| Output reuse: fmin | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,900.0 | 4,000.0 | 2.48× faster |
| repeat | 1,024 elements | 1,868.0 | 754.0 | 2.48× faster |
| around.decimals | 3 elements | 1,579.5 | 637.5 | 2.48× faster |
| 2D vector negation | pre-existing rows | 237.4 | 95.7 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,450.0 | 4,200.0 | 2.49× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 445.0 | 2.49× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,750.0 | 1,100.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,250.0 | 1,300.0 | 2.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,250.0 | 900.0 | 2.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,250.0 | 900.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,750.0 | 700.0 | 2.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,750.0 | 700.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,900.0 | 5,150.0 | 2.50× faster |
| integer operator.negative | 3 elements, int64 | 243.8 | 97.3 | 2.51× faster |
| Array method: prod | 3 elements | 459.0 | 183.0 | 2.51× faster |
| bool | scalar 1,024 | 183.5 | 73.0 | 2.51× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,350.0 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,600.0 | 3,800.0 | 2.53× faster |
| integer operator.absolute | 3 elements, int64 | 253.1 | 100.0 | 2.53× faster |
| integer abs | 1,024 elements, int64 | 466.0 | 184.1 | 2.53× faster |
| array equiv | 1,024 elements | 1,282.5 | 506.0 | 2.53× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,180.0 | 860.0 | 2.53× faster |
| Arguments: unique equal nan | 512 elements | 7,080.0 | 2,790.0 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 3D vector negation | pre-existing rows | 236.7 | 93.2 | 2.54× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,200.0 | 4,800.0 | 2.54× faster |
| vstack | 3 elements | 1,268.5 | 499.0 | 2.54× faster |
| integer operator.subtract | 3 elements, int64 | 282.9 | 111.2 | 2.54× faster |
| integer operator.absolute | 1,024 elements, int64 | 490.8 | 192.7 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,200.0 | 4,000.0 | 2.55× faster |
| bool | scalar 3 | 187.5 | 73.5 | 2.55× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,940.0 | 760.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| Output reuse: greater equal | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| nonzero | 3 elements | 418.0 | 163.5 | 2.56× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,400.0 | 2,500.0 | 2.56× faster |
| shape | 1,024 elements | 182.0 | 71.0 | 2.56× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 700.0 | 2.57× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,910.0 | 1,520.0 | 2.57× faster |
| integer operator.invert | 1,024 elements, int64 | 479.6 | 185.9 | 2.58× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,110.0 | 430.0 | 2.58× faster |
| full | 1,024 elements | 723.0 | 279.5 | 2.59× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,630.0 | 1,400.0 | 2.59× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,100.0 | 4,650.0 | 2.60× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,300.0 | 1,650.0 | 2.61× faster |
| cos | 1,024 elements | 4,401.6 | 1,688.8 | 2.61× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,200.0 | 460.0 | 2.61× faster |
| array equal | 1,024 elements | 1,090.0 | 417.5 | 2.61× faster |
| Output reuse: copysign | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| Output reuse: positive | 512 × 3, float64 | 810.0 | 310.0 | 2.61× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 650.0 | 2.62× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,150.0 | 2,350.0 | 2.62× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,190.0 | 835.0 | 2.62× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,914.9 | 730.0 | 2.62× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,640.0 | 625.0 | 2.62× faster |
| eye | 32 × 32 | 996.0 | 379.5 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 1,600.0 | 2.62× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,680.0 | 640.0 | 2.62× faster |
| shape | 3 elements | 182.5 | 69.5 | 2.63× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,100.0 | 4,600.0 | 2.63× faster |
| reshape | 1,024 elements | 510.5 | 194.0 | 2.63× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 4,100.0 | 2.63× faster |
| eye | 2 × 2 | 750.0 | 284.0 | 2.64× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 4,050.0 | 2.64× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,200.0 | 2.64× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,110.0 | 420.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,700.0 | 2.65× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,280.0 | 860.0 | 2.65× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,140.0 | 430.0 | 2.65× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,100.0 | 2,300.0 | 2.65× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,150.0 | 4,200.0 | 2.65× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,835.0 | 690.0 | 2.66× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,050.0 | 2.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,300.0 | 1,600.0 | 2.69× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,130.0 | 420.0 | 2.69× faster |
| Arguments: index range | 512 × 3, float64 | 17,090.0 | 6,340.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| sinh | 1,024 elements | 6,515.5 | 2,409.0 | 2.70× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,600.0 | 1,700.0 | 2.71× faster |
| Output reuse: greater | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| sin out | 512 elements | 2,250.0 | 830.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,900.0 | 700.0 | 2.71× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,740.0 | 3,580.0 | 2.72× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 2,200.0 | 2.73× faster |
| Output reuse: sin | 512 × 3, float64 | 5,860.0 | 2,140.0 | 2.74× faster |
| ones | 1,024 elements | 771.8 | 281.6 | 2.74× faster |
| diag | 3 elements | 796.5 | 290.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| transpose | 16 × 64 | 314.0 | 114.0 | 2.75× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 800.0 | 290.0 | 2.76× faster |
| outer | 1,024 elements | 6,418.0 | 2,326.0 | 2.76× faster |
| Output reuse: not equal | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| Output reuse: less | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| Output reuse: less equal | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| transpose | 1 × 3 | 312.5 | 113.0 | 2.77× faster |
| stack | 1,024 elements | 1,712.7 | 619.2 | 2.77× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 292.0 | 105.5 | 2.77× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,800.0 | 650.0 | 2.77× faster |
| Array method: any | 3 elements | 731.5 | 264.0 | 2.77× faster |
| Output reuse: sum | 512 × 3, float64 | 4,990.0 | 1,800.0 | 2.77× faster |
| full like | 1,024 elements | 860.0 | 309.5 | 2.78× faster |
| count nonzero | 3 elements | 224.0 | 80.5 | 2.78× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| Output reuse: equal | 8 × 3, float64 | 475.0 | 170.0 | 2.79× faster |
| nonzero | 1,024 elements | 2,336.0 | 836.0 | 2.79× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| arctan2 | 1,024 elements | 8,452.1 | 3,016.1 | 2.80× faster |
| Output reuse: stack | 8 × 3, float64 | 1,675.0 | 595.0 | 2.82× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 850.0 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,000.0 | 4,600.0 | 2.83× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,300.0 | 4,700.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| divmod | 3 elements | 558.9 | 196.2 | 2.85× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,700.0 | 4,450.0 | 2.85× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| Arguments: reshape copy | 8 × 3, float64 | 830.0 | 290.0 | 2.86× faster |
| sin | 1,024 elements | 4,119.4 | 1,438.1 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| Output reuse: std | 512 × 3, float64 | 14,785.0 | 5,130.0 | 2.88× faster |
| squared distance | 1,024 elements | 1,255.8 | 435.2 | 2.89× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,450.0 | 5,700.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.0 | 900.0 | 2.89× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,565.0 | 540.0 | 2.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,200.0 | 4,200.0 | 2.90× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,850.0 | 5,100.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,700.0 | 2,300.0 | 2.91× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,750.0 | 600.0 | 2.92× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,750.0 | 600.0 | 2.92× faster |
| trace | 32 × 32 | 752.0 | 257.5 | 2.92× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,280.0 | 780.0 | 2.92× faster |
| diff | 1,024 elements | 1,630.5 | 557.5 | 2.92× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,100.0 | 5,500.0 | 2.93× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,100.0 | 1,400.0 | 2.93× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,350.0 | 800.0 | 2.94× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 850.0 | 2.94× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,000.0 | 5,100.0 | 2.94× faster |
| Arguments: interp period | 512 elements | 9,740.0 | 3,310.0 | 2.94× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,650.0 | 900.0 | 2.94× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,650.0 | 900.0 | 2.94× faster |
| int64 | scalar 1,024 | 212.0 | 72.0 | 2.94× faster |
| Array protocol: iter | 3 int64 elements | 464.6 | 157.7 | 2.95× faster |
| array equiv | 3 elements | 1,087.0 | 368.5 | 2.95× faster |
| intp | scalar 3 | 213.0 | 72.0 | 2.96× faster |
| nanmax | 1,024 elements, finite/NaN | 1,819.0 | 613.5 | 2.96× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 387.7 | 130.3 | 2.98× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,150.0 | 2,400.0 | 2.98× faster |
| int64 | scalar 3 | 212.0 | 71.0 | 2.99× faster |
| Output reuse: clip | 8 × 3, float64 | 1,435.0 | 480.0 | 2.99× faster |
| Array method: sum | 1,024 elements | 512.1 | 171.1 | 2.99× faster |
| intp | scalar 1,024 | 215.5 | 72.0 | 2.99× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| reshape | 3 elements | 522.0 | 174.0 | 3.00× faster |
| all | 1,024 elements | 1,338.4 | 446.0 | 3.00× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 199.9 | 3.00× faster |
| nanmin | 1,024 elements, finite/NaN | 1,844.5 | 614.0 | 3.00× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,100.0 | 5,350.0 | 3.01× faster |
| sort | 3 elements, non-monotonic | 576.5 | 190.5 | 3.03× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,700.0 | 2,200.0 | 3.05× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,829.0 | 7,162.9 | 3.05× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,830.0 | 600.0 | 3.05× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,450.0 | 800.0 | 3.06× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,450.0 | 2,100.0 | 3.07× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,800.0 | 4,810.0 | 3.08× faster |
| array equal | 3 elements | 852.5 | 277.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| Arguments: std correction | 512 × 3, float64 | 14,845.0 | 4,800.0 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 2,100.0 | 3.10× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,000.0 | 3.10× faster |
| broadcast arrays | 3 elements | 916.5 | 295.5 | 3.10× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| flatnonzero | 1,024 elements | 2,727.0 | 874.0 | 3.12× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,125.0 | 680.0 | 3.12× faster |
| positive | 1,024 elements | 607.1 | 194.0 | 3.13× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,840.0 | 4,740.0 | 3.13× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,400.0 | 3.14× faster |
| fliplr | 1,024 elements | 277.0 | 88.0 | 3.15× faster |
| matmul | 3 elements | 449.6 | 142.1 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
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
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,150.0 | 5,100.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| fliplr | 3 elements | 274.0 | 86.5 | 3.17× faster |
| frombuffer.offset | 1,024 elements | 413.5 | 130.5 | 3.17× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,020.0 | 320.0 | 3.19× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,920.0 | 600.0 | 3.20× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,250.0 | 390.0 | 3.21× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,700.0 | 2,400.0 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,050.0 | 3.22× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,750.0 | 2,400.0 | 3.23× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,300.0 | 3.23× faster |
| Array protocol: repr | 1,024 int64 elements | 17,515.0 | 5,421.0 | 3.23× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,200.0 | 4,700.0 | 3.23× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,070.0 | 640.0 | 3.23× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,550.0 | 4,800.0 | 3.24× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 508.9 | 156.7 | 3.25× faster |
| stack | 3 elements | 1,333.8 | 410.7 | 3.25× faster |
| argmax | 1,024 elements | 1,054.0 | 324.5 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,950.0 | 600.0 | 3.25× faster |
| frombuffer.offset | 3 elements | 424.5 | 130.5 | 3.25× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,245.0 | 690.0 | 3.25× faster |
| linspace: dtype=float64 | 512 samples | 3,290.0 | 1,010.0 | 3.26× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,150.0 | 660.0 | 3.26× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,200.0 | 1,900.0 | 3.26× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,200.0 | 1,900.0 | 3.26× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,100.0 | 950.0 | 3.26× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,200.0 | 3.27× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,250.0 | 3.28× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,950.0 | 1,200.0 | 3.29× faster |
| isneginf | 1,024 elements | 1,160.5 | 352.5 | 3.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,600.0 | 2,000.0 | 3.30× faster |
| Array protocol: iter | 1,024 int64 elements | 23,151.0 | 7,013.4 | 3.30× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,650.0 | 800.0 | 3.31× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,790.0 | 540.0 | 3.31× faster |
| trace | 1 × 3 | 813.5 | 245.0 | 3.32× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 495.4 | 148.4 | 3.34× faster |
| broadcast arrays | 1,024 elements | 923.0 | 276.0 | 3.34× faster |
| random.randint | 1,024 elements | 9,223.5 | 2,753.5 | 3.35× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 1,850.0 | 3.35× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,800.0 | 4,700.0 | 3.36× faster |
| Arguments: index range | 8 × 3, float64 | 1,530.0 | 455.0 | 3.36× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 950.0 | 3.37× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,750.0 | 2,300.0 | 3.37× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,790.0 | 530.0 | 3.38× faster |
| moveaxis | 16 × 64 | 1,993.5 | 589.5 | 3.38× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,300.0 | 3.38× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 528.0 | 155.7 | 3.39× faster |
| Array method: sum | 3 elements | 357.2 | 105.1 | 3.40× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| moveaxis | 1 × 3 | 2,012.5 | 590.5 | 3.41× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 2,050.0 | 3.41× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,070.0 | 605.0 | 3.42× faster |
| diff | 3 elements | 1,363.5 | 398.5 | 3.42× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,080.0 | 315.0 | 3.43× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,620.0 | 1,630.0 | 3.45× faster |
| random.rand | 3 elements | 441.5 | 128.0 | 3.45× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 508.6 | 147.0 | 3.46× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,300.0 | 3.46× faster |
| ix  | 1,024 elements | 1,725.9 | 498.4 | 3.46× faster |
| identity | 32 × 32 | 1,382.0 | 398.5 | 3.47× faster |
| Output reuse: mean | 512 × 3, float64 | 6,250.0 | 1,800.0 | 3.47× faster |
| Array method: any | 1,024 elements | 875.0 | 251.5 | 3.48× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,450.0 | 1,850.0 | 3.49× faster |
| 3D vector addition | indexed row, tuple as left operand | 532.4 | 152.7 | 3.49× faster |
| 2D vector addition | indexed row, tuple as left operand | 520.9 | 149.1 | 3.49× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,550.0 | 1,300.0 | 3.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,450.0 | 700.0 | 3.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,800.0 | 800.0 | 3.50× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,100.0 | 600.0 | 3.50× faster |
| Arguments: full like shape | 8 × 3, float64 | 880.0 | 250.0 | 3.52× faster |
| linspace: dtype=int64 | 512 samples | 3,980.0 | 1,130.0 | 3.52× faster |
| cumprod | 1,024 elements | 4,657.0 | 1,319.4 | 3.53× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| Arguments: searchsorted right | 512 elements | 780.0 | 220.0 | 3.55× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 524.2 | 147.7 | 3.55× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 520.2 | 146.5 | 3.55× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,675.0 | 1,315.0 | 3.56× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 499.0 | 140.2 | 3.56× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 521.3 | 146.3 | 3.56× faster |
| meshgrid | two 32-element vectors | 7,901.0 | 2,216.5 | 3.56× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,500.0 | 2,100.0 | 3.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| Output reuse: argmax | 8 × 3, float64 | 770.0 | 215.0 | 3.58× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,300.0 | 1,750.0 | 3.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 526.7 | 146.3 | 3.60× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,730.0 | 480.0 | 3.60× faster |
| 2D vector addition | indexed row, tuple as right operand | 523.8 | 145.1 | 3.61× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,750.0 | 1,315.0 | 3.61× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,890.0 | 800.0 | 3.61× faster |
| where | 1,024 elements | 1,054.5 | 291.9 | 3.61× faster |
| Arguments: ones like shape | 8 × 3, float64 | 870.0 | 240.0 | 3.62× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 539.6 | 148.8 | 3.63× faster |
| Output reuse: argmin | 8 × 3, float64 | 780.0 | 215.0 | 3.63× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,160.0 | 595.0 | 3.63× faster |
| integer operator.matmul | 3 elements, int64 | 455.2 | 125.2 | 3.64× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 539.5 | 148.1 | 3.64× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,300.0 | 2,000.0 | 3.65× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 519.4 | 142.3 | 3.65× faster |
| 3D vector addition | indexed row, tuple as right operand | 536.6 | 146.8 | 3.66× faster |
| ones like | 1,024 elements | 1,035.0 | 282.5 | 3.66× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| ix  | 3 elements | 1,668.3 | 452.3 | 3.69× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.0 | 580.0 | 3.69× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,920.0 | 520.0 | 3.69× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,025.0 | 1,360.0 | 3.69× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,000.0 | 2,430.0 | 3.70× faster |
| vecdot | 3 elements | 420.5 | 113.0 | 3.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| Output reuse: radians | 512 × 3, float64 | 1,680.0 | 450.0 | 3.73× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 434.0 | 115.8 | 3.75× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 431.8 | 115.2 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,750.0 | 1,000.0 | 3.75× faster |
| rollaxis | 1 × 3 | 502.5 | 134.0 | 3.75× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,085.0 | 1,355.0 | 3.75× faster |
| linspace: retstep=True | 512 samples | 3,080.0 | 820.0 | 3.76× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 417.3 | 110.8 | 3.77× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 830.0 | 220.0 | 3.77× faster |
| ravel multi index | 3 elements | 643.5 | 170.5 | 3.77× faster |
| broadcast shapes | 3 elements | 889.5 | 235.5 | 3.78× faster |
| 3D vector subtraction | existing row, tuple as left operand | 444.5 | 117.6 | 3.78× faster |
| linspace: dtype=bool | 512 samples | 3,630.0 | 960.0 | 3.78× faster |
| rollaxis | 16 × 64 | 504.0 | 133.0 | 3.79× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 910.0 | 240.0 | 3.79× faster |
| broadcast shapes | 1,024 elements | 896.0 | 236.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D vector addition | existing row, tuple as left operand | 429.8 | 113.0 | 3.80× faster |
| hstack | 1,024 elements | 1,449.4 | 377.8 | 3.84× faster |
| identity | 2 × 2 | 1,129.0 | 294.0 | 3.84× faster |
| take | 3 elements | 676.0 | 175.5 | 3.85× faster |
| 3D vector subtraction | existing row, tuple as right operand | 445.2 | 115.3 | 3.86× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,740.0 | 450.0 | 3.87× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,400.0 | 3,200.0 | 3.88× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| radians | 1,024 elements | 1,187.9 | 305.2 | 3.89× faster |
| Output reuse: var | 512 × 3, float64 | 14,250.0 | 3,660.0 | 3.89× faster |
| 2D vector subtraction | existing row, tuple as right operand | 425.4 | 109.2 | 3.90× faster |
| Array method: all | 3 elements | 623.5 | 159.9 | 3.90× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| deg2rad | 1,024 elements | 1,183.9 | 303.1 | 3.91× faster |
| where | 3 elements | 510.9 | 130.7 | 3.91× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,370.0 | 350.0 | 3.91× faster |
| integer divide | 3 elements, int64 | 525.0 | 133.9 | 3.92× faster |
| matmul | 1,024 elements | 891.3 | 227.2 | 3.92× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,835.0 | 720.0 | 3.94× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,360.0 | 345.0 | 3.94× faster |
| 3D vector addition | existing row, tuple as right operand | 452.6 | 114.8 | 3.94× faster |
| 2D vector addition | existing row, tuple as right operand | 431.8 | 109.2 | 3.95× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 439.9 | 111.1 | 3.96× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,400.0 | 3,100.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,600.0 | 3,150.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,800.0 | 3,200.0 | 4.00× faster |
| integer true divide | 3 elements, int64 | 535.5 | 133.6 | 4.01× faster |
| 2D vector subtraction | existing row, tuple as left operand | 447.8 | 111.6 | 4.01× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,530.0 | 380.0 | 4.03× faster |
| integer operator.true divide | 3 elements, int64 | 552.4 | 137.1 | 4.03× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,420.0 | 600.0 | 4.03× faster |
| broadcast to | 3 elements | 1,646.0 | 408.0 | 4.03× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,995.0 | 990.0 | 4.04× faster |
| Output reuse: amax | 512 × 3, float64 | 8,520.0 | 2,110.0 | 4.04× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 452.3 | 111.7 | 4.05× faster |
| expand dims | 3 elements | 1,170.5 | 288.5 | 4.06× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,705.0 | 420.0 | 4.06× faster |
| expand dims | 1,024 elements | 1,172.0 | 287.5 | 4.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,900.0 | 1,200.0 | 4.08× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 428.3 | 104.8 | 4.09× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| isposinf | 1,024 elements | 1,451.5 | 352.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 454.9 | 110.0 | 4.14× faster |
| 3D vector addition | existing row, tuple as left operand | 463.0 | 111.9 | 4.14× faster |
| Arguments: var correction | 512 × 3, float64 | 14,290.0 | 3,450.0 | 4.14× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,445.0 | 7,350.0 | 4.14× faster |
| distance | 1,024 elements | 1,859.7 | 448.7 | 4.14× faster |
| full like | 3 elements | 603.5 | 145.5 | 4.15× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,330.0 | 320.0 | 4.16× faster |
| Arguments: searchsorted right | 8 elements | 790.0 | 190.0 | 4.16× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,310.0 | 3,440.0 | 4.16× faster |
| broadcast to | 1,024 elements | 1,595.0 | 383.0 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,750.0 | 900.0 | 4.17× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,750.0 | 900.0 | 4.17× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 443.4 | 105.9 | 4.19× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| zeros like: dtype=bool | 8 elements | 800.0 | 190.0 | 4.21× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,970.0 | 1,645.0 | 4.24× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,260.0 | 765.0 | 4.26× faster |
| Output reuse: prod | 512 × 3, float64 | 4,310.0 | 1,010.0 | 4.27× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,355.0 | 1,020.0 | 4.27× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,450.0 | 3,380.0 | 4.28× faster |
| ptp | 1,024 elements | 1,597.0 | 373.5 | 4.28× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,290.0 | 535.0 | 4.28× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,240.0 | 985.0 | 4.30× faster |
| full | 3 elements | 479.5 | 111.0 | 4.32× faster |
| unique: return index | 512 elements | 8,590.0 | 1,985.0 | 4.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,070.0 | 5,940.0 | 4.39× faster |
| zeros like: dtype=float | 8 elements | 790.0 | 180.0 | 4.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,805.0 | 410.0 | 4.40× faster |
| cumsum | 1,024 elements | 4,449.5 | 1,010.0 | 4.41× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,455.0 | 6,675.0 | 4.41× faster |
| flatnonzero | 3 elements | 1,060.5 | 239.5 | 4.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| zeros like: dtype=int | 8 elements | 800.0 | 180.0 | 4.44× faster |
| zeros like: dtype=bool | 512 elements | 850.0 | 190.0 | 4.47× faster |
| round | 1,024 elements | 872.8 | 194.9 | 4.48× faster |
| operator.matmul | 3 elements | 442.0 | 98.5 | 4.49× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,670.0 | 370.0 | 4.51× faster |
| linspace: endpoint=False | 512 samples | 2,890.0 | 640.0 | 4.52× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 26,990.0 | 5,940.0 | 4.54× faster |
| around | 1,024 elements | 915.5 | 201.0 | 4.55× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,740.0 | 380.0 | 4.58× faster |
| meshgrid | two 3-element vectors | 7,233.5 | 1,576.5 | 4.59× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,700.0 | 1,020.0 | 4.61× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,650.0 | 2,500.0 | 4.66× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,430.0 | 520.0 | 4.67× faster |
| argwhere | 1,024 elements | 3,623.9 | 773.4 | 4.69× faster |
| 2D vector dot product | pre-existing rows | 362.8 | 76.5 | 4.74× faster |
| interp.unordered | 3 elements | 593.5 | 125.0 | 4.75× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,650.0 | 2,450.0 | 4.76× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,570.0 | 330.0 | 4.76× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,380.0 | 500.0 | 4.76× faster |
| clip | 1,024 elements | 1,749.3 | 366.7 | 4.77× faster |
| interp | 3 elements | 585.0 | 122.5 | 4.78× faster |
| repeat | 3 elements | 649.5 | 136.0 | 4.78× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,460.0 | 515.0 | 4.78× faster |
| rad2deg | 1,024 elements | 1,242.3 | 259.5 | 4.79× faster |
| degrees | 1,024 elements | 1,185.6 | 247.6 | 4.79× faster |
| 3D vector dot product | pre-existing rows | 370.2 | 76.9 | 4.81× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,725.0 | 980.0 | 4.82× faster |
| zeros like: dtype=float | 512 elements | 970.0 | 200.0 | 4.85× faster |
| 2D vector cross product | pre-existing rows | 351.6 | 72.4 | 4.86× faster |
| Array method: mean | 1,024 elements | 1,615.5 | 332.5 | 4.86× faster |
| dot | 3 elements | 357.3 | 73.3 | 4.87× faster |
| operator.matmul | 1,024 elements | 869.0 | 178.0 | 4.88× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,030.0 | 210.0 | 4.90× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,890.0 | 385.0 | 4.91× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 750.0 | 4.93× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,835.0 | 980.0 | 4.93× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,010.0 | 1,800.0 | 5.01× faster |
| squared length | 1,024 elements | 822.1 | 163.5 | 5.03× faster |
| inner | 3 elements | 467.5 | 92.5 | 5.05× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,245.0 | 640.0 | 5.07× faster |
| dot | 1,024 elements | 792.3 | 155.9 | 5.08× faster |
| zeros like: dtype=int | 512 elements | 970.0 | 190.0 | 5.11× faster |
| inner | 1,024 elements | 908.0 | 177.0 | 5.13× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| array | 1,024 elements | 19,456.0 | 3,780.3 | 5.15× faster |
| Output reuse: isneginf | 8 × 3, float64 | 860.0 | 165.0 | 5.21× faster |
| std | 1,024 elements | 6,028.5 | 1,154.5 | 5.22× faster |
| Array method: mean | 3 elements | 1,403.0 | 266.5 | 5.26× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,345.0 | 1,390.0 | 5.28× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,060.0 | 200.0 | 5.30× faster |
| amax | 1,024 elements | 1,091.0 | 204.2 | 5.34× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,070.0 | 200.0 | 5.35× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,690.0 | 500.0 | 5.38× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,190.0 | 590.0 | 5.41× faster |
| hstack | 3 elements | 919.3 | 170.0 | 5.41× faster |
| determinant | 32 × 32 | 6,412.8 | 1,184.2 | 5.42× faster |
| linalg.det | 32 × 32 | 6,418.0 | 1,180.9 | 5.43× faster |
| amin | 1,024 elements | 1,103.5 | 202.9 | 5.44× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,860.0 | 340.0 | 5.47× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,860.0 | 340.0 | 5.47× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,320.0 | 1,330.0 | 5.50× faster |
| diagflat | 32 elements | 2,519.5 | 455.5 | 5.53× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,340.0 | 240.0 | 5.58× faster |
| ones | 3 elements | 540.1 | 96.6 | 5.59× faster |
| argmin | 1,024 elements | 1,058.5 | 189.0 | 5.60× faster |
| squared length | 3 elements | 391.3 | 69.6 | 5.62× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,700.0 | 480.0 | 5.62× faster |
| 2D vector squared length | pre-existing rows | 391.7 | 69.4 | 5.64× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,075.0 | 190.0 | 5.66× faster |
| Output reuse: amin | 512 × 3, float64 | 8,500.0 | 1,495.0 | 5.69× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,810.0 | 490.0 | 5.73× faster |
| 3D vector squared length | pre-existing rows | 406.4 | 70.0 | 5.81× faster |
| Output reuse: prod | 8 × 3, float64 | 1,340.0 | 230.0 | 5.83× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,885.0 | 2,890.0 | 5.84× faster |
| ravel multi index | 1,024 elements | 3,763.5 | 642.0 | 5.86× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,415.0 | 1,770.0 | 5.88× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,190.0 | 1,730.0 | 5.89× faster |
| Array protocol: contains | 1,024 int64 elements | 1,214.9 | 205.9 | 5.90× faster |
| Arguments: unique options | 512 elements | 16,845.0 | 2,840.0 | 5.93× faster |
| Output reuse: all | 8 × 3, float64 | 1,305.0 | 220.0 | 5.93× faster |
| isclose | 1,024 elements | 10,451.0 | 1,760.0 | 5.94× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,160.0 | 1,710.0 | 5.94× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,070.0 | 180.0 | 5.94× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,195.0 | 860.0 | 6.04× faster |
| argmax | 3 elements | 773.5 | 127.5 | 6.07× faster |
| Output reuse: amax | 8 × 3, float64 | 1,470.0 | 240.0 | 6.13× faster |
| Output reuse: sum | 8 × 3, float64 | 1,410.0 | 230.0 | 6.13× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,700.0 | 440.0 | 6.14× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,445.0 | 2,180.0 | 6.17× faster |
| argmin | 3 elements | 778.0 | 125.5 | 6.20× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Output reuse: amin | 8 × 3, float64 | 1,495.0 | 240.0 | 6.23× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,750.0 | 440.0 | 6.25× faster |
| around | 3 elements | 730.0 | 116.5 | 6.27× faster |
| Output reuse: any | 8 × 3, float64 | 1,320.0 | 210.0 | 6.29× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,700.0 | 270.0 | 6.30× faster |
| unique: return index | 8 elements | 2,785.0 | 440.0 | 6.33× faster |
| linspace: dtype=int64 | 8 samples | 3,310.0 | 520.0 | 6.37× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,280.0 | 200.0 | 6.40× faster |
| zeros like | 1,024 elements | 934.2 | 145.8 | 6.41× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,965.0 | 4,050.0 | 6.41× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,000.0 | 310.0 | 6.45× faster |
| sum | 1,024 elements | 1,123.5 | 173.8 | 6.46× faster |
| random.uniform | 3 elements | 1,151.5 | 176.5 | 6.52× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,110.0 | 170.0 | 6.53× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,480.0 | 4,020.0 | 6.59× faster |
| linspace: dtype=float64 | 8 samples | 2,895.0 | 435.0 | 6.66× faster |
| ones like | 3 elements | 781.0 | 117.0 | 6.68× faster |
| linspace | 1,024 elements | 3,180.2 | 474.2 | 6.71× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,280.0 | 190.0 | 6.74× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,290.0 | 190.0 | 6.79× faster |
| outer | 3 elements | 1,128.5 | 166.0 | 6.80× faster |
| allclose | 1,024 elements | 11,696.5 | 1,703.5 | 6.87× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,100.0 | 160.0 | 6.88× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,000.0 | 6.90× faster |
| ptp | 3 elements | 1,382.5 | 199.0 | 6.95× faster |
| tile | 1,024 elements | 2,250.5 | 322.0 | 6.99× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,000.0 | 1,000.0 | 7.00× faster |
| diagflat | 3 elements | 2,430.5 | 346.5 | 7.01× faster |
| linspace: dtype=bool | 8 samples | 3,090.0 | 440.0 | 7.02× faster |
| searchsorted | 3 elements | 669.0 | 94.5 | 7.08× faster |
| isneginf | 3 elements | 820.5 | 115.5 | 7.10× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,320.0 | 1,720.0 | 7.16× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| linspace: retstep=True | 8 samples | 2,670.0 | 370.0 | 7.22× faster |
| linspace: endpoint=False | 8 samples | 2,470.0 | 340.0 | 7.26× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 1,000.0 | 7.30× faster |
| round | 3 elements | 692.3 | 94.4 | 7.33× faster |
| argsort | 3 elements, non-monotonic | 948.0 | 129.0 | 7.35× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,770.0 | 240.0 | 7.38× faster |
| zeros like | 3 elements | 682.6 | 92.4 | 7.39× faster |
| interp.unordered | 1,024 elements | 43,807.5 | 5,917.0 | 7.40× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,450.0 | 1,000.0 | 7.45× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,965.0 | 3,470.0 | 7.48× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,500.0 | 1,000.0 | 7.50× faster |
| any | 3 elements | 1,268.5 | 168.5 | 7.53× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,770.0 | 235.0 | 7.53× faster |
| prod | 3 elements | 947.5 | 125.5 | 7.55× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,650.0 | 1,000.0 | 7.65× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 8,050.0 | 1,050.0 | 7.67× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,380.0 | 3,440.0 | 7.67× faster |
| cumsum | 3 elements | 1,029.0 | 133.5 | 7.71× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,179.9 | 3,515.0 | 7.73× faster |
| nansum | 1,024 elements, finite/NaN | 4,386.0 | 561.0 | 7.82× faster |
| cumprod | 3 elements | 954.6 | 120.7 | 7.91× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,485.0 | 3,470.0 | 7.92× faster |
| Arguments: interp period | 8 elements | 6,320.0 | 790.0 | 8.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| indices | 2 × 2 | 1,692.0 | 206.0 | 8.21× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,480.0 | 180.0 | 8.22× faster |
| any | 1,024 elements | 1,378.0 | 167.5 | 8.23× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,830.0 | 3,480.0 | 8.28× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 28,680.0 | 3,450.0 | 8.31× faster |
| amax | 3 elements | 912.6 | 109.7 | 8.32× faster |
| 2D vector squared distance | pre-existing rows | 616.8 | 73.8 | 8.36× faster |
| mean | 1,024 elements | 1,868.5 | 221.5 | 8.44× faster |
| 3D vector squared distance | pre-existing rows | 615.0 | 72.8 | 8.45× faster |
| interp.periodic | 3 elements | 5,597.0 | 659.0 | 8.49× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| amin | 3 elements | 967.1 | 113.7 | 8.51× faster |
| squared distance | 3 elements | 617.2 | 72.5 | 8.51× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,850.0 | 800.0 | 8.56× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,890.0 | 220.0 | 8.59× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,320.0 | 270.0 | 8.59× faster |
| sum | 3 elements | 950.5 | 110.5 | 8.60× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| isposinf | 3 elements | 1,024.0 | 117.0 | 8.75× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,940.0 | 220.0 | 8.82× faster |
| clip | 3 elements | 1,335.2 | 150.5 | 8.87× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,100.0 | 800.0 | 8.88× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,300.0 | 700.0 | 9.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,350.0 | 700.0 | 9.07× faster |
| Output reuse: any | 512 × 3, float64 | 4,900.0 | 540.0 | 9.07× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,300.0 | 800.0 | 9.12× faster |
| cross | 1,024 × 3 | 16,467.0 | 1,802.3 | 9.14× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,645.0 | 180.0 | 9.14× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,310.0 | 250.0 | 9.24× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,400.0 | 800.0 | 9.25× faster |
| linalg.norm | 3 elements | 759.2 | 81.8 | 9.28× faster |
| roll | 1,024 elements | 4,661.5 | 495.5 | 9.41× faster |
| fabs | 1,024 elements | 2,154.5 | 229.0 | 9.41× faster |
| all | 3 elements | 1,117.0 | 117.8 | 9.48× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,750.0 | 700.0 | 9.64× faster |
| 3D vector length (norm) | pre-existing rows | 765.3 | 78.9 | 9.70× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,070.0 | 310.0 | 9.90× faster |
| 3D vector distance | pre-existing rows | 1,033.2 | 103.2 | 10.01× faster |
| 2D vector length (norm) | pre-existing rows | 793.9 | 79.0 | 10.05× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,645.0 | 860.0 | 10.05× faster |
| 2D vector distance | pre-existing rows | 1,048.2 | 104.0 | 10.08× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 600.0 | 10.17× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 600.0 | 10.17× faster |
| distance | 3 elements | 1,051.0 | 103.2 | 10.18× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,200.0 | 700.0 | 10.29× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,200.0 | 700.0 | 10.29× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,596.0 | 1,996.5 | 10.32× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,300.0 | 220.0 | 10.45× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,990.0 | 190.0 | 10.47× faster |
| Output reuse: mean | 8 × 3, float64 | 2,480.0 | 235.0 | 10.55× faster |
| nansum | 3 elements, finite/NaN | 2,310.5 | 217.0 | 10.65× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,500.0 | 600.0 | 10.83× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,500.0 | 600.0 | 10.83× faster |
| mean | 3 elements | 1,706.0 | 156.5 | 10.90× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,769.5 | 1,658.5 | 11.32× faster |
| determinant | 3 × 3 | 1,512.4 | 130.8 | 11.56× faster |
| linspace | 3 elements | 2,418.8 | 208.7 | 11.59× faster |
| linalg.det | 3 × 3 | 1,521.0 | 131.0 | 11.61× faster |
| Output reuse: all | 512 × 3, float64 | 5,810.0 | 500.0 | 11.62× faster |
| Output reuse: std | 8 × 3, float64 | 5,540.0 | 460.0 | 12.04× faster |
| Output reuse: var | 8 × 3, float64 | 5,255.0 | 430.0 | 12.22× faster |
| random.randint | 3 elements | 2,761.5 | 225.0 | 12.27× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,980.0 | 240.0 | 12.42× faster |
| 3D vector normalization | pre-existing rows | 1,190.9 | 95.4 | 12.48× faster |
| 2D vector normalization | pre-existing rows | 1,190.8 | 94.9 | 12.55× faster |
| unique: return counts | 8 elements | 5,075.0 | 400.0 | 12.69× faster |
| normalize | 3 elements | 1,153.5 | 90.0 | 12.82× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,620.0 | 2,100.0 | 13.15× faster |
| argwhere | 3 elements | 1,550.6 | 116.6 | 13.30× faster |
| roll | 3 elements | 4,258.5 | 317.5 | 13.41× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,885.0 | 2,070.0 | 13.47× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,035.0 | 2,060.0 | 13.61× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,960.0 | 580.0 | 13.72× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 29,025.0 | 2,100.0 | 13.82× faster |
| Arguments: unique equal nan | 8 elements | 5,290.0 | 380.0 | 13.92× faster |
| tile | 3 elements | 1,960.0 | 137.5 | 14.25× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,845.0 | 610.0 | 14.50× faster |
| nanmax | 3 elements, finite/NaN | 1,681.5 | 111.0 | 15.15× faster |
| nanmin | 3 elements, finite/NaN | 1,688.0 | 109.0 | 15.49× faster |
| Array protocol: contains | 3 int64 elements | 1,057.9 | 68.1 | 15.53× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,655.0 | 360.0 | 15.71× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,380.0 | 1,610.0 | 15.76× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,015.0 | 380.0 | 15.83× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,485.0 | 1,600.0 | 15.93× faster |
| Arguments: std correction | 8 × 3, float64 | 5,670.0 | 350.0 | 16.20× faster |
| Arguments: unique options | 8 elements | 9,395.0 | 570.0 | 16.48× faster |
| Arguments: var correction | 8 × 3, float64 | 5,640.0 | 340.0 | 16.59× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,575.0 | 1,570.0 | 16.93× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,555.0 | 1,560.0 | 17.02× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,950.0 | 340.0 | 17.50× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,630.0 | 320.0 | 17.59× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,195.0 | 850.0 | 19.05× faster |
| unique | 3 elements | 4,900.0 | 221.1 | 22.16× faster |
| std | 3 elements | 5,145.5 | 219.5 | 23.44× faster |
| isclose | 3 elements | 8,427.0 | 273.5 | 30.81× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,855.0 | 670.0 | 31.13× faster |
| unique: axis=0, return counts | 512 × 2 | 136,139.9 | 4,330.0 | 31.44× faster |
| unique: axis=0, return index | 8 × 2 | 16,035.0 | 510.0 | 31.44× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,090.0 | 690.0 | 32.01× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 149,899.9 | 4,630.0 | 32.38× faster |
| unique: axis=0, return counts | 8 × 2 | 18,160.0 | 525.0 | 34.59× faster |
| unique: axis=0, return index | 512 × 2 | 142,005.0 | 3,920.0 | 36.23× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 193,090.0 | 5,300.0 | 36.43× faster |
| allclose | 3 elements | 9,596.0 | 153.0 | 62.72× faster |
| cross | 3 elements | 11,043.5 | 93.7 | 117.86× faster |
| Array protocol: repr | 3 int64 elements | 12,925.5 | 107.9 | 119.79× faster |
| 3D vector cross product | pre-existing rows | 11,528.0 | 93.5 | 123.29× faster |
| coplanar | 4 points | 13,477.5 | 50.5 | 266.88× faster |
| coplanar | 1,024 points | 710,405.1 | 975.5 | 728.25× faster |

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

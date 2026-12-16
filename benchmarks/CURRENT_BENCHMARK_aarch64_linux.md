# nvarray full benchmark (aarch64, linux)

**2026-12-16 01:18 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1990/1997**
Median nvarray vs NumPy: **2.33× faster** · Average nvarray vs NumPy: **3.89× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Arguments: array copy **NumPy wins** | 512 × 3, float64 | 165.0 | 170.0 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 67.0 | 69.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 67.5 | 69.5 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 67.0 | 68.5 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 68.0 | 69.5 | 1.02× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.5 | 53.6 | 1.00× slower |
| Arguments: asarray copy | 512 × 3, float64 | 160.0 | 160.0 | same speed |
| Array protocol: len | 3 int64 elements | 56.4 | 56.2 | 1.00× faster |
| Arguments: array copy | 8 × 3, float64 | 165.0 | 160.0 | 1.03× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 75,169.0 | 72,179.5 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 88,089.0 | 84,382.5 | 1.04× faster |
| Array method: tolist | 1,024 elements | 16,422.0 | 15,486.0 | 1.06× faster |
| Array method: tolist | 3 elements | 134.2 | 126.5 | 1.06× faster |
| Arguments: asarray copy | 8 × 3, float64 | 170.0 | 160.0 | 1.06× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,450.5 | 65,479.0 | 1.09× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 550.0 | 500.0 | 1.10× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 150.0 | 136.0 | 1.10× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,422.8 | 1,284.6 | 1.11× faster |
| Array method: tobytes | 1,024 elements | 214.5 | 193.6 | 1.11× faster |
| Array method: tobytes | 3 elements | 99.5 | 88.9 | 1.12× faster |
| Arguments: astype copy | 8 × 3, float64 | 180.0 | 160.0 | 1.12× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,216.5 | 51,161.0 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 218.5 | 191.0 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 296.5 | 257.6 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,244.7 | 1,072.8 | 1.16× faster |
| Array method: transpose | 3 elements | 181.5 | 155.0 | 1.17× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 950.0 | 800.0 | 1.19× faster |
| Arguments: astype copy | 512 × 3, float64 | 190.0 | 160.0 | 1.19× faster |
| Array method: transpose | 1,024 elements | 184.0 | 154.0 | 1.19× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 500.0 | 1.20× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,355.0 | 1,100.0 | 1.23× faster |
| Output reuse: sign | 512 × 3, float64 | 1,000.0 | 810.0 | 1.23× faster |
| Output reuse: isfinite | 512 × 3, float64 | 460.0 | 370.0 | 1.24× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 800.0 | 1.25× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 800.0 | 1.25× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 7,700.0 | 1.26× faster |
| Array method: prod | 1,024 elements | 1,691.0 | 1,338.5 | 1.26× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,305.0 | 10,500.0 | 1.27× faster |
| Array method: ravel | 3 elements | 111.6 | 87.0 | 1.28× faster |
| Array method: ravel | 1,024 elements | 112.1 | 87.3 | 1.28× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| in-place power | 1,024 elements | 900.0 | 700.0 | 1.29× faster |
| Output reuse: sqrt | 512 × 3, float64 | 830.0 | 645.0 | 1.29× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,275.0 | 10,285.0 | 1.29× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,410.0 | 10,365.0 | 1.29× faster |
| zeros | 1,024 elements | 214.9 | 165.7 | 1.30× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,400.0 | 7,200.0 | 1.31× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 800.0 | 1.31× faster |
| Arguments: fromiter count | 512 Python integers | 7,895.0 | 5,980.0 | 1.32× faster |
| Array method: reshape | 1,024 elements | 176.4 | 132.8 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 600.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 750.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 450.0 | 1.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,700.0 | 2,000.0 | 1.35× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 700.0 | 1.36× faster |
| Output reuse: degrees | 8 × 3, float64 | 340.0 | 250.0 | 1.36× faster |
| Output reuse: isnan | 512 × 3, float64 | 490.0 | 360.0 | 1.36× faster |
| hypot | 1,024 elements | 4,594.2 | 3,365.3 | 1.37× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,350.0 | 6,800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,600.0 | 1.38× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 760.0 | 550.0 | 1.38× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 650.0 | 1.38× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,250.0 | 900.0 | 1.39× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 390.0 | 280.0 | 1.39× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 750.0 | 1.40× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 750.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,600.0 | 6,850.0 | 1.40× faster |
| minimum | 1,024 elements | 451.5 | 321.9 | 1.40× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,420.3 | 1,012.3 | 1.40× faster |
| random.seed | seed value | 1,340.0 | 951.0 | 1.41× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 2,200.0 | 1.41× faster |
| add | 1,024 elements | 480.6 | 340.6 | 1.41× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 850.0 | 1.41× faster |
| true divide | 1,024 elements | 480.2 | 339.5 | 1.41× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,050.0 | 1.41× faster |
| sign | 1,024 elements | 736.1 | 520.0 | 1.42× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| Output reuse: logical not | 8 × 3, float64 | 340.0 | 240.0 | 1.42× faster |
| Output reuse: divmod | 8 × 3, float64 | 850.0 | 600.0 | 1.42× faster |
| count nonzero | 1,024 elements | 512.5 | 361.0 | 1.42× faster |
| multiply | 1,024 elements | 455.5 | 320.0 | 1.42× faster |
| Arguments: transpose axes | 8 × 3, float64 | 470.0 | 330.0 | 1.42× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 2,100.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| Arguments: fromiter count | 8 Python integers | 600.0 | 420.0 | 1.43× faster |
| Output reuse: isinf | 512 × 3, float64 | 500.0 | 350.0 | 1.43× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,540.0 | 5,270.0 | 1.43× faster |
| subtract | 1,024 elements | 457.9 | 320.0 | 1.43× faster |
| unique | 1,024 elements | 8,737.9 | 6,100.6 | 1.43× faster |
| Arguments: bincount weights | 8 elements | 430.0 | 300.0 | 1.43× faster |
| maximum | 1,024 elements | 483.4 | 337.1 | 1.43× faster |
| divide | 1,024 elements | 491.1 | 342.4 | 1.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 800.0 | 1.44× faster |
| Output reuse: radians | 8 × 3, float64 | 345.0 | 240.0 | 1.44× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,500.0 | 1.44× faster |
| arange | 1,024 elements | 659.5 | 457.3 | 1.44× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 390.0 | 270.0 | 1.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 550.0 | 1.45× faster |
| nvarray | 3 elements | 142.0 | 97.6 | 1.45× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,310.0 | 900.0 | 1.46× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 650.0 | 1.46× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 965.0 | 660.0 | 1.46× faster |
| integer floor divide | 1,024 elements, int64 | 1,269.2 | 865.4 | 1.47× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| Output reuse: signbit | 512 × 3, float64 | 440.0 | 300.0 | 1.47× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,853.5 | 1,945.0 | 1.47× faster |
| fromiter | 1,024 elements | 13,864.0 | 9,449.0 | 1.47× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,640.0 | 2,480.0 | 1.47× faster |
| Output reuse: square | 512 × 3, float64 | 500.0 | 340.0 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,900.0 | 1.47× faster |
| concatenate | 3 elements | 393.5 | 267.0 | 1.47× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,250.0 | 2,200.0 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,300.0 | 1.48× faster |
| empty | 1,024 elements | 166.9 | 112.8 | 1.48× faster |
| operator.floordiv | 1,024 elements | 1,280.8 | 865.3 | 1.48× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 400.0 | 270.0 | 1.48× faster |
| Arguments: transpose axes | 512 × 3, float64 | 460.0 | 310.0 | 1.48× faster |
| divmod | 1,024 elements | 5,246.4 | 3,524.9 | 1.49× faster |
| nvarray | 1,024 elements | 213.8 | 143.5 | 1.49× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 2,550.0 | 1.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,050.0 | 700.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,050.0 | 700.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Output reuse: log1p | 8 × 3, float64 | 420.0 | 280.0 | 1.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,050.0 | 3,365.0 | 1.50× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,425.0 | 1,610.0 | 1.51× faster |
| squeeze | 1 × 3 | 233.5 | 154.5 | 1.51× faster |
| isinf | 1,024 elements | 358.5 | 237.0 | 1.51× faster |
| Arguments: astype dtype | 512 × 3, float64 | 590.0 | 390.0 | 1.51× faster |
| power | 1,024 elements | 6,820.1 | 4,505.2 | 1.51× faster |
| Output reuse: floor | 512 × 3, float64 | 500.0 | 330.0 | 1.52× faster |
| Output reuse: multiply | 512 × 3, float64 | 690.0 | 455.0 | 1.52× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,450.0 | 1.52× faster |
| flip | 3 elements | 351.5 | 231.5 | 1.52× faster |
| isnan | 1,024 elements | 361.5 | 238.0 | 1.52× faster |
| operator.divmod | 1,024 elements | 1,939.3 | 1,276.7 | 1.52× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,800.0 | 2,500.0 | 1.52× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 2,500.0 | 1.52× faster |
| atleast 1d | 3 elements | 206.0 | 135.5 | 1.52× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 745.0 | 490.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 2,300.0 | 1.52× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 2,300.0 | 1.52× faster |
| pow | 1,024 elements | 6,821.4 | 4,478.5 | 1.52× faster |
| atleast 1d | 1,024 elements | 206.0 | 135.0 | 1.53× faster |
| integer divmod | 1,024 elements, int64 | 1,929.2 | 1,264.1 | 1.53× faster |
| random.rand | 1,024 elements | 3,751.5 | 2,458.0 | 1.53× faster |
| iterable | 3 elements | 111.5 | 73.0 | 1.53× faster |
| iterable | 1,024 elements | 111.5 | 73.0 | 1.53× faster |
| float64 | scalar 1,024 | 124.5 | 81.5 | 1.53× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,180.0 | 4,700.0 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,500.0 | 3,600.0 | 1.53× faster |
| flip | 1,024 elements | 351.5 | 230.0 | 1.53× faster |
| concatenate | 1,024 elements | 698.5 | 457.0 | 1.53× faster |
| sqrt | 1,024 elements | 607.4 | 396.1 | 1.53× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 2,150.0 | 1.53× faster |
| Arguments: take clip | 512 × 3, float64 | 1,920.0 | 1,250.0 | 1.54× faster |
| Output reuse: add | 512 × 3, float64 | 700.0 | 455.0 | 1.54× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 3,050.0 | 1.54× faster |
| empty | 3 elements | 138.0 | 89.4 | 1.54× faster |
| integer less equal | 1,024 elements, int64 | 421.4 | 272.7 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 2,200.0 | 1.55× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 850.0 | 550.0 | 1.55× faster |
| float64 | scalar 3 | 124.5 | 80.5 | 1.55× faster |
| integer mod | 1,024 elements, int64 | 1,636.4 | 1,058.0 | 1.55× faster |
| logical xor | 1,024 elements | 924.0 | 596.2 | 1.55× faster |
| zeros | 3 elements | 142.4 | 91.8 | 1.55× faster |
| var | 1,024 elements | 5,550.0 | 3,573.5 | 1.55× faster |
| Array method: reshape | 3 elements | 178.1 | 114.5 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 450.0 | 1.56× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,600.0 | 3,600.0 | 1.56× faster |
| Output reuse: log2 | 8 × 3, float64 | 390.0 | 250.0 | 1.56× faster |
| Output reuse: arctan | 8 × 3, float64 | 390.0 | 250.0 | 1.56× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,040.0 | 3,870.0 | 1.56× faster |
| integer remainder | 1,024 elements, int64 | 1,653.5 | 1,059.0 | 1.56× faster |
| Output reuse: ceil | 512 × 3, float64 | 500.0 | 320.0 | 1.56× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 860.0 | 550.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| sin out | 8 elements | 360.0 | 230.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,040.1 | 3,850.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| sqrt out | 512 elements | 520.0 | 330.0 | 1.58× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,669.1 | 1,059.0 | 1.58× faster |
| Output reuse: arcsin | 8 × 3, float64 | 410.0 | 260.0 | 1.58× faster |
| Arguments: tobytes order | 8 × 3, float64 | 300.0 | 190.0 | 1.58× faster |
| Output reuse: trunc | 512 × 3, float64 | 490.0 | 310.0 | 1.58× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,300.0 | 820.0 | 1.59× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 5,800.0 | 1.59× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 5,800.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 7,600.0 | 1.59× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 860.0 | 540.0 | 1.59× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 860.0 | 540.0 | 1.59× faster |
| Output reuse: abs | 512 × 3, float64 | 510.0 | 320.0 | 1.59× faster |
| var | 3 elements | 4,918.5 | 3,081.0 | 1.60× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,000.0 | 4,380.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,200.0 | 750.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| Output reuse: log | 8 × 3, float64 | 400.0 | 250.0 | 1.60× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,250.0 | 780.0 | 1.60× faster |
| Arguments: take clip | 8 × 3, float64 | 850.0 | 530.0 | 1.60× faster |
| indices | 32 × 32 | 2,365.0 | 1,473.0 | 1.61× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 9,200.0 | 1.61× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,900.0 | 1.61× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,135.0 | 1,945.0 | 1.61× faster |
| Output reuse: rint | 512 × 3, float64 | 500.0 | 310.0 | 1.61× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,615.0 | 9,680.0 | 1.61× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,990.0 | 3,090.0 | 1.61× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 420.0 | 260.0 | 1.62× faster |
| Output reuse: round | 512 × 3, float64 | 1,010.0 | 625.0 | 1.62× faster |
| integer greater | 1,024 elements, int64 | 419.6 | 259.6 | 1.62× faster |
| Arguments: bincount weights | 512 elements | 970.0 | 600.0 | 1.62× faster |
| integer greater equal | 1,024 elements, int64 | 423.2 | 261.7 | 1.62× faster |
| integer equal | 1,024 elements, int64 | 420.9 | 260.1 | 1.62× faster |
| remainder | 3 elements | 281.5 | 173.8 | 1.62× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,800.0 | 1.62× faster |
| Output reuse: subtract | 512 × 3, float64 | 730.0 | 450.0 | 1.62× faster |
| floor divide | 1,024 elements | 4,919.8 | 3,027.6 | 1.62× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,600.0 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| Output reuse: exp | 8 × 3, float64 | 390.0 | 240.0 | 1.62× faster |
| Array method: astype | 1,024 elements | 476.4 | 292.9 | 1.63× faster |
| mod | 1,024 elements | 4,902.3 | 3,010.8 | 1.63× faster |
| remainder | 1,024 elements | 4,883.6 | 2,994.9 | 1.63× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 490.0 | 300.0 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 550.0 | 1.64× faster |
| array | 3 elements | 235.5 | 143.8 | 1.64× faster |
| pow | 3 elements | 275.5 | 168.1 | 1.64× faster |
| power | 3 elements | 275.8 | 168.2 | 1.64× faster |
| Output reuse: expm1 | 8 × 3, float64 | 410.0 | 250.0 | 1.64× faster |
| Array method: copy | 1,024 elements | 324.2 | 197.4 | 1.64× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 625.0 | 380.0 | 1.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 850.0 | 1.65× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,700.0 | 1.65× faster |
| where(condition): 1d | 8 elements | 330.0 | 200.0 | 1.65× faster |
| Arguments: empty like shape | 8 × 3, float64 | 380.0 | 230.0 | 1.65× faster |
| mod | 3 elements | 272.5 | 164.9 | 1.65× faster |
| equal | 1,024 elements | 433.6 | 261.9 | 1.66× faster |
| Array method: copy | 3 elements | 187.7 | 113.2 | 1.66× faster |
| Output reuse: square | 8 × 3, float64 | 340.0 | 205.0 | 1.66× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,650.0 | 2,200.0 | 1.66× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,095.0 | 660.0 | 1.66× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 2,950.0 | 1.66× faster |
| Output reuse: logical not | 512 × 3, float64 | 980.0 | 590.0 | 1.66× faster |
| greater equal | 1,024 elements | 435.8 | 261.5 | 1.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,000.0 | 600.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,100.0 | 1.67× faster |
| less equal | 1,024 elements | 450.2 | 270.0 | 1.67× faster |
| bincount | 3 elements | 241.0 | 144.0 | 1.67× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,390.0 | 830.0 | 1.67× faster |
| Output reuse: maximum | 512 × 3, float64 | 890.0 | 530.0 | 1.68× faster |
| Output reuse: minimum | 512 × 3, float64 | 890.0 | 530.0 | 1.68× faster |
| arctan | 1,024 elements | 3,443.0 | 2,049.0 | 1.68× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,850.0 | 7,050.5 | 1.68× faster |
| prod | 1,024 elements | 2,185.5 | 1,298.0 | 1.68× faster |
| Output reuse: sqrt | 8 × 3, float64 | 320.0 | 190.0 | 1.68× faster |
| Output reuse: rint | 8 × 3, float64 | 320.0 | 190.0 | 1.68× faster |
| Output reuse: invert | 8 × 3, int64 | 320.0 | 190.0 | 1.68× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 5,400.0 | 1.69× faster |
| Arguments: take wrap | 8 × 3, float64 | 860.0 | 510.0 | 1.69× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| integer not equal | 1,024 elements, int64 | 459.2 | 272.1 | 1.69× faster |
| vecdot | 1,024 elements | 836.5 | 495.5 | 1.69× faster |
| where(condition): 2d | 8 × 2 | 490.0 | 290.0 | 1.69× faster |
| arcsin | 1,024 elements | 4,106.5 | 2,427.0 | 1.69× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| Output reuse: trunc | 8 × 3, float64 | 330.0 | 195.0 | 1.69× faster |
| Array method: all | 1,024 elements | 817.6 | 483.0 | 1.69× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 6,200.0 | 1.69× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 6,200.0 | 1.69× faster |
| integer operator.greater equal | 1,024 elements, int64 | 443.7 | 261.7 | 1.70× faster |
| arcsinh | 1,024 elements | 6,906.0 | 4,072.5 | 1.70× faster |
| radians | 3 elements | 241.1 | 142.0 | 1.70× faster |
| take | 1,024 elements | 1,376.5 | 810.5 | 1.70× faster |
| integer operator.greater | 1,024 elements, int64 | 442.9 | 260.7 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,550.0 | 1,500.0 | 1.70× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,700.0 | 1,000.0 | 1.70× faster |
| greater | 1,024 elements | 446.1 | 262.4 | 1.70× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,400.0 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,350.0 | 1.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,750.0 | 2,200.0 | 1.70× faster |
| integer less | 1,024 elements, int64 | 443.7 | 260.1 | 1.71× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,950.0 | 2,900.0 | 1.71× faster |
| Output reuse: negative | 512 × 3, float64 | 530.0 | 310.0 | 1.71× faster |
| Output reuse: divide | 512 × 3, float64 | 770.0 | 450.0 | 1.71× faster |
| Output reuse: log | 512 × 3, float64 | 5,310.0 | 3,100.0 | 1.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 2,450.0 | 1.71× faster |
| multiply | 3 elements | 259.4 | 151.2 | 1.72× faster |
| Array method: flatten | 1,024 elements | 338.0 | 197.0 | 1.72× faster |
| integer operator.less equal | 1,024 elements, int64 | 446.8 | 259.9 | 1.72× faster |
| fmin | 1,024 elements | 451.5 | 262.5 | 1.72× faster |
| integer operator.less | 1,024 elements, int64 | 471.9 | 274.3 | 1.72× faster |
| integer operator.equal | 1,024 elements, int64 | 448.6 | 260.6 | 1.72× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,320.0 | 3,090.0 | 1.72× faster |
| Output reuse: sinh | 8 × 3, float64 | 465.0 | 270.0 | 1.72× faster |
| Output reuse: concatenate | 8 × 3, float64 | 620.0 | 360.0 | 1.72× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,620.0 | 940.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,450.0 | 2,000.0 | 1.72× faster |
| subtract | 3 elements | 260.9 | 151.0 | 1.73× faster |
| degrees | 3 elements | 236.3 | 136.6 | 1.73× faster |
| around.decimals | 1,024 elements | 2,174.5 | 1,256.5 | 1.73× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,200.0 | 3,000.0 | 1.73× faster |
| Output reuse: take | 8 × 3, float64 | 1,145.0 | 660.0 | 1.73× faster |
| fmax | 1,024 elements | 455.5 | 262.5 | 1.74× faster |
| deg2rad | 3 elements | 235.3 | 135.6 | 1.74× faster |
| add | 3 elements | 275.1 | 158.4 | 1.74× faster |
| Output reuse: negative | 8 × 3, float64 | 330.0 | 190.0 | 1.74× faster |
| Output reuse: positive | 8 × 3, float64 | 330.0 | 190.0 | 1.74× faster |
| Output reuse: floor | 8 × 3, float64 | 330.0 | 190.0 | 1.74× faster |
| log | 1,024 elements | 3,655.0 | 2,104.0 | 1.74× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,350.5 | 1.74× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 2,300.0 | 1.74× faster |
| copysign | 3 elements | 257.5 | 148.0 | 1.74× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,230.0 | 3,575.0 | 1.74× faster |
| rad2deg | 3 elements | 239.4 | 137.2 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| bitwise xor | 1,024 elements | 512.7 | 291.8 | 1.76× faster |
| Array protocol: unpickle | 3 int64 elements | 2,743.8 | 1,559.1 | 1.76× faster |
| Output reuse: log10 | 8 × 3, float64 | 440.0 | 250.0 | 1.76× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,570.0 | 6,000.0 | 1.76× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 2,100.0 | 1.76× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,100.0 | 1.76× faster |
| fmin | 3 elements | 267.0 | 151.5 | 1.76× faster |
| Output reuse: abs | 8 × 3, float64 | 335.0 | 190.0 | 1.76× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,650.0 | 1,500.0 | 1.77× faster |
| bitwise and | 1,024 elements | 511.4 | 289.1 | 1.77× faster |
| log2 | 1,024 elements | 3,665.5 | 2,069.5 | 1.77× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 2,200.0 | 1.77× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,700.0 | 6,600.0 | 1.77× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 3,100.0 | 1.77× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 550.0 | 310.0 | 1.77× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,940.0 | 4,470.0 | 1.78× faster |
| isfinite | 1,024 elements | 355.5 | 200.0 | 1.78× faster |
| sqrt out | 8 elements | 320.0 | 180.0 | 1.78× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 900.0 | 1.78× faster |
| left shift | 1,024 elements | 529.9 | 297.4 | 1.78× faster |
| Output reuse: cos | 8 × 3, float64 | 410.0 | 230.0 | 1.78× faster |
| Output reuse: tan | 8 × 3, float64 | 410.0 | 230.0 | 1.78× faster |
| round.decimals | 1,024 elements | 2,219.5 | 1,245.0 | 1.78× faster |
| not equal | 1,024 elements | 462.6 | 259.2 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,750.0 | 2,100.0 | 1.79× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 508.9 | 284.5 | 1.79× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,040.0 | 1,140.0 | 1.79× faster |
| Output reuse: sign | 8 × 3, float64 | 340.0 | 190.0 | 1.79× faster |
| frombuffer.writable | 3 elements | 184.5 | 103.0 | 1.79× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,450.0 | 1.79× faster |
| signbit | 1,024 elements | 334.5 | 186.5 | 1.79× faster |
| bitwise or | 1,024 elements | 512.7 | 285.8 | 1.79× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 610.0 | 340.0 | 1.79× faster |
| trunc | 3 elements | 241.0 | 134.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| Array method: flatten | 3 elements | 194.4 | 107.8 | 1.80× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 514.0 | 285.0 | 1.80× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,550.0 | 1.81× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 560.0 | 310.0 | 1.81× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 2,100.0 | 1.81× faster |
| right shift | 1,024 elements | 564.8 | 312.0 | 1.81× faster |
| fabs | 3 elements | 239.0 | 132.0 | 1.81× faster |
| Output reuse: signbit | 8 × 3, float64 | 335.0 | 185.0 | 1.81× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,736.7 | 2,615.3 | 1.81× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,300.0 | 1.81× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,300.0 | 1.81× faster |
| operator.xor | 1,024 elements | 513.8 | 283.5 | 1.81× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,600.0 | 1.81× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,450.0 | 1,350.0 | 1.81× faster |
| integer multiply | 1,024 elements, int64 | 672.5 | 370.2 | 1.82× faster |
| fmin.different | 1,024 elements | 423.5 | 232.5 | 1.82× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 565.0 | 310.0 | 1.82× faster |
| frombuffer.writable | 1,024 elements | 186.0 | 102.0 | 1.82× faster |
| logical xor | 3 elements | 267.2 | 146.5 | 1.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,200.0 | 2,300.0 | 1.83× faster |
| Output reuse: arccos | 8 × 3, float64 | 420.0 | 230.0 | 1.83× faster |
| square | 1,024 elements | 393.0 | 215.0 | 1.83× faster |
| Output reuse: equal | 512 × 3, float64 | 640.0 | 350.0 | 1.83× faster |
| Output reuse: greater equal | 512 × 3, float64 | 640.0 | 350.0 | 1.83× faster |
| Arguments: empty like shape | 512 × 3, float64 | 430.0 | 235.0 | 1.83× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,300.0 | 1.83× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,300.0 | 1.83× faster |
| fmax | 3 elements | 270.0 | 147.5 | 1.83× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,850.0 | 2,100.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: ceil | 8 × 3, float64 | 330.0 | 180.0 | 1.83× faster |
| Output reuse: less | 512 × 3, float64 | 660.0 | 360.0 | 1.83× faster |
| Output reuse: greater | 512 × 3, float64 | 660.0 | 360.0 | 1.83× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 670.0 | 365.0 | 1.84× faster |
| ndim | 3 elements | 160.0 | 87.0 | 1.84× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,250.0 | 1.84× faster |
| Output reuse: isinf | 8 × 3, float64 | 350.0 | 190.0 | 1.84× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,060.0 | 15,220.0 | 1.84× faster |
| operator.left shift | 1,024 elements | 557.3 | 302.2 | 1.84× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 650.0 | 1.85× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 960.0 | 520.0 | 1.85× faster |
| Output reuse: tan | 512 × 3, float64 | 5,845.0 | 3,160.0 | 1.85× faster |
| integer subtract | 1,024 elements, int64 | 517.3 | 279.2 | 1.85× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,500.0 | 6,200.0 | 1.85× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 230.8 | 124.4 | 1.86× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| Output reuse: less equal | 512 × 3, float64 | 650.0 | 350.0 | 1.86× faster |
| logical or | 1,024 elements | 772.6 | 416.0 | 1.86× faster |
| fromiter | 3 elements | 444.0 | 239.0 | 1.86× faster |
| ndim | 1,024 elements | 161.0 | 86.5 | 1.86× faster |
| Arguments: astype dtype | 8 × 3, float64 | 270.0 | 145.0 | 1.86× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,550.0 | 6,200.0 | 1.86× faster |
| floor divide | 3 elements | 274.7 | 147.4 | 1.86× faster |
| integer operator.subtract | 1,024 elements, int64 | 518.5 | 278.2 | 1.86× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,100.0 | 5,950.0 | 1.87× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 6,100.0 | 1.87× faster |
| less | 1,024 elements | 524.4 | 279.9 | 1.87× faster |
| integer operator.not equal | 1,024 elements, int64 | 512.0 | 273.1 | 1.87× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| square | 3 elements | 240.0 | 128.0 | 1.88× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,100.0 | 5,900.0 | 1.88× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,700.0 | 1.88× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 640.0 | 340.0 | 1.88× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 6,100.0 | 1.89× faster |
| operator.right shift | 1,024 elements | 592.5 | 314.1 | 1.89× faster |
| logical and | 1,024 elements | 789.2 | 418.1 | 1.89× faster |
| Output reuse: isnan | 8 × 3, float64 | 340.0 | 180.0 | 1.89× faster |
| Output reuse: clip | 512 × 3, float64 | 1,870.0 | 990.0 | 1.89× faster |
| integer operator.multiply | 1,024 elements, int64 | 699.7 | 370.1 | 1.89× faster |
| unique: return counts | 512 elements | 7,475.0 | 3,950.0 | 1.89× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,600.0 | 5,600.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| random.uniform | 1,024 elements | 4,731.0 | 2,492.0 | 1.90× faster |
| trunc | 1,024 elements | 393.5 | 207.0 | 1.90× faster |
| integer maximum | 1,024 elements, int64 | 459.5 | 241.5 | 1.90× faster |
| atleast 2d | 1,024 elements | 381.5 | 200.5 | 1.90× faster |
| arcsinh | 3 elements | 260.0 | 136.5 | 1.90× faster |
| atleast 2d | 3 elements | 384.0 | 201.5 | 1.91× faster |
| Output reuse: sin | 8 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,700.0 | 5,600.0 | 1.91× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,350.0 | 2,800.0 | 1.91× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,360.0 | 1,235.0 | 1.91× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,350.0 | 5,400.0 | 1.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,150.0 | 600.0 | 1.92× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,135.0 | 15,180.0 | 1.92× faster |
| sinh | 3 elements | 253.5 | 132.0 | 1.92× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,150.0 | 5,800.0 | 1.92× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,300.0 | 1.92× faster |
| floor | 1,024 elements | 398.0 | 206.7 | 1.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 2,700.0 | 1.93× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.0 | 5,400.0 | 1.93× faster |
| bincount | 1,024 elements | 1,250.5 | 648.5 | 1.93× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,200.0 | 5,800.0 | 1.93× faster |
| operator.divmod | 3 elements | 611.3 | 316.2 | 1.93× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| Output reuse: exp | 512 × 3, float64 | 4,640.0 | 2,400.0 | 1.93× faster |
| ceil | 1,024 elements | 400.5 | 207.1 | 1.93× faster |
| Output reuse: fmax | 512 × 3, float64 | 890.0 | 460.0 | 1.93× faster |
| Output reuse: fmin | 512 × 3, float64 | 890.0 | 460.0 | 1.93× faster |
| integer divmod | 3 elements, int64 | 577.5 | 298.2 | 1.94× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 1,600.0 | 1.94× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 950.0 | 490.0 | 1.94× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 950.0 | 490.0 | 1.94× faster |
| integer minimum | 1,024 elements, int64 | 479.4 | 247.2 | 1.94× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,280.0 | 660.0 | 1.94× faster |
| 2D vector component-wise multiplication | pre-existing rows | 306.0 | 157.7 | 1.94× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,150.0 | 7,800.0 | 1.94× faster |
| Output reuse: isfinite | 8 × 3, float64 | 350.0 | 180.0 | 1.94× faster |
| Output reuse: fabs | 8 × 3, float64 | 350.0 | 180.0 | 1.94× faster |
| Output reuse: not equal | 512 × 3, float64 | 700.0 | 360.0 | 1.94× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,900.0 | 5,600.0 | 1.95× faster |
| normalize | 1,024 elements | 1,886.7 | 966.8 | 1.95× faster |
| 3D vector component-wise multiplication | pre-existing rows | 303.1 | 155.3 | 1.95× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,300.0 | 2,200.0 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,350.0 | 1,200.0 | 1.96× faster |
| 2D vector addition | pre-existing rows | 309.1 | 157.8 | 1.96× faster |
| arctan2 | 3 elements | 280.0 | 142.8 | 1.96× faster |
| empty like | 3 elements | 211.0 | 107.5 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 2,700.0 | 1.96× faster |
| 3D vector addition | pre-existing rows | 302.8 | 154.2 | 1.96× faster |
| rint | 3 elements | 235.0 | 119.5 | 1.97× faster |
| Output reuse: floor divide | 8 × 3, float64 | 590.0 | 300.0 | 1.97× faster |
| logical not | 1,024 elements | 730.3 | 371.2 | 1.97× faster |
| Output reuse: invert | 512 × 3, int64 | 610.0 | 310.0 | 1.97× faster |
| divide | 3 elements | 267.7 | 135.7 | 1.97× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,360.0 | 3,730.0 | 1.97× faster |
| integer pow | 1,024 elements, int64 | 1,520.1 | 769.8 | 1.97× faster |
| rint | 1,024 elements | 403.0 | 204.0 | 1.98× faster |
| true divide | 3 elements | 254.3 | 128.7 | 1.98× faster |
| integer power | 1,024 elements, int64 | 1,522.0 | 769.7 | 1.98× faster |
| log1p | 1,024 elements | 4,988.5 | 2,520.0 | 1.98× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,900.0 | 5,500.0 | 1.98× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 5,600.0 | 1.98× faster |
| exp | 1,024 elements | 3,200.5 | 1,614.0 | 1.98× faster |
| logical or | 3 elements | 264.4 | 133.2 | 1.98× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,510.0 | 760.0 | 1.99× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,610.0 | 810.0 | 1.99× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,870.0 | 940.0 | 1.99× faster |
| integer operator.power | 1,024 elements, int64 | 1,535.2 | 771.1 | 1.99× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,350.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,350.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 450.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Output reuse: remainder | 8 × 3, float64 | 580.0 | 290.0 | 2.00× faster |
| Output reuse: left shift | 8 × 3, int64 | 560.0 | 280.0 | 2.00× faster |
| Output reuse: right shift | 8 × 3, int64 | 560.0 | 280.0 | 2.00× faster |
| log10 | 3 elements | 246.0 | 123.0 | 2.00× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 32,115.0 | 16,020.0 | 2.00× faster |
| Output reuse: power | 512 × 3, float64 | 10,170.0 | 5,070.0 | 2.01× faster |
| 3D vector subtraction | pre-existing rows | 301.2 | 150.1 | 2.01× faster |
| integer divide | 1,024 elements, int64 | 1,334.4 | 664.0 | 2.01× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,500.0 | 6,200.0 | 2.02× faster |
| 2D vector subtraction | pre-existing rows | 299.6 | 148.6 | 2.02× faster |
| arcsin | 3 elements | 244.0 | 120.5 | 2.02× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,150.0 | 5,500.0 | 2.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 10,200.0 | 2.03× faster |
| log1p | 3 elements | 249.0 | 122.5 | 2.03× faster |
| signbit | 3 elements | 240.0 | 118.0 | 2.03× faster |
| exp | 3 elements | 237.0 | 116.5 | 2.03× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,400.0 | 2.04× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,400.0 | 2.04× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,400.0 | 2.04× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,200.0 | 5,500.0 | 2.04× faster |
| log | 3 elements | 237.5 | 116.5 | 2.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,700.0 | 2,300.0 | 2.04× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,500.0 | 2,200.0 | 2.05× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 450.0 | 220.0 | 2.05× faster |
| arctan | 3 elements | 240.5 | 117.5 | 2.05× faster |
| equal | 3 elements | 269.2 | 131.5 | 2.05× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,165.0 | 15,190.0 | 2.05× faster |
| expm1 | 3 elements | 248.0 | 120.5 | 2.06× faster |
| Output reuse: take | 512 × 3, float64 | 2,080.0 | 1,010.0 | 2.06× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,300.0 | 1,600.0 | 2.06× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,296.1 | 627.9 | 2.06× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| expm1 | 1,024 elements | 3,855.5 | 1,865.0 | 2.07× faster |
| linalg.norm | 1,024 elements | 1,225.6 | 592.8 | 2.07× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,200.0 | 5,900.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| Output reuse: left shift | 512 × 3, int64 | 850.0 | 410.0 | 2.07× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,350.0 | 2.07× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| where(condition): 1d | 512 elements | 1,165.0 | 560.0 | 2.08× faster |
| integer add | 1,024 elements, int64 | 513.8 | 246.9 | 2.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 2,400.0 | 2.08× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,750.0 | 1,800.0 | 2.08× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,300.0 | 5,900.0 | 2.08× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,105.0 | 530.0 | 2.08× faster |
| log2 | 3 elements | 243.0 | 116.5 | 2.09× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,900.0 | 5,700.0 | 2.09× faster |
| integer floor divide | 3 elements, int64 | 260.7 | 124.8 | 2.09× faster |
| isinf | 3 elements | 245.5 | 117.5 | 2.09× faster |
| Array method: max | 1,024 elements | 492.2 | 235.3 | 2.09× faster |
| Array method: astype | 3 elements | 238.1 | 113.7 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,400.0 | 2,100.0 | 2.10× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 378.5 | 180.5 | 2.10× faster |
| Output reuse: right shift | 512 × 3, int64 | 860.0 | 410.0 | 2.10× faster |
| isnan | 3 elements | 246.0 | 117.0 | 2.10× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 5,750.0 | 2.10× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,000.0 | 5,700.0 | 2.11× faster |
| copy | 1,024 elements | 473.0 | 224.5 | 2.11× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 2,800.0 | 2.11× faster |
| tan | 1,024 elements | 4,441.8 | 2,107.2 | 2.11× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,500.0 | 6,400.0 | 2.11× faster |
| isfinite | 3 elements | 247.5 | 117.0 | 2.12× faster |
| negative | 1,024 elements | 398.7 | 188.3 | 2.12× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,800.0 | 5,100.0 | 2.12× faster |
| integer true divide | 1,024 elements, int64 | 1,336.7 | 630.7 | 2.12× faster |
| Array protocol: pickle | 3 int64 elements | 4,237.1 | 1,996.5 | 2.12× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,900.0 | 5,600.0 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 850.0 | 400.0 | 2.12× faster |
| abs | 1,024 elements | 415.0 | 195.2 | 2.13× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| diagonal | 1 × 3 | 531.0 | 248.5 | 2.14× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,450.0 | 2.14× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,000.0 | 2.14× faster |
| diagonal | 32 × 32 | 533.5 | 249.0 | 2.14× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| Array method: min | 1,024 elements | 495.2 | 230.7 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,350.0 | 2.15× faster |
| column stack | 1,024 elements | 1,671.5 | 778.0 | 2.15× faster |
| logical and | 3 elements | 273.6 | 127.3 | 2.15× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,870.0 | 2,730.0 | 2.15× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,400.0 | 650.0 | 2.15× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,900.0 | 3,200.0 | 2.16× faster |
| size | 3 elements | 198.5 | 92.0 | 2.16× faster |
| minimum | 3 elements | 263.7 | 122.1 | 2.16× faster |
| Arguments: tobytes order | 512 × 3, float64 | 800.0 | 370.0 | 2.16× faster |
| integer less equal | 3 elements, int64 | 259.5 | 120.0 | 2.16× faster |
| integer less | 3 elements, int64 | 277.4 | 128.1 | 2.17× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| fmin.different | 3 elements | 240.5 | 111.0 | 2.17× faster |
| frombuffer | 3 elements | 220.0 | 101.5 | 2.17× faster |
| isscalar | 3 elements | 534.5 | 246.5 | 2.17× faster |
| size | 1,024 elements | 198.5 | 91.5 | 2.17× faster |
| isscalar | 1,024 elements | 541.5 | 249.0 | 2.17× faster |
| integer negative | 1,024 elements, int64 | 428.2 | 196.9 | 2.17× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 435.0 | 200.0 | 2.17× faster |
| copy | 3 elements | 303.5 | 139.5 | 2.18× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,700.0 | 2.18× faster |
| integer equal | 3 elements, int64 | 262.5 | 120.6 | 2.18× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 550.0 | 2.18× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 480.0 | 220.0 | 2.18× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| maximum | 3 elements | 263.6 | 120.3 | 2.19× faster |
| bitwise and | 3 elements | 263.2 | 119.9 | 2.20× faster |
| frombuffer | 1,024 elements | 221.0 | 100.5 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| integer power | 3 elements, int64 | 259.4 | 117.8 | 2.20× faster |
| integer operator.add | 1,024 elements, int64 | 513.2 | 232.9 | 2.20× faster |
| integer pow | 3 elements, int64 | 259.9 | 117.9 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 4,400.0 | 2.20× faster |
| squeeze | 1 × 16 × 64 | 235.0 | 106.5 | 2.21× faster |
| ceil | 3 elements | 248.6 | 112.6 | 2.21× faster |
| integer not equal | 3 elements, int64 | 264.5 | 119.8 | 2.21× faster |
| hypot | 3 elements | 281.4 | 127.2 | 2.21× faster |
| greater | 3 elements | 279.6 | 126.3 | 2.21× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| not equal | 3 elements | 266.1 | 120.1 | 2.22× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,200.0 | 5,500.0 | 2.22× faster |
| less equal | 3 elements | 281.7 | 126.9 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,000.0 | 4,500.0 | 2.22× faster |
| greater equal | 3 elements | 269.7 | 121.2 | 2.23× faster |
| less | 3 elements | 269.7 | 121.2 | 2.23× faster |
| absolute | 1,024 elements | 419.7 | 188.5 | 2.23× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 490.0 | 220.0 | 2.23× faster |
| Output reuse: subtract | 8 × 3, float64 | 490.0 | 220.0 | 2.23× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,070.0 | 480.0 | 2.23× faster |
| integer multiply | 3 elements, int64 | 268.4 | 120.4 | 2.23× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| integer subtract | 3 elements, int64 | 261.4 | 117.1 | 2.23× faster |
| empty like | 1,024 elements | 238.0 | 106.5 | 2.23× faster |
| 3D vector component-wise division | pre-existing rows | 282.6 | 126.3 | 2.24× faster |
| floor | 3 elements | 239.8 | 107.1 | 2.24× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,700.0 | 1,650.0 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 9,400.0 | 2.24× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,190.0 | 530.0 | 2.25× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,350.0 | 5,500.0 | 2.25× faster |
| integer operator.negative | 1,024 elements, int64 | 413.7 | 184.2 | 2.25× faster |
| sin | 3 elements | 240.9 | 107.1 | 2.25× faster |
| interp.periodic | 1,024 elements | 24,961.5 | 11,095.5 | 2.25× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 5,200.0 | 2.25× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 800.0 | 2.25× faster |
| right shift | 3 elements | 265.0 | 117.6 | 2.25× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 2,300.0 | 2.26× faster |
| bitwise xor | 3 elements | 267.0 | 117.9 | 2.26× faster |
| bitwise or | 3 elements | 271.2 | 119.6 | 2.27× faster |
| arccos | 3 elements | 241.0 | 106.2 | 2.27× faster |
| integer greater | 3 elements, int64 | 272.1 | 119.8 | 2.27× faster |
| Output reuse: multiply | 8 × 3, float64 | 500.0 | 220.0 | 2.27× faster |
| Output reuse: divide | 8 × 3, float64 | 500.0 | 220.0 | 2.27× faster |
| Output reuse: power | 8 × 3, float64 | 660.0 | 290.0 | 2.28× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,450.0 | 5,900.0 | 2.28× faster |
| Output reuse: stack | 512 × 3, float64 | 4,860.0 | 2,130.0 | 2.28× faster |
| tan | 3 elements | 239.8 | 105.0 | 2.28× faster |
| integer minimum | 3 elements, int64 | 261.6 | 114.5 | 2.28× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,800.0 | 2,100.0 | 2.29× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,050.0 | 2.29× faster |
| Output reuse: cos | 512 × 3, float64 | 5,560.0 | 2,430.0 | 2.29× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,900.0 | 5,200.0 | 2.29× faster |
| arange | 3 elements | 341.9 | 149.1 | 2.29× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,100.0 | 4,400.0 | 2.30× faster |
| Output reuse: add | 8 × 3, float64 | 505.0 | 220.0 | 2.30× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,150.0 | 500.0 | 2.30× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,820.0 | 1,225.0 | 2.30× faster |
| integer remainder | 3 elements, int64 | 261.6 | 113.6 | 2.30× faster |
| integer greater equal | 3 elements, int64 | 277.3 | 120.4 | 2.30× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| integer add | 3 elements, int64 | 259.2 | 112.3 | 2.31× faster |
| cos | 3 elements | 242.9 | 105.2 | 2.31× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,600.0 | 2.31× faster |
| searchsorted | 1,024 elements | 9,402.0 | 4,058.5 | 2.32× faster |
| invert | 3 elements | 241.6 | 104.2 | 2.32× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,900.0 | 1,250.0 | 2.32× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,610.0 | 3,280.0 | 2.32× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,750.0 | 4,200.0 | 2.32× faster |
| Output reuse: vecdot | 8 × 3, float64 | 720.0 | 310.0 | 2.32× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 790.0 | 340.0 | 2.32× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 8,300.0 | 2.33× faster |
| integer mod | 3 elements, int64 | 263.5 | 113.2 | 2.33× faster |
| bitwise invert | 3 elements | 233.2 | 100.1 | 2.33× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,070.0 | 4,750.0 | 2.33× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,000.0 | 3,000.0 | 2.33× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 2,100.0 | 2.33× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 2,100.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,050.0 | 450.0 | 2.33× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,400.0 | 600.0 | 2.33× faster |
| integer negative | 3 elements, int64 | 233.8 | 99.9 | 2.34× faster |
| copysign | 1,024 elements | 708.0 | 302.5 | 2.34× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,200.0 | 5,200.0 | 2.35× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,620.0 | 690.0 | 2.35× faster |
| operator.floordiv | 3 elements | 283.5 | 120.7 | 2.35× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,350.0 | 1,000.0 | 2.35× faster |
| logical not | 3 elements | 236.7 | 100.6 | 2.35× faster |
| positive | 3 elements | 246.7 | 104.8 | 2.35× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,470.0 | 2,740.0 | 2.36× faster |
| operator.right shift | 3 elements | 291.8 | 123.5 | 2.36× faster |
| integer operator.less | 3 elements, int64 | 282.6 | 119.6 | 2.36× faster |
| left shift | 3 elements | 279.0 | 118.0 | 2.36× faster |
| integer absolute | 3 elements, int64 | 241.6 | 102.0 | 2.37× faster |
| Output reuse: hypot | 8 × 3, float64 | 570.0 | 240.0 | 2.38× faster |
| 2D vector component-wise division | pre-existing rows | 294.3 | 123.7 | 2.38× faster |
| Output reuse: maximum | 8 × 3, float64 | 500.0 | 210.0 | 2.38× faster |
| Output reuse: minimum | 8 × 3, float64 | 500.0 | 210.0 | 2.38× faster |
| Output reuse: fmax | 8 × 3, float64 | 500.0 | 210.0 | 2.38× faster |
| Output reuse: fmin | 8 × 3, float64 | 500.0 | 210.0 | 2.38× faster |
| integer operator.greater equal | 3 elements, int64 | 284.4 | 119.4 | 2.38× faster |
| integer operator.less equal | 3 elements, int64 | 284.6 | 119.4 | 2.38× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,670.0 | 700.0 | 2.39× faster |
| integer operator.power | 3 elements, int64 | 283.6 | 118.8 | 2.39× faster |
| bitwise not | 3 elements | 237.2 | 99.3 | 2.39× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,150.0 | 900.0 | 2.39× faster |
| integer positive | 3 elements, int64 | 255.6 | 106.8 | 2.39× faster |
| integer operator.greater | 3 elements, int64 | 284.9 | 118.9 | 2.40× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| Output reuse: less | 8 × 3, float64 | 480.0 | 200.0 | 2.40× faster |
| Output reuse: greater | 8 × 3, float64 | 480.0 | 200.0 | 2.40× faster |
| integer maximum | 3 elements, int64 | 261.0 | 108.5 | 2.41× faster |
| sign | 3 elements | 252.9 | 105.0 | 2.41× faster |
| log10 | 1,024 elements | 5,266.5 | 2,185.5 | 2.41× faster |
| arccos | 1,024 elements | 4,384.1 | 1,818.0 | 2.41× faster |
| Array method: any | 3 elements | 735.5 | 304.5 | 2.42× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 950.0 | 2.42× faster |
| Output reuse: round | 8 × 3, float64 | 800.0 | 330.0 | 2.42× faster |
| integer operator.not equal | 3 elements, int64 | 288.7 | 119.0 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| Output reuse: copysign | 8 × 3, float64 | 510.0 | 210.0 | 2.43× faster |
| integer operator.bitwise or | 3 elements, int64 | 288.3 | 118.4 | 2.43× faster |
| integer operator.equal | 3 elements, int64 | 290.4 | 119.2 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 2,500.0 | 2.44× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 2,500.0 | 2.44× faster |
| vstack | 1,024 elements | 1,611.0 | 660.0 | 2.44× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,150.0 | 470.0 | 2.45× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 7,800.0 | 2.45× faster |
| Output reuse: greater equal | 8 × 3, float64 | 490.0 | 200.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| sqrt | 3 elements | 229.8 | 93.5 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,100.0 | 4,100.0 | 2.46× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,450.0 | 1,400.0 | 2.46× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,935.0 | 3,210.0 | 2.47× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,350.0 | 950.0 | 2.47× faster |
| integer operator.bitwise and | 3 elements, int64 | 293.1 | 118.4 | 2.48× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 6,500.0 | 2.48× faster |
| integer positive | 1,024 elements, int64 | 487.1 | 196.5 | 2.48× faster |
| operator.left shift | 3 elements | 292.9 | 118.0 | 2.48× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,110.0 | 850.0 | 2.48× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,450.0 | 2.48× faster |
| integer abs | 1,024 elements, int64 | 463.2 | 186.3 | 2.49× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,170.0 | 470.0 | 2.49× faster |
| Arguments: unique equal nan | 512 elements | 7,160.0 | 2,870.0 | 2.49× faster |
| integer abs | 3 elements, int64 | 240.8 | 96.5 | 2.50× faster |
| operator.xor | 3 elements | 307.0 | 122.9 | 2.50× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,610.0 | 1,445.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,000.0 | 2,000.0 | 2.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,750.0 | 1,100.0 | 2.50× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,500.0 | 5,000.0 | 2.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,750.0 | 700.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| Arguments: reshape copy | 8 × 3, float64 | 850.0 | 340.0 | 2.50× faster |
| integer operator.remainder | 3 elements, int64 | 285.7 | 113.3 | 2.52× faster |
| result type | 1,024 elements | 173.8 | 68.9 | 2.52× faster |
| bool | scalar 3 | 185.5 | 73.5 | 2.52× faster |
| repeat | 1,024 elements | 1,879.5 | 744.5 | 2.52× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,550.0 | 1,010.0 | 2.52× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,100.0 | 4,000.0 | 2.52× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,800.0 | 1,900.0 | 2.53× faster |
| Output reuse: less equal | 8 × 3, float64 | 480.0 | 190.0 | 2.53× faster |
| bool | scalar 1,024 | 186.0 | 73.5 | 2.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,050.0 | 1,600.0 | 2.53× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,100.0 | 2.55× faster |
| integer operator.multiply | 3 elements, int64 | 291.9 | 114.6 | 2.55× faster |
| Output reuse: not equal | 8 × 3, float64 | 510.0 | 200.0 | 2.55× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,500.0 | 4,900.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,630.0 | 1,420.0 | 2.56× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,190.0 | 465.0 | 2.56× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,250.0 | 2.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,100.0 | 1,600.0 | 2.56× faster |
| where(condition): 2d | 512 × 2 | 4,105.0 | 1,600.0 | 2.57× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,750.0 | 3,800.0 | 2.57× faster |
| Arguments: index range | 512 × 3, float64 | 17,115.0 | 6,670.0 | 2.57× faster |
| integer operator.invert | 3 elements, int64 | 250.7 | 97.7 | 2.57× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,200.0 | 4,750.0 | 2.57× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,005.0 | 780.0 | 2.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 3D vector absolute value | pre-existing rows | 247.8 | 96.1 | 2.58× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.0 | 3,800.0 | 2.58× faster |
| absolute | 3 elements | 238.9 | 92.6 | 2.58× faster |
| result type | 3 elements | 177.6 | 68.7 | 2.59× faster |
| negative | 3 elements | 245.3 | 94.8 | 2.59× faster |
| array equiv | 1,024 elements | 1,237.5 | 478.0 | 2.59× faster |
| integer operator.add | 3 elements, int64 | 291.6 | 112.5 | 2.59× faster |
| integer operator.invert | 1,024 elements, int64 | 505.3 | 194.8 | 2.59× faster |
| invert | 1,024 elements | 489.7 | 188.6 | 2.60× faster |
| 2D vector absolute value | pre-existing rows | 247.1 | 95.1 | 2.60× faster |
| 2D vector unary plus | pre-existing rows | 252.6 | 97.2 | 2.60× faster |
| integer operator.positive | 3 elements, int64 | 252.8 | 97.2 | 2.60× faster |
| bitwise invert | 1,024 elements | 471.3 | 180.9 | 2.61× faster |
| integer operator.negative | 3 elements, int64 | 257.5 | 98.8 | 2.61× faster |
| unravel index | 3 elements | 506.0 | 193.5 | 2.61× faster |
| integer operator.subtract | 3 elements, int64 | 292.4 | 111.8 | 2.62× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 650.0 | 2.62× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,300.0 | 4,700.0 | 2.62× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 4,050.0 | 2.62× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 4,050.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 3D vector unary plus | pre-existing rows | 258.8 | 98.2 | 2.64× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| shape | 3 elements | 182.0 | 69.0 | 2.64× faster |
| diag | 32 elements | 988.0 | 374.5 | 2.64× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,240.0 | 470.0 | 2.64× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,850.0 | 700.0 | 2.64× faster |
| integer absolute | 1,024 elements, int64 | 492.5 | 186.3 | 2.64× faster |
| integer operator.positive | 1,024 elements, int64 | 493.6 | 186.7 | 2.64× faster |
| bitwise not | 1,024 elements | 476.7 | 180.3 | 2.64× faster |
| shape | 1,024 elements | 182.5 | 69.0 | 2.64× faster |
| sinh | 1,024 elements | 6,489.5 | 2,450.0 | 2.65× faster |
| nonzero | 3 elements | 412.5 | 155.0 | 2.66× faster |
| cos | 1,024 elements | 4,310.5 | 1,618.9 | 2.66× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| integer operator.absolute | 3 elements, int64 | 263.0 | 98.5 | 2.67× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,270.0 | 850.0 | 2.67× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,500.0 | 4,300.0 | 2.67× faster |
| round.decimals | 3 elements | 1,587.5 | 591.5 | 2.68× faster |
| Output reuse: equal | 8 × 3, float64 | 510.0 | 190.0 | 2.68× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,350.0 | 4,600.0 | 2.68× faster |
| around.decimals | 3 elements | 1,590.0 | 592.0 | 2.69× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,150.0 | 800.0 | 2.69× faster |
| Array method: min | 3 elements | 414.8 | 154.2 | 2.69× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,260.0 | 840.0 | 2.69× faster |
| array equal | 1,024 elements | 1,086.0 | 403.5 | 2.69× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,200.0 | 2,300.0 | 2.70× faster |
| column stack | 3 elements | 1,136.0 | 421.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| full | 1,024 elements | 717.0 | 265.0 | 2.71× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,600.0 | 1,700.0 | 2.71× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,980.0 | 1,470.0 | 2.71× faster |
| abs | 3 elements | 253.4 | 93.4 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,790.0 | 3,600.0 | 2.72× faster |
| integer operator.absolute | 1,024 elements, int64 | 518.8 | 190.7 | 2.72× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,450.0 | 900.0 | 2.72× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,370.0 | 870.0 | 2.72× faster |
| Output reuse: sin | 512 × 3, float64 | 5,890.0 | 2,160.0 | 2.73× faster |
| Array method: prod | 3 elements | 474.5 | 174.0 | 2.73× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,600.0 | 950.0 | 2.74× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,500.0 | 4,200.0 | 2.74× faster |
| Array method: max | 3 elements | 416.6 | 152.1 | 2.74× faster |
| Output reuse: positive | 512 × 3, float64 | 850.0 | 310.0 | 2.74× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,920.0 | 700.0 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,500.0 | 4,550.0 | 2.75× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,100.0 | 400.0 | 2.75× faster |
| arctan2 | 1,024 elements | 8,442.0 | 3,063.3 | 2.76× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,700.0 | 1,700.0 | 2.76× faster |
| reshape | 1,024 elements | 507.5 | 183.5 | 2.77× faster |
| outer | 1,024 elements | 6,442.5 | 2,328.0 | 2.77× faster |
| Output reuse: sum | 512 × 3, float64 | 4,790.0 | 1,730.0 | 2.77× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 650.0 | 2.77× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,940.0 | 700.0 | 2.77× faster |
| Output reuse: stack | 8 × 3, float64 | 1,720.0 | 620.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 3D vector negation | pre-existing rows | 259.7 | 93.3 | 2.78× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,300.0 | 1,900.0 | 2.79× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 286.5 | 102.5 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,600.0 | 4,500.0 | 2.80× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| sin out | 512 elements | 2,400.0 | 855.0 | 2.81× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,900.0 | 2,100.0 | 2.81× faster |
| sin | 1,024 elements | 4,043.5 | 1,435.2 | 2.82× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,850.0 | 650.0 | 2.85× faster |
| diag | 3 elements | 739.0 | 259.0 | 2.85× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| nanmin | 1,024 elements, finite/NaN | 1,759.0 | 615.5 | 2.86× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,500.0 | 5,400.0 | 2.87× faster |
| count nonzero | 3 elements | 227.0 | 79.0 | 2.87× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,500.0 | 4,350.0 | 2.87× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,450.0 | 5,700.0 | 2.89× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,270.0 | 440.0 | 2.89× faster |
| nanmax | 1,024 elements, finite/NaN | 1,770.5 | 612.5 | 2.89× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,050.0 | 1,400.0 | 2.89× faster |
| 2D vector negation | pre-existing rows | 265.6 | 91.5 | 2.90× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,180.0 | 750.0 | 2.91× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,400.0 | 2,200.0 | 2.91× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,280.0 | 440.0 | 2.91× faster |
| Output reuse: clip | 8 × 3, float64 | 1,485.0 | 510.0 | 2.91× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,300.0 | 2,500.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,500.0 | 5,300.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| int64 | scalar 1,024 | 212.5 | 72.5 | 2.93× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,345.0 | 800.0 | 2.93× faster |
| vstack | 3 elements | 1,313.0 | 447.5 | 2.93× faster |
| divmod | 3 elements | 587.2 | 200.1 | 2.93× faster |
| stack | 1,024 elements | 1,834.4 | 623.9 | 2.94× faster |
| int64 | scalar 3 | 213.5 | 72.5 | 2.94× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 950.0 | 2.95× faster |
| array equiv | 3 elements | 1,029.0 | 349.0 | 2.95× faster |
| transpose | 1 × 3 | 315.0 | 106.5 | 2.96× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,100.0 | 5,100.0 | 2.96× faster |
| ones | 1,024 elements | 894.1 | 301.6 | 2.96× faster |
| all | 1,024 elements | 1,335.6 | 448.9 | 2.98× faster |
| transpose | 16 × 64 | 314.0 | 105.5 | 2.98× faster |
| eye | 32 × 32 | 1,018.0 | 342.0 | 2.98× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,200.0 | 5,100.0 | 2.98× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,950.0 | 650.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,950.0 | 650.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| intp | scalar 3 | 217.0 | 72.0 | 3.01× faster |
| intp | scalar 1,024 | 216.5 | 71.5 | 3.03× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,700.0 | 2,200.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,550.0 | 2,150.0 | 3.05× faster |
| Output reuse: std | 512 × 3, float64 | 14,945.0 | 4,900.0 | 3.05× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,195.0 | 4,980.0 | 3.05× faster |
| Arguments: std correction | 512 × 3, float64 | 15,175.0 | 4,970.0 | 3.05× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,150.0 | 700.0 | 3.07× faster |
| full like | 1,024 elements | 918.0 | 298.5 | 3.08× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,850.0 | 600.0 | 3.08× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,850.0 | 600.0 | 3.08× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,190.0 | 710.0 | 3.08× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,100.0 | 2,300.0 | 3.09× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,100.0 | 2,300.0 | 3.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,100.0 | 2,300.0 | 3.09× faster |
| squared distance | 1,024 elements | 1,294.5 | 418.9 | 3.09× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 650.0 | 210.0 | 3.10× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 404.1 | 130.5 | 3.10× faster |
| eye | 2 × 2 | 759.0 | 245.0 | 3.10× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,500.0 | 5,000.0 | 3.10× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,600.0 | 5,000.0 | 3.12× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,935.0 | 620.0 | 3.12× faster |
| unravel index | 1,024 elements | 2,236.5 | 716.5 | 3.12× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.0 | 1,400.0 | 3.14× faster |
| Arguments: index range | 8 × 3, float64 | 1,510.0 | 480.0 | 3.15× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,150.0 | 1,000.0 | 3.15× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,300.0 | 2,000.0 | 3.15× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| isneginf | 1,024 elements | 1,099.5 | 348.5 | 3.15× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| random.randint | 1,024 elements | 8,749.5 | 2,757.5 | 3.17× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,080.0 | 340.0 | 3.18× faster |
| Array method: sum | 1,024 elements | 565.8 | 177.9 | 3.18× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| stack | 3 elements | 1,341.8 | 418.5 | 3.21× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,180.0 | 4,730.0 | 3.21× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,320.0 | 410.0 | 3.22× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| diff | 1,024 elements | 1,657.0 | 513.0 | 3.23× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 650.0 | 3.23× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,200.0 | 4,700.0 | 3.23× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,100.0 | 340.0 | 3.24× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,990.0 | 615.0 | 3.24× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,100.0 | 3.24× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,800.0 | 2,100.0 | 3.24× faster |
| array equal | 3 elements | 856.5 | 264.5 | 3.24× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| Array protocol: iter | 3 int64 elements | 477.8 | 146.7 | 3.26× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,500.0 | 2,300.0 | 3.26× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,500.0 | 2,300.0 | 3.26× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,500.0 | 2,300.0 | 3.26× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,200.0 | 2,200.0 | 3.27× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,400.0 | 4,700.0 | 3.28× faster |
| fliplr | 3 elements | 272.5 | 83.0 | 3.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,300.0 | 700.0 | 3.29× faster |
| sort | 3 elements, non-monotonic | 575.0 | 175.0 | 3.29× faster |
| Arguments: interp period | 512 elements | 10,455.0 | 3,180.0 | 3.29× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,800.0 | 850.0 | 3.29× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,175.0 | 660.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,600.0 | 2,000.0 | 3.30× faster |
| Array protocol: repr | 1,024 int64 elements | 17,937.0 | 5,433.8 | 3.30× faster |
| random.rand | 3 elements | 408.0 | 123.5 | 3.30× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,600.0 | 2,300.0 | 3.30× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,650.0 | 800.0 | 3.31× faster |
| reshape | 3 elements | 549.0 | 165.5 | 3.32× faster |
| positive | 1,024 elements | 633.8 | 190.5 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,135.0 | 2,140.0 | 3.33× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,700.0 | 2,000.0 | 3.35× faster |
| trace | 32 × 32 | 772.5 | 230.5 | 3.35× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,850.0 | 850.0 | 3.35× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,250.0 | 670.0 | 3.36× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 840.0 | 250.0 | 3.36× faster |
| fliplr | 1,024 elements | 274.5 | 81.5 | 3.37× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,750.0 | 2,000.0 | 3.38× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 650.0 | 3.38× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,050.0 | 310.0 | 3.39× faster |
| cumprod | 1,024 elements | 4,440.3 | 1,306.8 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,910.0 | 560.0 | 3.41× faster |
| Output reuse: argmin | 8 × 3, float64 | 820.0 | 240.0 | 3.42× faster |
| Output reuse: argmax | 8 × 3, float64 | 820.0 | 240.0 | 3.42× faster |
| linspace: dtype=float64 | 512 samples | 3,525.0 | 1,030.0 | 3.42× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,225.0 | 650.0 | 3.42× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.0 | 2,100.0 | 3.43× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,100.0 | 3.43× faster |
| Arguments: searchsorted right | 8 elements | 790.0 | 230.0 | 3.43× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,890.0 | 550.0 | 3.44× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,170.0 | 630.0 | 3.44× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,100.0 | 900.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,450.0 | 1,000.0 | 3.45× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 550.0 | 3.45× faster |
| argmax | 1,024 elements | 1,048.5 | 303.5 | 3.45× faster |
| Output reuse: mean | 512 × 3, float64 | 6,015.0 | 1,730.0 | 3.48× faster |
| Arguments: full like shape | 8 × 3, float64 | 940.0 | 270.0 | 3.48× faster |
| matmul | 3 elements | 492.3 | 141.1 | 3.49× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,300.0 | 1,800.0 | 3.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,110.0 | 1,460.0 | 3.50× faster |
| Array method: sum | 3 elements | 390.6 | 111.2 | 3.51× faster |
| flatnonzero | 3 elements | 752.0 | 214.0 | 3.51× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,140.0 | 1,460.0 | 3.52× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 920.0 | 260.0 | 3.54× faster |
| ix  | 1,024 elements | 1,693.5 | 478.4 | 3.54× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 549.2 | 154.1 | 3.56× faster |
| Arguments: searchsorted right | 512 elements | 820.0 | 230.0 | 3.57× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| Arguments: ones like shape | 8 × 3, float64 | 930.0 | 260.0 | 3.58× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 544.9 | 151.9 | 3.59× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,000.0 | 3.60× faster |
| frombuffer.offset | 3 elements | 415.0 | 115.0 | 3.61× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,250.0 | 900.0 | 3.61× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,790.0 | 495.0 | 3.62× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,050.0 | 290.0 | 3.62× faster |
| Output reuse: radians | 512 × 3, float64 | 1,710.0 | 470.0 | 3.64× faster |
| broadcast arrays | 1,024 elements | 906.0 | 249.0 | 3.64× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,000.0 | 3.65× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,695.0 | 1,560.0 | 3.65× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,750.0 | 3.66× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,160.0 | 590.0 | 3.66× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,400.0 | 1,200.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,320.0 | 360.0 | 3.67× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,240.0 | 610.0 | 3.67× faster |
| frombuffer.offset | 1,024 elements | 423.0 | 115.0 | 3.68× faster |
| linspace: dtype=int64 | 512 samples | 4,200.0 | 1,140.0 | 3.68× faster |
| trace | 1 × 3 | 796.0 | 216.0 | 3.69× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 578.6 | 156.4 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,850.0 | 500.0 | 3.70× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,410.0 | 380.0 | 3.71× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,935.0 | 520.0 | 3.72× faster |
| moveaxis | 16 × 64 | 2,034.5 | 546.0 | 3.73× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,050.0 | 550.0 | 3.73× faster |
| 3D vector addition | indexed row, tuple as right operand | 576.6 | 154.5 | 3.73× faster |
| vecdot | 3 elements | 412.5 | 110.5 | 3.73× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,420.0 | 380.0 | 3.74× faster |
| moveaxis | 1 × 3 | 2,072.5 | 554.5 | 3.74× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,790.0 | 1,280.0 | 3.74× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,220.0 | 860.0 | 3.74× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,800.0 | 480.0 | 3.75× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,810.0 | 1,280.0 | 3.76× faster |
| ones like | 1,024 elements | 1,081.5 | 287.5 | 3.76× faster |
| nonzero | 1,024 elements | 2,409.0 | 639.5 | 3.77× faster |
| ix  | 3 elements | 1,718.0 | 455.8 | 3.77× faster |
| 2D vector addition | indexed row, tuple as right operand | 587.3 | 155.6 | 3.77× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,330.0 | 350.0 | 3.80× faster |
| diff | 3 elements | 1,358.5 | 357.5 | 3.80× faster |
| distance | 1,024 elements | 1,794.1 | 472.0 | 3.80× faster |
| identity | 32 × 32 | 1,391.5 | 366.0 | 3.80× faster |
| meshgrid | two 32-element vectors | 7,845.5 | 2,050.5 | 3.83× faster |
| flatnonzero | 1,024 elements | 2,690.5 | 701.5 | 3.84× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,155.0 | 1,075.0 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 585.7 | 150.9 | 3.88× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,090.0 | 2,335.0 | 3.89× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,950.0 | 500.0 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 3,000.0 | 3.90× faster |
| isposinf | 1,024 elements | 1,363.5 | 349.5 | 3.90× faster |
| 2D vector addition | indexed row, tuple as left operand | 587.9 | 150.6 | 3.90× faster |
| broadcast shapes | 3 elements | 897.5 | 229.5 | 3.91× faster |
| linspace: retstep=True | 512 samples | 3,285.0 | 840.0 | 3.91× faster |
| hstack | 1,024 elements | 1,391.0 | 355.3 | 3.92× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 566.1 | 144.2 | 3.93× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,800.0 | 3,000.0 | 3.93× faster |
| where | 3 elements | 532.6 | 135.4 | 3.93× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,200.0 | 3,100.0 | 3.94× faster |
| linspace: dtype=bool | 512 samples | 3,820.0 | 970.0 | 3.94× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 596.3 | 151.4 | 3.94× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 584.9 | 148.2 | 3.95× faster |
| broadcast shapes | 1,024 elements | 894.0 | 226.5 | 3.95× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,580.0 | 400.0 | 3.95× faster |
| deg2rad | 1,024 elements | 1,211.8 | 305.8 | 3.96× faster |
| 3D vector addition | indexed row, tuple as left operand | 603.3 | 151.6 | 3.98× faster |
| where | 1,024 elements | 1,122.0 | 281.9 | 3.98× faster |
| rollaxis | 1 × 3 | 499.5 | 125.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 950.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,000.0 | 3,000.0 | 4.00× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 600.0 | 149.7 | 4.01× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,765.0 | 440.0 | 4.01× faster |
| radians | 1,024 elements | 1,224.4 | 304.7 | 4.02× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 604.8 | 150.4 | 4.02× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 577.4 | 143.1 | 4.03× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,120.0 | 1,020.0 | 4.04× faster |
| integer divide | 3 elements, int64 | 549.7 | 135.3 | 4.06× faster |
| rollaxis | 16 × 64 | 517.5 | 127.0 | 4.07× faster |
| broadcast arrays | 3 elements | 1,011.0 | 248.0 | 4.08× faster |
| zeros like: dtype=bool | 8 elements | 860.0 | 210.0 | 4.10× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 950.0 | 4.11× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 488.3 | 118.8 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 612.5 | 148.3 | 4.13× faster |
| std | 1,024 elements | 5,938.5 | 1,437.5 | 4.13× faster |
| integer operator.matmul | 3 elements, int64 | 511.9 | 123.7 | 4.14× faster |
| matmul | 1,024 elements | 918.9 | 222.0 | 4.14× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 472.3 | 114.1 | 4.14× faster |
| 2D vector subtraction | existing row, tuple as right operand | 481.1 | 116.0 | 4.15× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 617.0 | 148.2 | 4.16× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,455.0 | 1,070.0 | 4.16× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 463.6 | 111.3 | 4.17× faster |
| integer true divide | 3 elements, int64 | 599.1 | 143.8 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,460.0 | 590.0 | 4.17× faster |
| Output reuse: var | 512 × 3, float64 | 14,515.0 | 3,480.0 | 4.17× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,775.0 | 3,535.0 | 4.18× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 29,155.0 | 6,975.0 | 4.18× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,550.0 | 370.0 | 4.19× faster |
| Output reuse: amax | 512 × 3, float64 | 8,530.0 | 2,030.0 | 4.20× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,435.0 | 6,995.0 | 4.21× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D vector addition | existing row, tuple as left operand | 481.0 | 113.7 | 4.23× faster |
| 2D vector subtraction | existing row, tuple as left operand | 475.3 | 112.2 | 4.24× faster |
| take | 3 elements | 667.5 | 157.5 | 4.24× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 504.7 | 118.8 | 4.25× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,550.0 | 600.0 | 4.25× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,850.0 | 900.0 | 4.28× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,850.5 | 900.0 | 4.28× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,150.0 | 1,200.0 | 4.29× faster |
| Arguments: var correction | 512 × 3, float64 | 15,290.0 | 3,560.0 | 4.29× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 501.9 | 116.8 | 4.30× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,870.0 | 435.0 | 4.30× faster |
| integer operator.true divide | 3 elements, int64 | 597.9 | 138.8 | 4.31× faster |
| identity | 2 × 2 | 1,138.0 | 264.0 | 4.31× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,980.0 | 690.0 | 4.32× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,420.0 | 560.0 | 4.32× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 493.6 | 114.2 | 4.32× faster |
| 2D vector addition | existing row, tuple as right operand | 506.3 | 116.9 | 4.33× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,705.0 | 3,395.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| Array method: all | 3 elements | 652.9 | 150.6 | 4.34× faster |
| zeros like: dtype=int | 8 elements | 870.0 | 200.0 | 4.35× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 850.0 | 4.35× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,720.0 | 395.0 | 4.35× faster |
| ravel multi index | 3 elements | 701.5 | 161.0 | 4.36× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,425.0 | 785.0 | 4.36× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,280.0 | 6,020.0 | 4.37× faster |
| zeros like: dtype=bool | 512 elements | 920.0 | 210.0 | 4.38× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,710.0 | 390.0 | 4.38× faster |
| unique: return index | 512 elements | 8,815.0 | 2,010.0 | 4.39× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,950.0 | 900.0 | 4.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| 3D vector subtraction | existing row, tuple as right operand | 497.4 | 112.9 | 4.41× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,835.0 | 1,775.0 | 4.41× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,000.0 | 900.0 | 4.44× faster |
| full like | 3 elements | 600.0 | 135.0 | 4.44× faster |
| 3D vector addition | existing row, tuple as left operand | 503.8 | 113.1 | 4.45× faster |
| 3D vector addition | existing row, tuple as right operand | 504.3 | 113.1 | 4.46× faster |
| 3D vector subtraction | existing row, tuple as left operand | 503.6 | 112.9 | 4.46× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 476.6 | 106.8 | 4.46× faster |
| expand dims | 1,024 elements | 1,198.0 | 267.0 | 4.49× faster |
| around | 1,024 elements | 916.5 | 204.0 | 4.49× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| expand dims | 3 elements | 1,194.5 | 264.5 | 4.52× faster |
| operator.matmul | 3 elements | 443.0 | 98.0 | 4.52× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 1,150.0 | 4.52× faster |
| zeros like: dtype=float | 8 elements | 860.0 | 190.0 | 4.53× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,155.0 | 5,970.0 | 4.55× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,050.0 | 230.0 | 4.57× faster |
| linspace: endpoint=False | 512 samples | 3,030.0 | 660.0 | 4.59× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 494.7 | 107.4 | 4.61× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,540.0 | 1,200.0 | 4.62× faster |
| zeros like: dtype=int | 512 elements | 1,040.0 | 225.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| Array method: any | 1,024 elements | 1,119.5 | 242.0 | 4.63× faster |
| round | 1,024 elements | 868.0 | 185.7 | 4.67× faster |
| zeros like: dtype=float | 512 elements | 1,030.0 | 220.0 | 4.68× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,250.0 | 2,400.0 | 4.69× faster |
| rad2deg | 1,024 elements | 1,224.3 | 260.8 | 4.69× faster |
| cumsum | 1,024 elements | 4,783.5 | 1,015.0 | 4.71× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,090.0 | 650.0 | 4.75× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,760.0 | 1,000.0 | 4.76× faster |
| argwhere | 1,024 elements | 3,517.9 | 734.8 | 4.79× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,825.0 | 380.0 | 4.80× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,010.0 | 210.0 | 4.81× faster |
| interp | 1,024 elements | 3,318.0 | 689.0 | 4.82× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,830.0 | 380.0 | 4.82× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,560.0 | 530.0 | 4.83× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,670.0 | 345.0 | 4.84× faster |
| Output reuse: isneginf | 8 × 3, float64 | 920.0 | 190.0 | 4.84× faster |
| repeat | 3 elements | 632.5 | 130.5 | 4.85× faster |
| degrees | 1,024 elements | 1,213.8 | 249.4 | 4.87× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,435.0 | 500.0 | 4.87× faster |
| broadcast to | 1,024 elements | 1,758.5 | 360.5 | 4.88× faster |
| inner | 3 elements | 462.0 | 94.5 | 4.89× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,250.0 | 2,300.0 | 4.89× faster |
| broadcast to | 3 elements | 1,664.0 | 340.0 | 4.89× faster |
| clip | 1,024 elements | 1,759.6 | 359.5 | 4.89× faster |
| full | 3 elements | 492.5 | 100.5 | 4.90× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,130.0 | 230.0 | 4.91× faster |
| operator.matmul | 1,024 elements | 893.5 | 181.5 | 4.92× faster |
| interp | 3 elements | 586.0 | 119.0 | 4.92× faster |
| interp.unordered | 3 elements | 566.5 | 115.0 | 4.93× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,040.0 | 210.0 | 4.95× faster |
| array split | 1,024 elements | 4,536.5 | 916.0 | 4.95× faster |
| array | 1,024 elements | 18,411.0 | 3,712.2 | 4.96× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,480.0 | 500.0 | 4.96× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,345.0 | 270.0 | 4.98× faster |
| array split | 3 elements | 3,806.5 | 763.5 | 4.99× faster |
| ptp | 1,024 elements | 1,745.5 | 350.0 | 4.99× faster |
| 3D vector dot product | pre-existing rows | 387.0 | 77.5 | 4.99× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 800.0 | 5.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,000.0 | 800.0 | 5.00× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,960.0 | 390.0 | 5.03× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,650.0 | 525.0 | 5.05× faster |
| 2D vector dot product | pre-existing rows | 388.5 | 76.7 | 5.07× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,400.0 | 670.0 | 5.07× faster |
| split | 1,024 elements | 4,984.0 | 975.5 | 5.11× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,360.0 | 1,440.0 | 5.11× faster |
| Array method: mean | 1,024 elements | 1,569.5 | 307.0 | 5.11× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,915.0 | 960.0 | 5.12× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| inner | 1,024 elements | 921.5 | 178.0 | 5.18× faster |
| 2D vector cross product | pre-existing rows | 396.6 | 76.4 | 5.19× faster |
| Array protocol: reversed | 1,024 int64 elements | 27,652.0 | 5,326.4 | 5.19× faster |
| Output reuse: prod | 512 × 3, float64 | 5,155.0 | 990.0 | 5.21× faster |
| meshgrid | two 3-element vectors | 7,553.0 | 1,450.0 | 5.21× faster |
| linalg.det | 32 × 32 | 6,692.7 | 1,280.7 | 5.23× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,150.0 | 600.0 | 5.25× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,100.0 | 1,730.0 | 5.26× faster |
| determinant | 32 × 32 | 6,294.1 | 1,196.0 | 5.26× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| dot | 3 elements | 390.0 | 73.6 | 5.30× faster |
| amin | 1,024 elements | 1,104.5 | 207.5 | 5.32× faster |
| dot | 1,024 elements | 837.6 | 157.0 | 5.34× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,790.0 | 520.0 | 5.37× faster |
| Array protocol: iter | 1,024 int64 elements | 28,443.0 | 5,256.2 | 5.41× faster |
| Output reuse: sum | 8 × 3, float64 | 1,360.0 | 250.0 | 5.44× faster |
| amax | 1,024 elements | 1,062.0 | 195.2 | 5.44× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,970.0 | 360.0 | 5.47× faster |
| Output reuse: prod | 8 × 3, float64 | 1,320.0 | 240.0 | 5.50× faster |
| Output reuse: vecdot | 512 × 3, float64 | 9,590.0 | 1,740.0 | 5.51× faster |
| squared length | 1,024 elements | 896.0 | 162.5 | 5.51× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,105.0 | 1,285.0 | 5.53× faster |
| hstack | 3 elements | 944.5 | 166.5 | 5.67× faster |
| Output reuse: amax | 8 × 3, float64 | 1,430.0 | 250.0 | 5.72× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,150.0 | 200.0 | 5.75× faster |
| Output reuse: amin | 8 × 3, float64 | 1,440.0 | 250.0 | 5.76× faster |
| Output reuse: any | 8 × 3, float64 | 1,390.0 | 240.0 | 5.79× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,965.0 | 510.0 | 5.81× faster |
| argmin | 1,024 elements | 1,062.5 | 182.5 | 5.82× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,505.0 | 1,800.0 | 5.84× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,230.0 | 1,750.0 | 5.85× faster |
| Output reuse: all | 8 × 3, float64 | 1,350.0 | 230.0 | 5.87× faster |
| Array method: mean | 3 elements | 1,453.5 | 247.5 | 5.87× faster |
| 3D vector squared length | pre-existing rows | 432.2 | 73.3 | 5.90× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,280.0 | 1,740.0 | 5.91× faster |
| Output reuse: amin | 512 × 3, float64 | 8,560.0 | 1,440.0 | 5.94× faster |
| isclose | 1,024 elements | 10,314.5 | 1,734.5 | 5.95× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,275.0 | 2,890.0 | 5.98× faster |
| ravel multi index | 1,024 elements | 3,801.0 | 631.5 | 6.02× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,810.0 | 300.0 | 6.03× faster |
| 2D vector squared length | pre-existing rows | 423.4 | 70.1 | 6.04× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,840.0 | 470.0 | 6.04× faster |
| diagflat | 32 elements | 2,573.5 | 425.0 | 6.06× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,850.0 | 470.0 | 6.06× faster |
| squared length | 3 elements | 442.2 | 72.7 | 6.08× faster |
| Arguments: unique options | 512 elements | 17,830.0 | 2,930.0 | 6.09× faster |
| Arguments: prod dtype | 512 × 3, float64 | 6,760.0 | 1,110.0 | 6.09× faster |
| ones | 3 elements | 631.4 | 102.4 | 6.17× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,110.0 | 180.0 | 6.17× faster |
| split | 3 elements | 5,240.5 | 847.5 | 6.18× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,675.0 | 2,180.0 | 6.27× faster |
| Array protocol: contains | 1,024 int64 elements | 1,288.2 | 205.0 | 6.28× faster |
| around | 3 elements | 724.0 | 115.0 | 6.30× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,140.0 | 180.0 | 6.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,420.0 | 220.0 | 6.45× faster |
| argmax | 3 elements | 773.0 | 119.0 | 6.50× faster |
| random.uniform | 3 elements | 1,091.5 | 167.5 | 6.52× faster |
| unique: return index | 8 elements | 3,000.0 | 460.0 | 6.52× faster |
| linspace: dtype=int64 | 8 samples | 3,480.0 | 530.0 | 6.57× faster |
| argmin | 3 elements | 786.0 | 117.5 | 6.69× faster |
| linspace: dtype=float64 | 8 samples | 3,080.0 | 460.0 | 6.70× faster |
| zeros like | 1,024 elements | 987.4 | 147.1 | 6.71× faster |
| argsort | 3 elements, non-monotonic | 939.5 | 138.5 | 6.78× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,360.0 | 200.0 | 6.80× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,840.0 | 270.0 | 6.81× faster |
| allclose | 1,024 elements | 11,591.0 | 1,700.0 | 6.82× faster |
| ones like | 3 elements | 783.5 | 114.0 | 6.87× faster |
| linspace | 1,024 elements | 3,315.7 | 479.1 | 6.92× faster |
| sum | 1,024 elements | 1,219.5 | 176.1 | 6.93× faster |
| ptp | 3 elements | 1,378.5 | 197.5 | 6.98× faster |
| round | 3 elements | 693.0 | 98.5 | 7.04× faster |
| Arguments: interp period | 8 elements | 6,055.0 | 855.0 | 7.08× faster |
| isneginf | 3 elements | 823.5 | 116.0 | 7.10× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,100.0 | 1,000.0 | 7.10× faster |
| searchsorted | 3 elements | 658.5 | 92.0 | 7.16× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,435.0 | 200.0 | 7.18× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,525.0 | 1,740.0 | 7.20× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,250.0 | 1,700.0 | 7.21× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,250.0 | 1,700.0 | 7.21× faster |
| linspace: endpoint=False | 8 samples | 2,605.0 | 360.0 | 7.24× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,850.0 | 255.0 | 7.25× faster |
| linspace: retstep=True | 8 samples | 2,830.0 | 390.0 | 7.26× faster |
| tile | 1,024 elements | 2,259.0 | 309.5 | 7.30× faster |
| linspace: dtype=bool | 8 samples | 3,290.0 | 450.0 | 7.31× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,745.0 | 3,480.0 | 7.40× faster |
| outer | 3 elements | 1,111.5 | 149.5 | 7.43× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,450.0 | 1,000.0 | 7.45× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,450.0 | 1,000.0 | 7.45× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,500.0 | 1,000.0 | 7.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,500.0 | 1,000.0 | 7.50× faster |
| diagflat | 3 elements | 2,320.0 | 308.5 | 7.52× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,430.0 | 190.0 | 7.53× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,890.0 | 250.0 | 7.56× faster |
| interp.unordered | 1,024 elements | 45,357.0 | 5,940.5 | 7.64× faster |
| any | 3 elements | 1,190.5 | 155.0 | 7.68× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,770.0 | 3,725.0 | 7.72× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,655.0 | 3,430.0 | 7.77× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,000.0 | 900.0 | 7.78× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,380.0 | 3,485.0 | 7.86× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,100.0 | 900.0 | 7.89× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 27,305.0 | 3,460.0 | 7.89× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,710.0 | 3,505.0 | 7.91× faster |
| zeros like | 3 elements | 738.5 | 92.6 | 7.98× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 900.0 | 8.00× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,205.0 | 3,490.0 | 8.08× faster |
| prod | 3 elements | 982.0 | 121.0 | 8.12× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,875.0 | 230.0 | 8.15× faster |
| cumsum | 3 elements | 1,026.0 | 125.5 | 8.18× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 28,430.0 | 3,460.0 | 8.22× faster |
| nansum | 1,024 elements, finite/NaN | 4,523.0 | 549.0 | 8.24× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,980.0 | 240.0 | 8.25× faster |
| mean | 1,024 elements | 1,835.0 | 220.0 | 8.34× faster |
| cumprod | 3 elements | 969.7 | 115.9 | 8.37× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,700.0 | 800.0 | 8.38× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,700.0 | 800.0 | 8.38× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,750.0 | 800.0 | 8.44× faster |
| sum | 3 elements | 975.4 | 115.2 | 8.47× faster |
| amax | 3 elements | 986.6 | 115.8 | 8.52× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| 2D vector squared distance | pre-existing rows | 663.8 | 76.9 | 8.63× faster |
| 3D vector squared distance | pre-existing rows | 662.8 | 76.6 | 8.65× faster |
| amin | 3 elements | 946.2 | 107.9 | 8.77× faster |
| any | 1,024 elements | 1,363.5 | 154.5 | 8.83× faster |
| isposinf | 3 elements | 1,038.5 | 117.5 | 8.84× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 800.0 | 9.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 800.0 | 9.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.0 | 800.0 | 9.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,350.0 | 700.0 | 9.07× faster |
| cross | 1,024 × 3 | 16,358.0 | 1,802.6 | 9.07× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,770.0 | 195.0 | 9.08× faster |
| clip | 3 elements | 1,386.2 | 149.9 | 9.25× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,500.0 | 270.0 | 9.26× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,510.0 | 270.0 | 9.30× faster |
| Output reuse: any | 512 × 3, float64 | 4,950.0 | 530.0 | 9.34× faster |
| indices | 2 × 2 | 1,776.5 | 189.5 | 9.37× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,600.0 | 700.0 | 9.43× faster |
| Output reuse: mean | 8 × 3, float64 | 2,460.0 | 260.0 | 9.46× faster |
| 3D vector length (norm) | pre-existing rows | 816.0 | 84.4 | 9.67× faster |
| 2D vector length (norm) | pre-existing rows | 821.4 | 83.8 | 9.80× faster |
| squared distance | 3 elements | 712.0 | 72.0 | 9.89× faster |
| linalg.norm | 3 elements | 789.9 | 79.4 | 9.95× faster |
| interp.periodic | 3 elements | 5,997.5 | 598.5 | 10.02× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,110.0 | 310.0 | 10.03× faster |
| 2D vector distance | pre-existing rows | 1,092.0 | 108.6 | 10.06× faster |
| 3D vector distance | pre-existing rows | 1,091.6 | 108.4 | 10.07× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,750.1 | 865.0 | 10.12× faster |
| all | 3 elements | 1,153.1 | 113.5 | 10.16× faster |
| roll | 1,024 elements | 4,661.5 | 458.5 | 10.17× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,200.0 | 700.0 | 10.29× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 600.0 | 10.50× faster |
| distance | 3 elements | 1,093.1 | 103.5 | 10.56× faster |
| mean | 3 elements | 1,642.5 | 155.0 | 10.60× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,400.0 | 600.0 | 10.67× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,140.0 | 200.0 | 10.70× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,600.0 | 600.0 | 11.00× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 21,050.5 | 1,904.0 | 11.06× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,700.0 | 600.0 | 11.17× faster |
| fabs | 1,024 elements | 2,524.5 | 220.0 | 11.47× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,870.0 | 250.0 | 11.48× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,900.0 | 600.0 | 11.50× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,818.0 | 1,804.0 | 11.54× faster |
| linalg.det | 3 × 3 | 1,582.6 | 136.9 | 11.56× faster |
| Output reuse: all | 512 × 3, float64 | 5,910.0 | 500.0 | 11.82× faster |
| Output reuse: std | 8 × 3, float64 | 5,780.0 | 480.0 | 12.04× faster |
| 3D vector normalization | pre-existing rows | 1,235.5 | 101.7 | 12.15× faster |
| determinant | 3 × 3 | 1,651.6 | 135.4 | 12.20× faster |
| Arguments: unique equal nan | 8 elements | 5,255.0 | 430.0 | 12.22× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,545.0 | 2,230.0 | 12.35× faster |
| Output reuse: var | 8 × 3, float64 | 5,500.0 | 440.0 | 12.50× faster |
| unique: return counts | 8 elements | 5,370.0 | 425.0 | 12.64× faster |
| linspace | 3 elements | 2,620.5 | 200.1 | 13.10× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,705.0 | 2,110.0 | 13.13× faster |
| nansum | 3 elements, finite/NaN | 2,769.5 | 209.5 | 13.22× faster |
| normalize | 3 elements | 1,218.2 | 91.7 | 13.28× faster |
| random.randint | 3 elements | 2,749.5 | 202.5 | 13.58× faster |
| 2D vector normalization | pre-existing rows | 1,289.5 | 94.8 | 13.60× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,345.0 | 2,080.0 | 13.63× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,340.0 | 2,075.0 | 13.66× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,165.0 | 590.0 | 13.84× faster |
| argwhere | 3 elements | 1,615.7 | 115.6 | 13.98× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,670.0 | 400.0 | 14.18× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,080.0 | 640.0 | 14.19× faster |
| Arguments: unique options | 8 elements | 8,940.0 | 630.0 | 14.19× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,970.0 | 410.0 | 14.56× faster |
| roll | 3 elements | 4,309.0 | 292.0 | 14.76× faster |
| Arguments: var correction | 8 × 3, float64 | 5,620.0 | 380.0 | 14.79× faster |
| tile | 3 elements | 1,949.0 | 131.0 | 14.88× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,885.0 | 390.0 | 15.09× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,600.0 | 360.0 | 15.56× faster |
| nanmin | 3 elements, finite/NaN | 1,692.5 | 108.5 | 15.60× faster |
| nanmax | 3 elements, finite/NaN | 1,708.0 | 108.5 | 15.74× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,855.0 | 1,700.0 | 15.80× faster |
| Arguments: std correction | 8 × 3, float64 | 5,910.0 | 370.0 | 15.97× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,900.0 | 1,610.0 | 16.09× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,505.1 | 1,580.0 | 16.78× faster |
| Array protocol: contains | 3 int64 elements | 1,097.4 | 65.3 | 16.81× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,765.0 | 1,580.0 | 16.94× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,295.0 | 830.0 | 19.63× faster |
| unique | 3 elements | 5,200.0 | 233.7 | 22.25× faster |
| std | 3 elements | 5,140.5 | 212.0 | 24.25× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,055.0 | 730.0 | 27.47× faster |
| unique: axis=0, return index | 8 × 2 | 16,320.0 | 530.0 | 30.79× faster |
| unique: axis=0, return counts | 512 × 2 | 137,425.0 | 4,330.0 | 31.74× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,615.0 | 710.0 | 31.85× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 148,980.1 | 4,600.0 | 32.39× faster |
| unique: axis=0, return counts | 8 × 2 | 18,520.0 | 550.0 | 33.67× faster |
| isclose | 3 elements | 8,454.5 | 250.5 | 33.75× faster |
| unique: axis=0, return index | 512 × 2 | 141,175.0 | 3,930.0 | 35.92× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 196,815.0 | 5,320.0 | 37.00× faster |
| allclose | 3 elements | 9,650.0 | 145.5 | 66.32× faster |
| 3D vector cross product | pre-existing rows | 11,180.0 | 98.8 | 113.16× faster |
| cross | 3 elements | 11,493.5 | 98.8 | 116.33× faster |
| Array protocol: repr | 3 int64 elements | 13,751.0 | 112.9 | 121.80× faster |
| coplanar | 4 points | 13,580.0 | 51.5 | 263.69× faster |
| coplanar | 1,024 points | 693,761.5 | 1,063.5 | 652.34× faster |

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

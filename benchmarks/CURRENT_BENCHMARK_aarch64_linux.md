# nvarray full benchmark (aarch64, linux)

**2026-12-15 20:31 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1988/1997**
Median nvarray vs NumPy: **2.25× faster** · Average nvarray vs NumPy: **3.86× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D less with broadcast output **NumPy wins** | 8 × 3, int64/float64, contiguous | 1,150.0 | 2,000.0 | 1.74× slower |
| Array method: transpose **NumPy wins** | 3 elements | 194.0 | 224.5 | 1.16× slower |
| asarray **NumPy wins** | 3 elements | 65.0 | 68.0 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 67.0 | 70.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 66.5 | 68.5 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 66.5 | 68.0 | 1.02× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 56.3 | 56.4 | 1.00× slower |
| Array method: tolist **NumPy wins** | 3 elements | 134.6 | 134.7 | 1.00× slower |
| Array protocol: len | 1,024 int64 elements | 56.3 | 56.3 | same speed |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 74,413.9 | 71,553.9 | 1.04× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,654.9 | 15,030.0 | 1.04× faster |
| Array method: tolist | 1,024 elements | 17,304.0 | 16,591.0 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 88,620.9 | 84,437.4 | 1.05× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,280.8 | 1,187.1 | 1.08× faster |
| Array method: tobytes | 1,024 elements | 222.4 | 204.1 | 1.09× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 72,367.4 | 66,087.4 | 1.10× faster |
| Array method: tobytes | 3 elements | 101.8 | 92.1 | 1.11× faster |
| Arguments: array copy | 512 × 3, float64 | 155.0 | 140.0 | 1.11× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 60,119.9 | 53,547.4 | 1.12× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,457.6 | 1,293.3 | 1.13× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,650.0 | 1.13× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,650.0 | 1.13× faster |
| Array protocol: reversed | 3 int64 elements | 294.4 | 259.9 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 233.5 | 205.0 | 1.14× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| Arguments: asarray copy | 8 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,600.0 | 1.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,600.0 | 1.15× faster |
| Output reuse: sqrt | 512 × 3, float64 | 830.0 | 700.0 | 1.19× faster |
| interp | 1,024 elements | 3,462.0 | 2,916.5 | 1.19× faster |
| Array method: transpose | 1,024 elements | 201.0 | 168.5 | 1.19× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 146.0 | 122.0 | 1.20× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 500.0 | 1.20× faster |
| fromiter | 1,024 elements | 13,552.0 | 11,191.0 | 1.21× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.0 | 140.0 | 1.21× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 140.0 | 1.21× faster |
| Output reuse: sign | 512 × 3, float64 | 1,010.0 | 830.0 | 1.22× faster |
| Array method: reshape | 1,024 elements | 174.0 | 141.9 | 1.23× faster |
| Output reuse: isnan | 512 × 3, float64 | 460.0 | 375.0 | 1.23× faster |
| zeros | 1,024 elements | 213.1 | 173.3 | 1.23× faster |
| Arguments: fromiter count | 512 Python integers | 7,350.0 | 5,975.0 | 1.23× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,035.0 | 840.0 | 1.23× faster |
| Array method: prod | 1,024 elements | 1,754.0 | 1,418.0 | 1.24× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,040.0 | 840.0 | 1.24× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 800.0 | 1.25× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 800.0 | 1.25× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 800.0 | 1.25× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 800.0 | 1.25× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,200.0 | 8,100.0 | 1.26× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 2,600.0 | 1.27× faster |
| Array method: ravel | 3 elements | 118.0 | 92.9 | 1.27× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 2,200.0 | 1.27× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 14,054.9 | 10,975.0 | 1.28× faster |
| Array method: ravel | 1,024 elements | 118.4 | 92.1 | 1.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| Output reuse: isinf | 512 × 3, float64 | 470.0 | 365.0 | 1.29× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 2,550.0 | 1.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 2,550.0 | 1.29× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 14,080.0 | 10,875.0 | 1.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,600.0 | 1.31× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,750.0 | 2,100.0 | 1.31× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,050.0 | 7,600.0 | 1.32× faster |
| minimum | 1,024 elements | 447.1 | 337.9 | 1.32× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,413.9 | 1,067.5 | 1.32× faster |
| nvarray | 3 elements | 136.0 | 102.6 | 1.33× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,340.0 | 1,010.0 | 1.33× faster |
| empty | 1,024 elements | 156.6 | 117.5 | 1.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 750.0 | 1.33× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 750.0 | 1.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 600.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 450.0 | 1.33× faster |
| subtract | 1,024 elements | 460.8 | 345.0 | 1.34× faster |
| sign | 1,024 elements | 728.3 | 545.2 | 1.34× faster |
| maximum | 1,024 elements | 454.7 | 340.3 | 1.34× faster |
| sqrt | 1,024 elements | 603.4 | 448.5 | 1.35× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 2,300.0 | 1.35× faster |
| unique | 1,024 elements | 8,638.7 | 6,376.4 | 1.35× faster |
| nvarray | 1,024 elements | 213.3 | 157.3 | 1.36× faster |
| true divide | 1,024 elements | 484.1 | 357.0 | 1.36× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,850.0 | 2,100.0 | 1.36× faster |
| divide | 1,024 elements | 481.1 | 353.4 | 1.36× faster |
| arange | 1,024 elements | 674.4 | 490.8 | 1.37× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| add | 1,024 elements | 463.8 | 337.0 | 1.38× faster |
| Output reuse: divmod | 8 × 3, float64 | 840.0 | 610.0 | 1.38× faster |
| in-place mod | 1,024 elements | 2,350.0 | 1,700.0 | 1.38× faster |
| zeros | 3 elements | 135.7 | 98.1 | 1.38× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 650.0 | 1.38× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 650.0 | 1.38× faster |
| hypot | 1,024 elements | 4,507.2 | 3,251.0 | 1.39× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,000.0 | 7,200.0 | 1.39× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,250.0 | 900.0 | 1.39× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 750.0 | 540.0 | 1.39× faster |
| Output reuse: radians | 8 × 3, float64 | 320.0 | 230.0 | 1.39× faster |
| Output reuse: degrees | 8 × 3, float64 | 320.0 | 230.0 | 1.39× faster |
| concatenate | 3 elements | 413.5 | 296.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 2,200.0 | 1.41× faster |
| Output reuse: logical not | 8 × 3, float64 | 310.0 | 220.0 | 1.41× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 850.0 | 1.41× faster |
| empty | 3 elements | 131.9 | 93.2 | 1.42× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,200.0 | 7,200.0 | 1.42× faster |
| multiply | 1,024 elements | 487.4 | 342.5 | 1.42× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 370.0 | 260.0 | 1.42× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,850.0 | 5,515.0 | 1.42× faster |
| Array method: reshape | 3 elements | 175.0 | 122.9 | 1.42× faster |
| count nonzero | 1,024 elements | 515.5 | 362.0 | 1.42× faster |
| random.seed | seed value | 1,405.0 | 985.5 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| in-place power | 1,024 elements | 1,000.0 | 700.0 | 1.43× faster |
| power | 3 elements | 272.5 | 190.5 | 1.43× faster |
| logical xor | 1,024 elements | 902.9 | 630.4 | 1.43× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,250.0 | 870.0 | 1.44× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 800.0 | 1.44× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 800.0 | 1.44× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,150.0 | 800.0 | 1.44× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,924.8 | 2,031.8 | 1.44× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,230.0 | 3,630.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 900.0 | 1.44× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,000.0 | 1.45× faster |
| squeeze | 1 × 3 | 254.0 | 174.5 | 1.46× faster |
| sqrt out | 512 elements | 510.0 | 350.0 | 1.46× faster |
| flip | 1,024 elements | 360.0 | 247.0 | 1.46× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 2,400.0 | 1.46× faster |
| flip | 3 elements | 365.5 | 250.5 | 1.46× faster |
| arctan | 1,024 elements | 3,463.5 | 2,368.0 | 1.46× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,050.0 | 1.46× faster |
| Arguments: bincount weights | 8 elements | 410.0 | 280.0 | 1.46× faster |
| concatenate | 1,024 elements | 712.0 | 486.0 | 1.47× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,500.0 | 1.47× faster |
| Output reuse: subtract | 512 × 3, float64 | 660.0 | 450.0 | 1.47× faster |
| Output reuse: multiply | 512 × 3, float64 | 660.0 | 450.0 | 1.47× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 720.0 | 490.0 | 1.47× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,700.0 | 1.47× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,750.0 | 2,550.0 | 1.47× faster |
| Output reuse: add | 512 × 3, float64 | 670.0 | 455.0 | 1.47× faster |
| operator.divmod | 1,024 elements | 1,999.9 | 1,354.1 | 1.48× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 960.0 | 650.0 | 1.48× faster |
| where(condition): 1d | 8 elements | 325.0 | 220.0 | 1.48× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 820.0 | 555.0 | 1.48× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 2,300.0 | 1.48× faster |
| divmod | 1,024 elements | 5,474.0 | 3,700.8 | 1.48× faster |
| integer floor divide | 1,024 elements, int64 | 1,313.9 | 888.0 | 1.48× faster |
| Arguments: transpose axes | 8 × 3, float64 | 445.0 | 300.0 | 1.48× faster |
| Output reuse: isfinite | 512 × 3, float64 | 460.0 | 310.0 | 1.48× faster |
| Output reuse: trunc | 512 × 3, float64 | 490.0 | 330.0 | 1.48× faster |
| Output reuse: square | 512 × 3, float64 | 490.0 | 330.0 | 1.48× faster |
| Arguments: fromiter count | 8 Python integers | 610.0 | 410.0 | 1.49× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,250.0 | 3,520.0 | 1.49× faster |
| operator.floordiv | 1,024 elements | 1,287.2 | 862.0 | 1.49× faster |
| array | 3 elements | 228.3 | 152.8 | 1.49× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,035.0 | 2,030.0 | 1.50× faster |
| indices | 32 × 32 | 2,325.0 | 1,555.0 | 1.50× faster |
| equal | 1,024 elements | 421.7 | 281.3 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,450.0 | 2,300.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Arguments: astype dtype | 512 × 3, float64 | 600.0 | 400.0 | 1.50× faster |
| Arguments: transpose axes | 512 × 3, float64 | 450.0 | 300.0 | 1.50× faster |
| random.rand | 1,024 elements | 3,776.0 | 2,514.0 | 1.50× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,360.0 | 1,570.0 | 1.50× faster |
| var | 3 elements | 4,838.0 | 3,213.5 | 1.51× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,900.0 | 2,590.0 | 1.51× faster |
| atleast 1d | 1,024 elements | 215.0 | 142.5 | 1.51× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 830.0 | 550.0 | 1.51× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 830.0 | 550.0 | 1.51× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,150.0 | 4,060.0 | 1.51× faster |
| integer divmod | 1,024 elements, int64 | 2,040.7 | 1,345.2 | 1.52× faster |
| Output reuse: signbit | 512 × 3, float64 | 440.0 | 290.0 | 1.52× faster |
| greater | 1,024 elements | 418.1 | 275.1 | 1.52× faster |
| integer greater equal | 1,024 elements, int64 | 418.9 | 275.6 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 2,500.0 | 1.52× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 2,500.0 | 1.52× faster |
| Output reuse: arctan | 8 × 3, float64 | 380.0 | 250.0 | 1.52× faster |
| var | 1,024 elements | 5,696.0 | 3,746.0 | 1.52× faster |
| float64 | scalar 3 | 122.5 | 80.5 | 1.52× faster |
| float64 | scalar 1,024 | 122.5 | 80.5 | 1.52× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,150.0 | 4,040.0 | 1.52× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,505.0 | 4,920.0 | 1.53× faster |
| integer remainder | 1,024 elements, int64 | 1,710.2 | 1,120.1 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,500.0 | 3,600.0 | 1.53× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,600.0 | 1,700.0 | 1.53× faster |
| Arguments: take clip | 512 × 3, float64 | 1,990.0 | 1,300.0 | 1.53× faster |
| integer greater | 1,024 elements, int64 | 417.8 | 272.9 | 1.53× faster |
| atleast 1d | 3 elements | 226.0 | 147.5 | 1.53× faster |
| integer equal | 1,024 elements, int64 | 424.6 | 276.9 | 1.53× faster |
| integer mod | 1,024 elements, int64 | 1,714.8 | 1,115.3 | 1.54× faster |
| isinf | 1,024 elements | 404.5 | 263.0 | 1.54× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,000.0 | 3,250.0 | 1.54× faster |
| deg2rad | 3 elements | 225.9 | 146.8 | 1.54× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,850.0 | 2,500.0 | 1.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 2,200.0 | 1.55× faster |
| pow | 1,024 elements | 7,179.8 | 4,645.7 | 1.55× faster |
| degrees | 3 elements | 227.4 | 147.1 | 1.55× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,300.0 | 840.0 | 1.55× faster |
| integer less | 1,024 elements, int64 | 425.6 | 274.9 | 1.55× faster |
| Output reuse: square | 8 × 3, float64 | 310.0 | 200.0 | 1.55× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,731.1 | 1,113.9 | 1.55× faster |
| less | 1,024 elements | 424.2 | 272.9 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,800.0 | 1.56× faster |
| greater equal | 1,024 elements | 431.6 | 277.3 | 1.56× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,820.0 | 1,810.0 | 1.56× faster |
| isnan | 1,024 elements | 409.5 | 262.5 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,750.0 | 2,400.0 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,000.0 | 3,200.0 | 1.56× faster |
| remainder | 3 elements | 264.6 | 169.3 | 1.56× faster |
| pow | 3 elements | 271.1 | 173.3 | 1.56× faster |
| less equal | 1,024 elements | 426.7 | 272.3 | 1.57× faster |
| iterable | 3 elements | 110.5 | 70.5 | 1.57× faster |
| mod | 3 elements | 263.5 | 168.1 | 1.57× faster |
| power | 1,024 elements | 7,176.8 | 4,569.9 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: round | 512 × 3, float64 | 990.0 | 630.0 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,350.0 | 1.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 3,300.0 | 1.58× faster |
| Output reuse: log1p | 8 × 3, float64 | 410.0 | 260.0 | 1.58× faster |
| subtract | 3 elements | 256.6 | 162.6 | 1.58× faster |
| Output reuse: trunc | 8 × 3, float64 | 300.0 | 190.0 | 1.58× faster |
| radians | 3 elements | 228.0 | 144.3 | 1.58× faster |
| Arguments: bincount weights | 512 elements | 980.0 | 620.0 | 1.58× faster |
| Output reuse: abs | 512 × 3, float64 | 490.0 | 310.0 | 1.58× faster |
| Output reuse: ceil | 512 × 3, float64 | 490.0 | 310.0 | 1.58× faster |
| integer operator.less equal | 1,024 elements, int64 | 434.2 | 274.6 | 1.58× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 9,800.0 | 1.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 950.0 | 600.0 | 1.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 950.0 | 600.0 | 1.58× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 2,400.0 | 1.58× faster |
| iterable | 1,024 elements | 112.5 | 71.0 | 1.58× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,450.0 | 4,700.0 | 1.59× faster |
| Array method: astype | 1,024 elements | 480.9 | 303.3 | 1.59× faster |
| Arguments: empty like shape | 8 × 3, float64 | 365.0 | 230.0 | 1.59× faster |
| Output reuse: divide | 512 × 3, float64 | 730.0 | 460.0 | 1.59× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,700.0 | 8,000.0 | 1.59× faster |
| integer operator.greater equal | 1,024 elements, int64 | 434.9 | 273.9 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| arcsin | 1,024 elements | 4,099.0 | 2,578.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 2,200.0 | 1.59× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 2,200.0 | 1.59× faster |
| Output reuse: log | 8 × 3, float64 | 390.0 | 245.0 | 1.59× faster |
| round.decimals | 1,024 elements | 2,276.0 | 1,427.5 | 1.59× faster |
| add | 3 elements | 258.8 | 162.2 | 1.60× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,750.0 | 6,100.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 750.0 | 1.60× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 750.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 800.0 | 500.0 | 1.60× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| integer operator.equal | 1,024 elements, int64 | 435.3 | 272.0 | 1.60× faster |
| multiply | 3 elements | 257.5 | 160.8 | 1.60× faster |
| integer operator.less | 1,024 elements, int64 | 440.1 | 274.8 | 1.60× faster |
| Array method: copy | 1,024 elements | 332.1 | 206.8 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 2,300.0 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 2,300.0 | 1.61× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,800.0 | 1.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,450.0 | 900.0 | 1.61× faster |
| bitwise xor | 1,024 elements | 483.4 | 299.9 | 1.61× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 3,100.0 | 1.61× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,000.0 | 6,200.0 | 1.61× faster |
| where(condition): 2d | 8 × 2 | 500.0 | 310.0 | 1.61× faster |
| Output reuse: floor | 512 × 3, float64 | 500.0 | 310.0 | 1.61× faster |
| floor divide | 1,024 elements | 5,084.3 | 3,151.2 | 1.61× faster |
| rad2deg | 3 elements | 231.4 | 143.4 | 1.61× faster |
| frombuffer.writable | 3 elements | 194.5 | 120.5 | 1.61× faster |
| Array method: copy | 3 elements | 179.9 | 111.4 | 1.61× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,390.0 | 860.0 | 1.62× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 485.0 | 300.0 | 1.62× faster |
| remainder | 1,024 elements | 5,118.5 | 3,163.0 | 1.62× faster |
| fromiter | 3 elements | 428.5 | 264.5 | 1.62× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,900.0 | 6,100.0 | 1.62× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,900.0 | 6,100.0 | 1.62× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,900.0 | 6,100.0 | 1.62× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| Output reuse: log2 | 8 × 3, float64 | 390.0 | 240.0 | 1.62× faster |
| Arguments: take clip | 8 × 3, float64 | 830.0 | 510.0 | 1.63× faster |
| Output reuse: minimum | 512 × 3, float64 | 880.0 | 540.0 | 1.63× faster |
| Output reuse: arcsin | 8 × 3, float64 | 400.0 | 245.0 | 1.63× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,290.0 | 790.0 | 1.63× faster |
| Output reuse: rint | 512 × 3, float64 | 490.0 | 300.0 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,200.0 | 1.64× faster |
| integer less equal | 1,024 elements, int64 | 446.8 | 273.0 | 1.64× faster |
| fmin | 1,024 elements | 452.0 | 276.0 | 1.64× faster |
| mod | 1,024 elements | 5,114.9 | 3,122.3 | 1.64× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,900.0 | 3,600.0 | 1.64× faster |
| Array method: flatten | 3 elements | 183.9 | 112.1 | 1.64× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,299.5 | 1,400.0 | 1.64× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,150.0 | 700.0 | 1.64× faster |
| Array protocol: unpickle | 3 int64 elements | 2,713.9 | 1,651.3 | 1.64× faster |
| Output reuse: negative | 512 × 3, float64 | 510.0 | 310.0 | 1.65× faster |
| Output reuse: expm1 | 8 × 3, float64 | 395.0 | 240.0 | 1.65× faster |
| trunc | 3 elements | 242.0 | 147.0 | 1.65× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,700.0 | 1.65× faster |
| Output reuse: maximum | 512 × 3, float64 | 890.0 | 540.0 | 1.65× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,200.0 | 7,400.0 | 1.65× faster |
| sin out | 8 elements | 330.0 | 200.0 | 1.65× faster |
| bitwise and | 1,024 elements | 497.9 | 301.7 | 1.65× faster |
| Array method: flatten | 1,024 elements | 349.1 | 211.4 | 1.65× faster |
| Array method: all | 1,024 elements | 850.3 | 514.4 | 1.65× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 7,500.0 | 1.65× faster |
| log1p | 1,024 elements | 4,987.0 | 3,015.5 | 1.65× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 6,700.0 | 1.66× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 6,700.0 | 1.66× faster |
| vecdot | 1,024 elements | 861.0 | 519.5 | 1.66× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,710.0 | 4,650.0 | 1.66× faster |
| fmax | 1,024 elements | 453.5 | 273.5 | 1.66× faster |
| operator.xor | 1,024 elements | 509.1 | 306.2 | 1.66× faster |
| Output reuse: logical not | 512 × 3, float64 | 990.0 | 595.0 | 1.66× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,000.0 | 600.0 | 1.67× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,250.0 | 750.0 | 1.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| bitwise or | 1,024 elements | 502.3 | 300.6 | 1.67× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,245.0 | 9,720.0 | 1.67× faster |
| integer maximum | 1,024 elements, int64 | 451.4 | 270.0 | 1.67× faster |
| Output reuse: exp | 8 × 3, float64 | 385.0 | 230.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,150.0 | 1.67× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,294.9 | 4,350.0 | 1.68× faster |
| integer not equal | 1,024 elements, int64 | 462.2 | 275.6 | 1.68× faster |
| Output reuse: take | 8 × 3, float64 | 1,150.0 | 685.0 | 1.68× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 503.5 | 299.8 | 1.68× faster |
| integer operator.greater | 1,024 elements, int64 | 472.5 | 281.3 | 1.68× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,200.0 | 2,500.0 | 1.68× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,200.0 | 2,500.0 | 1.68× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 2,500.0 | 1.68× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 420.0 | 250.0 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,700.0 | 2,200.0 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 2,200.0 | 1.68× faster |
| frombuffer.writable | 1,024 elements | 198.5 | 118.0 | 1.68× faster |
| integer subtract | 1,024 elements, int64 | 506.1 | 300.6 | 1.68× faster |
| around.decimals | 1,024 elements | 2,356.5 | 1,399.0 | 1.68× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 5,800.0 | 1.69× faster |
| Output reuse: log | 512 × 3, float64 | 5,560.0 | 3,290.0 | 1.69× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,560.0 | 3,290.0 | 1.69× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,550.0 | 2,100.0 | 1.69× faster |
| fabs | 3 elements | 247.0 | 146.0 | 1.69× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 503.4 | 297.5 | 1.69× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 610.0 | 360.0 | 1.69× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 390.0 | 230.0 | 1.70× faster |
| not equal | 1,024 elements | 462.8 | 272.4 | 1.70× faster |
| in-place floor divide | 3 elements | 850.0 | 500.0 | 1.70× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,700.0 | 5,700.0 | 1.70× faster |
| log | 1,024 elements | 3,664.5 | 2,152.5 | 1.70× faster |
| left shift | 1,024 elements | 541.6 | 318.0 | 1.70× faster |
| take | 1,024 elements | 1,380.0 | 810.0 | 1.70× faster |
| prod | 1,024 elements | 2,212.5 | 1,297.5 | 1.71× faster |
| arcsinh | 1,024 elements | 6,871.0 | 4,028.5 | 1.71× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,650.0 | 1,550.0 | 1.71× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 3,100.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,680.0 | 980.0 | 1.71× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,800.0 | 5,700.0 | 1.72× faster |
| Output reuse: sign | 8 × 3, float64 | 310.0 | 180.0 | 1.72× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 620.0 | 360.0 | 1.72× faster |
| integer divmod | 3 elements, int64 | 570.6 | 331.2 | 1.72× faster |
| floor divide | 3 elements | 265.6 | 154.0 | 1.72× faster |
| trunc | 1,024 elements | 397.0 | 230.0 | 1.73× faster |
| Arguments: empty like shape | 512 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 415.0 | 240.0 | 1.73× faster |
| signbit | 1,024 elements | 356.0 | 205.5 | 1.73× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| atleast 2d | 1,024 elements | 386.5 | 222.0 | 1.74× faster |
| fmin.different | 1,024 elements | 420.5 | 241.5 | 1.74× faster |
| Output reuse: concatenate | 8 × 3, float64 | 610.0 | 350.0 | 1.74× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,050.0 | 6,900.0 | 1.75× faster |
| integer minimum | 1,024 elements, int64 | 442.0 | 252.8 | 1.75× faster |
| right shift | 1,024 elements | 580.5 | 331.9 | 1.75× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,200.0 | 2,400.0 | 1.75× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,600.0 | 3,200.0 | 1.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| Arguments: take wrap | 8 × 3, float64 | 840.0 | 480.0 | 1.75× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 525.0 | 300.0 | 1.75× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 11,090.0 | 6,320.0 | 1.75× faster |
| Output reuse: log10 | 8 × 3, float64 | 430.0 | 245.0 | 1.76× faster |
| integer operator.not equal | 1,024 elements, int64 | 483.9 | 275.1 | 1.76× faster |
| 2D vector subtraction | pre-existing rows | 286.9 | 162.9 | 1.76× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 2,100.0 | 1.76× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 2,100.0 | 1.76× faster |
| 3D vector component-wise multiplication | pre-existing rows | 281.9 | 159.9 | 1.76× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,700.0 | 1.76× faster |
| sqrt out | 8 elements | 300.0 | 170.0 | 1.76× faster |
| Output reuse: rint | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| integer operator.multiply | 1,024 elements, int64 | 668.5 | 378.5 | 1.77× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 3,000.0 | 1.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,650.0 | 1,500.0 | 1.77× faster |
| 2D vector addition | pre-existing rows | 286.0 | 161.8 | 1.77× faster |
| copysign | 3 elements | 260.0 | 147.0 | 1.77× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 230.8 | 130.4 | 1.77× faster |
| diagonal | 1 × 3 | 531.5 | 300.0 | 1.77× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 2,200.0 | 1.77× faster |
| operator.right shift | 1,024 elements | 592.8 | 334.4 | 1.77× faster |
| Output reuse: less | 512 × 3, float64 | 630.0 | 355.0 | 1.77× faster |
| bincount | 3 elements | 274.5 | 154.5 | 1.78× faster |
| integer operator.subtract | 1,024 elements, int64 | 523.0 | 294.3 | 1.78× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 2,250.0 | 1.78× faster |
| integer multiply | 1,024 elements, int64 | 655.6 | 368.7 | 1.78× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 2,300.0 | 1.78× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| fmin | 3 elements | 268.0 | 150.0 | 1.79× faster |
| fmax | 3 elements | 270.0 | 151.0 | 1.79× faster |
| logical or | 1,024 elements | 789.0 | 441.0 | 1.79× faster |
| isfinite | 1,024 elements | 393.0 | 219.5 | 1.79× faster |
| logical and | 1,024 elements | 796.4 | 444.8 | 1.79× faster |
| square | 1,024 elements | 420.0 | 234.5 | 1.79× faster |
| square | 3 elements | 260.0 | 145.0 | 1.79× faster |
| Output reuse: sqrt | 8 × 3, float64 | 305.0 | 170.0 | 1.79× faster |
| Output reuse: tan | 8 × 3, float64 | 395.0 | 220.0 | 1.80× faster |
| sinh | 3 elements | 246.5 | 137.0 | 1.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,800.0 | 1,000.0 | 1.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 3,000.0 | 1.80× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| in-place mod | 3 elements | 900.0 | 500.0 | 1.80× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 540.0 | 300.0 | 1.80× faster |
| Output reuse: equal | 512 × 3, float64 | 630.0 | 350.0 | 1.80× faster |
| Output reuse: less equal | 512 × 3, float64 | 630.0 | 350.0 | 1.80× faster |
| Output reuse: greater equal | 512 × 3, float64 | 630.0 | 350.0 | 1.80× faster |
| operator.left shift | 1,024 elements | 564.7 | 313.3 | 1.80× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,450.0 | 6,350.0 | 1.80× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,100.0 | 5,600.0 | 1.80× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,100.0 | 5,600.0 | 1.80× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,590.6 | 2,533.4 | 1.81× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,600.0 | 1.81× faster |
| 3D vector addition | pre-existing rows | 290.1 | 160.0 | 1.81× faster |
| rint | 1,024 elements | 376.5 | 207.0 | 1.82× faster |
| random.uniform | 1,024 elements | 4,778.5 | 2,624.0 | 1.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 5,600.0 | 1.82× faster |
| 3D vector subtraction | pre-existing rows | 293.0 | 160.8 | 1.82× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,100.0 | 2,250.0 | 1.82× faster |
| frombuffer | 1,024 elements | 221.5 | 121.5 | 1.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 1,700.0 | 1.82× faster |
| Arguments: tobytes order | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: abs | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: negative | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: ceil | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: isnan | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: isinf | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: isfinite | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: signbit | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: invert | 8 × 3, int64 | 310.0 | 170.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,200.0 | 2,300.0 | 1.83× faster |
| Output reuse: greater | 512 × 3, float64 | 630.0 | 345.0 | 1.83× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 950.0 | 520.0 | 1.83× faster |
| arctan2 | 3 elements | 271.3 | 148.5 | 1.83× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 530.0 | 290.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: exp | 512 × 3, float64 | 4,850.0 | 2,640.0 | 1.84× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,300.0 | 5,600.0 | 1.84× faster |
| Output reuse: sinh | 8 × 3, float64 | 460.0 | 250.0 | 1.84× faster |
| ceil | 1,024 elements | 392.7 | 213.4 | 1.84× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,950.0 | 1,600.0 | 1.84× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,800.0 | 6,400.0 | 1.84× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 650.0 | 1.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 650.0 | 1.85× faster |
| floor | 1,024 elements | 393.0 | 212.8 | 1.85× faster |
| log2 | 1,024 elements | 3,885.5 | 2,099.5 | 1.85× faster |
| Output reuse: tan | 512 × 3, float64 | 6,110.0 | 3,300.0 | 1.85× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,830.0 | 16,109.9 | 1.85× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 700.0 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 700.0 | 1.86× faster |
| Output reuse: cos | 8 × 3, float64 | 390.0 | 210.0 | 1.86× faster |
| Output reuse: right shift | 8 × 3, int64 | 520.0 | 280.0 | 1.86× faster |
| arcsinh | 3 elements | 257.5 | 138.5 | 1.86× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,600.0 | 5,700.0 | 1.86× faster |
| 2D vector component-wise multiplication | pre-existing rows | 313.8 | 168.7 | 1.86× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,530.0 | 3,510.0 | 1.86× faster |
| Output reuse: floor divide | 8 × 3, float64 | 540.0 | 290.0 | 1.86× faster |
| operator.divmod | 3 elements | 599.1 | 321.6 | 1.86× faster |
| diagonal | 32 × 32 | 552.5 | 296.5 | 1.86× faster |
| exp | 1,024 elements | 3,175.5 | 1,704.0 | 1.86× faster |
| Output reuse: clip | 512 × 3, float64 | 1,920.0 | 1,030.0 | 1.86× faster |
| atleast 2d | 3 elements | 397.5 | 213.0 | 1.87× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 3,000.0 | 1.87× faster |
| true divide | 3 elements | 249.3 | 133.5 | 1.87× faster |
| Output reuse: right shift | 512 × 3, int64 | 785.0 | 420.0 | 1.87× faster |
| divide | 3 elements | 248.5 | 132.8 | 1.87× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,249.5 | 6,000.0 | 1.87× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12,000.0 | 6,400.0 | 1.88× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 600.0 | 320.0 | 1.88× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,450.0 | 6,100.0 | 1.88× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,360.0 | 4,450.0 | 1.88× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,100.0 | 5,900.0 | 1.88× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,700.0 | 1.88× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 640.0 | 340.0 | 1.88× faster |
| Output reuse: positive | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| Output reuse: floor | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,450.0 | 1,300.0 | 1.88× faster |
| Array method: max | 1,024 elements | 468.8 | 248.6 | 1.89× faster |
| Output reuse: not equal | 512 × 3, float64 | 670.0 | 355.0 | 1.89× faster |
| unique: return counts | 512 elements | 7,655.0 | 4,050.0 | 1.89× faster |
| Output reuse: fmax | 512 × 3, float64 | 870.0 | 460.0 | 1.89× faster |
| bincount | 1,024 elements | 1,263.5 | 668.0 | 1.89× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 2,800.0 | 1.89× faster |
| Output reuse: remainder | 8 × 3, float64 | 530.0 | 280.0 | 1.89× faster |
| integer true divide | 1,024 elements, int64 | 1,270.9 | 671.4 | 1.89× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,235.0 | 1,180.0 | 1.89× faster |
| rint | 3 elements | 236.0 | 124.5 | 1.90× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,200.0 | 5,900.0 | 1.90× faster |
| log10 | 3 elements | 247.0 | 130.0 | 1.90× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,600.0 | 6,100.0 | 1.90× faster |
| Output reuse: fmin | 512 × 3, float64 | 875.0 | 460.0 | 1.90× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,525.0 | 16,045.0 | 1.90× faster |
| Output reuse: vecdot | 8 × 3, float64 | 590.0 | 310.0 | 1.90× faster |
| integer divide | 1,024 elements, int64 | 1,275.5 | 670.0 | 1.90× faster |
| integer power | 1,024 elements, int64 | 1,558.6 | 818.4 | 1.90× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,050.0 | 1,600.0 | 1.91× faster |
| Array method: min | 1,024 elements | 465.9 | 244.1 | 1.91× faster |
| Output reuse: arccos | 8 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 880.0 | 460.0 | 1.91× faster |
| Array method: astype | 3 elements | 228.2 | 119.1 | 1.92× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,250.0 | 1.92× faster |
| logical xor | 3 elements | 269.0 | 140.1 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,300.0 | 1.92× faster |
| negative | 1,024 elements | 394.9 | 205.2 | 1.92× faster |
| log1p | 3 elements | 243.5 | 126.5 | 1.92× faster |
| integer pow | 1,024 elements, int64 | 1,670.3 | 867.7 | 1.92× faster |
| Output reuse: left shift | 8 × 3, int64 | 520.0 | 270.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 2,800.0 | 1.93× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,800.0 | 5,600.0 | 1.93× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,350.0 | 700.0 | 1.93× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,200.0 | 5,800.0 | 1.93× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,600.0 | 2,900.0 | 1.93× faster |
| integer negative | 1,024 elements, int64 | 379.1 | 196.2 | 1.93× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,600.0 | 6,000.0 | 1.93× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| logical or | 3 elements | 261.6 | 135.3 | 1.93× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,340.0 | 1,210.0 | 1.93× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 890.0 | 460.0 | 1.93× faster |
| logical not | 1,024 elements | 738.6 | 381.7 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,550.0 | 1.94× faster |
| isfinite | 3 elements | 276.0 | 142.5 | 1.94× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 1,600.0 | 1.94× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,300.0 | 670.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,294.6 | 665.3 | 1.95× faster |
| arcsin | 3 elements | 245.5 | 126.0 | 1.95× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 16,000.0 | 8,200.0 | 1.95× faster |
| Output reuse: sin | 8 × 3, float64 | 410.0 | 210.0 | 1.95× faster |
| integer operator.power | 1,024 elements, int64 | 1,581.0 | 808.3 | 1.96× faster |
| expm1 | 3 elements | 242.5 | 123.5 | 1.96× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,750.0 | 1,400.0 | 1.96× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,800.0 | 6,000.0 | 1.97× faster |
| Output reuse: invert | 512 × 3, int64 | 590.0 | 300.0 | 1.97× faster |
| ndim | 3 elements | 173.5 | 88.0 | 1.97× faster |
| empty like | 3 elements | 222.5 | 112.5 | 1.98× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,450.0 | 2,750.0 | 1.98× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 5,900.0 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,000.0 | 6,050.0 | 1.98× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,100.0 | 6,600.0 | 1.98× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 372.5 | 187.5 | 1.99× faster |
| log2 | 3 elements | 240.5 | 121.0 | 1.99× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,930.0 | 970.0 | 1.99× faster |
| logical and | 3 elements | 261.1 | 131.0 | 1.99× faster |
| linalg.norm | 1,024 elements | 1,267.1 | 634.2 | 2.00× faster |
| sin | 3 elements | 240.5 | 120.3 | 2.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,600.0 | 5,800.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,400.0 | 700.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 450.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: astype dtype | 8 × 3, float64 | 280.0 | 140.0 | 2.00× faster |
| Output reuse: fabs | 8 × 3, float64 | 340.0 | 170.0 | 2.00× faster |
| column stack | 1,024 elements | 1,670.5 | 835.0 | 2.00× faster |
| arctan | 3 elements | 248.5 | 124.0 | 2.00× faster |
| maximum | 3 elements | 258.6 | 128.8 | 2.01× faster |
| interp.periodic | 1,024 elements | 25,618.5 | 12,749.5 | 2.01× faster |
| integer add | 1,024 elements, int64 | 500.4 | 248.9 | 2.01× faster |
| log | 3 elements | 241.5 | 120.0 | 2.01× faster |
| exp | 3 elements | 239.5 | 119.0 | 2.01× faster |
| absolute | 1,024 elements | 393.3 | 195.3 | 2.01× faster |
| arange | 3 elements | 301.6 | 149.7 | 2.01× faster |
| fmin.different | 3 elements | 237.0 | 117.5 | 2.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,800.0 | 10,800.0 | 2.02× faster |
| Output reuse: take | 512 × 3, float64 | 2,140.0 | 1,060.0 | 2.02× faster |
| ceil | 3 elements | 230.7 | 114.0 | 2.02× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,150.0 | 2,050.0 | 2.02× faster |
| Output reuse: left shift | 512 × 3, int64 | 830.0 | 410.0 | 2.02× faster |
| integer less equal | 3 elements, int64 | 255.1 | 125.7 | 2.03× faster |
| frombuffer | 3 elements | 234.5 | 115.5 | 2.03× faster |
| normalize | 1,024 elements | 1,988.7 | 979.5 | 2.03× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,250.0 | 1,600.0 | 2.03× faster |
| abs | 1,024 elements | 393.8 | 193.8 | 2.03× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,050.0 | 1,500.0 | 2.03× faster |
| copy | 1,024 elements | 481.0 | 236.5 | 2.03× faster |
| where(condition): 1d | 512 elements | 1,200.0 | 590.0 | 2.03× faster |
| minimum | 3 elements | 260.2 | 127.9 | 2.03× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,850.0 | 1,400.0 | 2.04× faster |
| integer not equal | 3 elements, int64 | 256.2 | 125.8 | 2.04× faster |
| bitwise or | 3 elements | 253.8 | 124.6 | 2.04× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,100.0 | 540.0 | 2.04× faster |
| integer less | 3 elements, int64 | 256.9 | 125.8 | 2.04× faster |
| hypot | 3 elements | 263.0 | 128.7 | 2.04× faster |
| right shift | 3 elements | 254.1 | 124.1 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 2,000.0 | 2.05× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,700.0 | 5,700.0 | 2.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,900.0 | 2.05× faster |
| integer greater equal | 3 elements, int64 | 260.3 | 126.8 | 2.05× faster |
| integer operator.add | 1,024 elements, int64 | 516.5 | 251.3 | 2.06× faster |
| isnan | 3 elements | 259.0 | 126.0 | 2.06× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,750.0 | 6,200.0 | 2.06× faster |
| copy | 3 elements | 309.5 | 150.5 | 2.06× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,350.0 | 6,000.0 | 2.06× faster |
| integer power | 3 elements, int64 | 257.8 | 125.2 | 2.06× faster |
| integer equal | 3 elements, int64 | 262.3 | 127.3 | 2.06× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,505.0 | 730.0 | 2.06× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,300.0 | 1,600.0 | 2.06× faster |
| equal | 3 elements | 261.1 | 126.5 | 2.06× faster |
| bitwise and | 3 elements | 254.6 | 123.3 | 2.06× faster |
| arccos | 3 elements | 235.5 | 114.0 | 2.07× faster |
| integer greater | 3 elements, int64 | 257.0 | 124.4 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,450.0 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,450.0 | 2.07× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,450.0 | 2.07× faster |
| ndim | 1,024 elements | 179.0 | 86.5 | 2.07× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,400.0 | 2.07× faster |
| squeeze | 1 × 16 × 64 | 251.0 | 121.0 | 2.07× faster |
| floor | 3 elements | 233.2 | 112.4 | 2.07× faster |
| less | 3 elements | 261.8 | 126.1 | 2.08× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,250.0 | 5,900.0 | 2.08× faster |
| 2D vector component-wise division | pre-existing rows | 273.6 | 131.7 | 2.08× faster |
| expm1 | 1,024 elements | 3,863.5 | 1,858.0 | 2.08× faster |
| signbit | 3 elements | 257.0 | 123.5 | 2.08× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,700.0 | 6,100.0 | 2.08× faster |
| greater equal | 3 elements | 260.9 | 125.2 | 2.08× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,100.0 | 3,400.0 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 2,200.0 | 2.09× faster |
| less equal | 3 elements | 265.2 | 126.8 | 2.09× faster |
| cos | 3 elements | 229.6 | 109.7 | 2.09× faster |
| tan | 1,024 elements | 4,609.1 | 2,201.1 | 2.09× faster |
| not equal | 3 elements | 262.4 | 125.3 | 2.09× faster |
| bitwise xor | 3 elements | 257.3 | 122.7 | 2.10× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,800.0 | 6,100.0 | 2.10× faster |
| integer floor divide | 3 elements, int64 | 262.5 | 125.0 | 2.10× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 420.0 | 200.0 | 2.10× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,640.0 | 780.0 | 2.10× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,300.0 | 6,800.0 | 2.10× faster |
| integer subtract | 3 elements, int64 | 257.4 | 122.0 | 2.11× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,800.0 | 2.11× faster |
| in-place floor divide | 1,024 elements | 1,900.0 | 900.0 | 2.11× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,650.0 | 2,200.0 | 2.11× faster |
| greater | 3 elements | 264.5 | 124.9 | 2.12× faster |
| integer add | 3 elements, int64 | 252.9 | 119.4 | 2.12× faster |
| Output reuse: power | 512 × 3, float64 | 10,680.0 | 5,040.0 | 2.12× faster |
| tan | 3 elements | 234.5 | 110.4 | 2.12× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,600.0 | 2.12× faster |
| in-place bitwise xor | 3 elements | 850.0 | 400.0 | 2.12× faster |
| isscalar | 3 elements | 530.5 | 249.5 | 2.13× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 2,300.0 | 2.13× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,900.0 | 2,300.0 | 2.13× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,200.0 | 2,900.0 | 2.14× faster |
| Output reuse: expm1 | 512 × 3, float64 | 6,140.0 | 2,870.0 | 2.14× faster |
| integer operator.negative | 1,024 elements, int64 | 415.2 | 194.0 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| integer positive | 3 elements, int64 | 224.6 | 104.8 | 2.14× faster |
| isinf | 3 elements | 268.5 | 125.0 | 2.15× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,400.0 | 650.0 | 2.15× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,400.0 | 650.0 | 2.15× faster |
| isscalar | 1,024 elements | 532.0 | 247.0 | 2.15× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| left shift | 3 elements | 267.6 | 123.8 | 2.16× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 34,675.0 | 16,010.0 | 2.17× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,200.0 | 2.17× faster |
| bitwise not | 3 elements | 226.2 | 104.2 | 2.17× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,700.0 | 1,700.0 | 2.18× faster |
| integer remainder | 3 elements, int64 | 259.9 | 119.3 | 2.18× faster |
| Output reuse: power | 8 × 3, float64 | 610.0 | 280.0 | 2.18× faster |
| integer negative | 3 elements, int64 | 227.1 | 104.2 | 2.18× faster |
| sign | 3 elements | 231.5 | 106.2 | 2.18× faster |
| integer mod | 3 elements, int64 | 261.6 | 120.0 | 2.18× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,200.0 | 550.0 | 2.18× faster |
| bitwise invert | 3 elements | 226.5 | 103.8 | 2.18× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,900.0 | 5,900.0 | 2.19× faster |
| integer multiply | 3 elements, int64 | 258.0 | 117.8 | 2.19× faster |
| Output reuse: add | 8 × 3, float64 | 460.0 | 210.0 | 2.19× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 14,350.0 | 6,550.0 | 2.19× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,130.0 | 515.0 | 2.19× faster |
| integer maximum | 3 elements, int64 | 255.3 | 116.2 | 2.20× faster |
| invert | 3 elements | 229.6 | 104.5 | 2.20× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| integer operator.not equal | 3 elements, int64 | 278.6 | 126.6 | 2.20× faster |
| positive | 3 elements | 229.6 | 104.3 | 2.20× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,800.0 | 5,800.0 | 2.21× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,800.0 | 5,800.0 | 2.21× faster |
| Output reuse: hypot | 8 × 3, float64 | 530.0 | 240.0 | 2.21× faster |
| integer operator.less | 3 elements, int64 | 277.9 | 125.8 | 2.21× faster |
| logical not | 3 elements | 231.7 | 104.7 | 2.21× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 450.0 | 2.22× faster |
| integer operator.greater equal | 3 elements, int64 | 280.9 | 126.4 | 2.22× faster |
| Array protocol: pickle | 3 int64 elements | 4,446.5 | 1,998.2 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,800.0 | 4,400.0 | 2.23× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,100.0 | 9,900.0 | 2.23× faster |
| integer operator.less equal | 3 elements, int64 | 281.1 | 125.9 | 2.23× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,300.0 | 5,500.0 | 2.24× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,700.0 | 2,100.0 | 2.24× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 6,300.0 | 2.24× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 35,990.0 | 16,040.0 | 2.24× faster |
| Output reuse: divide | 8 × 3, float64 | 460.0 | 205.0 | 2.24× faster |
| empty like | 1,024 elements | 250.5 | 111.5 | 2.25× faster |
| integer operator.greater | 3 elements, int64 | 280.8 | 124.9 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,150.0 | 1,400.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,150.0 | 1,400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| in-place bitwise and | 3 elements | 900.0 | 400.0 | 2.25× faster |
| size | 1,024 elements | 207.0 | 92.0 | 2.25× faster |
| integer minimum | 3 elements, int64 | 258.1 | 114.6 | 2.25× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,400.0 | 5,500.0 | 2.25× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,600.0 | 4,700.0 | 2.26× faster |
| operator.floordiv | 3 elements | 279.6 | 123.9 | 2.26× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,085.0 | 480.0 | 2.26× faster |
| integer operator.bitwise or | 3 elements, int64 | 278.5 | 123.2 | 2.26× faster |
| integer abs | 3 elements, int64 | 227.5 | 100.6 | 2.26× faster |
| copysign | 1,024 elements | 706.0 | 312.0 | 2.26× faster |
| integer operator.bitwise and | 3 elements, int64 | 279.8 | 123.6 | 2.26× faster |
| integer operator.equal | 3 elements, int64 | 286.3 | 126.4 | 2.27× faster |
| size | 3 elements | 208.5 | 92.0 | 2.27× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,500.0 | 2.27× faster |
| integer operator.power | 3 elements, int64 | 285.3 | 125.8 | 2.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,500.0 | 5,950.0 | 2.27× faster |
| 3D vector component-wise division | pre-existing rows | 296.6 | 130.5 | 2.27× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,450.0 | 2.28× faster |
| column stack | 3 elements | 1,168.0 | 512.0 | 2.28× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,800.0 | 2,100.0 | 2.29× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| operator.xor | 3 elements | 281.9 | 123.3 | 2.29× faster |
| operator.left shift | 3 elements | 282.6 | 123.6 | 2.29× faster |
| operator.right shift | 3 elements | 279.3 | 122.0 | 2.29× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,150.0 | 500.0 | 2.30× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 460.0 | 200.0 | 2.30× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 460.0 | 200.0 | 2.30× faster |
| Output reuse: minimum | 8 × 3, float64 | 460.0 | 200.0 | 2.30× faster |
| Output reuse: cos | 512 × 3, float64 | 5,820.0 | 2,530.0 | 2.30× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,925.0 | 1,270.0 | 2.30× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,970.0 | 3,460.0 | 2.30× faster |
| integer absolute | 3 elements, int64 | 232.1 | 100.0 | 2.32× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,200.0 | 3,100.0 | 2.32× faster |
| integer positive | 1,024 elements, int64 | 464.2 | 199.8 | 2.32× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,700.0 | 4,600.0 | 2.33× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,250.0 | 4,400.0 | 2.33× faster |
| vstack | 1,024 elements | 1,651.5 | 708.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 8,700.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 600.0 | 2.33× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,200.0 | 2.33× faster |
| Output reuse: round | 8 × 3, float64 | 770.0 | 330.0 | 2.33× faster |
| result type | 1,024 elements | 174.1 | 74.6 | 2.33× faster |
| negative | 3 elements | 231.5 | 99.1 | 2.34× faster |
| integer pow | 3 elements, int64 | 294.8 | 126.1 | 2.34× faster |
| bitwise invert | 1,024 elements | 461.5 | 197.4 | 2.34× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,655.0 | 4,980.0 | 2.34× faster |
| integer operator.invert | 1,024 elements, int64 | 474.4 | 202.2 | 2.35× faster |
| Output reuse: subtract | 8 × 3, float64 | 470.0 | 200.0 | 2.35× faster |
| Output reuse: multiply | 8 × 3, float64 | 470.0 | 200.0 | 2.35× faster |
| Output reuse: fmin | 8 × 3, float64 | 470.0 | 200.0 | 2.35× faster |
| result type | 3 elements | 173.6 | 73.7 | 2.36× faster |
| sqrt | 3 elements | 231.6 | 98.3 | 2.36× faster |
| integer operator.add | 3 elements, int64 | 280.4 | 118.9 | 2.36× faster |
| integer operator.negative | 3 elements, int64 | 245.3 | 104.0 | 2.36× faster |
| absolute | 3 elements | 229.8 | 97.1 | 2.37× faster |
| log10 | 1,024 elements | 5,287.0 | 2,233.0 | 2.37× faster |
| Output reuse: copysign | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,780.0 | 2,860.0 | 2.37× faster |
| integer operator.remainder | 3 elements, int64 | 279.0 | 117.5 | 2.37× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,849.5 | 1,200.0 | 2.37× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,900.0 | 800.0 | 2.38× faster |
| 2D vector unary plus | pre-existing rows | 248.7 | 104.6 | 2.38× faster |
| Output reuse: stack | 512 × 3, float64 | 5,020.0 | 2,110.0 | 2.38× faster |
| abs | 3 elements | 232.0 | 97.3 | 2.38× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| unravel index | 3 elements | 505.0 | 211.5 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,800.0 | 2,000.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,080.0 | 450.0 | 2.40× faster |
| Arguments: tobytes order | 512 × 3, float64 | 840.0 | 350.0 | 2.40× faster |
| integer abs | 1,024 elements, int64 | 465.3 | 193.6 | 2.40× faster |
| Array method: max | 3 elements | 375.9 | 156.4 | 2.40× faster |
| integer operator.positive | 1,024 elements, int64 | 474.4 | 197.2 | 2.41× faster |
| Array method: prod | 3 elements | 473.0 | 196.5 | 2.41× faster |
| Output reuse: maximum | 8 × 3, float64 | 470.0 | 195.0 | 2.41× faster |
| integer operator.positive | 3 elements, int64 | 247.3 | 102.6 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,100.0 | 1,700.0 | 2.41× faster |
| bitwise not | 1,024 elements | 477.7 | 197.7 | 2.42× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 950.0 | 2.42× faster |
| Output reuse: fmax | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| integer operator.invert | 3 elements, int64 | 248.2 | 102.1 | 2.43× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,900.0 | 6,950.0 | 2.43× faster |
| Array method: min | 3 elements | 373.1 | 153.4 | 2.43× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,200.0 | 8,300.0 | 2.43× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D vector absolute value | pre-existing rows | 238.3 | 97.6 | 2.44× faster |
| integer operator.subtract | 3 elements, int64 | 286.4 | 117.3 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,500.0 | 4,300.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,100.0 | 450.0 | 2.44× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,100.0 | 450.0 | 2.44× faster |
| searchsorted | 1,024 elements | 9,281.0 | 3,795.0 | 2.45× faster |
| integer operator.absolute | 3 elements, int64 | 245.1 | 100.2 | 2.45× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,550.0 | 1,450.0 | 2.45× faster |
| arccos | 1,024 elements | 4,679.6 | 1,908.5 | 2.45× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,670.0 | 680.0 | 2.46× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,170.0 | 475.0 | 2.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 8,340.0 | 3,380.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,200.0 | 1,700.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,200.0 | 1,700.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,200.0 | 1,700.0 | 2.47× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,150.0 | 870.0 | 2.47× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,100.0 | 5,300.0 | 2.47× faster |
| invert | 1,024 elements | 490.9 | 198.5 | 2.47× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,350.0 | 950.0 | 2.47× faster |
| Output reuse: less equal | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| Output reuse: greater | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,090.0 | 440.0 | 2.48× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,340.0 | 540.0 | 2.48× faster |
| integer operator.absolute | 1,024 elements, int64 | 478.8 | 192.7 | 2.48× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,730.0 | 1,500.0 | 2.49× faster |
| repeat | 1,024 elements | 1,981.5 | 796.5 | 2.49× faster |
| integer operator.multiply | 3 elements, int64 | 298.2 | 119.7 | 2.49× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 299.0 | 120.0 | 2.49× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,555.0 | 1,025.0 | 2.49× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,750.0 | 1,900.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,250.0 | 500.0 | 2.50× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 780.0 | 310.0 | 2.52× faster |
| unravel index | 1,024 elements | 1,808.0 | 718.0 | 2.52× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,690.0 | 670.0 | 2.52× faster |
| vstack | 3 elements | 1,250.0 | 495.0 | 2.53× faster |
| full | 1,024 elements | 706.0 | 279.5 | 2.53× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,800.0 | 1,900.0 | 2.53× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,900.0 | 5,100.0 | 2.53× faster |
| integer absolute | 1,024 elements, int64 | 487.7 | 192.6 | 2.53× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| diag | 32 elements | 1,014.5 | 397.5 | 2.55× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| Output reuse: less | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| Output reuse: greater equal | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 2,500.0 | 2.56× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,800.0 | 5,000.0 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,250.0 | 4,000.0 | 2.56× faster |
| Array method: any | 3 elements | 765.5 | 298.0 | 2.57× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 700.0 | 2.57× faster |
| bool | scalar 1,024 | 184.0 | 71.5 | 2.57× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,060.0 | 800.0 | 2.58× faster |
| Arguments: unique equal nan | 512 elements | 7,345.0 | 2,850.0 | 2.58× faster |
| around.decimals | 3 elements | 1,702.5 | 658.5 | 2.59× faster |
| round.decimals | 3 elements | 1,705.5 | 658.0 | 2.59× faster |
| 2D vector negation | pre-existing rows | 253.0 | 97.6 | 2.59× faster |
| where(condition): 2d | 512 × 2 | 4,360.0 | 1,680.0 | 2.60× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,750.0 | 4,900.0 | 2.60× faster |
| array equal | 1,024 elements | 1,143.0 | 438.0 | 2.61× faster |
| Output reuse: not equal | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| 3D vector absolute value | pre-existing rows | 253.5 | 97.0 | 2.61× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,750.0 | 1,050.0 | 2.62× faster |
| bool | scalar 3 | 187.5 | 71.5 | 2.62× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| diag | 3 elements | 806.0 | 306.5 | 2.63× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,840.0 | 1,460.0 | 2.63× faster |
| sinh | 1,024 elements | 6,440.5 | 2,447.0 | 2.63× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 4,100.0 | 2.63× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,800.0 | 4,100.0 | 2.63× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,550.0 | 4,000.0 | 2.64× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,200.0 | 2.64× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 4,200.0 | 2.64× faster |
| cos | 1,024 elements | 4,461.0 | 1,686.7 | 2.64× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,370.0 | 895.0 | 2.65× faster |
| eye | 32 × 32 | 1,044.5 | 394.0 | 2.65× faster |
| nonzero | 3 elements | 461.5 | 174.0 | 2.65× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,170.0 | 440.0 | 2.66× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 750.0 | 2.67× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,280.0 | 480.0 | 2.67× faster |
| reshape | 1,024 elements | 520.5 | 195.0 | 2.67× faster |
| Arguments: reshape copy | 8 × 3, float64 | 830.0 | 310.0 | 2.68× faster |
| eye | 2 × 2 | 746.0 | 278.5 | 2.68× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,930.0 | 720.0 | 2.68× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,180.0 | 440.0 | 2.68× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,550.0 | 950.0 | 2.68× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,314.9 | 860.0 | 2.69× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,185.0 | 440.0 | 2.69× faster |
| Arguments: index range | 512 × 3, float64 | 18,025.0 | 6,680.0 | 2.70× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,445.0 | 905.0 | 2.70× faster |
| sin out | 512 elements | 2,360.0 | 870.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 700.0 | 2.71× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,175.0 | 1,535.0 | 2.72× faster |
| Output reuse: sinh | 512 × 3, float64 | 10,270.0 | 3,775.0 | 2.72× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,450.0 | 900.0 | 2.72× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,100.0 | 2.73× faster |
| 3D vector negation | pre-existing rows | 263.2 | 96.4 | 2.73× faster |
| Output reuse: sin | 512 × 3, float64 | 6,160.0 | 2,250.0 | 2.74× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 11,500.0 | 4,200.0 | 2.74× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 2,300.0 | 2.74× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,400.0 | 2,700.0 | 2.74× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,015.0 | 735.0 | 2.74× faster |
| Output reuse: positive | 512 × 3, float64 | 850.0 | 310.0 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,200.0 | 4,800.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: stack | 8 × 3, float64 | 1,765.0 | 640.0 | 2.76× faster |
| Output reuse: equal | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| shape | 1,024 elements | 195.0 | 70.5 | 2.77× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 650.0 | 2.77× faster |
| divmod | 3 elements | 572.8 | 206.8 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,750.0 | 4,600.0 | 2.77× faster |
| arctan2 | 1,024 elements | 8,861.7 | 3,190.6 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| full like | 1,024 elements | 848.0 | 304.0 | 2.79× faster |
| Output reuse: sum | 512 × 3, float64 | 5,035.0 | 1,800.0 | 2.80× faster |
| array equiv | 1,024 elements | 1,424.0 | 509.0 | 2.80× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 750.0 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,450.0 | 4,800.0 | 2.80× faster |
| ones | 1,024 elements | 835.4 | 297.1 | 2.81× faster |
| Arguments: interp period | 512 elements | 10,015.0 | 3,550.0 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,700.0 | 4,500.0 | 2.82× faster |
| shape | 3 elements | 197.0 | 69.5 | 2.83× faster |
| outer | 1,024 elements | 6,490.5 | 2,282.5 | 2.84× faster |
| transpose | 16 × 64 | 320.5 | 112.5 | 2.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,000.0 | 5,600.0 | 2.86× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| transpose | 1 × 3 | 320.0 | 112.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,300.0 | 2,200.0 | 2.86× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,200.0 | 2,500.0 | 2.88× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| sin | 1,024 elements | 4,347.7 | 1,502.2 | 2.89× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,650.0 | 5,400.0 | 2.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,400.0 | 6,000.0 | 2.90× faster |
| stack | 1,024 elements | 1,910.5 | 657.1 | 2.91× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,360.0 | 810.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 7,000.0 | 2,400.0 | 2.92× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,950.0 | 5,800.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 650.0 | 2.92× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 401.0 | 137.0 | 2.93× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| sort | 3 elements, non-monotonic | 567.5 | 193.5 | 2.93× faster |
| nanmax | 1,024 elements, finite/NaN | 1,801.5 | 613.0 | 2.94× faster |
| Output reuse: clip | 8 × 3, float64 | 1,500.0 | 510.0 | 2.94× faster |
| diff | 1,024 elements | 1,729.0 | 587.5 | 2.94× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,600.0 | 5,300.0 | 2.94× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 950.0 | 2.95× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 950.0 | 2.95× faster |
| Array method: sum | 1,024 elements | 527.0 | 178.6 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,800.0 | 2,300.0 | 2.96× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,400.0 | 2,500.0 | 2.96× faster |
| int64 | scalar 1,024 | 220.5 | 74.0 | 2.98× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,610.0 | 540.0 | 2.98× faster |
| trace | 32 × 32 | 798.5 | 267.5 | 2.99× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,875.0 | 4,960.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,800.0 | 2,600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,100.0 | 700.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| nanmin | 1,024 elements, finite/NaN | 1,834.5 | 611.5 | 3.00× faster |
| all | 1,024 elements | 1,412.9 | 469.6 | 3.01× faster |
| count nonzero | 3 elements | 230.5 | 76.5 | 3.01× faster |
| Array protocol: iter | 3 int64 elements | 478.6 | 158.6 | 3.02× faster |
| intp | scalar 1,024 | 214.5 | 71.0 | 3.02× faster |
| squared distance | 1,024 elements | 1,341.9 | 442.8 | 3.03× faster |
| Output reuse: std | 512 × 3, float64 | 15,550.0 | 5,130.0 | 3.03× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,940.0 | 640.0 | 3.03× faster |
| array equiv | 3 elements | 1,208.5 | 398.0 | 3.04× faster |
| array equal | 3 elements | 902.0 | 297.0 | 3.04× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,300.0 | 2,400.0 | 3.04× faster |
| reshape | 3 elements | 534.0 | 175.0 | 3.05× faster |
| intp | scalar 3 | 217.0 | 71.0 | 3.06× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,200.0 | 2,350.0 | 3.06× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,750.0 | 2,200.0 | 3.07× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,149.5 | 700.0 | 3.07× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,150.0 | 700.0 | 3.07× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,150.0 | 700.0 | 3.07× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,400.0 | 3.07× faster |
| Array protocol: reversed | 1,024 int64 elements | 22,961.0 | 7,470.5 | 3.07× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| matmul | 3 elements | 466.9 | 151.7 | 3.08× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,500.0 | 2,100.0 | 3.10× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,150.0 | 5,200.0 | 3.11× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,270.0 | 730.0 | 3.11× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 3D vector unary plus | pre-existing rows | 320.3 | 102.8 | 3.12× faster |
| int64 | scalar 3 | 217.0 | 69.5 | 3.12× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,500.0 | 2,400.0 | 3.12× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,285.0 | 730.0 | 3.13× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,450.0 | 1,100.0 | 3.14× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| trace | 1 × 3 | 804.5 | 256.5 | 3.14× faster |
| isneginf | 1,024 elements | 1,173.5 | 374.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,200.0 | 700.0 | 3.14× faster |
| frombuffer.offset | 3 elements | 423.0 | 134.5 | 3.14× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 525.4 | 166.8 | 3.15× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 630.0 | 200.0 | 3.15× faster |
| positive | 1,024 elements | 651.0 | 206.3 | 3.16× faster |
| Arguments: index range | 8 × 3, float64 | 1,550.0 | 490.0 | 3.16× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,850.0 | 900.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| Array protocol: iter | 1,024 int64 elements | 23,316.0 | 7,350.7 | 3.17× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,900.0 | 5,000.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,000.0 | 2,200.0 | 3.18× faster |
| Arguments: std correction | 512 × 3, float64 | 15,710.0 | 4,935.0 | 3.18× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,800.0 | 2,450.0 | 3.18× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.0 | 2,100.0 | 3.19× faster |
| broadcast arrays | 1,024 elements | 968.5 | 303.0 | 3.20× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 8,000.0 | 2,500.0 | 3.20× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,200.0 | 1,000.0 | 3.20× faster |
| stack | 3 elements | 1,391.4 | 434.7 | 3.20× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,700.0 | 4,900.0 | 3.20× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,865.0 | 4,950.0 | 3.21× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,090.0 | 340.0 | 3.21× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,250.0 | 700.0 | 3.21× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,250.0 | 700.0 | 3.21× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,400.0 | 3.21× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,400.0 | 3.21× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,900.0 | 900.0 | 3.22× faster |
| random.randint | 1,024 elements | 9,511.5 | 2,944.5 | 3.23× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 650.0 | 3.23× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,200.0 | 1,300.0 | 3.23× faster |
| Array protocol: repr | 1,024 int64 elements | 18,473.0 | 5,710.7 | 3.23× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,050.0 | 3.24× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,330.0 | 410.0 | 3.24× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,120.0 | 345.0 | 3.25× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,600.0 | 800.0 | 3.25× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 510.5 | 156.9 | 3.25× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,180.0 | 670.0 | 3.25× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,060.0 | 630.0 | 3.27× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,100.0 | 3.27× faster |
| Array method: any | 1,024 elements | 901.0 | 275.0 | 3.28× faster |
| fliplr | 3 elements | 288.5 | 88.0 | 3.28× faster |
| linspace: dtype=float64 | 512 samples | 3,480.0 | 1,060.0 | 3.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,300.0 | 700.0 | 3.29× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,900.0 | 2,100.0 | 3.29× faster |
| fliplr | 1,024 elements | 289.5 | 88.0 | 3.29× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 17,150.0 | 5,200.0 | 3.30× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,600.0 | 2,000.0 | 3.30× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,300.0 | 695.0 | 3.31× faster |
| frombuffer.offset | 1,024 elements | 446.0 | 134.5 | 3.32× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,650.0 | 1,100.0 | 3.32× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 532.5 | 160.3 | 3.32× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 537.3 | 161.7 | 3.32× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,350.0 | 2,200.0 | 3.34× faster |
| 2D vector addition | indexed row, tuple as left operand | 536.3 | 160.5 | 3.34× faster |
| Arguments: full like shape | 8 × 3, float64 | 905.0 | 270.0 | 3.35× faster |
| ix  | 1,024 elements | 1,739.5 | 518.5 | 3.35× faster |
| 2D vector addition | indexed row, tuple as right operand | 526.6 | 156.8 | 3.36× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,150.0 | 640.0 | 3.36× faster |
| broadcast arrays | 3 elements | 946.5 | 281.5 | 3.36× faster |
| Array method: sum | 3 elements | 372.2 | 110.6 | 3.37× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 556.1 | 165.1 | 3.37× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| random.rand | 3 elements | 432.5 | 128.0 | 3.38× faster |
| cumprod | 1,024 elements | 4,711.1 | 1,394.0 | 3.38× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 534.8 | 157.6 | 3.39× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,750.0 | 1,100.0 | 3.41× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,500.0 | 2,200.0 | 3.41× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,910.0 | 560.0 | 3.41× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,050.0 | 600.0 | 3.42× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,900.0 | 555.0 | 3.42× faster |
| argmax | 1,024 elements | 1,055.5 | 308.0 | 3.43× faster |
| moveaxis | 1 × 3 | 2,005.5 | 583.0 | 3.44× faster |
| flatnonzero | 3 elements | 831.0 | 241.5 | 3.44× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 542.0 | 157.5 | 3.44× faster |
| identity | 32 × 32 | 1,401.5 | 406.5 | 3.45× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,450.0 | 1,000.0 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,250.0 | 2,100.0 | 3.45× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 550.0 | 3.45× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,800.0 | 1,100.0 | 3.45× faster |
| 3D vector addition | indexed row, tuple as right operand | 544.9 | 157.7 | 3.46× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 555.8 | 160.7 | 3.46× faster |
| Output reuse: mean | 512 × 3, float64 | 6,250.0 | 1,800.0 | 3.47× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 550.0 | 158.0 | 3.48× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 541.7 | 155.5 | 3.48× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 3D vector addition | indexed row, tuple as left operand | 561.1 | 160.2 | 3.50× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 537.4 | 153.3 | 3.51× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 559.8 | 159.6 | 3.51× faster |
| nonzero | 1,024 elements | 2,433.5 | 690.5 | 3.52× faster |
| integer operator.matmul | 3 elements, int64 | 477.9 | 135.4 | 3.53× faster |
| moveaxis | 16 × 64 | 2,058.5 | 582.5 | 3.53× faster |
| Arguments: ones like shape | 8 × 3, float64 | 920.0 | 260.0 | 3.54× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| meshgrid | two 32-element vectors | 7,881.5 | 2,213.0 | 3.56× faster |
| diff | 3 elements | 1,491.0 | 418.0 | 3.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,300.0 | 1,200.0 | 3.58× faster |
| linspace: dtype=int64 | 512 samples | 4,275.0 | 1,190.0 | 3.59× faster |
| Arguments: searchsorted right | 512 elements | 810.0 | 225.0 | 3.60× faster |
| Output reuse: argmin | 8 × 3, float64 | 830.0 | 230.0 | 3.61× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,250.0 | 900.0 | 3.61× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 1,300.0 | 3.62× faster |
| ix  | 3 elements | 1,747.2 | 483.1 | 3.62× faster |
| ones like | 1,024 elements | 1,046.0 | 288.5 | 3.63× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 550.0 | 3.64× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,000.0 | 1,100.0 | 3.64× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,820.0 | 500.0 | 3.64× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,065.0 | 840.0 | 3.65× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 840.0 | 230.0 | 3.65× faster |
| Output reuse: argmax | 8 × 3, float64 | 840.0 | 230.0 | 3.65× faster |
| where | 3 elements | 506.4 | 138.6 | 3.65× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,910.0 | 1,610.0 | 3.67× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,240.0 | 610.0 | 3.67× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,910.0 | 520.0 | 3.67× faster |
| vecdot | 3 elements | 406.5 | 110.5 | 3.68× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,250.0 | 610.0 | 3.69× faster |
| flatnonzero | 1,024 elements | 2,856.5 | 773.0 | 3.70× faster |
| integer divide | 3 elements, int64 | 534.8 | 144.7 | 3.70× faster |
| ravel multi index | 3 elements | 626.5 | 169.5 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| linspace: retstep=True | 512 samples | 3,260.0 | 880.0 | 3.70× faster |
| broadcast shapes | 3 elements | 1,072.5 | 289.0 | 3.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 700.0 | 3.71× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,230.0 | 600.0 | 3.72× faster |
| linspace: dtype=bool | 512 samples | 3,800.0 | 1,020.0 | 3.73× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 4,100.0 | 1,100.0 | 3.73× faster |
| Output reuse: cumsum | 512 × 3, float64 | 5,020.0 | 1,340.0 | 3.75× faster |
| integer true divide | 3 elements, int64 | 550.2 | 146.8 | 3.75× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,990.0 | 1,330.0 | 3.75× faster |
| Output reuse: radians | 512 × 3, float64 | 1,770.0 | 470.0 | 3.77× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,350.0 | 1,420.0 | 3.77× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 463.6 | 123.0 | 3.77× faster |
| 2D vector subtraction | existing row, tuple as right operand | 456.3 | 120.9 | 3.77× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,435.0 | 380.0 | 3.78× faster |
| broadcast shapes | 1,024 elements | 947.5 | 250.0 | 3.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 449.6 | 118.3 | 3.80× faster |
| identity | 2 × 2 | 1,119.5 | 294.5 | 3.80× faster |
| Arguments: searchsorted right | 8 elements | 780.0 | 205.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 550.0 | 3.82× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 8,400.0 | 2,200.0 | 3.82× faster |
| 2D vector addition | existing row, tuple as left operand | 464.6 | 121.4 | 3.83× faster |
| 3D vector addition | existing row, tuple as left operand | 466.4 | 121.6 | 3.84× faster |
| expand dims | 3 elements | 1,194.0 | 310.5 | 3.85× faster |
| where | 1,024 elements | 1,122.3 | 291.8 | 3.85× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,850.0 | 480.0 | 3.85× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,475.0 | 1,420.0 | 3.86× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,700.0 | 700.0 | 3.86× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 965.0 | 250.0 | 3.86× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,450.0 | 375.0 | 3.87× faster |
| isposinf | 1,024 elements | 1,436.5 | 371.5 | 3.87× faster |
| deg2rad | 1,024 elements | 1,249.6 | 322.6 | 3.87× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,400.0 | 3,200.0 | 3.88× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,400.0 | 3,200.0 | 3.88× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 466.2 | 120.3 | 3.88× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,470.0 | 2,440.0 | 3.88× faster |
| radians | 1,024 elements | 1,252.9 | 322.8 | 3.88× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,320.0 | 340.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 950.0 | 3.89× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 477.5 | 122.6 | 3.89× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D vector subtraction | existing row, tuple as left operand | 466.9 | 119.4 | 3.91× faster |
| distance | 1,024 elements | 1,855.3 | 474.3 | 3.91× faster |
| hstack | 1,024 elements | 1,452.6 | 371.1 | 3.91× faster |
| 2D vector addition | existing row, tuple as right operand | 462.2 | 117.7 | 3.93× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,600.0 | 3,200.0 | 3.94× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 452.9 | 114.9 | 3.94× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,950.0 | 1,000.0 | 3.95× faster |
| matmul | 1,024 elements | 925.9 | 234.4 | 3.95× faster |
| rollaxis | 16 × 64 | 518.0 | 131.0 | 3.95× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 476.9 | 120.3 | 3.96× faster |
| rollaxis | 1 × 3 | 520.0 | 131.0 | 3.97× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,195.0 | 1,050.0 | 4.00× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 467.4 | 116.9 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,800.0 | 3,200.0 | 4.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,200.0 | 800.0 | 4.00× faster |
| integer operator.true divide | 3 elements, int64 | 572.2 | 142.2 | 4.02× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,190.0 | 1,040.0 | 4.03× faster |
| 3D vector addition | existing row, tuple as right operand | 477.5 | 118.2 | 4.04× faster |
| 3D vector subtraction | existing row, tuple as right operand | 498.1 | 123.0 | 4.05× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,250.0 | 800.0 | 4.06× faster |
| Output reuse: var | 512 × 3, float64 | 14,945.0 | 3,670.0 | 4.07× faster |
| cumsum | 1,024 elements | 4,443.0 | 1,086.0 | 4.09× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,054.9 | 7,575.0 | 4.10× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 1,000.0 | 4.10× faster |
| broadcast to | 3 elements | 1,585.5 | 386.5 | 4.10× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,600.0 | 390.0 | 4.10× faster |
| Array method: all | 3 elements | 655.3 | 159.7 | 4.10× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 950.0 | 4.11× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,810.0 | 440.0 | 4.11× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 498.3 | 120.5 | 4.14× faster |
| full | 3 elements | 474.5 | 114.5 | 4.14× faster |
| expand dims | 1,024 elements | 1,194.5 | 288.0 | 4.15× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,700.0 | 650.0 | 4.15× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,750.0 | 900.0 | 4.17× faster |
| zeros like: dtype=bool | 8 elements | 835.0 | 200.0 | 4.17× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,550.0 | 610.0 | 4.18× faster |
| take | 3 elements | 732.0 | 174.5 | 4.19× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| broadcast to | 1,024 elements | 1,627.5 | 387.5 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,000.0 | 950.0 | 4.21× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| Output reuse: amax | 512 × 3, float64 | 8,940.0 | 2,115.0 | 4.23× faster |
| Arguments: var ddof | 512 × 3, float64 | 15,190.0 | 3,580.0 | 4.24× faster |
| array split | 1,024 elements | 4,701.0 | 1,105.5 | 4.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,900.0 | 1,150.0 | 4.26× faster |
| full like | 3 elements | 603.5 | 141.5 | 4.27× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,610.0 | 1,080.0 | 4.27× faster |
| 3D vector subtraction | existing row, tuple as left operand | 519.5 | 120.8 | 4.30× faster |
| ptp | 1,024 elements | 1,623.5 | 376.0 | 4.32× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,085.0 | 7,195.0 | 4.32× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,485.0 | 800.0 | 4.36× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,050.0 | 700.0 | 4.36× faster |
| zeros like: dtype=float | 8 elements | 830.0 | 190.0 | 4.37× faster |
| Arguments: var dtype | 512 × 3, float64 | 15,344.9 | 3,510.0 | 4.37× faster |
| unique: return index | 512 elements | 9,059.9 | 2,070.0 | 4.38× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,455.0 | 560.0 | 4.38× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,930.0 | 440.0 | 4.39× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,950.0 | 900.0 | 4.39× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,835.0 | 6,320.0 | 4.40× faster |
| zeros like: dtype=int | 8 elements | 840.0 | 190.0 | 4.42× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,550.0 | 350.0 | 4.43× faster |
| linspace: endpoint=False | 512 samples | 3,015.0 | 680.0 | 4.43× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 900.0 | 4.44× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,450.0 | 1,000.0 | 4.45× faster |
| around | 1,024 elements | 954.5 | 213.5 | 4.47× faster |
| operator.matmul | 3 elements | 448.0 | 100.0 | 4.48× faster |
| array split | 3 elements | 4,055.0 | 903.0 | 4.49× faster |
| split | 1,024 elements | 5,243.5 | 1,163.0 | 4.51× faster |
| dot | 3 elements | 358.3 | 79.4 | 4.51× faster |
| zeros like: dtype=bool | 512 elements | 880.0 | 195.0 | 4.51× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,760.0 | 390.0 | 4.51× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,515.0 | 6,280.0 | 4.54× faster |
| round | 1,024 elements | 882.3 | 193.8 | 4.55× faster |
| split | 3 elements | 4,698.5 | 1,029.5 | 4.56× faster |
| meshgrid | two 3-element vectors | 7,137.0 | 1,559.0 | 4.58× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 850.0 | 4.59× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,300.0 | 500.0 | 4.60× faster |
| clip | 1,024 elements | 1,736.4 | 376.9 | 4.61× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,980.0 | 1,080.0 | 4.61× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,650.0 | 2,500.0 | 4.66× faster |
| interp.unordered | 3 elements | 581.5 | 122.5 | 4.75× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,800.0 | 800.0 | 4.75× faster |
| argwhere | 1,024 elements | 3,690.5 | 776.9 | 4.75× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,619.9 | 550.0 | 4.76× faster |
| operator.matmul | 1,024 elements | 868.0 | 182.0 | 4.77× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,050.0 | 220.0 | 4.77× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,820.0 | 380.0 | 4.79× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,960.0 | 1,030.0 | 4.82× faster |
| rad2deg | 1,024 elements | 1,256.0 | 260.1 | 4.83× faster |
| interp | 3 elements | 582.5 | 120.5 | 4.83× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 8,420.0 | 1,740.0 | 4.84× faster |
| array | 1,024 elements | 19,685.0 | 4,067.3 | 4.84× faster |
| degrees | 1,024 elements | 1,285.3 | 265.1 | 4.85× faster |
| Array method: mean | 1,024 elements | 1,658.5 | 342.0 | 4.85× faster |
| repeat | 3 elements | 697.0 | 143.5 | 4.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,095.0 | 220.0 | 4.98× faster |
| 3D vector dot product | pre-existing rows | 404.4 | 81.1 | 4.99× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,545.0 | 510.0 | 4.99× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,520.0 | 500.0 | 5.04× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,190.0 | 630.0 | 5.06× faster |
| inner | 1,024 elements | 899.5 | 177.5 | 5.07× faster |
| zeros like: dtype=float | 512 elements | 1,020.0 | 200.0 | 5.10× faster |
| inner | 3 elements | 467.5 | 91.5 | 5.11× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,840.0 | 360.0 | 5.11× faster |
| zeros like: dtype=int | 512 elements | 1,025.0 | 200.0 | 5.12× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,850.0 | 360.0 | 5.14× faster |
| std | 1,024 elements | 6,004.5 | 1,163.5 | 5.16× faster |
| dot | 1,024 elements | 834.6 | 161.3 | 5.17× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,035.0 | 200.0 | 5.17× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,550.0 | 680.0 | 5.22× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,470.0 | 1,810.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,150.0 | 600.0 | 5.25× faster |
| squared length | 1,024 elements | 856.8 | 163.2 | 5.25× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 5,150.0 | 980.0 | 5.26× faster |
| linalg.det | 32 × 32 | 6,662.2 | 1,267.1 | 5.26× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 2,000.0 | 380.0 | 5.26× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 6,180.0 | 1,170.0 | 5.28× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,060.0 | 200.0 | 5.30× faster |
| determinant | 32 × 32 | 6,786.4 | 1,274.5 | 5.32× faster |
| 3D vector squared length | pre-existing rows | 392.3 | 73.6 | 5.33× faster |
| amin | 1,024 elements | 1,093.6 | 204.7 | 5.34× faster |
| hstack | 3 elements | 948.9 | 177.3 | 5.35× faster |
| amax | 1,024 elements | 1,099.9 | 205.0 | 5.37× faster |
| Output reuse: prod | 512 × 3, float64 | 5,450.0 | 1,010.0 | 5.40× faster |
| Output reuse: isneginf | 8 × 3, float64 | 920.0 | 170.0 | 5.41× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,765.0 | 510.0 | 5.42× faster |
| 2D vector squared length | pre-existing rows | 392.6 | 72.4 | 5.42× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,650.0 | 1,410.0 | 5.43× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,890.0 | 530.0 | 5.45× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,280.0 | 1,330.0 | 5.47× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,375.0 | 250.0 | 5.50× faster |
| squared length | 3 elements | 401.3 | 72.9 | 5.50× faster |
| Array method: mean | 3 elements | 1,525.5 | 276.0 | 5.53× faster |
| 2D vector cross product | pre-existing rows | 425.0 | 76.6 | 5.55× faster |
| argmin | 1,024 elements | 1,059.5 | 190.0 | 5.58× faster |
| Output reuse: sum | 8 × 3, float64 | 1,395.0 | 250.0 | 5.58× faster |
| diagflat | 32 elements | 2,734.0 | 475.0 | 5.76× faster |
| Arguments: var correction | 512 × 3, float64 | 20,205.0 | 3,510.0 | 5.76× faster |
| Array protocol: contains | 1,024 int64 elements | 1,255.0 | 217.8 | 5.76× faster |
| Output reuse: prod | 8 × 3, float64 | 1,330.0 | 230.0 | 5.78× faster |
| 2D vector dot product | pre-existing rows | 467.3 | 80.1 | 5.83× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,620.0 | 1,810.0 | 5.87× faster |
| ravel multi index | 1,024 elements | 3,762.5 | 640.5 | 5.87× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,855.0 | 485.0 | 5.89× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,985.0 | 505.0 | 5.91× faster |
| Output reuse: amax | 8 × 3, float64 | 1,480.0 | 250.0 | 5.92× faster |
| ones | 3 elements | 580.1 | 97.7 | 5.94× faster |
| isclose | 1,024 elements | 10,618.0 | 1,786.5 | 5.94× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 11,265.0 | 1,895.0 | 5.94× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,130.0 | 190.0 | 5.95× faster |
| Output reuse: amin | 512 × 3, float64 | 8,935.0 | 1,495.0 | 5.98× faster |
| unique with inverse indices | 512 elements, int64, reversed | 15,000.0 | 2,500.0 | 6.00× faster |
| Arguments: unique options | 512 elements | 18,035.0 | 3,000.0 | 6.01× faster |
| Output reuse: all | 8 × 3, float64 | 1,390.0 | 230.0 | 6.04× faster |
| Output reuse: any | 8 × 3, float64 | 1,395.0 | 230.0 | 6.07× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,915.0 | 480.0 | 6.07× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,095.0 | 180.0 | 6.08× faster |
| unique: return index, return counts, return inverse | 512 elements | 19,245.0 | 3,160.0 | 6.09× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,340.0 | 220.0 | 6.09× faster |
| argmax | 3 elements | 768.0 | 125.0 | 6.14× faster |
| argmin | 3 elements | 781.0 | 126.0 | 6.20× faster |
| around | 3 elements | 770.5 | 123.5 | 6.24× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,260.0 | 2,285.0 | 6.24× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,060.0 | 330.0 | 6.24× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 11,474.9 | 1,830.0 | 6.27× faster |
| zeros like | 1,024 elements | 970.9 | 154.4 | 6.29× faster |
| linspace: dtype=int64 | 8 samples | 3,470.0 | 550.0 | 6.31× faster |
| Output reuse: amin | 8 × 3, float64 | 1,515.0 | 240.0 | 6.31× faster |
| unique: return index | 8 elements | 2,970.0 | 470.0 | 6.32× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 27,160.0 | 4,260.0 | 6.38× faster |
| sum | 1,024 elements | 1,193.6 | 185.3 | 6.44× faster |
| diagflat | 3 elements | 2,391.0 | 365.0 | 6.55× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,115.0 | 170.0 | 6.56× faster |
| linspace: dtype=float64 | 8 samples | 3,050.0 | 460.0 | 6.63× faster |
| outer | 3 elements | 1,115.5 | 167.0 | 6.68× faster |
| linspace | 1,024 elements | 3,361.1 | 501.8 | 6.70× faster |
| random.uniform | 3 elements | 1,177.0 | 172.5 | 6.82× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,365.0 | 200.0 | 6.82× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,365.0 | 200.0 | 6.82× faster |
| ones like | 3 elements | 788.5 | 115.5 | 6.83× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,980.0 | 290.0 | 6.83× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,600.0 | 1,100.0 | 6.91× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,300.0 | 1,050.0 | 6.95× faster |
| allclose | 1,024 elements | 11,533.5 | 1,657.5 | 6.96× faster |
| linspace: dtype=bool | 8 samples | 3,280.0 | 470.0 | 6.98× faster |
| searchsorted | 3 elements | 672.5 | 96.0 | 7.01× faster |
| any | 3 elements | 1,172.5 | 167.0 | 7.02× faster |
| argsort | 3 elements, non-monotonic | 973.5 | 138.0 | 7.05× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,700.0 | 1,800.0 | 7.06× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,800.0 | 1,100.0 | 7.09× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,800.0 | 1,100.0 | 7.09× faster |
| tile | 1,024 elements | 2,391.0 | 334.5 | 7.15× faster |
| linspace: endpoint=False | 8 samples | 2,580.0 | 360.0 | 7.17× faster |
| zeros like | 3 elements | 713.8 | 99.5 | 7.17× faster |
| linspace: retstep=True | 8 samples | 2,800.0 | 390.0 | 7.18× faster |
| Arguments: interp period | 8 elements | 6,115.0 | 850.0 | 7.19× faster |
| round | 3 elements | 727.7 | 101.1 | 7.20× faster |
| isneginf | 3 elements | 886.5 | 123.0 | 7.21× faster |
| ptp | 3 elements | 1,443.0 | 199.5 | 7.23× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,045.0 | 1,800.0 | 7.25× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,890.0 | 260.0 | 7.27× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,300.0 | 1,000.0 | 7.30× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,350.0 | 1,000.0 | 7.35× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,550.0 | 1,700.0 | 7.38× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,500.0 | 1,000.0 | 7.50× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,495.0 | 3,660.0 | 7.51× faster |
| prod | 3 elements | 945.0 | 125.5 | 7.53× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,900.0 | 250.0 | 7.60× faster |
| cumsum | 3 elements | 1,028.5 | 133.5 | 7.70× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,470.0 | 190.0 | 7.74× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,800.0 | 1,000.0 | 7.80× faster |
| interp.unordered | 1,024 elements | 46,295.4 | 5,924.5 | 7.81× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 28,260.0 | 3,600.0 | 7.85× faster |
| nansum | 1,024 elements, finite/NaN | 4,439.5 | 562.5 | 7.89× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,570.0 | 3,615.0 | 7.90× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 29,439.9 | 3,690.0 | 7.98× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 29,265.0 | 3,660.0 | 8.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,300.0 | 900.0 | 8.11× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,900.0 | 850.0 | 8.12× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,500.0 | 800.0 | 8.12× faster |
| any | 1,024 elements | 1,360.5 | 167.0 | 8.15× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 29,690.0 | 3,630.0 | 8.18× faster |
| cumprod | 3 elements | 994.3 | 121.5 | 8.18× faster |
| 2D vector squared distance | pre-existing rows | 635.8 | 77.4 | 8.21× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 30,140.0 | 3,650.0 | 8.26× faster |
| 3D vector squared distance | pre-existing rows | 632.5 | 76.5 | 8.27× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,905.0 | 230.0 | 8.28× faster |
| indices | 2 × 2 | 1,704.0 | 205.5 | 8.29× faster |
| squared distance | 3 elements | 638.6 | 76.4 | 8.36× faster |
| amax | 3 elements | 967.0 | 114.7 | 8.43× faster |
| mean | 1,024 elements | 1,850.0 | 218.5 | 8.47× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| interp.periodic | 3 elements | 5,615.5 | 656.0 | 8.56× faster |
| amin | 3 elements | 985.3 | 115.1 | 8.56× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,985.0 | 230.0 | 8.63× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,400.0 | 850.0 | 8.71× faster |
| isposinf | 3 elements | 1,080.5 | 123.5 | 8.75× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,000.0 | 800.0 | 8.75× faster |
| sum | 3 elements | 1,032.1 | 117.4 | 8.79× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,940.0 | 220.0 | 8.82× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 8,000.0 | 900.0 | 8.89× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,200.0 | 800.0 | 9.00× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,450.0 | 270.0 | 9.07× faster |
| cross | 1,024 × 3 | 17,235.5 | 1,894.3 | 9.10× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,300.0 | 800.0 | 9.12× faster |
| linalg.norm | 3 elements | 786.8 | 85.7 | 9.18× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,450.0 | 700.0 | 9.21× faster |
| 2D vector length (norm) | pre-existing rows | 794.1 | 86.1 | 9.22× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,397.0 | 2,198.5 | 9.28× faster |
| 3D vector length (norm) | pre-existing rows | 796.5 | 85.8 | 9.28× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,500.0 | 700.0 | 9.29× faster |
| fabs | 1,024 elements | 2,239.0 | 239.5 | 9.35× faster |
| Output reuse: any | 512 × 3, float64 | 5,160.0 | 550.0 | 9.38× faster |
| clip | 3 elements | 1,412.3 | 149.8 | 9.43× faster |
| roll | 1,024 elements | 4,818.5 | 505.0 | 9.54× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,740.0 | 180.0 | 9.67× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,850.0 | 700.0 | 9.79× faster |
| 2D vector distance | pre-existing rows | 1,093.5 | 111.3 | 9.82× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 650.0 | 9.85× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| Output reuse: mean | 8 × 3, float64 | 2,515.0 | 250.0 | 10.06× faster |
| all | 3 elements | 1,200.6 | 119.3 | 10.06× faster |
| distance | 3 elements | 1,113.3 | 110.6 | 10.07× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 9,019.9 | 890.0 | 10.13× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,100.0 | 700.0 | 10.14× faster |
| 3D vector distance | pre-existing rows | 1,142.3 | 111.7 | 10.23× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,810.0 | 270.0 | 10.41× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,230.0 | 310.0 | 10.42× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,350.0 | 700.0 | 10.50× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,850.0 | 650.0 | 10.54× faster |
| Output reuse: all | 512 × 3, float64 | 5,375.0 | 510.0 | 10.54× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,906.5 | 1,977.0 | 10.57× faster |
| mean | 3 elements | 1,674.0 | 155.5 | 10.77× faster |
| determinant | 3 × 3 | 1,566.0 | 141.2 | 11.09× faster |
| nansum | 3 elements, finite/NaN | 2,456.0 | 216.5 | 11.34× faster |
| linalg.det | 3 × 3 | 1,610.6 | 139.1 | 11.58× faster |
| Output reuse: std | 8 × 3, float64 | 5,865.0 | 485.0 | 12.09× faster |
| Output reuse: var | 8 × 3, float64 | 5,555.0 | 450.0 | 12.34× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,985.0 | 240.0 | 12.44× faster |
| linspace | 3 elements | 2,641.6 | 210.8 | 12.53× faster |
| unique: return counts | 8 elements | 5,410.0 | 430.0 | 12.58× faster |
| random.randint | 3 elements | 2,812.5 | 223.5 | 12.58× faster |
| normalize | 3 elements | 1,223.8 | 95.2 | 12.86× faster |
| 2D vector normalization | pre-existing rows | 1,274.1 | 97.9 | 13.01× faster |
| 3D vector normalization | pre-existing rows | 1,252.2 | 95.9 | 13.06× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,650.0 | 200.0 | 13.25× faster |
| roll | 3 elements | 4,693.5 | 351.5 | 13.35× faster |
| Arguments: unique equal nan | 8 elements | 5,345.0 | 400.0 | 13.36× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 29,560.0 | 2,180.0 | 13.56× faster |
| mean function: out | 512 × 4 × 3, float64 | 29,475.0 | 2,170.0 | 13.58× faster |
| argwhere | 3 elements | 1,652.1 | 121.6 | 13.59× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,395.0 | 615.0 | 13.65× faster |
| mean method: out | 512 × 4 × 3, float64 | 30,564.9 | 2,220.0 | 13.77× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,505.0 | 690.0 | 13.78× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 30,710.0 | 2,220.0 | 13.83× faster |
| tile | 3 elements | 2,095.0 | 145.5 | 14.40× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,695.0 | 385.0 | 14.79× faster |
| Arguments: unique options | 8 elements | 9,270.0 | 620.0 | 14.95× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,970.0 | 390.0 | 15.31× faster |
| nanmax | 3 elements, finite/NaN | 1,685.0 | 109.5 | 15.39× faster |
| Array protocol: contains | 3 int64 elements | 1,057.8 | 68.3 | 15.49× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,905.0 | 370.0 | 15.96× faster |
| sum method: out | 512 × 4 × 3, float64 | 27,140.0 | 1,680.0 | 16.15× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 27,355.0 | 1,675.0 | 16.33× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,610.0 | 340.0 | 16.50× faster |
| Arguments: var correction | 8 × 3, float64 | 6,035.0 | 360.0 | 16.76× faster |
| nanmin | 3 elements, finite/NaN | 1,777.5 | 105.5 | 16.85× faster |
| sum function: out | 512 × 4 × 3, float64 | 27,920.0 | 1,640.0 | 17.02× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 28,174.9 | 1,640.0 | 17.18× faster |
| Output reuse: ptp | 512 × 3, float64 | 17,045.0 | 850.0 | 20.05× faster |
| unique | 3 elements | 5,300.0 | 231.7 | 22.87× faster |
| std | 3 elements | 5,248.5 | 218.0 | 24.08× faster |
| Arguments: std correction | 8 × 3, float64 | 8,865.0 | 360.0 | 24.63× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,709.9 | 705.0 | 29.38× faster |
| unique: axis=0, return index | 8 × 2 | 17,070.0 | 560.0 | 30.48× faster |
| unique: axis=0, return counts | 512 × 2 | 140,754.8 | 4,560.0 | 30.87× faster |
| isclose | 3 elements | 8,552.5 | 265.5 | 32.21× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 157,139.8 | 4,810.0 | 32.67× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 23,894.9 | 725.0 | 32.96× faster |
| unique: axis=0, return counts | 8 × 2 | 19,120.0 | 560.0 | 34.14× faster |
| unique: axis=0, return index | 512 × 2 | 146,809.9 | 4,120.0 | 35.63× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 198,679.8 | 5,320.0 | 37.35× faster |
| allclose | 3 elements | 9,675.5 | 151.5 | 63.86× faster |
| 3D vector cross product | pre-existing rows | 11,801.0 | 99.2 | 118.96× faster |
| cross | 3 elements | 11,757.5 | 98.7 | 119.12× faster |
| Array protocol: repr | 3 int64 elements | 13,706.0 | 113.2 | 121.08× faster |
| coplanar | 4 points | 13,762.5 | 50.5 | 272.52× faster |
| coplanar | 1,024 points | 712,358.9 | 979.0 | 727.64× faster |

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

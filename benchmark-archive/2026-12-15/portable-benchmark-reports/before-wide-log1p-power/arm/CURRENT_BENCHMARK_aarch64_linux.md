# nvarray full benchmark (aarch64, linux)

**2026-12-15 12:23 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1989/1997**
Median nvarray vs NumPy: **2.21× faster** · Average nvarray vs NumPy: **3.84× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 66.5 | 70.0 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 67.5 | 69.5 | 1.03× slower |
| Array method: tolist.rows.int **NumPy wins** | 1,024 × 3 int64 | 73,316.5 | 75,190.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 68.5 | 70.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 69.0 | 70.0 | 1.01× slower |
| Array method: tobytes **NumPy wins** | 1,024 elements | 210.4 | 212.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 53.6 | 53.8 | 1.00× slower |
| Array protocol: len | 1,024 int64 elements | 56.2 | 56.2 | same speed |
| Array method: tobytes | 3 elements | 96.6 | 94.0 | 1.03× faster |
| Array method: tolist | 3 elements | 134.8 | 130.9 | 1.03× faster |
| Array method: tolist | 1,024 elements | 16,463.0 | 15,552.0 | 1.06× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 90,489.5 | 83,448.0 | 1.08× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,376.4 | 1,254.4 | 1.10× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,287.0 | 1,171.7 | 1.10× faster |
| Array method: tolist.rows | 3 × 3 float64 | 237.5 | 215.5 | 1.10× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 76,874.0 | 69,171.5 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 145.0 | 130.0 | 1.12× faster |
| Array protocol: reversed | 3 int64 elements | 280.5 | 250.7 | 1.12× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 60,410.5 | 53,871.5 | 1.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,050.0 | 2,700.0 | 1.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,900.0 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,500.0 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,400.0 | 1.17× faster |
| Array method: transpose | 1,024 elements | 194.0 | 166.0 | 1.17× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 4,000.0 | 1.18× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 2,600.0 | 1.19× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 145.5 | 121.5 | 1.20× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,500.0 | 1.20× faster |
| interp | 1,024 elements | 3,316.5 | 2,761.5 | 1.20× faster |
| Output reuse: sqrt | 512 × 3, float64 | 800.0 | 665.0 | 1.20× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 3,900.0 | 1.21× faster |
| Array method: transpose | 3 elements | 201.5 | 166.5 | 1.21× faster |
| zeros | 1,024 elements | 200.6 | 165.3 | 1.21× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 850.0 | 700.0 | 1.21× faster |
| Array method: prod | 1,024 elements | 1,669.5 | 1,363.5 | 1.22× faster |
| Output reuse: sign | 512 × 3, float64 | 970.0 | 790.0 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 4,000.0 | 1.25× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 400.0 | 1.25× faster |
| in-place power | 3 elements | 500.0 | 400.0 | 1.25× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,130.0 | 10,380.0 | 1.26× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 355.0 | 1.27× faster |
| fromiter | 1,024 elements | 14,102.5 | 11,115.0 | 1.27× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,285.0 | 10,470.0 | 1.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 3,700.0 | 1.27× faster |
| Output reuse: isinf | 512 × 3, float64 | 445.0 | 350.0 | 1.27× faster |
| empty | 1,024 elements | 141.9 | 111.5 | 1.27× faster |
| Array method: reshape | 1,024 elements | 178.8 | 140.3 | 1.27× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| in-place power | 1,024 elements | 900.0 | 700.0 | 1.29× faster |
| Arguments: fromiter count | 512 Python integers | 7,320.0 | 5,680.0 | 1.29× faster |
| arange | 1,024 elements | 625.1 | 483.9 | 1.29× faster |
| minimum | 1,024 elements | 440.9 | 340.7 | 1.29× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,700.0 | 1.29× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,040.0 | 800.0 | 1.30× faster |
| Array method: ravel | 3 elements | 119.7 | 91.7 | 1.31× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,429.9 | 10,285.0 | 1.31× faster |
| integer remainder | 1,024 elements, int64 | 1,623.1 | 1,241.9 | 1.31× faster |
| integer mod | 1,024 elements, int64 | 1,620.9 | 1,236.6 | 1.31× faster |
| Array method: ravel | 1,024 elements | 114.7 | 87.5 | 1.31× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,335.9 | 1,013.7 | 1.32× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,200.0 | 1.32× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 7,100.0 | 1.32× faster |
| concatenate | 3 elements | 391.5 | 295.5 | 1.32× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,650.0 | 2,000.0 | 1.32× faster |
| sqrt | 1,024 elements | 578.1 | 436.3 | 1.33× faster |
| arctan | 1,024 elements | 3,411.5 | 2,570.5 | 1.33× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,050.0 | 790.0 | 1.33× faster |
| sign | 1,024 elements | 696.8 | 523.9 | 1.33× faster |
| nvarray | 3 elements | 129.1 | 97.0 | 1.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| true divide | 1,024 elements | 454.3 | 337.2 | 1.35× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,465.0 | 5,525.0 | 1.35× faster |
| hypot | 1,024 elements | 4,230.3 | 3,130.2 | 1.35× faster |
| squeeze | 1 × 3 | 246.0 | 182.0 | 1.35× faster |
| unique | 1,024 elements | 8,180.6 | 6,028.0 | 1.36× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,500.0 | 1.36× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,500.0 | 1.36× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,500.0 | 1.36× faster |
| maximum | 1,024 elements | 442.2 | 324.6 | 1.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 2,200.0 | 1.36× faster |
| add | 1,024 elements | 436.7 | 318.8 | 1.37× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 700.0 | 510.0 | 1.37× faster |
| flip | 1,024 elements | 356.5 | 259.5 | 1.37× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| subtract | 1,024 elements | 441.8 | 321.3 | 1.38× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,210.0 | 4,500.0 | 1.38× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.0 | 3,815.0 | 1.38× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 650.0 | 1.38× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 900.0 | 650.0 | 1.38× faster |
| sqrt out | 512 elements | 500.0 | 360.0 | 1.39× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,450.0 | 6,800.0 | 1.39× faster |
| atleast 1d | 3 elements | 205.0 | 147.5 | 1.39× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,315.0 | 945.0 | 1.39× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,746.3 | 1,253.0 | 1.39× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| concatenate | 1,024 elements | 680.5 | 485.5 | 1.40× faster |
| Output reuse: divmod | 8 × 3, float64 | 800.0 | 570.0 | 1.40× faster |
| power | 1,024 elements | 6,812.2 | 4,848.0 | 1.41× faster |
| count nonzero | 1,024 elements | 509.5 | 362.5 | 1.41× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,739.0 | 1,945.9 | 1.41× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 220.0 | 1.41× faster |
| flip | 3 elements | 350.0 | 248.0 | 1.41× faster |
| divide | 1,024 elements | 476.9 | 337.4 | 1.41× faster |
| log | 1,024 elements | 3,651.5 | 2,581.0 | 1.41× faster |
| log2 | 1,024 elements | 3,655.5 | 2,578.0 | 1.42× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,000.0 | 3,520.0 | 1.42× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,800.0 | 2,670.0 | 1.42× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| atleast 1d | 1,024 elements | 206.5 | 144.5 | 1.43× faster |
| multiply | 1,024 elements | 459.9 | 321.3 | 1.43× faster |
| Output reuse: isfinite | 512 × 3, float64 | 430.0 | 300.0 | 1.43× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 790.0 | 550.0 | 1.44× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 790.0 | 550.0 | 1.44× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 800.0 | 1.44× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 800.0 | 1.44× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 2,500.0 | 1.44× faster |
| integer floor divide | 1,024 elements, int64 | 1,185.8 | 823.2 | 1.44× faster |
| logical xor | 1,024 elements | 857.8 | 595.1 | 1.44× faster |
| empty | 3 elements | 126.0 | 87.4 | 1.44× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 215.0 | 1.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 550.0 | 1.45× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 800.0 | 550.0 | 1.45× faster |
| Arguments: fromiter count | 8 Python integers | 570.0 | 390.0 | 1.46× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 280.0 | 1.46× faster |
| nvarray | 1,024 elements | 220.5 | 150.4 | 1.47× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 320.0 | 1.47× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,020.0 | 7,500.0 | 1.47× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,280.0 | 3,590.0 | 1.47× faster |
| Array method: reshape | 3 elements | 168.6 | 114.5 | 1.47× faster |
| divmod | 1,024 elements | 5,200.8 | 3,526.3 | 1.47× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,670.0 | 1,810.0 | 1.48× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 900.0 | 610.0 | 1.48× faster |
| Output reuse: logical not | 8 × 3, float64 | 310.0 | 210.0 | 1.48× faster |
| Output reuse: add | 512 × 3, float64 | 650.0 | 440.0 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,300.0 | 1.48× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,600.0 | 9,200.0 | 1.48× faster |
| zeros | 3 elements | 133.5 | 90.2 | 1.48× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,230.0 | 830.0 | 1.48× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,960.0 | 3,345.0 | 1.48× faster |
| operator.divmod | 1,024 elements | 2,001.9 | 1,345.0 | 1.49× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 315.0 | 1.49× faster |
| float64 | scalar 3 | 123.5 | 82.5 | 1.50× faster |
| isnan | 1,024 elements | 362.5 | 242.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| Output reuse: multiply | 512 × 3, float64 | 645.0 | 430.0 | 1.50× faster |
| Output reuse: round | 512 × 3, float64 | 960.0 | 640.0 | 1.50× faster |
| var | 3 elements | 4,884.5 | 3,255.5 | 1.50× faster |
| arctan2 | 1,024 elements | 8,413.3 | 5,605.0 | 1.50× faster |
| float64 | scalar 1,024 | 123.5 | 82.0 | 1.51× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,430.0 | 4,265.0 | 1.51× faster |
| Output reuse: power | 512 × 3, float64 | 10,120.0 | 6,710.0 | 1.51× faster |
| Output reuse: subtract | 512 × 3, float64 | 650.0 | 430.0 | 1.51× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,210.0 | 800.0 | 1.51× faster |
| arcsin | 1,024 elements | 4,122.0 | 2,720.5 | 1.52× faster |
| integer less | 1,024 elements, int64 | 397.8 | 262.2 | 1.52× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,820.0 | 3,835.0 | 1.52× faster |
| array | 3 elements | 230.4 | 151.6 | 1.52× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 380.0 | 250.0 | 1.52× faster |
| integer equal | 1,024 elements, int64 | 397.6 | 261.4 | 1.52× faster |
| integer operator.less | 1,024 elements, int64 | 417.7 | 273.8 | 1.53× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,900.0 | 1.53× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,900.0 | 1.53× faster |
| isinf | 1,024 elements | 369.5 | 242.0 | 1.53× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,880.0 | 3,850.0 | 1.53× faster |
| integer greater equal | 1,024 elements, int64 | 399.6 | 261.5 | 1.53× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,140.0 | 4,670.0 | 1.53× faster |
| integer greater | 1,024 elements, int64 | 418.1 | 273.4 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 3,400.0 | 1.53× faster |
| pow | 1,024 elements | 6,820.1 | 4,449.3 | 1.53× faster |
| Array method: astype | 1,024 elements | 454.1 | 296.0 | 1.53× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| operator.floordiv | 1,024 elements | 1,277.0 | 829.7 | 1.54× faster |
| integer less equal | 1,024 elements, int64 | 404.7 | 262.9 | 1.54× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 8,700.0 | 1.54× faster |
| Arguments: astype dtype | 512 × 3, float64 | 570.0 | 370.0 | 1.54× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 3,050.0 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,200.0 | 1.55× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,250.0 | 2,100.0 | 1.55× faster |
| less | 1,024 elements | 403.5 | 260.7 | 1.55× faster |
| integer divmod | 1,024 elements, int64 | 1,998.0 | 1,290.6 | 1.55× faster |
| Output reuse: floor | 512 × 3, float64 | 480.0 | 310.0 | 1.55× faster |
| random.seed | seed value | 1,555.0 | 1,003.5 | 1.55× faster |
| where(condition): 1d | 8 elements | 310.0 | 200.0 | 1.55× faster |
| less equal | 1,024 elements | 406.8 | 262.1 | 1.55× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,290.0 | 830.0 | 1.55× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 450.0 | 1.56× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 450.0 | 1.56× faster |
| frombuffer.writable | 3 elements | 196.0 | 126.0 | 1.56× faster |
| Array method: copy | 3 elements | 173.8 | 111.7 | 1.56× faster |
| Array method: all | 1,024 elements | 778.2 | 498.8 | 1.56× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,600.0 | 1.56× faster |
| iterable | 1,024 elements | 112.5 | 72.0 | 1.56× faster |
| var | 1,024 elements | 5,818.5 | 3,723.5 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| iterable | 3 elements | 113.0 | 72.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| radians | 3 elements | 215.4 | 136.6 | 1.58× faster |
| Arguments: bincount weights | 8 elements | 410.0 | 260.0 | 1.58× faster |
| Output reuse: square | 8 × 3, float64 | 300.0 | 190.0 | 1.58× faster |
| greater | 1,024 elements | 412.8 | 260.5 | 1.58× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,085.0 | 4,470.0 | 1.59× faster |
| bincount | 3 elements | 250.0 | 157.5 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,800.0 | 6,800.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,400.0 | 9,690.0 | 1.59× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,700.0 | 6,100.0 | 1.59× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,070.0 | 1,930.0 | 1.59× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,920.0 | 4,350.0 | 1.59× faster |
| frombuffer.writable | 1,024 elements | 200.5 | 126.0 | 1.59× faster |
| integer operator.greater | 1,024 elements, int64 | 418.9 | 263.0 | 1.59× faster |
| log1p | 1,024 elements | 4,986.0 | 3,129.0 | 1.59× faster |
| equal | 1,024 elements | 422.6 | 265.1 | 1.59× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,330.0 | 1,460.0 | 1.60× faster |
| random.rand | 1,024 elements | 4,060.0 | 2,544.0 | 1.60× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 735.0 | 460.0 | 1.60× faster |
| remainder | 3 elements | 268.3 | 167.7 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,250.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,265.0 | 790.0 | 1.60× faster |
| integer operator.less equal | 1,024 elements, int64 | 443.2 | 276.6 | 1.60× faster |
| integer operator.equal | 1,024 elements, int64 | 422.7 | 263.7 | 1.60× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,800.0 | 1.60× faster |
| Output reuse: rint | 512 × 3, float64 | 465.0 | 290.0 | 1.60× faster |
| bitwise xor | 1,024 elements | 486.5 | 303.1 | 1.61× faster |
| pow | 3 elements | 257.5 | 160.4 | 1.61× faster |
| sin out | 512 elements | 2,360.0 | 1,470.0 | 1.61× faster |
| Arguments: take clip | 512 × 3, float64 | 1,960.0 | 1,220.0 | 1.61× faster |
| indices | 32 × 32 | 2,352.0 | 1,464.0 | 1.61× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,250.0 | 7,000.0 | 1.61× faster |
| Arguments: transpose axes | 8 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| Arguments: transpose axes | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| Output reuse: exp | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| fmax | 1,024 elements | 445.0 | 276.5 | 1.61× faster |
| vecdot | 1,024 elements | 844.5 | 524.5 | 1.61× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,900.0 | 1.61× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,750.0 | 6,050.0 | 1.61× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,350.0 | 5,800.0 | 1.61× faster |
| bitwise or | 1,024 elements | 468.3 | 289.6 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 2,100.0 | 1.62× faster |
| Arguments: empty like shape | 8 × 3, float64 | 340.0 | 210.0 | 1.62× faster |
| where(condition): 2d | 8 × 2 | 470.0 | 290.0 | 1.62× faster |
| Array method: copy | 1,024 elements | 326.2 | 201.2 | 1.62× faster |
| greater equal | 1,024 elements | 427.6 | 263.5 | 1.62× faster |
| Array method: flatten | 3 elements | 176.1 | 108.4 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,300.0 | 800.0 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,300.0 | 800.0 | 1.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 390.0 | 240.0 | 1.62× faster |
| Output reuse: log | 8 × 3, float64 | 390.0 | 240.0 | 1.62× faster |
| Output reuse: log2 | 8 × 3, float64 | 390.0 | 240.0 | 1.62× faster |
| Output reuse: maximum | 512 × 3, float64 | 845.0 | 520.0 | 1.62× faster |
| add | 3 elements | 245.8 | 151.1 | 1.63× faster |
| floor divide | 1,024 elements | 4,885.9 | 2,997.2 | 1.63× faster |
| power | 3 elements | 261.3 | 160.0 | 1.63× faster |
| multiply | 3 elements | 256.3 | 156.9 | 1.63× faster |
| degrees | 3 elements | 224.0 | 137.1 | 1.63× faster |
| Output reuse: minimum | 512 × 3, float64 | 850.0 | 520.0 | 1.63× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,300.0 | 6,900.0 | 1.64× faster |
| Output reuse: log1p | 8 × 3, float64 | 410.0 | 250.0 | 1.64× faster |
| Arguments: empty like shape | 512 × 3, float64 | 370.0 | 225.0 | 1.64× faster |
| array split | 1,024 elements | 4,726.0 | 2,873.5 | 1.64× faster |
| fmin | 1,024 elements | 450.0 | 273.5 | 1.65× faster |
| fromiter | 3 elements | 458.0 | 278.0 | 1.65× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 570.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 2,000.0 | 1.65× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,900.0 | 6,000.0 | 1.65× faster |
| mod | 1,024 elements | 4,930.9 | 2,988.1 | 1.65× faster |
| 2D vector subtraction | pre-existing rows | 262.9 | 159.3 | 1.65× faster |
| Output reuse: divide | 512 × 3, float64 | 710.0 | 430.0 | 1.65× faster |
| exp | 1,024 elements | 3,196.5 | 1,930.0 | 1.66× faster |
| around.decimals | 1,024 elements | 2,159.0 | 1,303.0 | 1.66× faster |
| deg2rad | 3 elements | 226.4 | 136.6 | 1.66× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,050.0 | 1.66× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,700.0 | 7,050.0 | 1.66× faster |
| rad2deg | 3 elements | 227.8 | 137.1 | 1.66× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,530.0 | 920.0 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: trunc | 8 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| Output reuse: negative | 512 × 3, float64 | 500.0 | 300.0 | 1.67× faster |
| Output reuse: less | 512 × 3, float64 | 600.0 | 360.0 | 1.67× faster |
| Output reuse: greater | 512 × 3, float64 | 600.0 | 360.0 | 1.67× faster |
| Output reuse: greater equal | 512 × 3, float64 | 600.0 | 360.0 | 1.67× faster |
| integer operator.greater equal | 1,024 elements, int64 | 438.4 | 262.9 | 1.67× faster |
| round.decimals | 1,024 elements | 2,209.0 | 1,324.5 | 1.67× faster |
| operator.right shift | 1,024 elements | 564.0 | 337.4 | 1.67× faster |
| bitwise and | 1,024 elements | 480.9 | 287.6 | 1.67× faster |
| mod | 3 elements | 266.9 | 159.1 | 1.68× faster |
| Array protocol: unpickle | 3 int64 elements | 2,544.7 | 1,515.3 | 1.68× faster |
| not equal | 1,024 elements | 438.7 | 261.1 | 1.68× faster |
| 3D vector subtraction | pre-existing rows | 265.4 | 157.9 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,200.0 | 1.68× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,050.0 | 3,000.0 | 1.68× faster |
| 3D vector component-wise multiplication | pre-existing rows | 265.6 | 157.7 | 1.68× faster |
| subtract | 3 elements | 256.4 | 152.2 | 1.68× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 5,400.0 | 1.69× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 484.1 | 286.4 | 1.69× faster |
| Array method: flatten | 1,024 elements | 346.8 | 205.1 | 1.69× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,150.0 | 5,400.0 | 1.69× faster |
| Arguments: bincount weights | 512 elements | 1,000.0 | 590.0 | 1.69× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,920.0 | 1,130.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,000.0 | 1.70× faster |
| integer not equal | 1,024 elements, int64 | 468.9 | 275.8 | 1.70× faster |
| integer operator.multiply | 1,024 elements, int64 | 639.9 | 376.2 | 1.70× faster |
| right shift | 1,024 elements | 563.4 | 331.1 | 1.70× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 5,700.0 | 1.70× faster |
| trunc | 3 elements | 240.0 | 141.0 | 1.70× faster |
| prod | 1,024 elements | 2,214.5 | 1,299.0 | 1.70× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 580.0 | 340.0 | 1.71× faster |
| fabs | 3 elements | 235.5 | 138.0 | 1.71× faster |
| left shift | 1,024 elements | 516.2 | 302.4 | 1.71× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 2,050.0 | 1.71× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,345.0 | 4,300.0 | 1.71× faster |
| trunc | 1,024 elements | 418.5 | 245.0 | 1.71× faster |
| take | 1,024 elements | 1,393.0 | 813.0 | 1.71× faster |
| square | 3 elements | 236.5 | 138.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| Output reuse: less equal | 512 × 3, float64 | 600.0 | 350.0 | 1.71× faster |
| atleast 2d | 3 elements | 384.0 | 224.0 | 1.71× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 493.3 | 287.5 | 1.72× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,900.0 | 6,350.0 | 1.72× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,950.0 | 2,300.0 | 1.72× faster |
| floor divide | 3 elements | 255.4 | 148.7 | 1.72× faster |
| integer subtract | 1,024 elements, int64 | 482.6 | 280.7 | 1.72× faster |
| Output reuse: log10 | 8 × 3, float64 | 430.0 | 250.0 | 1.72× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,284.1 | 2,490.6 | 1.72× faster |
| Output reuse: take | 8 × 3, float64 | 1,120.0 | 650.0 | 1.72× faster |
| signbit | 1,024 elements | 332.0 | 192.5 | 1.72× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.0 | 330.0 | 1.73× faster |
| fmin.different | 1,024 elements | 419.0 | 242.5 | 1.73× faster |
| fmax | 3 elements | 270.5 | 156.5 | 1.73× faster |
| Arguments: take clip | 8 × 3, float64 | 830.0 | 480.0 | 1.73× faster |
| operator.xor | 1,024 elements | 493.6 | 285.3 | 1.73× faster |
| remainder | 1,024 elements | 5,066.5 | 2,925.4 | 1.73× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,900.0 | 3,400.0 | 1.74× faster |
| isfinite | 1,024 elements | 354.0 | 204.0 | 1.74× faster |
| copysign | 3 elements | 257.0 | 148.0 | 1.74× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,900.0 | 1.74× faster |
| square | 1,024 elements | 396.5 | 228.0 | 1.74× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,000.0 | 6,900.0 | 1.74× faster |
| Output reuse: arcsin | 8 × 3, float64 | 400.0 | 230.0 | 1.74× faster |
| integer multiply | 1,024 elements, int64 | 624.4 | 359.0 | 1.74× faster |
| Output reuse: equal | 512 × 3, float64 | 610.0 | 350.0 | 1.74× faster |
| integer operator.not equal | 1,024 elements, int64 | 479.7 | 274.5 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,050.0 | 600.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 5,700.0 | 1.75× faster |
| operator.left shift | 1,024 elements | 524.8 | 299.1 | 1.75× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,399.5 | 7,050.0 | 1.76× faster |
| Output reuse: clip | 512 × 3, float64 | 1,795.0 | 1,020.0 | 1.76× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 231.0 | 131.2 | 1.76× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 2,100.0 | 1.76× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,100.0 | 1.76× faster |
| logical and | 1,024 elements | 754.2 | 427.8 | 1.76× faster |
| Output reuse: floor | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: fabs | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 600.0 | 340.0 | 1.76× faster |
| Output reuse: vecdot | 8 × 3, float64 | 565.0 | 320.0 | 1.77× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 3,000.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| integer minimum | 1,024 elements, int64 | 424.7 | 240.0 | 1.77× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,880.0 | 4,450.0 | 1.77× faster |
| fmin | 3 elements | 267.5 | 151.0 | 1.77× faster |
| integer operator.subtract | 1,024 elements, int64 | 502.8 | 283.8 | 1.77× faster |
| 3D vector addition | pre-existing rows | 265.5 | 149.4 | 1.78× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,350.0 | 1.78× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 900.0 | 1.78× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 6,800.0 | 1.78× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 410.0 | 230.0 | 1.78× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,000.0 | 5,600.0 | 1.79× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 280.0 | 1.79× faster |
| sin out | 8 elements | 340.0 | 190.0 | 1.79× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 510.0 | 285.0 | 1.79× faster |
| Output reuse: not equal | 512 × 3, float64 | 645.0 | 360.0 | 1.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 3,000.0 | 1.80× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| integer divmod | 3 elements, int64 | 543.0 | 301.4 | 1.80× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,550.0 | 5,300.0 | 1.80× faster |
| ndim | 3 elements | 159.5 | 88.5 | 1.80× faster |
| rint | 1,024 elements | 381.5 | 211.5 | 1.80× faster |
| Output reuse: fmax | 512 × 3, float64 | 850.0 | 470.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 2,100.0 | 1.81× faster |
| logical or | 3 elements | 250.1 | 138.2 | 1.81× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,600.0 | 1.81× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,150.0 | 5,600.0 | 1.81× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: signbit | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| integer maximum | 1,024 elements, int64 | 454.8 | 250.9 | 1.81× faster |
| diagonal | 32 × 32 | 510.5 | 281.5 | 1.81× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,000.0 | 6,600.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,000.0 | 2,200.0 | 1.82× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 400.0 | 220.0 | 1.82× faster |
| array split | 3 elements | 3,844.0 | 2,113.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 2,800.0 | 1.82× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 5,600.0 | 1.82× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 510.0 | 280.0 | 1.82× faster |
| ndim | 1,024 elements | 159.5 | 87.5 | 1.82× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,700.0 | 1.82× faster |
| sqrt out | 8 elements | 310.0 | 170.0 | 1.82× faster |
| Output reuse: abs | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: sqrt | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: sign | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| 2D vector component-wise multiplication | pre-existing rows | 278.5 | 152.6 | 1.83× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 6,300.0 | 1.83× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,200.0 | 2,300.0 | 1.83× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,700.0 | 6,400.0 | 1.83× faster |
| diagonal | 1 × 3 | 516.5 | 282.5 | 1.83× faster |
| ceil | 1,024 elements | 375.8 | 205.5 | 1.83× faster |
| logical or | 1,024 elements | 771.0 | 421.6 | 1.83× faster |
| expm1 | 3 elements | 241.5 | 132.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| 2D vector addition | pre-existing rows | 277.4 | 151.2 | 1.83× faster |
| arange | 3 elements | 278.6 | 151.8 | 1.84× faster |
| unique: return counts | 512 elements | 7,194.9 | 3,920.0 | 1.84× faster |
| rint | 3 elements | 229.5 | 125.0 | 1.84× faster |
| exp | 3 elements | 239.0 | 130.0 | 1.84× faster |
| atleast 2d | 1,024 elements | 397.0 | 215.5 | 1.84× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,950.0 | 1,600.0 | 1.84× faster |
| Output reuse: ceil | 8 × 3, float64 | 295.0 | 160.0 | 1.84× faster |
| logical xor | 3 elements | 249.9 | 135.4 | 1.85× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| log | 3 elements | 241.0 | 130.5 | 1.85× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 610.0 | 330.0 | 1.85× faster |
| log2 | 3 elements | 238.5 | 129.0 | 1.85× faster |
| arcsin | 3 elements | 238.5 | 129.0 | 1.85× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,350.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,500.0 | 1,350.0 | 1.85× faster |
| true divide | 3 elements | 238.3 | 128.4 | 1.86× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.0 | 5,600.0 | 1.86× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| Output reuse: floor divide | 8 × 3, float64 | 520.0 | 280.0 | 1.86× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,200.0 | 6,550.0 | 1.86× faster |
| frombuffer | 3 elements | 232.0 | 124.5 | 1.86× faster |
| Output reuse: expm1 | 8 × 3, float64 | 410.0 | 220.0 | 1.86× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,900.0 | 3,700.0 | 1.86× faster |
| Output reuse: tan | 512 × 3, float64 | 5,800.0 | 3,110.0 | 1.86× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,810.0 | 970.0 | 1.87× faster |
| logical not | 1,024 elements | 673.7 | 361.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| interp.periodic | 1,024 elements | 24,899.0 | 13,328.5 | 1.87× faster |
| Output reuse: fmin | 512 × 3, float64 | 860.0 | 460.0 | 1.87× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 6,200.0 | 1.87× faster |
| Output reuse: power | 8 × 3, float64 | 580.0 | 310.0 | 1.87× faster |
| Output reuse: invert | 512 × 3, int64 | 580.0 | 310.0 | 1.87× faster |
| arctan | 3 elements | 239.5 | 128.0 | 1.87× faster |
| operator.divmod | 3 elements | 571.1 | 305.0 | 1.87× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 383.0 | 204.5 | 1.87× faster |
| frombuffer | 1,024 elements | 231.5 | 123.5 | 1.87× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,830.0 | 3,110.0 | 1.87× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 1,600.0 | 1.88× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: isfinite | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: invert | 8 × 3, int64 | 300.0 | 160.0 | 1.88× faster |
| integer negative | 1,024 elements, int64 | 356.9 | 190.3 | 1.88× faster |
| log1p | 3 elements | 243.0 | 129.5 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,100.0 | 1,650.0 | 1.88× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,251.6 | 665.9 | 1.88× faster |
| log10 | 3 elements | 245.5 | 130.5 | 1.88× faster |
| Output reuse: negative | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| Output reuse: positive | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| log10 | 1,024 elements | 5,218.0 | 2,769.5 | 1.88× faster |
| bincount | 1,024 elements | 1,243.0 | 659.0 | 1.89× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,715.0 | 15,210.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,200.0 | 5,400.0 | 1.89× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,800.0 | 1.89× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,290.0 | 1,210.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,000.0 | 5,800.0 | 1.90× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 940.0 | 495.0 | 1.90× faster |
| divide | 3 elements | 249.5 | 131.3 | 1.90× faster |
| logical and | 3 elements | 252.2 | 132.7 | 1.90× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,600.0 | 6,100.0 | 1.90× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 590.0 | 310.0 | 1.90× faster |
| Arguments: tobytes order | 8 × 3, float64 | 295.0 | 155.0 | 1.90× faster |
| random.uniform | 1,024 elements | 5,087.5 | 2,672.5 | 1.90× faster |
| Output reuse: tan | 8 × 3, float64 | 400.0 | 210.0 | 1.90× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,200.0 | 6,400.0 | 1.91× faster |
| split | 1,024 elements | 5,011.5 | 2,628.5 | 1.91× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,300.0 | 5,400.0 | 1.91× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,700.0 | 5,600.0 | 1.91× faster |
| Arguments: take wrap | 8 × 3, float64 | 860.0 | 450.0 | 1.91× faster |
| Output reuse: sinh | 8 × 3, float64 | 440.0 | 230.0 | 1.91× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,150.0 | 600.0 | 1.92× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,150.0 | 600.0 | 1.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,150.0 | 600.0 | 1.92× faster |
| floor | 1,024 elements | 390.9 | 203.9 | 1.92× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,090.0 | 15,170.0 | 1.92× faster |
| Array method: max | 1,024 elements | 464.9 | 242.4 | 1.92× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,750.0 | 5,600.0 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,250.0 | 1.92× faster |
| 2D vector component-wise division | pre-existing rows | 258.5 | 134.6 | 1.92× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| floor | 3 elements | 218.6 | 113.6 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,350.0 | 1.93× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,350.0 | 1.93× faster |
| Output reuse: remainder | 8 × 3, float64 | 520.0 | 270.0 | 1.93× faster |
| Array method: astype | 3 elements | 232.3 | 120.5 | 1.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 2,800.0 | 1.93× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| Arguments: astype dtype | 8 × 3, float64 | 270.0 | 140.0 | 1.93× faster |
| normalize | 1,024 elements | 1,865.2 | 965.2 | 1.93× faster |
| empty like | 3 elements | 216.5 | 112.0 | 1.93× faster |
| integer pow | 1,024 elements, int64 | 1,490.8 | 771.0 | 1.93× faster |
| column stack | 1,024 elements | 1,650.5 | 853.0 | 1.93× faster |
| Output reuse: cos | 512 × 3, float64 | 5,515.0 | 2,850.0 | 1.94× faster |
| equal | 3 elements | 252.8 | 130.6 | 1.94× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,220.0 | 630.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,650.0 | 1.94× faster |
| integer divide | 1,024 elements, int64 | 1,233.5 | 635.8 | 1.94× faster |
| arctan2 | 3 elements | 260.0 | 134.0 | 1.94× faster |
| Output reuse: right shift | 8 × 3, int64 | 505.0 | 260.0 | 1.94× faster |
| hypot | 3 elements | 256.2 | 131.9 | 1.94× faster |
| bitwise and | 3 elements | 243.9 | 125.5 | 1.94× faster |
| Output reuse: left shift | 512 × 3, int64 | 790.0 | 405.0 | 1.95× faster |
| Output reuse: right shift | 512 × 3, int64 | 800.0 | 410.0 | 1.95× faster |
| Array method: min | 1,024 elements | 458.8 | 234.4 | 1.96× faster |
| left shift | 3 elements | 245.8 | 125.4 | 1.96× faster |
| sinh | 3 elements | 250.0 | 127.5 | 1.96× faster |
| Output reuse: take | 512 × 3, float64 | 2,020.0 | 1,030.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,600.0 | 1.96× faster |
| Output reuse: left shift | 8 × 3, int64 | 510.0 | 260.0 | 1.96× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 2,700.0 | 1.96× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,750.0 | 1,400.0 | 1.96× faster |
| integer true divide | 1,024 elements, int64 | 1,246.1 | 634.3 | 1.96× faster |
| copy | 1,024 elements | 471.5 | 240.0 | 1.96× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 580.0 | 1.97× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,150.0 | 1,600.0 | 1.97× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,350.0 | 1,700.0 | 1.97× faster |
| Output reuse: cos | 8 × 3, float64 | 395.0 | 200.0 | 1.97× faster |
| expm1 | 1,024 elements | 3,798.0 | 1,922.0 | 1.98× faster |
| integer floor divide | 3 elements, int64 | 240.4 | 121.4 | 1.98× faster |
| arcsinh | 3 elements | 254.5 | 128.5 | 1.98× faster |
| abs | 1,024 elements | 374.6 | 189.0 | 1.98× faster |
| Array protocol: pickle | 3 int64 elements | 3,937.5 | 1,985.6 | 1.98× faster |
| maximum | 3 elements | 244.8 | 123.4 | 1.98× faster |
| signbit | 3 elements | 233.0 | 117.0 | 1.99× faster |
| Output reuse: sin | 512 × 3, float64 | 5,860.0 | 2,940.0 | 1.99× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,350.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,350.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 400.0 | 200.0 | 2.00× faster |
| squeeze | 1 × 16 × 64 | 236.0 | 118.0 | 2.00× faster |
| ceil | 3 elements | 221.2 | 110.0 | 2.01× faster |
| integer add | 1,024 elements, int64 | 490.4 | 243.8 | 2.01× faster |
| absolute | 1,024 elements | 393.7 | 195.4 | 2.01× faster |
| integer less equal | 3 elements, int64 | 242.1 | 120.1 | 2.02× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,300.0 | 5,600.0 | 2.02× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,729.9 | 15,220.0 | 2.02× faster |
| integer pow | 3 elements, int64 | 240.9 | 119.3 | 2.02× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,580.0 | 3,750.0 | 2.02× faster |
| integer power | 3 elements, int64 | 242.6 | 120.0 | 2.02× faster |
| minimum | 3 elements | 247.8 | 122.4 | 2.02× faster |
| integer less | 3 elements, int64 | 246.2 | 121.2 | 2.03× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,050.0 | 1,500.0 | 2.03× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,000.0 | 5,900.0 | 2.03× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,850.0 | 1,400.0 | 2.04× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,400.0 | 2.04× faster |
| right shift | 3 elements | 244.1 | 119.9 | 2.04× faster |
| greater equal | 3 elements | 251.0 | 123.2 | 2.04× faster |
| greater | 3 elements | 250.6 | 123.0 | 2.04× faster |
| less equal | 3 elements | 254.0 | 124.5 | 2.04× faster |
| less | 3 elements | 251.6 | 123.3 | 2.04× faster |
| integer power | 1,024 elements, int64 | 1,573.0 | 770.7 | 2.04× faster |
| bitwise or | 3 elements | 246.6 | 120.8 | 2.04× faster |
| integer operator.power | 1,024 elements, int64 | 1,586.6 | 777.0 | 2.04× faster |
| fmin.different | 3 elements | 239.0 | 117.0 | 2.04× faster |
| integer greater | 3 elements, int64 | 245.0 | 119.9 | 2.04× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 2,100.0 | 2.05× faster |
| integer operator.add | 1,024 elements, int64 | 510.7 | 249.3 | 2.05× faster |
| Output reuse: sin | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| Output reuse: arccos | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,700.0 | 5,700.0 | 2.05× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 5,700.0 | 2.05× faster |
| linalg.norm | 1,024 elements | 1,216.2 | 591.9 | 2.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| integer remainder | 3 elements, int64 | 242.0 | 117.5 | 2.06× faster |
| integer mod | 3 elements, int64 | 241.3 | 117.1 | 2.06× faster |
| integer equal | 3 elements, int64 | 246.9 | 119.8 | 2.06× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,600.0 | 2.06× faster |
| Output reuse: exp | 512 × 3, float64 | 4,620.0 | 2,240.0 | 2.06× faster |
| bitwise xor | 3 elements | 260.9 | 126.4 | 2.06× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,800.0 | 6,200.0 | 2.06× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,500.0 | 2.07× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,520.0 | 735.0 | 2.07× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 910.0 | 440.0 | 2.07× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,450.0 | 2.07× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12,000.0 | 5,800.0 | 2.07× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 900.0 | 435.0 | 2.07× faster |
| integer greater equal | 3 elements, int64 | 246.9 | 119.3 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| split | 3 elements | 4,350.0 | 2,099.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,350.0 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,609.9 | 15,180.0 | 2.08× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,600.0 | 6,050.0 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,200.0 | 2.08× faster |
| copy | 3 elements | 312.5 | 150.0 | 2.08× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 5,950.0 | 2.08× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,300.0 | 5,900.0 | 2.08× faster |
| isnan | 3 elements | 244.0 | 117.0 | 2.09× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,065.0 | 510.0 | 2.09× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,700.0 | 5,600.0 | 2.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 2,200.0 | 2.09× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,700.0 | 3,200.0 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 2,100.0 | 2.10× faster |
| integer not equal | 3 elements, int64 | 254.0 | 121.2 | 2.10× faster |
| operator.floordiv | 3 elements | 265.8 | 126.5 | 2.10× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,000.0 | 1,900.0 | 2.11× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 2,800.0 | 2.11× faster |
| isinf | 3 elements | 245.5 | 116.5 | 2.11× faster |
| sin | 3 elements | 220.0 | 104.2 | 2.11× faster |
| integer abs | 3 elements, int64 | 214.5 | 101.5 | 2.11× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 850.0 | 2.12× faster |
| cos | 3 elements | 221.0 | 104.3 | 2.12× faster |
| integer multiply | 3 elements, int64 | 253.3 | 119.4 | 2.12× faster |
| not equal | 3 elements | 261.5 | 123.2 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 1,600.0 | 2.12× faster |
| bitwise not | 3 elements | 215.5 | 101.4 | 2.13× faster |
| tan | 3 elements | 220.2 | 103.5 | 2.13× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 2,350.0 | 2.13× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 490.0 | 230.0 | 2.13× faster |
| empty like | 1,024 elements | 236.5 | 111.0 | 2.13× faster |
| isfinite | 3 elements | 248.5 | 116.5 | 2.13× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,500.0 | 2.13× faster |
| integer add | 3 elements, int64 | 246.0 | 115.2 | 2.14× faster |
| tan | 1,024 elements | 4,394.8 | 2,057.8 | 2.14× faster |
| isscalar | 1,024 elements | 531.5 | 248.5 | 2.14× faster |
| integer operator.negative | 1,024 elements, int64 | 401.9 | 187.9 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,400.0 | 2.14× faster |
| invert | 3 elements | 212.5 | 99.1 | 2.14× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,800.0 | 5,500.0 | 2.15× faster |
| Output reuse: stack | 512 × 3, float64 | 4,770.0 | 2,220.0 | 2.15× faster |
| Output reuse: subtract | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| Output reuse: multiply | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| arccos | 3 elements | 221.0 | 102.7 | 2.15× faster |
| integer positive | 3 elements, int64 | 214.0 | 99.4 | 2.15× faster |
| bitwise invert | 3 elements | 214.3 | 99.5 | 2.15× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| size | 3 elements | 200.5 | 92.5 | 2.17× faster |
| integer negative | 3 elements, int64 | 225.7 | 104.1 | 2.17× faster |
| integer minimum | 3 elements, int64 | 240.6 | 110.7 | 2.17× faster |
| 3D vector component-wise division | pre-existing rows | 274.3 | 126.0 | 2.18× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,090.0 | 500.0 | 2.18× faster |
| negative | 1,024 elements | 412.6 | 188.7 | 2.19× faster |
| integer operator.greater equal | 3 elements, int64 | 264.3 | 120.8 | 2.19× faster |
| size | 1,024 elements | 200.5 | 91.5 | 2.19× faster |
| Arguments: tobytes order | 512 × 3, float64 | 790.0 | 360.0 | 2.19× faster |
| integer operator.power | 3 elements, int64 | 274.8 | 125.2 | 2.19× faster |
| integer operator.less equal | 3 elements, int64 | 276.9 | 125.9 | 2.20× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,400.0 | 2,000.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: add | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| Output reuse: divide | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| Output reuse: round | 8 × 3, float64 | 750.0 | 340.0 | 2.21× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,700.0 | 5,300.0 | 2.21× faster |
| integer operator.greater | 3 elements, int64 | 265.0 | 120.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| integer operator.less | 3 elements, int64 | 267.0 | 120.5 | 2.22× faster |
| integer operator.bitwise or | 3 elements, int64 | 267.1 | 120.3 | 2.22× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,000.0 | 5,400.0 | 2.22× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,000.0 | 450.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 450.0 | 2.22× faster |
| integer subtract | 3 elements, int64 | 252.5 | 113.6 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 4,400.0 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,800.0 | 4,400.0 | 2.23× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,300.0 | 5,500.0 | 2.24× faster |
| integer operator.equal | 3 elements, int64 | 283.6 | 126.8 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,400.0 | 4,200.0 | 2.24× faster |
| absolute | 3 elements | 221.0 | 98.7 | 2.24× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,250.0 | 2.24× faster |
| operator.left shift | 3 elements | 268.9 | 119.9 | 2.24× faster |
| integer maximum | 3 elements, int64 | 251.6 | 112.1 | 2.24× faster |
| integer operator.not equal | 3 elements, int64 | 268.8 | 119.6 | 2.25× faster |
| operator.xor | 3 elements | 265.8 | 118.2 | 2.25× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,350.0 | 600.0 | 2.25× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| integer operator.remainder | 3 elements, int64 | 273.9 | 121.6 | 2.25× faster |
| negative | 3 elements | 219.5 | 97.3 | 2.26× faster |
| sqrt | 3 elements | 221.5 | 98.1 | 2.26× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,200.0 | 5,400.0 | 2.26× faster |
| copysign | 1,024 elements | 703.0 | 311.0 | 2.26× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,560.0 | 690.0 | 2.26× faster |
| Output reuse: fmin | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| sign | 3 elements | 223.5 | 98.7 | 2.26× faster |
| integer absolute | 1,024 elements, int64 | 436.6 | 192.8 | 2.26× faster |
| Output reuse: hypot | 8 × 3, float64 | 510.0 | 225.0 | 2.27× faster |
| integer operator.bitwise and | 3 elements, int64 | 271.0 | 119.5 | 2.27× faster |
| integer positive | 1,024 elements, int64 | 435.4 | 191.9 | 2.27× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,950.0 | 1,300.0 | 2.27× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,750.0 | 1,650.0 | 2.27× faster |
| operator.right shift | 3 elements | 266.5 | 117.0 | 2.28× faster |
| 2D vector absolute value | pre-existing rows | 218.4 | 95.7 | 2.28× faster |
| invert | 1,024 elements | 451.7 | 197.7 | 2.28× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,600.0 | 4,200.0 | 2.29× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,030.0 | 450.0 | 2.29× faster |
| integer operator.multiply | 3 elements, int64 | 263.7 | 115.2 | 2.29× faster |
| Output reuse: copysign | 8 × 3, float64 | 435.0 | 190.0 | 2.29× faster |
| vstack | 1,024 elements | 1,607.0 | 700.0 | 2.30× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,150.0 | 500.0 | 2.30× faster |
| integer absolute | 3 elements, int64 | 223.5 | 97.0 | 2.30× faster |
| integer operator.add | 3 elements, int64 | 268.2 | 116.3 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,600.0 | 2.31× faster |
| Output reuse: maximum | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: greater | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| column stack | 3 elements | 1,146.5 | 495.0 | 2.32× faster |
| logical not | 3 elements | 232.0 | 100.1 | 2.32× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,550.0 | 1,530.0 | 2.32× faster |
| positive | 3 elements | 230.7 | 99.3 | 2.32× faster |
| Output reuse: less | 8 × 3, float64 | 430.0 | 185.0 | 2.32× faster |
| sin | 1,024 elements | 3,958.5 | 1,701.3 | 2.33× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,025.0 | 440.0 | 2.33× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| integer operator.subtract | 3 elements, int64 | 267.9 | 113.8 | 2.35× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| Output reuse: minimum | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| Output reuse: fmax | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,280.0 | 540.0 | 2.37× faster |
| abs | 3 elements | 224.5 | 94.7 | 2.37× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 950.0 | 400.0 | 2.38× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,150.0 | 900.0 | 2.39× faster |
| result type | 3 elements | 165.1 | 69.1 | 2.39× faster |
| bitwise invert | 1,024 elements | 452.3 | 189.1 | 2.39× faster |
| 2D vector negation | pre-existing rows | 236.8 | 98.8 | 2.40× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,055.0 | 440.0 | 2.40× faster |
| result type | 1,024 elements | 165.7 | 69.1 | 2.40× faster |
| integer abs | 1,024 elements, int64 | 458.6 | 191.1 | 2.40× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 3D vector unary plus | pre-existing rows | 236.0 | 98.1 | 2.41× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,540.0 | 640.0 | 2.41× faster |
| unravel index | 3 elements | 515.0 | 214.0 | 2.41× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,000.0 | 830.0 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,100.0 | 1,700.0 | 2.41× faster |
| integer operator.positive | 3 elements, int64 | 235.0 | 97.4 | 2.41× faster |
| integer operator.positive | 1,024 elements, int64 | 476.6 | 197.3 | 2.42× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,745.0 | 3,205.0 | 2.42× faster |
| integer operator.invert | 3 elements, int64 | 236.5 | 97.8 | 2.42× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,600.0 | 1,900.0 | 2.42× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 950.0 | 2.42× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| bitwise not | 1,024 elements | 478.3 | 197.5 | 2.42× faster |
| diag | 32 elements | 935.0 | 386.0 | 2.42× faster |
| 3D vector absolute value | pre-existing rows | 228.9 | 94.3 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| searchsorted | 1,024 elements | 9,157.0 | 3,769.5 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| integer operator.invert | 1,024 elements, int64 | 456.3 | 187.2 | 2.44× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 4,100.0 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,500.0 | 4,300.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,350.0 | 2.44× faster |
| Output reuse: not equal | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: less equal | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: greater equal | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| integer operator.negative | 3 elements, int64 | 239.0 | 97.7 | 2.45× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,550.0 | 3,900.0 | 2.45× faster |
| 3D vector negation | pre-existing rows | 236.5 | 96.4 | 2.45× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,920.0 | 1,190.0 | 2.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,430.0 | 990.0 | 2.45× faster |
| repeat | 1,024 elements | 1,863.5 | 758.0 | 2.46× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,970.0 | 800.0 | 2.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,950.0 | 1,600.0 | 2.47× faster |
| 2D vector unary plus | pre-existing rows | 247.7 | 100.2 | 2.47× faster |
| Output reuse: equal | 8 × 3, float64 | 445.0 | 180.0 | 2.47× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| bool | scalar 1,024 | 183.5 | 74.0 | 2.48× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,250.0 | 2.48× faster |
| unravel index | 1,024 elements | 1,812.0 | 729.5 | 2.48× faster |
| Array method: min | 3 elements | 382.4 | 153.9 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,950.0 | 4,000.0 | 2.49× faster |
| bool | scalar 3 | 183.0 | 73.5 | 2.49× faster |
| nonzero | 3 elements | 413.5 | 166.0 | 2.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| integer operator.absolute | 3 elements, int64 | 249.1 | 99.4 | 2.51× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,300.0 | 4,900.0 | 2.51× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,300.0 | 4,900.0 | 2.51× faster |
| cos | 1,024 elements | 4,203.8 | 1,674.5 | 2.51× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 730.0 | 290.0 | 2.52× faster |
| integer operator.absolute | 1,024 elements, int64 | 462.3 | 183.5 | 2.52× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,110.0 | 440.0 | 2.52× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,450.0 | 2,950.0 | 2.53× faster |
| array equiv | 1,024 elements | 1,275.5 | 505.0 | 2.53× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,900.0 | 4,700.0 | 2.53× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,190.0 | 470.0 | 2.53× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,550.0 | 1,400.0 | 2.54× faster |
| vstack | 3 elements | 1,287.5 | 507.5 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,300.0 | 2.54× faster |
| arcsinh | 1,024 elements | 6,876.5 | 2,708.5 | 2.54× faster |
| Arguments: index range | 512 × 3, float64 | 17,030.0 | 6,700.0 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,120.0 | 440.0 | 2.55× faster |
| Array method: prod | 3 elements | 444.5 | 174.0 | 2.55× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 880.0 | 2.56× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,125.0 | 440.0 | 2.56× faster |
| isscalar | 3 elements | 634.5 | 248.0 | 2.56× faster |
| diag | 3 elements | 746.0 | 291.5 | 2.56× faster |
| Array method: max | 3 elements | 379.9 | 148.3 | 2.56× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,920.0 | 1,530.0 | 2.56× faster |
| full | 1,024 elements | 713.0 | 277.5 | 2.57× faster |
| shape | 1,024 elements | 182.5 | 71.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,100.0 | 4,700.0 | 2.57× faster |
| where(condition): 2d | 512 × 2 | 4,120.0 | 1,600.0 | 2.58× faster |
| array equal | 1,024 elements | 1,086.0 | 420.0 | 2.59× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,400.0 | 4,400.0 | 2.59× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| around.decimals | 3 elements | 1,612.5 | 620.0 | 2.60× faster |
| Output reuse: sum | 512 × 3, float64 | 4,730.0 | 1,810.0 | 2.61× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,675.0 | 640.0 | 2.62× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 4,050.0 | 2.62× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,150.0 | 820.0 | 2.62× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,180.0 | 450.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 2,400.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| round.decimals | 3 elements | 1,751.5 | 664.0 | 2.64× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,250.0 | 2.64× faster |
| shape | 3 elements | 189.0 | 71.5 | 2.64× faster |
| reshape | 1,024 elements | 511.5 | 193.0 | 2.65× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,810.0 | 680.0 | 2.66× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,050.0 | 2.67× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 4,000.0 | 2.68× faster |
| Arguments: unique equal nan | 512 elements | 7,075.0 | 2,640.0 | 2.68× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,900.0 | 2,200.0 | 2.68× faster |
| arccos | 1,024 elements | 4,540.8 | 1,692.9 | 2.68× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| Output reuse: positive | 512 × 3, float64 | 825.0 | 305.0 | 2.70× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,840.0 | 680.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| eye | 32 × 32 | 1,001.0 | 368.5 | 2.72× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,450.0 | 900.0 | 2.72× faster |
| Arguments: reshape copy | 8 × 3, float64 | 790.0 | 290.0 | 2.72× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,760.0 | 1,380.0 | 2.72× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,270.0 | 830.0 | 2.73× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,520.0 | 3,840.0 | 2.74× faster |
| all | 1,024 elements | 1,290.7 | 469.9 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,400.0 | 4,500.0 | 2.76× faster |
| divmod | 3 elements | 571.6 | 207.1 | 2.76× faster |
| eye | 2 × 2 | 751.0 | 272.0 | 2.76× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 3,800.0 | 2.76× faster |
| Output reuse: clip | 8 × 3, float64 | 1,440.0 | 520.0 | 2.77× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 309.0 | 111.5 | 2.77× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,000.0 | 2.77× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,000.0 | 2.77× faster |
| Array method: any | 3 elements | 724.5 | 261.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,000.0 | 5,400.0 | 2.78× faster |
| sinh | 1,024 elements | 6,420.5 | 2,311.0 | 2.78× faster |
| ones | 1,024 elements | 788.7 | 283.6 | 2.78× faster |
| transpose | 16 × 64 | 331.0 | 119.0 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,100.0 | 4,700.0 | 2.79× faster |
| Output reuse: stack | 8 × 3, float64 | 1,675.0 | 600.0 | 2.79× faster |
| full like | 1,024 elements | 851.5 | 305.0 | 2.79× faster |
| outer | 1,024 elements | 6,368.0 | 2,277.5 | 2.80× faster |
| array equiv | 3 elements | 1,034.0 | 369.5 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| transpose | 1 × 3 | 336.5 | 120.0 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,100.0 | 4,300.0 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,400.0 | 2.83× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| sort | 3 elements, non-monotonic | 554.5 | 195.5 | 2.84× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,550.0 | 1,600.0 | 2.84× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,565.0 | 550.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,000.0 | 5,600.0 | 2.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| Output reuse: std | 512 × 3, float64 | 14,695.0 | 5,140.0 | 2.86× faster |
| count nonzero | 3 elements | 226.0 | 79.0 | 2.86× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.0 | 900.0 | 2.89× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,150.0 | 4,200.0 | 2.89× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,260.0 | 780.0 | 2.90× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,800.0 | 5,100.0 | 2.90× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,400.0 | 5,300.0 | 2.91× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| moveaxis | 16 × 64 | 2,173.5 | 746.5 | 2.91× faster |
| nanmax | 1,024 elements, finite/NaN | 1,791.5 | 615.0 | 2.91× faster |
| nonzero | 1,024 elements | 2,296.5 | 787.0 | 2.92× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| intp | scalar 1,024 | 212.5 | 72.5 | 2.93× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,450.0 | 2,200.0 | 2.93× faster |
| nanmin | 1,024 elements, finite/NaN | 1,799.0 | 613.0 | 2.93× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 850.0 | 2.94× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,350.0 | 2,150.0 | 2.95× faster |
| diff | 1,024 elements | 1,671.0 | 565.5 | 2.95× faster |
| Array protocol: iter | 1,024 int64 elements | 21,802.0 | 7,377.8 | 2.96× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 409.8 | 138.5 | 2.96× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,550.0 | 5,250.0 | 2.96× faster |
| intp | scalar 3 | 213.5 | 72.0 | 2.97× faster |
| int64 | scalar 1,024 | 216.5 | 73.0 | 2.97× faster |
| stack | 1,024 elements | 1,819.1 | 611.0 | 2.98× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,835.0 | 4,955.0 | 2.99× faster |
| Arguments: std correction | 512 × 3, float64 | 14,820.0 | 4,945.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,900.0 | 5,300.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 200.0 | 3.00× faster |
| int64 | scalar 3 | 218.0 | 72.0 | 3.03× faster |
| Array method: sum | 1,024 elements | 511.9 | 168.7 | 3.03× faster |
| reshape | 3 elements | 528.5 | 174.0 | 3.04× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,950.0 | 1,300.0 | 3.04× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,400.0 | 3.04× faster |
| array equal | 3 elements | 853.5 | 280.5 | 3.04× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,740.0 | 3,195.0 | 3.05× faster |
| Arguments: interp period | 512 elements | 10,150.0 | 3,320.0 | 3.06× faster |
| isneginf | 1,024 elements | 1,080.5 | 353.0 | 3.06× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,000.0 | 4,900.0 | 3.06× faster |
| Array protocol: iter | 3 int64 elements | 459.9 | 150.2 | 3.06× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,000.0 | 6,200.0 | 3.06× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,840.0 | 600.0 | 3.07× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,922.0 | 7,116.6 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| squared distance | 1,024 elements | 1,273.2 | 412.4 | 3.09× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,100.0 | 3.10× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 2,100.0 | 3.10× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,200.0 | 6,200.0 | 3.10× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,750.0 | 2,500.0 | 3.10× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,950.0 | 4,800.0 | 3.11× faster |
| random.randint | 1,024 elements | 8,663.0 | 2,777.5 | 3.12× faster |
| flatnonzero | 1,024 elements | 2,670.0 | 855.5 | 3.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,300.0 | 4,900.0 | 3.12× faster |
| fliplr | 1,024 elements | 289.0 | 92.5 | 3.12× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 800.0 | 3.12× faster |
| matmul | 3 elements | 451.2 | 143.8 | 3.14× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,400.0 | 4,900.0 | 3.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,550.0 | 2,400.0 | 3.15× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,040.0 | 330.0 | 3.15× faster |
| positive | 1,024 elements | 613.8 | 194.4 | 3.16× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,850.0 | 900.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| frombuffer.offset | 1,024 elements | 435.5 | 137.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,200.0 | 3.18× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,000.0 | 2,200.0 | 3.18× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| cumprod | 1,024 elements | 4,427.2 | 1,379.4 | 3.21× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,400.0 | 3.21× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,400.0 | 3.21× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,060.0 | 640.0 | 3.22× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,060.0 | 640.0 | 3.22× faster |
| trace | 32 × 32 | 824.0 | 256.0 | 3.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,100.0 | 650.0 | 3.23× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 650.0 | 3.23× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 503.7 | 155.9 | 3.23× faster |
| Array protocol: repr | 1,024 int64 elements | 17,650.0 | 5,462.1 | 3.23× faster |
| flatnonzero | 3 elements | 740.0 | 229.0 | 3.23× faster |
| Arguments: index range | 8 × 3, float64 | 1,455.0 | 450.0 | 3.23× faster |
| frombuffer.offset | 3 elements | 440.0 | 136.0 | 3.24× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,235.0 | 690.0 | 3.24× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,800.0 | 2,400.0 | 3.25× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,250.0 | 690.0 | 3.26× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 1,900.0 | 3.26× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,200.0 | 1,900.0 | 3.26× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,240.0 | 380.0 | 3.26× faster |
| argmax | 1,024 elements | 1,043.0 | 319.0 | 3.27× faster |
| Output reuse: mean | 512 × 3, float64 | 5,890.0 | 1,800.0 | 3.27× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,550.0 | 2,000.0 | 3.27× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,550.0 | 2,000.0 | 3.27× faster |
| linspace: dtype=float64 | 512 samples | 3,480.0 | 1,060.0 | 3.28× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,250.0 | 1,900.0 | 3.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,000.0 | 3.30× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 519.2 | 157.2 | 3.30× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,015.0 | 610.0 | 3.30× faster |
| fliplr | 3 elements | 291.0 | 88.0 | 3.31× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,300.0 | 3.31× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,170.0 | 655.0 | 3.31× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,300.0 | 2,200.0 | 3.32× faster |
| broadcast arrays | 3 elements | 917.5 | 276.0 | 3.32× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 495.0 | 148.5 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,000.0 | 900.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,100.0 | 630.0 | 3.33× faster |
| trace | 1 × 3 | 817.5 | 245.0 | 3.34× faster |
| stack | 3 elements | 1,368.8 | 409.7 | 3.34× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,850.0 | 4,715.0 | 3.36× faster |
| Output reuse: argmax | 8 × 3, float64 | 775.0 | 230.0 | 3.37× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,770.0 | 525.0 | 3.37× faster |
| broadcast arrays | 1,024 elements | 927.5 | 275.0 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,300.0 | 3.38× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,050.0 | 310.0 | 3.39× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 511.9 | 151.1 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 6,100.0 | 3.39× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,800.0 | 530.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| random.rand | 3 elements | 453.5 | 133.0 | 3.41× faster |
| Output reuse: argmin | 8 × 3, float64 | 785.0 | 230.0 | 3.41× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D vector addition | indexed row, tuple as left operand | 508.9 | 148.0 | 3.44× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 511.6 | 148.6 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| ix  | 1,024 elements | 1,650.3 | 479.0 | 3.45× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,450.0 | 1,000.0 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| Array method: any | 1,024 elements | 932.0 | 269.5 | 3.46× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,150.0 | 1,200.0 | 3.46× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 6,100.0 | 3.46× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 517.8 | 149.6 | 3.46× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 950.0 | 3.47× faster |
| meshgrid | two 32-element vectors | 7,801.5 | 2,244.0 | 3.48× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,705.0 | 490.0 | 3.48× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,110.0 | 605.0 | 3.49× faster |
| 3D vector addition | indexed row, tuple as left operand | 521.4 | 149.4 | 3.49× faster |
| moveaxis | 1 × 3 | 2,348.0 | 671.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 510.7 | 145.3 | 3.51× faster |
| diff | 3 elements | 1,392.0 | 396.0 | 3.52× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 880.0 | 250.0 | 3.52× faster |
| where | 1,024 elements | 1,051.8 | 298.7 | 3.52× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,725.0 | 1,340.0 | 3.53× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,690.0 | 1,330.0 | 3.53× faster |
| identity | 32 × 32 | 1,392.5 | 394.5 | 3.53× faster |
| vecdot | 3 elements | 406.0 | 115.0 | 3.53× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 522.9 | 148.0 | 3.53× faster |
| ix  | 3 elements | 1,733.3 | 490.4 | 3.53× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 517.1 | 145.7 | 3.55× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,040.0 | 1,420.0 | 3.55× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,100.0 | 2,000.0 | 3.55× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 534.6 | 150.4 | 3.55× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 800.0 | 225.0 | 3.56× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,020.0 | 1,410.0 | 3.56× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| linspace: dtype=int64 | 512 samples | 4,220.0 | 1,180.0 | 3.58× faster |
| 3D vector addition | indexed row, tuple as right operand | 523.6 | 145.9 | 3.59× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,950.0 | 1,100.0 | 3.59× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 526.4 | 146.2 | 3.60× faster |
| Arguments: full like shape | 8 × 3, float64 | 865.0 | 240.0 | 3.60× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,250.0 | 900.0 | 3.61× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,890.0 | 800.0 | 3.61× faster |
| hstack | 1,024 elements | 1,356.2 | 374.3 | 3.62× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| Arguments: ones like shape | 8 × 3, float64 | 870.0 | 240.0 | 3.62× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,110.0 | 580.0 | 3.64× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,200.0 | 1,700.0 | 3.65× faster |
| ravel multi index | 3 elements | 614.5 | 168.0 | 3.66× faster |
| integer operator.matmul | 3 elements, int64 | 457.3 | 124.8 | 3.66× faster |
| ones like | 1,024 elements | 1,028.0 | 280.5 | 3.66× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| Array method: sum | 3 elements | 391.0 | 106.5 | 3.67× faster |
| 2D vector addition | indexed row, tuple as right operand | 531.0 | 144.6 | 3.67× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,990.0 | 2,440.0 | 3.68× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,370.0 | 370.0 | 3.70× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,375.0 | 370.0 | 3.72× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 544.0 | 145.7 | 3.73× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,750.0 | 1,000.0 | 3.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| radians | 1,024 elements | 1,192.1 | 317.3 | 3.76× faster |
| linspace: retstep=True | 512 samples | 3,130.0 | 830.0 | 3.77× faster |
| Output reuse: radians | 512 × 3, float64 | 1,700.0 | 450.0 | 3.78× faster |
| identity | 2 × 2 | 1,108.0 | 293.0 | 3.78× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| linspace: dtype=bool | 512 samples | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,050.0 | 800.0 | 3.81× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 438.3 | 114.6 | 3.82× faster |
| where | 3 elements | 506.6 | 132.4 | 3.83× faster |
| distance | 1,024 elements | 1,740.1 | 453.5 | 3.84× faster |
| integer divide | 3 elements, int64 | 524.3 | 136.4 | 3.84× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,500.0 | 390.0 | 3.85× faster |
| integer true divide | 3 elements, int64 | 523.1 | 136.0 | 3.85× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,885.0 | 490.0 | 3.85× faster |
| broadcast shapes | 3 elements | 904.5 | 235.0 | 3.85× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,940.0 | 1,540.0 | 3.86× faster |
| 2D vector addition | existing row, tuple as left operand | 427.6 | 110.8 | 3.86× faster |
| Output reuse: var | 512 × 3, float64 | 14,185.0 | 3,675.0 | 3.86× faster |
| rollaxis | 1 × 3 | 548.5 | 142.0 | 3.86× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,250.0 | 1,100.0 | 3.86× faster |
| 2D vector subtraction | existing row, tuple as left operand | 430.0 | 111.2 | 3.87× faster |
| deg2rad | 1,024 elements | 1,231.1 | 317.8 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| take | 3 elements | 670.5 | 172.5 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 3,000.0 | 3.90× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,755.0 | 450.0 | 3.90× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,270.0 | 325.0 | 3.91× faster |
| 3D vector subtraction | existing row, tuple as left operand | 441.0 | 112.3 | 3.93× faster |
| 3D vector addition | existing row, tuple as left operand | 441.6 | 112.1 | 3.94× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 440.1 | 111.6 | 3.94× faster |
| 2D vector subtraction | existing row, tuple as right operand | 431.1 | 109.2 | 3.95× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 447.1 | 113.2 | 3.95× faster |
| Array method: all | 3 elements | 609.3 | 153.8 | 3.96× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,420.0 | 610.0 | 3.97× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,300.0 | 3,100.0 | 3.97× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 436.7 | 109.7 | 3.98× faster |
| broadcast shapes | 1,024 elements | 938.5 | 235.5 | 3.99× faster |
| Output reuse: amax | 512 × 3, float64 | 8,490.0 | 2,130.0 | 3.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,150.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| Arguments: searchsorted right | 512 elements | 840.0 | 210.0 | 4.00× faster |
| 3D vector addition | existing row, tuple as right operand | 442.4 | 109.7 | 4.03× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 3,000.0 | 4.03× faster |
| Arguments: var correction | 512 × 3, float64 | 14,260.0 | 3,530.0 | 4.04× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,010.0 | 1,730.0 | 4.05× faster |
| 3D vector subtraction | existing row, tuple as right operand | 450.3 | 111.0 | 4.06× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 452.3 | 111.1 | 4.07× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,450.0 | 600.0 | 4.08× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,450.0 | 600.0 | 4.08× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,715.0 | 420.0 | 4.08× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,100.0 | 1,000.0 | 4.10× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 1,000.0 | 4.10× faster |
| rollaxis | 16 × 64 | 568.0 | 138.5 | 4.10× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,840.0 | 690.0 | 4.12× faster |
| broadcast to | 3 elements | 1,593.0 | 387.0 | 4.12× faster |
| expand dims | 1,024 elements | 1,247.5 | 302.5 | 4.12× faster |
| Arguments: searchsorted right | 8 elements | 785.0 | 190.0 | 4.13× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,000.0 | 2,900.0 | 4.14× faster |
| matmul | 1,024 elements | 921.4 | 222.5 | 4.14× faster |
| ptp | 1,024 elements | 1,560.0 | 376.5 | 4.14× faster |
| zeros like: dtype=bool | 8 elements | 790.0 | 190.0 | 4.16× faster |
| isposinf | 1,024 elements | 1,469.5 | 353.0 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,750.0 | 900.0 | 4.17× faster |
| broadcast to | 1,024 elements | 1,621.5 | 389.0 | 4.17× faster |
| expand dims | 3 elements | 1,261.0 | 302.0 | 4.18× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,305.0 | 550.0 | 4.19× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 29,200.0 | 6,945.0 | 4.20× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 458.1 | 108.7 | 4.21× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,300.0 | 4,100.0 | 4.22× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 451.1 | 106.9 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| integer operator.true divide | 3 elements, int64 | 566.5 | 134.1 | 4.22× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,445.0 | 6,950.0 | 4.24× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,950.0 | 4,000.0 | 4.24× faster |
| Output reuse: prod | 512 × 3, float64 | 4,310.0 | 1,010.0 | 4.27× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,260.0 | 3,330.0 | 4.28× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| full | 3 elements | 480.0 | 112.0 | 4.29× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,245.0 | 990.0 | 4.29× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,255.0 | 990.0 | 4.30× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,150.0 | 500.0 | 4.30× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,425.0 | 6,135.0 | 4.31× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 950.0 | 4.32× faster |
| 2D vector addition | existing row, tuple as right operand | 469.4 | 108.6 | 4.32× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,470.0 | 340.0 | 4.32× faster |
| unique: return index | 512 elements | 8,595.0 | 1,985.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,300.0 | 760.0 | 4.34× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,920.0 | 440.0 | 4.36× faster |
| cumsum | 1,024 elements | 4,423.5 | 1,012.0 | 4.37× faster |
| full like | 3 elements | 623.0 | 142.0 | 4.39× faster |
| zeros like: dtype=float | 8 elements | 790.0 | 180.0 | 4.39× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,740.0 | 1,080.0 | 4.39× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,670.0 | 380.0 | 4.39× faster |
| array | 1,024 elements | 18,471.0 | 4,196.4 | 4.40× faster |
| operator.matmul | 3 elements | 437.5 | 99.0 | 4.42× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| linspace: endpoint=False | 512 samples | 2,880.0 | 650.0 | 4.43× faster |
| around | 1,024 elements | 972.5 | 216.5 | 4.49× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,370.0 | 970.0 | 4.51× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 508.7 | 112.3 | 4.53× faster |
| meshgrid | two 3-element vectors | 7,154.0 | 1,575.5 | 4.54× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,900.0 | 2,400.0 | 4.54× faster |
| Arguments: var ddof | 512 × 3, float64 | 15,270.0 | 3,360.0 | 4.54× faster |
| clip | 1,024 elements | 1,655.8 | 363.1 | 4.56× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,690.0 | 370.0 | 4.57× faster |
| 2D vector dot product | pre-existing rows | 353.1 | 77.3 | 4.57× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,485.0 | 6,235.0 | 4.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| Output reuse: logical xor | 8 × 3, float64 | 960.0 | 210.0 | 4.57× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| repeat | 3 elements | 638.5 | 138.0 | 4.63× faster |
| zeros like: dtype=int | 8 elements | 790.0 | 170.0 | 4.65× faster |
| argwhere | 1,024 elements | 3,534.1 | 759.8 | 4.65× faster |
| dot | 3 elements | 362.3 | 77.4 | 4.68× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,580.0 | 550.0 | 4.69× faster |
| round | 1,024 elements | 881.0 | 187.4 | 4.70× faster |
| Output reuse: logical and | 8 × 3, float64 | 990.0 | 210.0 | 4.71× faster |
| interp.unordered | 3 elements | 554.5 | 117.5 | 4.72× faster |
| 3D vector dot product | pre-existing rows | 353.3 | 74.1 | 4.77× faster |
| degrees | 1,024 elements | 1,189.7 | 249.5 | 4.77× faster |
| zeros like: dtype=bool | 512 elements | 860.0 | 180.0 | 4.78× faster |
| interp | 3 elements | 555.0 | 115.5 | 4.81× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,700.0 | 975.0 | 4.82× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,350.0 | 485.0 | 4.85× faster |
| zeros like: dtype=float | 512 elements | 970.0 | 200.0 | 4.85× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,200.0 | 2,300.0 | 4.87× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| operator.matmul | 1,024 elements | 875.0 | 179.0 | 4.89× faster |
| 2D vector cross product | pre-existing rows | 355.6 | 72.5 | 4.90× faster |
| inner | 3 elements | 450.0 | 91.5 | 4.92× faster |
| Output reuse: logical or | 8 × 3, float64 | 990.0 | 200.0 | 4.95× faster |
| rad2deg | 1,024 elements | 1,239.4 | 249.2 | 4.97× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,405.0 | 480.0 | 5.01× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,020.0 | 1,800.0 | 5.01× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,905.0 | 380.0 | 5.01× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,965.0 | 590.0 | 5.03× faster |
| dot | 1,024 elements | 831.3 | 164.9 | 5.04× faster |
| Output reuse: isneginf | 8 × 3, float64 | 860.0 | 170.0 | 5.06× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,925.0 | 970.0 | 5.08× faster |
| inner | 1,024 elements | 896.0 | 176.0 | 5.09× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,280.0 | 640.0 | 5.12× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,885.0 | 1,330.0 | 5.18× faster |
| zeros like: dtype=int | 512 elements | 985.0 | 190.0 | 5.18× faster |
| Array method: mean | 1,024 elements | 1,627.0 | 312.5 | 5.21× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,780.0 | 340.0 | 5.24× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,050.0 | 200.0 | 5.25× faster |
| Output reuse: prod | 8 × 3, float64 | 1,260.0 | 240.0 | 5.25× faster |
| Output reuse: sum | 8 × 3, float64 | 1,315.0 | 250.0 | 5.26× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,655.0 | 500.0 | 5.31× faster |
| amax | 1,024 elements | 1,040.3 | 195.6 | 5.32× faster |
| 2D vector squared length | pre-existing rows | 389.7 | 73.2 | 5.32× faster |
| squared length | 1,024 elements | 865.2 | 162.3 | 5.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,760.0 | 330.0 | 5.33× faster |
| linalg.det | 32 × 32 | 6,359.7 | 1,190.4 | 5.34× faster |
| amin | 1,024 elements | 1,036.1 | 193.8 | 5.35× faster |
| std | 1,024 elements | 6,086.5 | 1,124.5 | 5.41× faster |
| hstack | 3 elements | 908.0 | 167.6 | 5.42× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,330.0 | 1,330.0 | 5.51× faster |
| diagflat | 32 elements | 2,514.5 | 454.0 | 5.54× faster |
| Output reuse: amax | 8 × 3, float64 | 1,390.0 | 250.0 | 5.56× faster |
| squared length | 3 elements | 387.2 | 69.5 | 5.57× faster |
| argmin | 1,024 elements | 1,062.0 | 188.0 | 5.65× faster |
| Output reuse: amin | 512 × 3, float64 | 8,480.0 | 1,500.0 | 5.65× faster |
| determinant | 32 × 32 | 6,761.7 | 1,195.7 | 5.66× faster |
| 3D vector squared length | pre-existing rows | 398.9 | 70.1 | 5.69× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,735.0 | 480.0 | 5.70× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,970.0 | 520.0 | 5.71× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,670.0 | 465.0 | 5.74× faster |
| Array protocol: contains | 1,024 int64 elements | 1,176.9 | 203.8 | 5.77× faster |
| Output reuse: any | 8 × 3, float64 | 1,330.0 | 230.0 | 5.78× faster |
| Output reuse: amin | 8 × 3, float64 | 1,390.0 | 240.0 | 5.79× faster |
| ravel multi index | 1,024 elements | 3,706.5 | 638.0 | 5.81× faster |
| isclose | 1,024 elements | 10,247.5 | 1,761.5 | 5.82× faster |
| Array method: mean | 3 elements | 1,490.0 | 255.5 | 5.83× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,390.0 | 1,775.0 | 5.85× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,100.0 | 1,720.0 | 5.87× faster |
| ones | 3 elements | 566.1 | 96.3 | 5.88× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,015.0 | 2,880.0 | 5.91× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,360.0 | 230.0 | 5.91× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,135.0 | 1,710.0 | 5.93× faster |
| Output reuse: all | 8 × 3, float64 | 1,305.0 | 220.0 | 5.93× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,070.0 | 180.0 | 5.94× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| Arguments: unique options | 512 elements | 17,575.0 | 2,890.0 | 6.08× faster |
| sum | 1,024 elements | 1,127.0 | 185.0 | 6.09× faster |
| random.uniform | 3 elements | 1,218.5 | 198.5 | 6.14× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,910.0 | 310.0 | 6.16× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,455.0 | 2,180.0 | 6.17× faster |
| argmax | 3 elements | 769.5 | 124.5 | 6.18× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,730.0 | 440.0 | 6.20× faster |
| linspace: dtype=int64 | 8 samples | 3,475.0 | 560.0 | 6.21× faster |
| around | 3 elements | 776.0 | 124.0 | 6.26× faster |
| zeros like | 1,024 elements | 914.5 | 145.9 | 6.27× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,100.0 | 6.27× faster |
| unique: return index | 8 elements | 2,835.0 | 450.0 | 6.30× faster |
| diagflat | 3 elements | 2,240.5 | 353.0 | 6.35× faster |
| argmin | 3 elements | 786.0 | 123.5 | 6.36× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,280.0 | 200.0 | 6.40× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,030.0 | 160.0 | 6.44× faster |
| outer | 3 elements | 1,086.0 | 168.5 | 6.45× faster |
| linspace: dtype=float64 | 8 samples | 3,030.0 | 470.0 | 6.45× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,795.0 | 275.0 | 6.53× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,200.0 | 1,100.0 | 6.55× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,050.0 | 160.0 | 6.56× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,130.0 | 4,100.0 | 6.62× faster |
| ones like | 3 elements | 779.5 | 117.0 | 6.66× faster |
| argsort | 3 elements, non-monotonic | 880.0 | 132.0 | 6.67× faster |
| searchsorted | 3 elements | 647.5 | 96.5 | 6.71× faster |
| linspace | 1,024 elements | 3,186.6 | 474.8 | 6.71× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,480.0 | 810.0 | 6.77× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,760.0 | 260.0 | 6.77× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 1,000.0 | 6.80× faster |
| ptp | 3 elements | 1,374.5 | 202.0 | 6.80× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,850.0 | 1,000.0 | 6.85× faster |
| tile | 1,024 elements | 2,238.5 | 324.5 | 6.90× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,320.0 | 190.0 | 6.95× faster |
| round | 3 elements | 702.0 | 100.5 | 6.99× faster |
| linspace: retstep=True | 8 samples | 2,670.0 | 380.0 | 7.03× faster |
| allclose | 1,024 elements | 11,581.5 | 1,644.5 | 7.04× faster |
| linspace: dtype=bool | 8 samples | 3,255.0 | 460.0 | 7.08× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,770.0 | 250.0 | 7.08× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,290.0 | 180.0 | 7.17× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,270.0 | 1,710.0 | 7.18× faster |
| any | 3 elements | 1,201.5 | 166.5 | 7.22× faster |
| isneginf | 3 elements | 834.0 | 115.5 | 7.22× faster |
| linspace: endpoint=False | 8 samples | 2,460.0 | 340.0 | 7.24× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 1,000.0 | 7.30× faster |
| zeros like | 3 elements | 677.8 | 92.5 | 7.33× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,400.0 | 1,000.0 | 7.40× faster |
| indices | 2 × 2 | 1,663.5 | 221.0 | 7.53× faster |
| Arguments: interp period | 8 elements | 6,135.0 | 810.0 | 7.57× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,600.0 | 1,000.0 | 7.60× faster |
| cumsum | 3 elements | 1,026.5 | 135.0 | 7.60× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,385.0 | 180.0 | 7.69× faster |
| prod | 3 elements | 969.5 | 126.0 | 7.69× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,510.0 | 3,420.0 | 7.75× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,745.0 | 3,440.0 | 7.77× faster |
| nansum | 1,024 elements, finite/NaN | 4,366.5 | 559.5 | 7.80× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,295.0 | 3,480.0 | 7.84× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,970.0 | 3,490.0 | 8.01× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,615.0 | 3,440.0 | 8.03× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 27,855.0 | 3,450.0 | 8.07× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| any | 1,024 elements | 1,353.5 | 166.0 | 8.15× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,880.0 | 230.0 | 8.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,400.0 | 900.0 | 8.22× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 800.0 | 8.25× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,815.0 | 220.0 | 8.25× faster |
| 2D vector squared distance | pre-existing rows | 610.3 | 73.9 | 8.26× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,820.0 | 220.0 | 8.27× faster |
| cumprod | 3 elements | 959.7 | 116.0 | 8.27× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,775.0 | 3,470.0 | 8.29× faster |
| amin | 3 elements | 902.9 | 107.4 | 8.41× faster |
| squared distance | 3 elements | 623.4 | 73.6 | 8.47× faster |
| amax | 3 elements | 964.5 | 113.8 | 8.48× faster |
| 3D vector squared distance | pre-existing rows | 642.0 | 73.7 | 8.71× faster |
| sum | 3 elements | 955.6 | 109.4 | 8.73× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,000.0 | 800.0 | 8.75× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 800.0 | 8.75× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,000.0 | 800.0 | 8.75× faster |
| interp.periodic | 3 elements | 5,652.5 | 643.0 | 8.79× faster |
| isposinf | 3 elements | 1,024.5 | 116.5 | 8.79× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,600.0 | 750.0 | 8.80× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,050.0 | 800.0 | 8.81× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,200.0 | 700.0 | 8.86× faster |
| Output reuse: any | 512 × 3, float64 | 4,880.0 | 550.0 | 8.87× faster |
| mean | 1,024 elements | 1,949.5 | 218.5 | 8.92× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,320.0 | 260.0 | 8.92× faster |
| cross | 1,024 × 3 | 16,248.0 | 1,808.4 | 8.98× faster |
| roll | 1,024 elements | 4,535.5 | 501.0 | 9.05× faster |
| clip | 3 elements | 1,332.2 | 144.8 | 9.20× faster |
| fabs | 1,024 elements | 2,130.0 | 230.5 | 9.24× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,400.0 | 800.0 | 9.25× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,315.0 | 250.0 | 9.26× faster |
| interp.unordered | 1,024 elements | 49,557.0 | 5,336.5 | 9.29× faster |
| all | 3 elements | 1,119.1 | 120.1 | 9.32× faster |
| Output reuse: mean | 8 × 3, float64 | 2,340.0 | 250.0 | 9.36× faster |
| 3D vector length (norm) | pre-existing rows | 755.7 | 80.1 | 9.43× faster |
| 2D vector length (norm) | pre-existing rows | 756.9 | 80.2 | 9.44× faster |
| 3D vector distance | pre-existing rows | 1,039.0 | 109.9 | 9.45× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 700.0 | 9.57× faster |
| linalg.norm | 3 elements | 771.3 | 79.3 | 9.73× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,850.0 | 700.0 | 9.79× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,670.0 | 170.0 | 9.82× faster |
| Output reuse: all | 512 × 3, float64 | 5,010.0 | 510.0 | 9.82× faster |
| distance | 3 elements | 1,042.1 | 104.6 | 9.96× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,485.0 | 850.0 | 9.98× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 600.0 | 10.17× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,200.0 | 600.0 | 10.33× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,638.0 | 1,886.5 | 10.41× faster |
| 2D vector distance | pre-existing rows | 1,092.3 | 104.6 | 10.44× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 600.0 | 10.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,350.0 | 600.0 | 10.58× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,075.0 | 290.0 | 10.60× faster |
| nansum | 3 elements, finite/NaN | 2,371.5 | 219.5 | 10.80× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,500.0 | 600.0 | 10.83× faster |
| determinant | 3 × 3 | 1,499.0 | 136.9 | 10.95× faster |
| mean | 3 elements | 1,731.0 | 156.0 | 11.10× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,700.0 | 600.0 | 11.17× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,727.0 | 1,663.0 | 11.26× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,030.0 | 180.0 | 11.28× faster |
| linalg.det | 3 × 3 | 1,501.2 | 131.4 | 11.42× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,760.0 | 240.0 | 11.50× faster |
| Output reuse: std | 8 × 3, float64 | 5,535.0 | 480.0 | 11.53× faster |
| Output reuse: var | 8 × 3, float64 | 5,260.0 | 450.0 | 11.69× faster |
| linspace | 3 elements | 2,428.8 | 198.1 | 12.26× faster |
| normalize | 3 elements | 1,145.2 | 93.1 | 12.30× faster |
| random.randint | 3 elements | 2,842.5 | 230.0 | 12.36× faster |
| unique: return counts | 8 elements | 5,070.0 | 410.0 | 12.37× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,590.0 | 2,215.0 | 12.46× faster |
| 2D vector normalization | pre-existing rows | 1,178.9 | 92.2 | 12.79× faster |
| 3D vector normalization | pre-existing rows | 1,181.0 | 91.4 | 12.92× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,294.9 | 2,100.0 | 13.00× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,460.0 | 2,185.0 | 13.03× faster |
| roll | 3 elements | 4,169.0 | 315.5 | 13.21× faster |
| Arguments: unique equal nan | 8 elements | 5,050.0 | 380.0 | 13.29× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,925.0 | 2,060.0 | 13.56× faster |
| argwhere | 3 elements | 1,609.9 | 117.2 | 13.74× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,840.0 | 620.0 | 14.26× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,270.0 | 580.0 | 14.26× faster |
| tile | 3 elements | 1,995.0 | 139.0 | 14.35× faster |
| Arguments: unique options | 8 elements | 8,900.0 | 590.0 | 15.08× faster |
| nanmax | 3 elements, finite/NaN | 1,763.5 | 116.5 | 15.14× faster |
| Array protocol: contains | 3 int64 elements | 1,001.6 | 65.0 | 15.41× faster |
| nanmin | 3 elements, finite/NaN | 1,714.0 | 109.5 | 15.65× faster |
| Arguments: var correction | 8 × 3, float64 | 5,375.0 | 340.0 | 15.81× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,440.0 | 1,670.0 | 15.83× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,710.0 | 360.0 | 15.86× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,050.0 | 380.0 | 15.92× faster |
| Arguments: std correction | 8 × 3, float64 | 5,645.0 | 345.0 | 16.36× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,650.0 | 345.0 | 16.38× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,420.0 | 1,610.0 | 16.41× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,590.0 | 320.0 | 17.47× faster |
| sum function: out | 512 × 4 × 3, float64 | 27,750.0 | 1,555.0 | 17.85× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 28,170.0 | 1,570.0 | 17.94× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,275.0 | 860.0 | 18.92× faster |
| unique | 3 elements | 5,300.0 | 223.9 | 23.67× faster |
| std | 3 elements | 5,259.0 | 220.5 | 23.85× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,700.0 | 670.0 | 30.90× faster |
| isclose | 3 elements | 8,399.5 | 269.5 | 31.17× faster |
| unique: axis=0, return index | 8 × 2 | 15,925.0 | 510.0 | 31.23× faster |
| unique: axis=0, return counts | 512 × 2 | 136,374.9 | 4,260.0 | 32.01× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,020.0 | 680.0 | 32.38× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 150,205.0 | 4,600.0 | 32.65× faster |
| unique: axis=0, return counts | 8 × 2 | 18,175.0 | 520.0 | 34.95× faster |
| unique: axis=0, return index | 512 × 2 | 141,114.9 | 3,880.0 | 36.37× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 192,290.0 | 5,030.0 | 38.23× faster |
| allclose | 3 elements | 9,501.5 | 150.0 | 63.34× faster |
| cross | 3 elements | 11,152.5 | 95.0 | 117.39× faster |
| Array protocol: repr | 3 int64 elements | 12,912.5 | 106.9 | 120.79× faster |
| 3D vector cross product | pre-existing rows | 11,516.5 | 93.8 | 122.78× faster |
| coplanar | 4 points | 14,023.0 | 53.5 | 262.11× faster |
| coplanar | 1,024 points | 707,165.9 | 984.5 | 718.30× faster |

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

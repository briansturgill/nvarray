# nvarray full benchmark (aarch64, linux)

**2026-12-15 17:06 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1992/1997**
Median nvarray vs NumPy: **2.30× faster** · Average nvarray vs NumPy: **3.94× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 65.5 | 76.5 | 1.17× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 66.5 | 69.5 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 66.0 | 68.0 | 1.03× slower |
| Array protocol: len | 3 int64 elements | 53.5 | 53.5 | same speed |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 140.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 56.2 | 55.9 | 1.01× faster |
| Array method: tolist | 1,024 elements | 16,767.5 | 16,538.0 | 1.01× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 85,320.1 | 83,192.6 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 209.9 | 203.4 | 1.03× faster |
| Array method: tolist | 3 elements | 133.9 | 129.7 | 1.03× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 72,760.1 | 68,522.1 | 1.06× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,299.5 | 54,839.4 | 1.06× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| ascontiguousarray | 3 elements | 74.5 | 69.0 | 1.08× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,504.1 | 64,965.1 | 1.10× faster |
| Array method: tobytes | 3 elements | 96.8 | 87.9 | 1.10× faster |
| Array method: tolist.rows | 3 × 3 float64 | 232.0 | 210.0 | 1.10× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,232.2 | 1,111.8 | 1.11× faster |
| Array method: transpose | 1,024 elements | 183.5 | 164.5 | 1.12× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 266.0 | 232.1 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array method: transpose | 3 elements | 180.5 | 155.5 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,400.0 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,400.0 | 1.17× faster |
| Output reuse: sign | 512 × 3, float64 | 975.0 | 830.0 | 1.17× faster |
| Output reuse: sqrt | 512 × 3, float64 | 835.0 | 710.0 | 1.18× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,550.0 | 1.18× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 142.0 | 120.0 | 1.18× faster |
| interp | 1,024 elements | 3,313.5 | 2,790.0 | 1.19× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,275.0 | 1,070.0 | 1.19× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,500.0 | 1.20× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.0 | 140.0 | 1.21× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,497.4 | 1,231.8 | 1.22× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,200.0 | 10,800.0 | 1.22× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,020.0 | 10,630.0 | 1.22× faster |
| Array method: prod | 1,024 elements | 1,669.5 | 1,352.5 | 1.23× faster |
| operator.divmod | 1,024 elements | 1,944.4 | 1,555.7 | 1.25× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 400.0 | 1.25× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 360.0 | 1.25× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 12,960.0 | 10,310.0 | 1.26× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 7,700.0 | 1.26× faster |
| Output reuse: isinf | 512 × 3, float64 | 460.0 | 365.0 | 1.26× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,500.0 | 1.28× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| in-place power | 1,024 elements | 900.5 | 700.0 | 1.29× faster |
| integer divmod | 1,024 elements, int64 | 1,987.3 | 1,539.4 | 1.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 2,400.0 | 1.29× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,230.0 | 950.0 | 1.29× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 2,000.0 | 1.30× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 650.0 | 500.0 | 1.30× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 2,150.0 | 1.30× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,600.0 | 7,300.0 | 1.32× faster |
| hypot | 1,024 elements | 4,286.2 | 3,255.9 | 1.32× faster |
| integer mod | 1,024 elements, int64 | 1,620.6 | 1,228.4 | 1.32× faster |
| zeros | 1,024 elements | 204.7 | 155.1 | 1.32× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 2,500.0 | 1.32× faster |
| sign | 1,024 elements | 706.7 | 535.1 | 1.32× faster |
| integer remainder | 1,024 elements, int64 | 1,627.7 | 1,229.2 | 1.32× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 980.0 | 740.0 | 1.32× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 2,100.0 | 1.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 980.0 | 735.0 | 1.33× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 420.0 | 1.33× faster |
| Array method: ravel | 1,024 elements | 113.8 | 84.5 | 1.35× faster |
| arange | 1,024 elements | 632.4 | 469.4 | 1.35× faster |
| minimum | 1,024 elements | 441.5 | 327.7 | 1.35× faster |
| Array method: ravel | 3 elements | 114.0 | 84.4 | 1.35× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,365.7 | 1,008.6 | 1.35× faster |
| Arguments: fromiter count | 512 Python integers | 6,950.0 | 5,130.0 | 1.35× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 700.0 | 1.36× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 700.0 | 1.36× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,430.0 | 5,470.0 | 1.36× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 220.0 | 1.36× faster |
| unique | 1,024 elements | 8,216.4 | 5,990.5 | 1.37× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,970.0 | 3,620.0 | 1.37× faster |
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
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,600.0 | 1.38× faster |
| add | 1,024 elements | 436.4 | 317.3 | 1.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,100.0 | 1.38× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,688.3 | 1,221.5 | 1.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 6,800.0 | 1.38× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,650.0 | 2,640.0 | 1.38× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 650.0 | 1.38× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 650.0 | 1.38× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 650.0 | 1.38× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 650.0 | 1.38× faster |
| sqrt | 1,024 elements | 584.1 | 421.7 | 1.39× faster |
| subtract | 1,024 elements | 435.7 | 312.1 | 1.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 6,800.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| atleast 1d | 3 elements | 204.0 | 145.5 | 1.40× faster |
| concatenate | 3 elements | 393.0 | 280.0 | 1.40× faster |
| Array method: reshape | 1,024 elements | 178.9 | 127.4 | 1.40× faster |
| count nonzero | 1,024 elements | 537.5 | 382.0 | 1.41× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 850.0 | 1.41× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 850.0 | 1.41× faster |
| sqrt out | 512 elements | 480.0 | 340.0 | 1.41× faster |
| Output reuse: isfinite | 512 × 3, float64 | 440.0 | 310.0 | 1.42× faster |
| random.seed | seed value | 1,354.5 | 951.5 | 1.42× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 330.0 | 1.42× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 330.0 | 1.42× faster |
| divide | 1,024 elements | 484.7 | 340.2 | 1.42× faster |
| fromiter | 1,024 elements | 13,444.0 | 9,414.5 | 1.43× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,100.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,000.0 | 1,400.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| atleast 1d | 1,024 elements | 208.0 | 145.5 | 1.43× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,860.0 | 2,000.0 | 1.43× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,020.0 | 3,510.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 800.0 | 1.44× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 215.0 | 1.44× faster |
| true divide | 1,024 elements | 465.8 | 322.5 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,300.0 | 900.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,300.0 | 900.0 | 1.44× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| divmod | 1,024 elements | 5,197.1 | 3,587.7 | 1.45× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 2,000.0 | 1.45× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 610.0 | 420.0 | 1.45× faster |
| maximum | 1,024 elements | 466.3 | 321.0 | 1.45× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,160.0 | 4,910.0 | 1.46× faster |
| integer floor divide | 1,024 elements, int64 | 1,182.8 | 810.6 | 1.46× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 650.0 | 1.46× faster |
| var | 3 elements | 4,759.5 | 3,256.0 | 1.46× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 280.0 | 1.46× faster |
| multiply | 1,024 elements | 443.2 | 302.0 | 1.47× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 320.0 | 1.47× faster |
| concatenate | 1,024 elements | 702.5 | 477.5 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,900.0 | 1.47× faster |
| Output reuse: add | 512 × 3, float64 | 650.0 | 440.0 | 1.48× faster |
| Output reuse: subtract | 512 × 3, float64 | 650.1 | 440.0 | 1.48× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,670.0 | 1,805.1 | 1.48× faster |
| flip | 1,024 elements | 349.0 | 235.0 | 1.49× faster |
| arctan | 1,024 elements | 3,426.5 | 2,302.0 | 1.49× faster |
| Output reuse: divmod | 8 × 3, float64 | 790.0 | 530.0 | 1.49× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| where(condition): 1d | 8 elements | 300.0 | 200.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,250.0 | 1,500.0 | 1.50× faster |
| Output reuse: degrees | 8 × 3, float64 | 330.0 | 220.0 | 1.50× faster |
| Output reuse: multiply | 512 × 3, float64 | 660.0 | 440.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,050.5 | 700.0 | 1.50× faster |
| nvarray | 3 elements | 129.0 | 85.9 | 1.50× faster |
| squeeze | 1 × 3 | 229.5 | 152.5 | 1.50× faster |
| power | 1,024 elements | 6,816.5 | 4,526.6 | 1.51× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,080.0 | 4,690.0 | 1.51× faster |
| operator.floordiv | 1,024 elements | 1,271.9 | 842.1 | 1.51× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,250.0 | 1.51× faster |
| nvarray | 1,024 elements | 204.4 | 135.0 | 1.51× faster |
| empty | 3 elements | 131.4 | 86.7 | 1.52× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,155.0 | 4,060.0 | 1.52× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 310.0 | 1.52× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 310.0 | 1.52× faster |
| Output reuse: round | 512 × 3, float64 | 940.0 | 620.0 | 1.52× faster |
| Array method: reshape | 3 elements | 167.6 | 110.5 | 1.52× faster |
| pow | 1,024 elements | 6,819.1 | 4,470.2 | 1.53× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,916.5 | 1,910.1 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 3,400.0 | 1.53× faster |
| logical xor | 1,024 elements | 890.5 | 581.8 | 1.53× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,200.0 | 4,040.0 | 1.53× faster |
| isnan | 1,024 elements | 365.0 | 237.5 | 1.54× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 830.0 | 540.0 | 1.54× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 830.0 | 540.0 | 1.54× faster |
| float64 | scalar 3 | 124.5 | 81.0 | 1.54× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 650.0 | 1.54× faster |
| float64 | scalar 1,024 | 124.0 | 80.5 | 1.54× faster |
| flip | 3 elements | 350.5 | 227.5 | 1.54× faster |
| Output reuse: arctan | 8 × 3, float64 | 370.0 | 240.0 | 1.54× faster |
| zeros | 3 elements | 129.5 | 83.9 | 1.54× faster |
| iterable | 3 elements | 112.0 | 72.5 | 1.54× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 2,200.0 | 1.55× faster |
| empty | 1,024 elements | 155.5 | 100.6 | 1.55× faster |
| isinf | 1,024 elements | 370.0 | 239.0 | 1.55× faster |
| sin out | 8 elements | 310.0 | 200.0 | 1.55× faster |
| random.rand | 1,024 elements | 3,833.0 | 2,470.5 | 1.55× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 450.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,600.0 | 3,600.0 | 1.56× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,600.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,300.0 | 1.57× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| Output reuse: rint | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: maximum | 512 × 3, float64 | 850.0 | 540.0 | 1.57× faster |
| Output reuse: minimum | 512 × 3, float64 | 850.0 | 540.0 | 1.57× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 850.0 | 540.0 | 1.57× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,450.0 | 6,000.0 | 1.58× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 3,300.0 | 1.58× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 950.0 | 1.58× faster |
| Output reuse: trunc | 8 × 3, float64 | 300.0 | 190.0 | 1.58× faster |
| iterable | 1,024 elements | 113.0 | 71.5 | 1.58× faster |
| integer less | 1,024 elements, int64 | 414.0 | 261.8 | 1.58× faster |
| var | 1,024 elements | 5,885.0 | 3,719.0 | 1.58× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,750.0 | 3,000.0 | 1.58× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 600.0 | 1.58× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,700.0 | 8,000.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| Arguments: transpose axes | 8 × 3, float64 | 430.0 | 270.0 | 1.59× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,910.0 | 4,330.0 | 1.60× faster |
| Array protocol: unpickle | 3 int64 elements | 2,390.3 | 1,496.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,000.0 | 7,500.0 | 1.60× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| Output reuse: arcsin | 8 × 3, float64 | 400.0 | 250.0 | 1.60× faster |
| operator.xor | 1,024 elements | 490.5 | 306.5 | 1.60× faster |
| Array method: copy | 3 elements | 172.0 | 107.2 | 1.60× faster |
| array | 3 elements | 225.0 | 140.2 | 1.60× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,365.0 | 850.0 | 1.61× faster |
| Array method: astype | 1,024 elements | 459.3 | 285.6 | 1.61× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,600.0 | 9,700.0 | 1.61× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,250.0 | 5,750.0 | 1.61× faster |
| Output reuse: logical not | 512 × 3, float64 | 950.0 | 590.0 | 1.61× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 725.1 | 450.0 | 1.61× faster |
| floor divide | 1,024 elements | 5,210.0 | 3,231.1 | 1.61× faster |
| add | 3 elements | 243.4 | 150.9 | 1.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| greater | 1,024 elements | 405.1 | 250.7 | 1.62× faster |
| less equal | 1,024 elements | 428.7 | 265.2 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 2,100.0 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,900.0 | 1.62× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 940.0 | 580.0 | 1.62× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,240.0 | 765.0 | 1.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 1,600.0 | 1.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 765.0 | 470.0 | 1.63× faster |
| integer less equal | 1,024 elements, int64 | 404.7 | 248.3 | 1.63× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,430.1 | 9,460.1 | 1.63× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,700.0 | 1.63× faster |
| integer greater equal | 1,024 elements, int64 | 404.7 | 247.8 | 1.63× faster |
| less | 1,024 elements | 426.8 | 261.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 550.0 | 1.64× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,200.0 | 1.64× faster |
| Output reuse: divide | 512 × 3, float64 | 720.0 | 440.0 | 1.64× faster |
| Arguments: bincount weights | 8 elements | 410.0 | 250.0 | 1.64× faster |
| greater equal | 1,024 elements | 409.2 | 249.4 | 1.64× faster |
| Array method: all | 1,024 elements | 853.7 | 520.3 | 1.64× faster |
| integer equal | 1,024 elements, int64 | 422.1 | 257.1 | 1.64× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 700.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| Output reuse: negative | 512 × 3, float64 | 510.0 | 310.0 | 1.65× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,280.0 | 4,420.1 | 1.65× faster |
| take | 1,024 elements | 1,374.5 | 834.5 | 1.65× faster |
| remainder | 1,024 elements | 5,190.5 | 3,147.9 | 1.65× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,700.0 | 1.65× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,700.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 2,000.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 2,000.0 | 1.65× faster |
| radians | 3 elements | 217.7 | 131.8 | 1.65× faster |
| Output reuse: invert | 8 × 3, int64 | 290.0 | 175.0 | 1.66× faster |
| mod | 1,024 elements | 4,904.7 | 2,958.0 | 1.66× faster |
| fmax | 1,024 elements | 443.0 | 267.0 | 1.66× faster |
| equal | 1,024 elements | 436.9 | 263.3 | 1.66× faster |
| Output reuse: log2 | 8 × 3, float64 | 390.0 | 235.0 | 1.66× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,610.0 | 970.0 | 1.66× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,245.0 | 750.0 | 1.66× faster |
| Array method: flatten | 1,024 elements | 333.9 | 200.5 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 600.0 | 1.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| Arguments: astype dtype | 512 × 3, float64 | 600.0 | 360.0 | 1.67× faster |
| Arguments: transpose axes | 512 × 3, float64 | 450.0 | 270.0 | 1.67× faster |
| Arguments: bincount weights | 512 elements | 950.0 | 570.0 | 1.67× faster |
| Output reuse: sign | 8 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| Output reuse: square | 8 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| fmin | 1,024 elements | 461.0 | 276.5 | 1.67× faster |
| round.decimals | 1,024 elements | 2,152.0 | 1,290.5 | 1.67× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 6,650.0 | 1.67× faster |
| around.decimals | 1,024 elements | 2,172.5 | 1,300.5 | 1.67× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,755.0 | 4,640.0 | 1.67× faster |
| pow | 3 elements | 260.2 | 155.5 | 1.67× faster |
| Output reuse: log1p | 8 × 3, float64 | 420.0 | 250.0 | 1.68× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 6,600.0 | 1.68× faster |
| Output reuse: exp | 8 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| right shift | 1,024 elements | 540.4 | 321.2 | 1.68× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 505.0 | 300.0 | 1.68× faster |
| prod | 1,024 elements | 2,192.0 | 1,301.0 | 1.68× faster |
| Arguments: take clip | 512 × 3, float64 | 2,005.0 | 1,190.0 | 1.68× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 5,400.0 | 1.69× faster |
| log | 1,024 elements | 3,648.5 | 2,164.0 | 1.69× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| Output reuse: expm1 | 8 × 3, float64 | 405.0 | 240.0 | 1.69× faster |
| power | 3 elements | 260.8 | 154.4 | 1.69× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 490.0 | 290.0 | 1.69× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| bitwise and | 1,024 elements | 495.2 | 292.1 | 1.70× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 2,300.0 | 1.70× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 390.0 | 230.0 | 1.70× faster |
| Output reuse: log | 8 × 3, float64 | 390.0 | 230.0 | 1.70× faster |
| vecdot | 1,024 elements | 848.5 | 500.0 | 1.70× faster |
| Output reuse: log | 512 × 3, float64 | 5,570.0 | 3,280.0 | 1.70× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,570.0 | 3,280.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 850.0 | 500.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 850.0 | 500.0 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 850.0 | 500.0 | 1.70× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 3,000.0 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 850.0 | 500.0 | 1.70× faster |
| multiply | 3 elements | 243.5 | 143.2 | 1.70× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,400.0 | 1.70× faster |
| trunc | 1,024 elements | 392.0 | 230.0 | 1.70× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| bincount | 3 elements | 262.0 | 153.5 | 1.71× faster |
| integer operator.equal | 1,024 elements, int64 | 424.5 | 248.6 | 1.71× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,550.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 480.0 | 280.0 | 1.71× faster |
| fmin.different | 1,024 elements | 414.0 | 241.5 | 1.71× faster |
| integer greater | 1,024 elements, int64 | 427.1 | 248.8 | 1.72× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 6,750.0 | 1.72× faster |
| Output reuse: log10 | 8 × 3, float64 | 430.0 | 250.0 | 1.72× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,400.0 | 1.72× faster |
| Arguments: fromiter count | 8 Python integers | 620.0 | 360.0 | 1.72× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,450.0 | 1.72× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 290.0 | 1.72× faster |
| integer operator.subtract | 1,024 elements, int64 | 484.8 | 280.8 | 1.73× faster |
| log2 | 1,024 elements | 3,713.0 | 2,149.0 | 1.73× faster |
| arcsinh | 1,024 elements | 6,993.5 | 4,044.5 | 1.73× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| Arguments: take clip | 8 × 3, float64 | 780.0 | 450.0 | 1.73× faster |
| Array method: flatten | 3 elements | 184.2 | 106.2 | 1.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,900.0 | 1.74× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,650.0 | 2,100.0 | 1.74× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,364.5 | 2,510.1 | 1.74× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 507.3 | 291.7 | 1.74× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,000.0 | 1,150.0 | 1.74× faster |
| deg2rad | 3 elements | 217.7 | 125.1 | 1.74× faster |
| Array method: copy | 1,024 elements | 330.4 | 189.7 | 1.74× faster |
| Output reuse: take | 8 × 3, float64 | 1,080.0 | 620.0 | 1.74× faster |
| subtract | 3 elements | 255.3 | 146.5 | 1.74× faster |
| fabs | 3 elements | 233.5 | 133.5 | 1.75× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,050.0 | 600.0 | 1.75× faster |
| Arguments: empty like shape | 8 × 3, float64 | 350.0 | 200.0 | 1.75× faster |
| Output reuse: tan | 512 × 3, float64 | 5,810.0 | 3,310.0 | 1.76× faster |
| indices | 32 × 32 | 2,553.5 | 1,452.5 | 1.76× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 2,900.0 | 1.76× faster |
| Output reuse: sinh | 8 × 3, float64 | 440.0 | 250.0 | 1.76× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 11,100.0 | 6,300.0 | 1.76× faster |
| Output reuse: ceil | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 515.3 | 291.9 | 1.77× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 3,000.0 | 1.77× faster |
| remainder | 3 elements | 262.5 | 148.5 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| copysign | 3 elements | 256.0 | 144.5 | 1.77× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,260.0 | 15,940.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 3,100.0 | 1.77× faster |
| isfinite | 1,024 elements | 357.0 | 201.0 | 1.78× faster |
| fmax | 3 elements | 268.5 | 151.0 | 1.78× faster |
| integer not equal | 1,024 elements, int64 | 445.9 | 250.7 | 1.78× faster |
| not equal | 1,024 elements | 446.4 | 250.7 | 1.78× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,850.0 | 1,600.0 | 1.78× faster |
| degrees | 3 elements | 224.6 | 126.0 | 1.78× faster |
| signbit | 1,024 elements | 339.0 | 190.0 | 1.78× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,750.0 | 2,100.0 | 1.79× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| logical and | 1,024 elements | 777.9 | 435.5 | 1.79× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,200.0 | 2,350.0 | 1.79× faster |
| Output reuse: equal | 512 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 950.0 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,900.0 | 1.79× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,935.0 | 1,080.0 | 1.79× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,500.0 | 5,300.0 | 1.79× faster |
| arcsin | 1,024 elements | 4,107.0 | 2,287.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| square | 1,024 elements | 386.5 | 214.5 | 1.80× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,550.0 | 5,300.0 | 1.80× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,550.0 | 6,400.0 | 1.80× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,200.0 | 6,200.0 | 1.81× faster |
| 3D vector subtraction | pre-existing rows | 267.4 | 147.8 | 1.81× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 2,100.0 | 1.81× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 380.0 | 210.0 | 1.81× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,600.0 | 1.81× faster |
| sqrt out | 8 elements | 290.0 | 160.0 | 1.81× faster |
| Output reuse: signbit | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,350.0 | 1.81× faster |
| integer operator.multiply | 1,024 elements, int64 | 636.7 | 351.0 | 1.81× faster |
| left shift | 1,024 elements | 553.0 | 304.8 | 1.81× faster |
| integer multiply | 1,024 elements, int64 | 632.3 | 348.3 | 1.82× faster |
| integer operator.greater | 1,024 elements, int64 | 457.3 | 251.7 | 1.82× faster |
| log1p | 1,024 elements | 5,494.5 | 3,024.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 275.0 | 1.82× faster |
| integer operator.less | 1,024 elements, int64 | 461.5 | 253.6 | 1.82× faster |
| where(condition): 2d | 8 × 2 | 510.0 | 280.0 | 1.82× faster |
| operator.left shift | 1,024 elements | 533.5 | 292.9 | 1.82× faster |
| bitwise xor | 1,024 elements | 508.1 | 278.8 | 1.82× faster |
| Output reuse: exp | 512 × 3, float64 | 4,850.0 | 2,660.0 | 1.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,700.0 | 1.82× faster |
| Output reuse: sqrt | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: floor | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: isnan | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| array split | 1,024 elements | 4,399.5 | 2,411.0 | 1.82× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 6,300.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,150.0 | 1.83× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,060.0 | 15,910.0 | 1.83× faster |
| atleast 2d | 3 elements | 391.5 | 214.0 | 1.83× faster |
| 2D vector subtraction | pre-existing rows | 268.2 | 146.6 | 1.83× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,300.0 | 1.83× faster |
| bitwise or | 1,024 elements | 507.8 | 277.2 | 1.83× faster |
| fmin | 3 elements | 267.5 | 146.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,750.0 | 1,500.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| ndim | 1,024 elements | 160.5 | 87.5 | 1.83× faster |
| rad2deg | 3 elements | 231.8 | 126.3 | 1.84× faster |
| integer operator.greater equal | 1,024 elements, int64 | 459.9 | 250.1 | 1.84× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,250.0 | 1.84× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 405.0 | 220.0 | 1.84× faster |
| integer operator.not equal | 1,024 elements, int64 | 459.2 | 249.0 | 1.84× faster |
| trunc | 3 elements | 245.5 | 133.0 | 1.85× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| ceil | 1,024 elements | 375.0 | 203.0 | 1.85× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 850.0 | 460.0 | 1.85× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 610.0 | 330.0 | 1.85× faster |
| ndim | 3 elements | 161.0 | 87.0 | 1.85× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 2,700.0 | 1.85× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 270.0 | 1.85× faster |
| operator.right shift | 1,024 elements | 561.4 | 303.1 | 1.85× faster |
| Output reuse: abs | 8 × 3, float64 | 315.0 | 170.0 | 1.85× faster |
| Output reuse: negative | 8 × 3, float64 | 315.0 | 170.0 | 1.85× faster |
| 2D vector addition | pre-existing rows | 268.8 | 145.0 | 1.85× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| fromiter | 3 elements | 446.0 | 240.0 | 1.86× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,205.0 | 16,780.0 | 1.86× faster |
| mod | 3 elements | 262.7 | 141.2 | 1.86× faster |
| Output reuse: clip | 512 × 3, float64 | 1,815.0 | 975.0 | 1.86× faster |
| square | 3 elements | 238.5 | 128.0 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 2,200.0 | 1.86× faster |
| Output reuse: tan | 8 × 3, float64 | 410.0 | 220.0 | 1.86× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| Output reuse: vecdot | 8 × 3, float64 | 560.0 | 300.0 | 1.87× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,300.0 | 6,050.0 | 1.87× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 850.0 | 455.0 | 1.87× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,540.0 | 3,500.0 | 1.87× faster |
| sinh | 3 elements | 250.0 | 133.5 | 1.87× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,600.0 | 1.88× faster |
| Arguments: tobytes order | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,800.0 | 5,750.0 | 1.88× faster |
| Output reuse: less | 512 × 3, float64 | 620.0 | 330.0 | 1.88× faster |
| Output reuse: greater equal | 512 × 3, float64 | 620.0 | 330.0 | 1.88× faster |
| random.uniform | 1,024 elements | 4,781.0 | 2,544.5 | 1.88× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,900.0 | 5,800.0 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,700.0 | 1.88× faster |
| Output reuse: positive | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 640.0 | 340.0 | 1.88× faster |
| logical or | 1,024 elements | 808.5 | 429.1 | 1.88× faster |
| exp | 1,024 elements | 3,162.5 | 1,676.5 | 1.89× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,000.0 | 5,300.0 | 1.89× faster |
| integer operator.less equal | 1,024 elements, int64 | 490.0 | 259.5 | 1.89× faster |
| integer divide | 1,024 elements, int64 | 1,220.8 | 645.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,700.0 | 6,700.0 | 1.90× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 550.0 | 290.0 | 1.90× faster |
| Output reuse: cos | 8 × 3, float64 | 400.0 | 210.0 | 1.90× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,050.0 | 1,600.0 | 1.91× faster |
| rint | 3 elements | 244.0 | 128.0 | 1.91× faster |
| arcsinh | 3 elements | 256.5 | 134.5 | 1.91× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,600.0 | 6,600.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| Output reuse: arccos | 8 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| Output reuse: less equal | 512 × 3, float64 | 630.0 | 330.0 | 1.91× faster |
| Output reuse: greater | 512 × 3, float64 | 630.0 | 330.0 | 1.91× faster |
| rint | 1,024 elements | 409.5 | 214.5 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,150.0 | 1.91× faster |
| unique: return counts | 512 elements | 7,760.0 | 4,050.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,350.5 | 5,400.0 | 1.92× faster |
| empty like | 3 elements | 207.5 | 108.0 | 1.92× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| integer negative | 1,024 elements, int64 | 363.0 | 188.7 | 1.92× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 237.2 | 123.2 | 1.93× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,500.0 | 5,450.0 | 1.93× faster |
| logical xor | 3 elements | 246.7 | 128.0 | 1.93× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,350.0 | 700.0 | 1.93× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 945.0 | 490.0 | 1.93× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,000.0 | 5,700.0 | 1.93× faster |
| Output reuse: fmin | 512 × 3, float64 | 840.0 | 435.0 | 1.93× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,290.0 | 1,185.0 | 1.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,500.0 | 1.93× faster |
| frombuffer.writable | 3 elements | 210.0 | 108.5 | 1.94× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,650.0 | 5,500.0 | 1.94× faster |
| expm1 | 3 elements | 244.0 | 126.0 | 1.94× faster |
| split | 1,024 elements | 4,917.5 | 2,539.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: fabs | 8 × 3, float64 | 320.0 | 165.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,050.0 | 2,600.0 | 1.94× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,100.0 | 5,200.0 | 1.94× faster |
| integer subtract | 1,024 elements, int64 | 543.9 | 279.9 | 1.94× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,700.0 | 5,500.0 | 1.95× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,000.0 | 5,650.0 | 1.95× faster |
| integer pow | 1,024 elements, int64 | 1,479.9 | 760.0 | 1.95× faster |
| frombuffer.writable | 1,024 elements | 209.5 | 107.5 | 1.95× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 2,000.0 | 1.95× faster |
| bincount | 1,024 elements | 1,324.5 | 678.5 | 1.95× faster |
| Output reuse: sin | 8 × 3, float64 | 410.0 | 210.0 | 1.95× faster |
| Output reuse: fmax | 512 × 3, float64 | 840.0 | 430.0 | 1.95× faster |
| copy | 1,024 elements | 464.0 | 237.5 | 1.95× faster |
| integer minimum | 1,024 elements, int64 | 472.5 | 241.8 | 1.95× faster |
| atleast 2d | 1,024 elements | 391.5 | 200.0 | 1.96× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,350.0 | 1,200.0 | 1.96× faster |
| integer true divide | 1,024 elements, int64 | 1,267.2 | 647.0 | 1.96× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 31,260.0 | 15,955.1 | 1.96× faster |
| Output reuse: floor divide | 8 × 3, float64 | 530.0 | 270.0 | 1.96× faster |
| integer divmod | 3 elements, int64 | 552.9 | 281.5 | 1.96× faster |
| true divide | 3 elements | 238.9 | 121.6 | 1.96× faster |
| interp.periodic | 1,024 elements | 26,045.0 | 13,252.0 | 1.97× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 580.0 | 1.97× faster |
| floor | 1,024 elements | 383.8 | 195.2 | 1.97× faster |
| Output reuse: isfinite | 8 × 3, float64 | 315.0 | 160.0 | 1.97× faster |
| integer power | 1,024 elements, int64 | 1,499.0 | 759.6 | 1.97× faster |
| divide | 3 elements | 251.8 | 127.5 | 1.97× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 16,000.0 | 8,100.0 | 1.98× faster |
| Arguments: take wrap | 8 × 3, float64 | 820.0 | 415.0 | 1.98× faster |
| operator.divmod | 3 elements | 584.3 | 295.3 | 1.98× faster |
| array split | 3 elements | 3,858.5 | 1,949.0 | 1.98× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 5,600.0 | 1.98× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,100.0 | 6,600.0 | 1.98× faster |
| 3D vector component-wise multiplication | pre-existing rows | 279.4 | 140.7 | 1.99× faster |
| arctan2 | 3 elements | 271.8 | 136.7 | 1.99× faster |
| logical not | 1,024 elements | 673.9 | 338.1 | 1.99× faster |
| 3D vector addition | pre-existing rows | 280.3 | 140.3 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,550.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,350.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,450.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| integer maximum | 1,024 elements, int64 | 459.5 | 229.3 | 2.00× faster |
| Output reuse: not equal | 512 × 3, float64 | 665.0 | 330.0 | 2.02× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,100.0 | 6,000.0 | 2.02× faster |
| Output reuse: power | 512 × 3, float64 | 10,210.0 | 5,060.0 | 2.02× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,900.0 | 5,400.0 | 2.02× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 365.5 | 181.0 | 2.02× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,240.3 | 613.3 | 2.02× faster |
| log10 | 3 elements | 247.0 | 122.0 | 2.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 10,200.0 | 2.03× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,250.0 | 1,600.0 | 2.03× faster |
| Output reuse: invert | 512 × 3, int64 | 610.0 | 300.0 | 2.03× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,400.0 | 5,600.0 | 2.04× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,400.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 2,700.0 | 2.04× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,300.0 | 2.04× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,300.0 | 2.04× faster |
| linalg.norm | 1,024 elements | 1,276.2 | 625.1 | 2.04× faster |
| copy | 3 elements | 302.5 | 148.0 | 2.04× faster |
| 2D vector component-wise multiplication | pre-existing rows | 287.1 | 140.3 | 2.05× faster |
| log | 3 elements | 238.5 | 116.5 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,300.0 | 2,100.0 | 2.05× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 410.0 | 200.0 | 2.05× faster |
| integer add | 1,024 elements, int64 | 480.0 | 233.9 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,900.0 | 2.05× faster |
| expm1 | 1,024 elements | 3,878.0 | 1,889.0 | 2.05× faster |
| isscalar | 3 elements | 530.0 | 257.5 | 2.06× faster |
| absolute | 1,024 elements | 375.2 | 182.2 | 2.06× faster |
| Output reuse: remainder | 8 × 3, float64 | 515.0 | 250.0 | 2.06× faster |
| exp | 3 elements | 240.0 | 116.5 | 2.06× faster |
| abs | 1,024 elements | 369.7 | 179.4 | 2.06× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,600.0 | 2.06× faster |
| log2 | 3 elements | 241.5 | 117.0 | 2.06× faster |
| integer operator.power | 1,024 elements, int64 | 1,623.3 | 786.3 | 2.06× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,500.0 | 2.07× faster |
| signbit | 3 elements | 236.0 | 114.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,400.0 | 5,500.0 | 2.07× faster |
| Output reuse: left shift | 512 × 3, int64 | 830.0 | 400.0 | 2.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,250.0 | 600.0 | 2.08× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,250.0 | 600.0 | 2.08× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,250.0 | 600.0 | 2.08× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,250.0 | 600.0 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,250.0 | 600.0 | 2.08× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,480.0 | 710.0 | 2.08× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,050.0 | 5,300.0 | 2.08× faster |
| arctan | 3 elements | 244.0 | 117.0 | 2.09× faster |
| normalize | 1,024 elements | 1,903.1 | 912.4 | 2.09× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,900.0 | 5,700.0 | 2.09× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,850.0 | 2,800.0 | 2.09× faster |
| maximum | 3 elements | 250.0 | 119.5 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,400.0 | 2,100.0 | 2.10× faster |
| integer operator.negative | 1,024 elements, int64 | 400.2 | 190.9 | 2.10× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,930.0 | 920.0 | 2.10× faster |
| Array method: astype | 3 elements | 231.3 | 110.2 | 2.10× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,650.0 | 5,550.0 | 2.10× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,150.0 | 1,500.0 | 2.10× faster |
| in-place bitwise and | 1,024 elements | 1,050.0 | 500.0 | 2.10× faster |
| Output reuse: right shift | 512 × 3, int64 | 840.0 | 400.0 | 2.10× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,300.0 | 6,800.0 | 2.10× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,900.0 | 5,650.0 | 2.11× faster |
| right shift | 3 elements | 244.9 | 116.2 | 2.11× faster |
| arange | 3 elements | 272.3 | 129.1 | 2.11× faster |
| fmin.different | 3 elements | 240.5 | 114.0 | 2.11× faster |
| column stack | 1,024 elements | 1,658.0 | 785.5 | 2.11× faster |
| integer equal | 3 elements, int64 | 244.8 | 115.9 | 2.11× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,750.0 | 1,300.0 | 2.12× faster |
| floor divide | 3 elements | 264.5 | 125.0 | 2.12× faster |
| integer pow | 3 elements, int64 | 243.8 | 115.1 | 2.12× faster |
| diagonal | 1 × 3 | 533.0 | 251.5 | 2.12× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,000.0 | 3,300.0 | 2.12× faster |
| logical or | 3 elements | 263.7 | 124.3 | 2.12× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 850.0 | 400.0 | 2.12× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 2,350.0 | 2.13× faster |
| not equal | 3 elements | 247.3 | 116.2 | 2.13× faster |
| arcsin | 3 elements | 255.5 | 120.0 | 2.13× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,800.0 | 6,000.0 | 2.13× faster |
| Array method: max | 1,024 elements | 472.6 | 221.4 | 2.13× faster |
| diagonal | 32 × 32 | 537.0 | 251.5 | 2.14× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,750.0 | 5,500.0 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,400.0 | 2.14× faster |
| Output reuse: expm1 | 512 × 3, float64 | 6,150.0 | 2,870.0 | 2.14× faster |
| integer floor divide | 3 elements, int64 | 239.7 | 111.8 | 2.14× faster |
| frombuffer | 3 elements | 232.0 | 108.0 | 2.15× faster |
| bitwise and | 3 elements | 244.1 | 113.4 | 2.15× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,335.0 | 620.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| bitwise or | 3 elements | 253.3 | 117.6 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,250.0 | 2.16× faster |
| isscalar | 1,024 elements | 529.5 | 245.0 | 2.16× faster |
| bitwise xor | 3 elements | 241.1 | 111.5 | 2.16× faster |
| ceil | 3 elements | 220.4 | 101.8 | 2.17× faster |
| minimum | 3 elements | 246.6 | 113.9 | 2.17× faster |
| integer operator.add | 1,024 elements, int64 | 487.2 | 225.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,040.0 | 480.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| arccos | 3 elements | 222.8 | 102.7 | 2.17× faster |
| negative | 1,024 elements | 418.2 | 192.5 | 2.17× faster |
| Output reuse: cos | 512 × 3, float64 | 5,520.0 | 2,540.0 | 2.17× faster |
| size | 3 elements | 200.0 | 92.0 | 2.17× faster |
| isnan | 3 elements | 247.0 | 113.5 | 2.18× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| Array protocol: pickle | 3 int64 elements | 4,117.0 | 1,891.4 | 2.18× faster |
| frombuffer | 1,024 elements | 234.0 | 107.5 | 2.18× faster |
| integer power | 3 elements, int64 | 242.4 | 111.3 | 2.18× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,950.0 | 1,350.0 | 2.19× faster |
| split | 3 elements | 4,373.0 | 1,997.5 | 2.19× faster |
| isfinite | 3 elements | 247.5 | 113.0 | 2.19× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 2,100.0 | 2.19× faster |
| size | 1,024 elements | 200.5 | 91.5 | 2.19× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,300.5 | 2.19× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,300.0 | 2.19× faster |
| left shift | 3 elements | 242.8 | 110.5 | 2.20× faster |
| tan | 1,024 elements | 4,575.7 | 2,080.8 | 2.20× faster |
| integer less equal | 3 elements, int64 | 256.9 | 116.8 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| isinf | 3 elements | 250.0 | 113.5 | 2.20× faster |
| log1p | 3 elements | 268.5 | 121.5 | 2.21× faster |
| Output reuse: take | 512 × 3, float64 | 2,145.0 | 970.0 | 2.21× faster |
| hypot | 3 elements | 259.4 | 117.2 | 2.21× faster |
| squeeze | 1 × 16 × 64 | 237.0 | 107.0 | 2.21× faster |
| empty like | 1,024 elements | 234.0 | 105.5 | 2.22× faster |
| integer not equal | 3 elements, int64 | 245.3 | 110.4 | 2.22× faster |
| greater equal | 3 elements | 248.2 | 111.7 | 2.22× faster |
| integer greater equal | 3 elements, int64 | 243.9 | 109.7 | 2.22× faster |
| equal | 3 elements | 262.9 | 118.2 | 2.22× faster |
| integer less | 3 elements, int64 | 246.0 | 110.6 | 2.22× faster |
| logical and | 3 elements | 264.1 | 118.6 | 2.23× faster |
| Array method: min | 1,024 elements | 494.9 | 222.0 | 2.23× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,080.0 | 4,970.0 | 2.23× faster |
| integer greater | 3 elements, int64 | 242.8 | 108.9 | 2.23× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,600.0 | 5,200.0 | 2.23× faster |
| floor | 3 elements | 238.6 | 106.4 | 2.24× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 800.0 | 2.25× faster |
| less | 3 elements | 262.6 | 116.7 | 2.25× faster |
| integer multiply | 3 elements, int64 | 241.7 | 107.4 | 2.25× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,440.0 | 2,860.0 | 2.25× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,200.0 | 6,300.0 | 2.25× faster |
| less equal | 3 elements | 262.0 | 116.2 | 2.25× faster |
| tan | 3 elements | 222.6 | 98.7 | 2.26× faster |
| integer remainder | 3 elements, int64 | 241.6 | 107.1 | 2.26× faster |
| Arguments: tobytes order | 512 × 3, float64 | 790.0 | 350.0 | 2.26× faster |
| Output reuse: multiply | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Output reuse: divide | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Output reuse: stack | 512 × 3, float64 | 4,980.1 | 2,200.0 | 2.26× faster |
| integer mod | 3 elements, int64 | 242.2 | 106.8 | 2.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,800.0 | 5,200.0 | 2.27× faster |
| copysign | 1,024 elements | 699.5 | 308.0 | 2.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,050.0 | 900.0 | 2.28× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 4,300.0 | 2.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,300.0 | 3,200.0 | 2.28× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,100.0 | 5,300.0 | 2.28× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,700.0 | 5,100.0 | 2.29× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| 3D vector component-wise division | pre-existing rows | 271.0 | 117.9 | 2.30× faster |
| flatnonzero | 1,024 elements | 2,676.5 | 1,163.5 | 2.30× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,200.0 | 5,300.0 | 2.30× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,900.0 | 4,300.0 | 2.30× faster |
| sin | 3 elements | 235.2 | 102.1 | 2.30× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,980.0 | 3,460.0 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| integer negative | 3 elements, int64 | 217.2 | 94.0 | 2.31× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 950.0 | 2.32× faster |
| Output reuse: add | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,500.0 | 4,100.0 | 2.32× faster |
| bitwise invert | 3 elements | 218.8 | 94.4 | 2.32× faster |
| integer positive | 3 elements, int64 | 227.5 | 98.0 | 2.32× faster |
| sign | 3 elements | 221.8 | 95.4 | 2.32× faster |
| integer add | 3 elements, int64 | 243.2 | 104.6 | 2.33× faster |
| invert | 3 elements | 219.5 | 94.4 | 2.33× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 8,300.0 | 2.33× faster |
| operator.right shift | 3 elements | 267.5 | 114.9 | 2.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,400.0 | 600.0 | 2.33× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| bitwise not | 3 elements | 220.0 | 94.2 | 2.34× faster |
| invert | 1,024 elements | 447.0 | 191.2 | 2.34× faster |
| 2D vector component-wise division | pre-existing rows | 273.1 | 116.8 | 2.34× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,500.0 | 4,050.0 | 2.35× faster |
| Output reuse: power | 8 × 3, float64 | 610.0 | 260.0 | 2.35× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,350.0 | 1,000.0 | 2.35× faster |
| integer minimum | 3 elements, int64 | 242.3 | 102.9 | 2.35× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| positive | 3 elements | 231.6 | 98.2 | 2.36× faster |
| 3D vector absolute value | pre-existing rows | 218.4 | 92.6 | 2.36× faster |
| integer abs | 1,024 elements, int64 | 440.6 | 186.7 | 2.36× faster |
| operator.floordiv | 3 elements | 264.7 | 112.0 | 2.36× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,100.0 | 2.36× faster |
| cos | 3 elements | 234.2 | 99.0 | 2.37× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 1,900.0 | 2.37× faster |
| integer maximum | 3 elements, int64 | 254.0 | 107.2 | 2.37× faster |
| integer subtract | 3 elements, int64 | 254.3 | 107.2 | 2.37× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 950.0 | 400.0 | 2.38× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,100.0 | 9,300.0 | 2.38× faster |
| arccos | 1,024 elements | 4,281.1 | 1,800.2 | 2.38× faster |
| greater | 3 elements | 261.5 | 109.9 | 2.38× faster |
| integer absolute | 1,024 elements, int64 | 446.2 | 187.5 | 2.38× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,000.0 | 2,100.0 | 2.38× faster |
| searchsorted | 1,024 elements | 9,326.5 | 3,914.5 | 2.38× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,120.0 | 470.0 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,100.0 | 1,300.0 | 2.38× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,050.0 | 440.0 | 2.39× faster |
| Output reuse: subtract | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| integer positive | 1,024 elements, int64 | 438.4 | 183.3 | 2.39× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,350.0 | 1,400.0 | 2.39× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,605.0 | 670.0 | 2.40× faster |
| absolute | 3 elements | 223.3 | 93.2 | 2.40× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| integer abs | 3 elements, int64 | 217.7 | 90.7 | 2.40× faster |
| log10 | 1,024 elements | 5,244.5 | 2,180.5 | 2.41× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,300.0 | 540.0 | 2.41× faster |
| sqrt | 3 elements | 216.3 | 89.7 | 2.41× faster |
| integer operator.bitwise or | 3 elements, int64 | 265.9 | 110.2 | 2.41× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,740.0 | 1,550.0 | 2.41× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| result type | 1,024 elements | 175.0 | 72.4 | 2.42× faster |
| integer operator.not equal | 3 elements, int64 | 267.1 | 110.5 | 2.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,020.0 | 420.0 | 2.43× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,115.0 | 870.0 | 2.43× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,650.0 | 1,500.0 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| result type | 3 elements | 167.1 | 68.5 | 2.44× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 17,100.0 | 7,000.0 | 2.44× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 465.0 | 190.0 | 2.45× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 7,800.0 | 2.45× faster |
| integer operator.bitwise and | 3 elements, int64 | 279.9 | 114.3 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| Output reuse: hypot | 8 × 3, float64 | 540.0 | 220.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,300.0 | 2.46× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,560.0 | 1,040.0 | 2.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,450.0 | 1,400.0 | 2.46× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| operator.xor | 3 elements | 269.3 | 109.0 | 2.47× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| Output reuse: maximum | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| Output reuse: fmax | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| Output reuse: fmin | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| bitwise invert | 1,024 elements | 451.2 | 181.6 | 2.48× faster |
| vstack | 1,024 elements | 1,607.5 | 646.5 | 2.49× faster |
| integer absolute | 3 elements, int64 | 229.1 | 92.1 | 2.49× faster |
| logical not | 3 elements | 234.3 | 94.0 | 2.49× faster |
| negative | 3 elements | 221.9 | 88.9 | 2.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,000.0 | 4,800.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| diag | 32 elements | 930.5 | 372.0 | 2.50× faster |
| 2D vector absolute value | pre-existing rows | 228.9 | 91.5 | 2.50× faster |
| Array method: min | 3 elements | 368.4 | 147.2 | 2.50× faster |
| bitwise not | 1,024 elements | 454.5 | 181.1 | 2.51× faster |
| Array method: prod | 3 elements | 439.0 | 174.5 | 2.52× faster |
| abs | 3 elements | 221.9 | 88.2 | 2.52× faster |
| array equiv | 1,024 elements | 1,269.5 | 504.5 | 2.52× faster |
| bool | scalar 3 | 185.0 | 73.5 | 2.52× faster |
| bool | scalar 1,024 | 185.0 | 73.5 | 2.52× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,920.0 | 1,160.0 | 2.52× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| column stack | 3 elements | 1,118.0 | 440.5 | 2.54× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,300.0 | 2.54× faster |
| integer operator.multiply | 3 elements, int64 | 278.2 | 109.5 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| around.decimals | 3 elements | 1,582.0 | 618.5 | 2.56× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,100.0 | 430.0 | 2.56× faster |
| Arguments: unique equal nan | 512 elements | 6,990.0 | 2,730.0 | 2.56× faster |
| Output reuse: sum | 512 × 3, float64 | 4,740.0 | 1,850.0 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,300.0 | 4,800.0 | 2.56× faster |
| Arguments: index range | 512 × 3, float64 | 17,045.0 | 6,650.0 | 2.56× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 3,900.0 | 2.56× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 3,900.0 | 2.56× faster |
| repeat | 1,024 elements | 1,906.5 | 743.5 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,500.0 | 3,700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| integer operator.invert | 1,024 elements, int64 | 459.5 | 178.6 | 2.57× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,055.0 | 410.0 | 2.57× faster |
| Array method: max | 3 elements | 362.5 | 140.4 | 2.58× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,900.0 | 4,600.0 | 2.59× faster |
| integer operator.invert | 3 elements, int64 | 237.2 | 91.6 | 2.59× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,760.0 | 3,760.0 | 2.60× faster |
| integer operator.negative | 3 elements, int64 | 236.8 | 91.2 | 2.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,500.0 | 2.60× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,350.0 | 4,750.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| Output reuse: round | 8 × 3, float64 | 780.0 | 300.0 | 2.60× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,500.0 | 3,650.0 | 2.60× faster |
| round.decimals | 3 elements | 1,619.5 | 621.5 | 2.61× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 4,100.0 | 2.61× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,350.0 | 900.0 | 2.61× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 650.0 | 2.62× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| unravel index | 3 elements | 540.5 | 206.5 | 2.62× faster |
| integer operator.subtract | 3 elements, int64 | 269.9 | 103.1 | 2.62× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,100.0 | 420.0 | 2.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| cos | 1,024 elements | 4,180.7 | 1,592.4 | 2.63× faster |
| integer operator.equal | 3 elements, int64 | 290.3 | 110.4 | 2.63× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,920.0 | 730.0 | 2.63× faster |
| where(condition): 2d | 512 × 2 | 4,370.0 | 1,660.0 | 2.63× faster |
| shape | 1,024 elements | 183.0 | 69.5 | 2.63× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 4,100.0 | 2.63× faster |
| integer operator.absolute | 1,024 elements, int64 | 466.0 | 176.9 | 2.63× faster |
| Output reuse: minimum | 8 × 3, float64 | 475.0 | 180.0 | 2.64× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,200.0 | 2.64× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 4,200.0 | 2.64× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,850.0 | 700.0 | 2.64× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,850.0 | 700.0 | 2.64× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,850.0 | 700.0 | 2.64× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,110.0 | 420.0 | 2.64× faster |
| shape | 3 elements | 183.0 | 69.0 | 2.65× faster |
| operator.left shift | 3 elements | 292.0 | 110.0 | 2.65× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,090.0 | 410.0 | 2.66× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,630.1 | 1,365.0 | 2.66× faster |
| unravel index | 1,024 elements | 1,934.0 | 725.5 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,000.0 | 1,500.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,050.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| integer operator.positive | 1,024 elements, int64 | 492.0 | 184.3 | 2.67× faster |
| integer operator.less | 3 elements, int64 | 298.9 | 111.8 | 2.67× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,900.0 | 2,200.0 | 2.68× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,150.0 | 800.0 | 2.69× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,590.0 | 590.0 | 2.69× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| nonzero | 3 elements | 413.5 | 153.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 850.0 | 2.71× faster |
| Output reuse: copysign | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| Output reuse: equal | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| Output reuse: less | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| integer operator.greater equal | 3 elements, int64 | 299.7 | 110.5 | 2.71× faster |
| integer operator.positive | 3 elements, int64 | 247.4 | 91.2 | 2.71× faster |
| sinh | 1,024 elements | 6,483.5 | 2,389.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 3D vector unary plus | pre-existing rows | 247.5 | 91.1 | 2.72× faster |
| reshape | 1,024 elements | 502.0 | 184.5 | 2.72× faster |
| integer operator.power | 3 elements, int64 | 295.9 | 108.6 | 2.72× faster |
| integer operator.less equal | 3 elements, int64 | 307.6 | 112.5 | 2.73× faster |
| 2D vector unary plus | pre-existing rows | 248.3 | 90.8 | 2.73× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 8,055.0 | 2,945.0 | 2.74× faster |
| array equal | 1,024 elements | 1,102.5 | 403.0 | 2.74× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 950.0 | 2.74× faster |
| Output reuse: sin | 512 × 3, float64 | 6,160.0 | 2,250.0 | 2.74× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,150.0 | 785.0 | 2.74× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 2,300.0 | 2.74× faster |
| sin out | 512 elements | 2,250.0 | 820.0 | 2.74× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| full | 1,024 elements | 732.5 | 266.0 | 2.75× faster |
| outer | 1,024 elements | 6,361.5 | 2,304.0 | 2.76× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,350.0 | 850.0 | 2.76× faster |
| Output reuse: not equal | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| Output reuse: less equal | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| Output reuse: greater | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| Output reuse: greater equal | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| sin | 1,024 elements | 3,917.7 | 1,414.8 | 2.77× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 650.0 | 2.77× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,800.0 | 650.0 | 2.77× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 650.0 | 2.77× faster |
| integer operator.add | 3 elements, int64 | 286.1 | 103.2 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,200.0 | 4,400.0 | 2.77× faster |
| arctan2 | 1,024 elements | 8,382.6 | 3,022.1 | 2.77× faster |
| Output reuse: positive | 512 × 3, float64 | 860.0 | 310.0 | 2.77× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,145.0 | 1,490.0 | 2.78× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,925.0 | 690.0 | 2.79× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,150.0 | 770.0 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,300.0 | 4,400.0 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,250.0 | 5,450.0 | 2.80× faster |
| integer operator.greater | 3 elements, int64 | 313.2 | 111.9 | 2.80× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| Output reuse: stack | 8 × 3, float64 | 1,670.0 | 595.0 | 2.81× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,260.0 | 805.0 | 2.81× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,630.0 | 580.0 | 2.81× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,190.0 | 420.0 | 2.83× faster |
| nanmax | 1,024 elements, finite/NaN | 1,750.0 | 617.5 | 2.83× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,100.0 | 2,500.0 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,950.0 | 4,200.0 | 2.85× faster |
| full like | 1,024 elements | 852.5 | 299.5 | 2.85× faster |
| diag | 3 elements | 737.5 | 259.0 | 2.85× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 290.5 | 102.0 | 2.85× faster |
| Arguments: interp period | 512 elements | 9,690.0 | 3,400.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,000.0 | 4,200.0 | 2.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| count nonzero | 3 elements | 229.5 | 80.0 | 2.87× faster |
| ones | 1,024 elements | 792.2 | 275.8 | 2.87× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| vstack | 3 elements | 1,266.5 | 440.5 | 2.88× faster |
| nonzero | 1,024 elements | 2,277.0 | 790.5 | 2.88× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,300.0 | 6,000.0 | 2.88× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.0 | 900.0 | 2.89× faster |
| nanmin | 1,024 elements, finite/NaN | 1,784.0 | 617.0 | 2.89× faster |
| transpose | 16 × 64 | 309.5 | 107.0 | 2.89× faster |
| transpose | 1 × 3 | 310.0 | 107.0 | 2.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| Output reuse: std | 512 × 3, float64 | 14,870.1 | 5,120.0 | 2.90× faster |
| Array method: any | 3 elements | 733.5 | 252.5 | 2.90× faster |
| array equiv | 3 elements | 1,025.5 | 353.0 | 2.91× faster |
| integer operator.remainder | 3 elements, int64 | 306.8 | 105.5 | 2.91× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 800.0 | 275.0 | 2.91× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,200.0 | 5,200.0 | 2.92× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,930.0 | 660.0 | 2.92× faster |
| 3D vector negation | pre-existing rows | 253.5 | 86.4 | 2.93× faster |
| 2D vector negation | pre-existing rows | 253.8 | 86.3 | 2.94× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,800.0 | 5,000.0 | 2.96× faster |
| intp | scalar 1,024 | 215.0 | 72.5 | 2.97× faster |
| intp | scalar 3 | 218.0 | 73.0 | 2.99× faster |
| eye | 32 × 32 | 1,019.0 | 340.5 | 2.99× faster |
| int64 | scalar 1,024 | 214.0 | 71.5 | 2.99× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,000.0 | 5,000.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| Arguments: reshape copy | 8 × 3, float64 | 840.0 | 280.0 | 3.00× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,875.1 | 4,940.0 | 3.01× faster |
| Arguments: std correction | 512 × 3, float64 | 14,855.0 | 4,920.0 | 3.02× faster |
| int64 | scalar 3 | 216.5 | 71.5 | 3.03× faster |
| all | 1,024 elements | 1,349.3 | 444.3 | 3.04× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,950.0 | 1,300.0 | 3.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 850.0 | 3.06× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,699.5 | 7,079.8 | 3.06× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,240.0 | 730.0 | 3.07× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,150.0 | 700.0 | 3.07× faster |
| eye | 2 × 2 | 779.0 | 253.5 | 3.07× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,660.0 | 540.0 | 3.07× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| stack | 1,024 elements | 1,768.2 | 572.6 | 3.09× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 377.8 | 122.1 | 3.09× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| Array method: sum | 1,024 elements | 521.5 | 167.6 | 3.11× faster |
| reshape | 3 elements | 521.5 | 167.5 | 3.11× faster |
| Array protocol: iter | 1,024 int64 elements | 21,794.0 | 6,970.0 | 3.13× faster |
| diff | 1,024 elements | 1,621.0 | 518.0 | 3.13× faster |
| Output reuse: clip | 8 × 3, float64 | 1,410.0 | 450.0 | 3.13× faster |
| interp.unordered | 1,024 elements | 42,800.6 | 13,577.5 | 3.15× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| isneginf | 1,024 elements | 1,096.5 | 347.5 | 3.16× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,820.0 | 575.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 850.0 | 3.18× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 850.0 | 3.18× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 850.0 | 3.18× faster |
| squared distance | 1,024 elements | 1,336.5 | 420.4 | 3.18× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,550.0 | 800.0 | 3.19× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.0 | 4,800.0 | 3.19× faster |
| divmod | 3 elements | 547.9 | 171.7 | 3.19× faster |
| Array protocol: iter | 3 int64 elements | 445.9 | 139.5 | 3.20× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 610.0 | 190.0 | 3.21× faster |
| random.randint | 1,024 elements | 8,795.0 | 2,725.0 | 3.23× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,300.0 | 3.23× faster |
| Output reuse: mean | 512 × 3, float64 | 5,980.0 | 1,850.0 | 3.23× faster |
| Array protocol: repr | 1,024 int64 elements | 17,492.5 | 5,411.1 | 3.23× faster |
| trace | 32 × 32 | 755.0 | 233.5 | 3.23× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,900.0 | 4,600.0 | 3.24× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,950.0 | 600.0 | 3.25× faster |
| random.rand | 3 elements | 408.0 | 125.5 | 3.25× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,300.0 | 4,700.0 | 3.26× faster |
| sort | 3 elements, non-monotonic | 604.0 | 185.5 | 3.26× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,000.0 | 4,600.0 | 3.26× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,850.0 | 2,100.0 | 3.26× faster |
| array equal | 3 elements | 855.0 | 261.0 | 3.28× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 1,950.0 | 3.28× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,950.0 | 2,100.0 | 3.31× faster |
| integer operator.absolute | 3 elements, int64 | 307.5 | 92.8 | 3.31× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,330.0 | 400.0 | 3.33× faster |
| positive | 1,024 elements | 644.8 | 193.9 | 3.33× faster |
| trace | 1 × 3 | 750.0 | 225.5 | 3.33× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,130.0 | 640.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,765.0 | 4,710.0 | 3.35× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,040.0 | 310.0 | 3.35× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 950.0 | 3.37× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| argmax | 1,024 elements | 1,091.5 | 323.0 | 3.38× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,550.0 | 1,050.0 | 3.38× faster |
| cumprod | 1,024 elements | 4,636.1 | 1,369.6 | 3.39× faster |
| matmul | 3 elements | 458.3 | 135.3 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| fliplr | 1,024 elements | 274.5 | 81.0 | 3.39× faster |
| fliplr | 3 elements | 275.0 | 81.0 | 3.40× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| Array method: sum | 3 elements | 357.4 | 104.8 | 3.41× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,200.0 | 3.42× faster |
| linspace: dtype=float64 | 512 samples | 3,315.0 | 970.0 | 3.42× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,890.0 | 550.0 | 3.44× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,100.0 | 900.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,450.0 | 1,000.0 | 3.45× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.0 | 620.0 | 3.45× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,150.0 | 1,200.0 | 3.46× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,045.0 | 590.0 | 3.47× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 2,100.0 | 3.48× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,100.0 | 3.48× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,200.0 | 3.50× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,250.0 | 640.0 | 3.52× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 503.7 | 142.4 | 3.54× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,160.0 | 610.0 | 3.54× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,200.0 | 1,750.0 | 3.54× faster |
| flatnonzero | 3 elements | 756.5 | 213.5 | 3.54× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,985.1 | 560.0 | 3.54× faster |
| broadcast arrays | 1,024 elements | 911.5 | 257.0 | 3.55× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,810.0 | 510.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,550.0 | 1,000.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,800.0 | 3.56× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 1,700.0 | 3.59× faster |
| vecdot | 3 elements | 406.0 | 113.0 | 3.59× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,120.0 | 590.0 | 3.59× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,850.0 | 1,900.0 | 3.61× faster |
| broadcast arrays | 3 elements | 927.5 | 257.0 | 3.61× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,250.0 | 900.0 | 3.61× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,250.0 | 900.0 | 3.61× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,800.0 | 3.61× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,020.0 | 1,390.0 | 3.61× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 518.8 | 143.6 | 3.61× faster |
| Output reuse: radians | 512 × 3, float64 | 1,700.0 | 470.0 | 3.62× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,740.0 | 1,310.0 | 3.62× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 492.4 | 135.9 | 3.62× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,045.1 | 1,390.0 | 3.63× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,035.1 | 560.0 | 3.63× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,550.0 | 1,800.0 | 3.64× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,895.0 | 520.0 | 3.64× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 1,700.0 | 3.65× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,300.0 | 2,000.0 | 3.65× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,000.0 | 3.65× faster |
| Arguments: index range | 8 × 3, float64 | 1,515.0 | 415.0 | 3.65× faster |
| Array method: any | 1,024 elements | 902.0 | 247.0 | 3.65× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,750.0 | 1,300.0 | 3.65× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,950.0 | 1,900.0 | 3.66× faster |
| frombuffer.offset | 1,024 elements | 441.5 | 120.5 | 3.66× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 1,800.0 | 3.67× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,465.0 | 2,580.0 | 3.67× faster |
| frombuffer.offset | 3 elements | 441.5 | 120.0 | 3.68× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 1,900.0 | 3.68× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 512.7 | 138.8 | 3.69× faster |
| moveaxis | 16 × 64 | 2,010.5 | 544.0 | 3.70× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 532.8 | 143.3 | 3.72× faster |
| stack | 3 elements | 1,392.3 | 374.4 | 3.72× faster |
| ones like | 1,024 elements | 1,033.5 | 277.5 | 3.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| Output reuse: var | 512 × 3, float64 | 14,350.0 | 3,830.0 | 3.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 900.0 | 240.0 | 3.75× faster |
| Arguments: searchsorted right | 512 elements | 790.0 | 210.0 | 3.76× faster |
| hstack | 1,024 elements | 1,368.4 | 363.6 | 3.76× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,450.0 | 650.0 | 3.77× faster |
| take | 3 elements | 712.0 | 188.5 | 3.78× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| diff | 3 elements | 1,381.5 | 365.5 | 3.78× faster |
| ravel multi index | 3 elements | 645.0 | 170.5 | 3.78× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,100.0 | 290.0 | 3.79× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 517.8 | 136.5 | 3.79× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 506.7 | 133.5 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,790.0 | 470.0 | 3.81× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,600.0 | 3.81× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,600.0 | 3.81× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 840.1 | 220.0 | 3.82× faster |
| meshgrid | two 32-element vectors | 8,363.0 | 2,187.5 | 3.82× faster |
| ix  | 1,024 elements | 1,678.9 | 438.6 | 3.83× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 416.1 | 108.7 | 3.83× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,910.0 | 760.0 | 3.83× faster |
| identity | 32 × 32 | 1,387.0 | 362.0 | 3.83× faster |
| linspace: dtype=int64 | 512 samples | 4,120.0 | 1,075.0 | 3.83× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 1,800.0 | 3.83× faster |
| Arguments: ones like shape | 8 × 3, float64 | 920.0 | 240.0 | 3.83× faster |
| moveaxis | 1 × 3 | 2,098.5 | 546.5 | 3.84× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 509.7 | 132.4 | 3.85× faster |
| linspace: retstep=True | 512 samples | 3,070.0 | 795.0 | 3.86× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| broadcast shapes | 3 elements | 884.0 | 227.5 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 511.6 | 131.5 | 3.89× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 950.0 | 3.89× faster |
| 3D vector addition | indexed row, tuple as left operand | 526.0 | 134.9 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,700.0 | 3,000.0 | 3.90× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 3,000.0 | 3.90× faster |
| integer operator.matmul | 3 elements, int64 | 486.9 | 124.8 | 3.90× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,110.0 | 540.0 | 3.91× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,350.0 | 3,670.0 | 3.91× faster |
| 2D vector addition | existing row, tuple as left operand | 431.8 | 110.4 | 3.91× faster |
| Arguments: full like shape | 8 × 3, float64 | 900.0 | 230.0 | 3.91× faster |
| linspace: dtype=bool | 512 samples | 3,615.0 | 920.0 | 3.93× faster |
| broadcast shapes | 1,024 elements | 898.5 | 228.5 | 3.93× faster |
| Arguments: var correction | 512 × 3, float64 | 14,405.1 | 3,660.0 | 3.94× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 530.4 | 134.5 | 3.94× faster |
| isposinf | 1,024 elements | 1,373.5 | 348.0 | 3.95× faster |
| Output reuse: argmax | 8 × 3, float64 | 830.0 | 210.0 | 3.95× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 527.1 | 133.3 | 3.95× faster |
| where | 3 elements | 498.4 | 125.8 | 3.96× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,900.0 | 3,000.0 | 3.97× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,550.0 | 390.0 | 3.97× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,935.0 | 1,490.0 | 3.98× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 427.7 | 107.1 | 3.99× faster |
| 2D vector addition | indexed row, tuple as left operand | 534.4 | 133.8 | 3.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 3D vector addition | indexed row, tuple as right operand | 529.6 | 132.3 | 4.00× faster |
| 2D vector subtraction | existing row, tuple as right operand | 435.2 | 108.7 | 4.00× faster |
| where | 1,024 elements | 1,129.1 | 281.8 | 4.01× faster |
| distance | 1,024 elements | 1,758.1 | 436.9 | 4.02× faster |
| rollaxis | 1 × 3 | 501.5 | 124.5 | 4.03× faster |
| 3D vector addition | existing row, tuple as left operand | 448.5 | 111.2 | 4.03× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 3,000.0 | 4.03× faster |
| matmul | 1,024 elements | 884.2 | 219.1 | 4.04× faster |
| 2D vector subtraction | existing row, tuple as left operand | 427.4 | 105.7 | 4.04× faster |
| ix  | 3 elements | 1,812.9 | 448.2 | 4.04× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 539.3 | 133.3 | 4.05× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,650.0 | 900.0 | 4.06× faster |
| 2D vector addition | existing row, tuple as right operand | 429.0 | 105.7 | 4.06× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,250.0 | 800.0 | 4.06× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,830.0 | 450.0 | 4.07× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,005.0 | 1,720.0 | 4.07× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 445.6 | 109.4 | 4.07× faster |
| rollaxis | 16 × 64 | 506.5 | 124.0 | 4.08× faster |
| 3D vector addition | existing row, tuple as right operand | 445.2 | 108.6 | 4.10× faster |
| Array method: all | 3 elements | 626.0 | 152.6 | 4.10× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D vector addition | indexed row, tuple as right operand | 540.5 | 131.3 | 4.12× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,825.0 | 6,995.0 | 4.12× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,360.0 | 330.0 | 4.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 432.2 | 104.5 | 4.14× faster |
| radians | 1,024 elements | 1,196.8 | 289.1 | 4.14× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 440.1 | 106.1 | 4.15× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 454.7 | 108.9 | 4.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| identity | 2 × 2 | 1,121.5 | 268.0 | 4.18× faster |
| Output reuse: argmin | 8 × 3, float64 | 840.0 | 200.0 | 4.20× faster |
| 3D vector subtraction | existing row, tuple as left operand | 448.1 | 106.2 | 4.22× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,330.0 | 6,905.0 | 4.25× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| 3D vector subtraction | existing row, tuple as right operand | 447.2 | 104.3 | 4.29× faster |
| integer true divide | 3 elements, int64 | 521.1 | 121.5 | 4.29× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,950.0 | 920.0 | 4.29× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,410.0 | 560.0 | 4.30× faster |
| deg2rad | 1,024 elements | 1,246.4 | 289.5 | 4.31× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,680.0 | 390.0 | 4.31× faster |
| Arguments: searchsorted right | 8 elements | 820.0 | 190.0 | 4.32× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,425.0 | 330.0 | 4.32× faster |
| integer operator.true divide | 3 elements, int64 | 534.2 | 123.3 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,300.0 | 300.0 | 4.33× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,965.0 | 910.0 | 4.36× faster |
| around | 1,024 elements | 919.5 | 211.0 | 4.36× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,360.0 | 1,000.0 | 4.36× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 437.9 | 100.3 | 4.37× faster |
| Arguments: var ddof | 512 × 3, float64 | 15,265.0 | 3,495.0 | 4.37× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,690.0 | 385.0 | 4.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| operator.matmul | 3 elements | 451.5 | 102.5 | 4.40× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,345.0 | 5,980.0 | 4.41× faster |
| Output reuse: amax | 512 × 3, float64 | 8,830.0 | 2,000.0 | 4.42× faster |
| interp | 3 elements | 550.0 | 124.5 | 4.42× faster |
| full like | 3 elements | 603.5 | 136.5 | 4.42× faster |
| expand dims | 1,024 elements | 1,188.5 | 268.0 | 4.43× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,660.1 | 1,050.0 | 4.44× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,690.0 | 380.0 | 4.45× faster |
| integer divide | 3 elements, int64 | 538.1 | 120.8 | 4.45× faster |
| expand dims | 3 elements | 1,190.0 | 267.0 | 4.46× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,300.0 | 740.0 | 4.46× faster |
| unique: return index | 512 elements | 9,060.0 | 2,030.0 | 4.46× faster |
| cumsum | 1,024 elements | 4,501.5 | 1,004.5 | 4.48× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| zeros like: dtype=bool | 8 elements | 810.0 | 180.0 | 4.50× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 466.9 | 103.5 | 4.51× faster |
| clip | 1,024 elements | 1,630.7 | 359.2 | 4.54× faster |
| Output reuse: prod | 512 × 3, float64 | 4,320.0 | 950.0 | 4.55× faster |
| linspace: endpoint=False | 512 samples | 2,870.0 | 630.0 | 4.56× faster |
| interp.unordered | 3 elements | 549.0 | 120.5 | 4.56× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,420.0 | 530.0 | 4.57× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,050.0 | 2,400.0 | 4.60× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,860.0 | 620.0 | 4.61× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,030.1 | 1,950.0 | 4.63× faster |
| 2D vector cross product | pre-existing rows | 333.5 | 71.8 | 4.64× faster |
| full | 3 elements | 476.5 | 102.5 | 4.65× faster |
| broadcast to | 1,024 elements | 1,607.5 | 345.0 | 4.66× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,130.0 | 5,820.0 | 4.66× faster |
| zeros like: dtype=int | 8 elements | 795.0 | 170.0 | 4.68× faster |
| 2D vector dot product | pre-existing rows | 359.0 | 76.4 | 4.70× faster |
| argwhere | 1,024 elements | 3,434.2 | 730.0 | 4.70× faster |
| zeros like: dtype=float | 8 elements | 800.0 | 170.0 | 4.71× faster |
| ptp | 1,024 elements | 1,651.0 | 350.5 | 4.71× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,790.0 | 380.0 | 4.71× faster |
| 3D vector dot product | pre-existing rows | 356.1 | 75.1 | 4.74× faster |
| zeros like: dtype=bool | 512 elements | 860.0 | 180.0 | 4.78× faster |
| operator.matmul | 1,024 elements | 912.5 | 190.0 | 4.80× faster |
| round | 1,024 elements | 912.8 | 189.2 | 4.82× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,600.0 | 2,400.0 | 4.83× faster |
| meshgrid | two 3-element vectors | 7,690.0 | 1,580.5 | 4.87× faster |
| degrees | 1,024 elements | 1,194.4 | 245.0 | 4.88× faster |
| broadcast to | 3 elements | 1,683.0 | 344.5 | 4.89× faster |
| repeat | 3 elements | 635.5 | 129.5 | 4.91× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,890.0 | 1,400.0 | 4.92× faster |
| dot | 3 elements | 372.9 | 74.8 | 4.99× faster |
| array | 1,024 elements | 19,519.5 | 3,897.0 | 5.01× faster |
| inner | 1,024 elements | 945.5 | 187.5 | 5.04× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,950.0 | 980.0 | 5.05× faster |
| dot | 1,024 elements | 800.6 | 158.4 | 5.05× faster |
| inner | 3 elements | 483.0 | 95.5 | 5.06× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,965.0 | 970.0 | 5.12× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,955.0 | 380.0 | 5.14× faster |
| rad2deg | 1,024 elements | 1,185.9 | 229.7 | 5.16× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,035.0 | 200.0 | 5.17× faster |
| zeros like: dtype=float | 512 elements | 990.0 | 190.0 | 5.21× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,570.0 | 300.0 | 5.23× faster |
| zeros like: dtype=int | 512 elements | 995.0 | 190.0 | 5.24× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,100.0 | 210.0 | 5.24× faster |
| squared length | 3 elements | 392.0 | 74.7 | 5.25× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,310.0 | 440.0 | 5.25× faster |
| determinant | 32 × 32 | 6,275.3 | 1,192.3 | 5.26× faster |
| std | 1,024 elements | 6,301.0 | 1,196.0 | 5.27× faster |
| squared length | 1,024 elements | 868.7 | 164.8 | 5.27× faster |
| Array method: mean | 1,024 elements | 1,618.0 | 306.5 | 5.28× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,060.0 | 200.0 | 5.30× faster |
| amax | 1,024 elements | 1,035.9 | 195.3 | 5.30× faster |
| Array protocol: contains | 1,024 int64 elements | 1,185.3 | 223.3 | 5.31× faster |
| linalg.det | 32 × 32 | 6,325.6 | 1,187.6 | 5.33× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,510.0 | 470.0 | 5.34× faster |
| 3D vector squared length | pre-existing rows | 398.6 | 74.4 | 5.36× faster |
| Output reuse: isneginf | 8 × 3, float64 | 890.0 | 165.0 | 5.39× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,755.0 | 510.0 | 5.40× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,305.0 | 1,350.0 | 5.41× faster |
| amin | 1,024 elements | 1,018.0 | 186.6 | 5.46× faster |
| 2D vector squared length | pre-existing rows | 388.7 | 70.4 | 5.52× faster |
| hstack | 3 elements | 912.4 | 164.4 | 5.55× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,280.0 | 590.0 | 5.56× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,060.0 | 190.0 | 5.58× faster |
| Arguments: unique options | 512 elements | 16,620.0 | 2,950.0 | 5.63× faster |
| argmin | 1,024 elements | 1,118.5 | 198.5 | 5.63× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,850.0 | 500.0 | 5.70× faster |
| Array method: mean | 3 elements | 1,403.5 | 244.5 | 5.74× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,150.0 | 540.0 | 5.83× faster |
| ravel multi index | 1,024 elements | 3,936.5 | 669.5 | 5.88× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,830.0 | 310.0 | 5.90× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,300.0 | 220.0 | 5.91× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,610.0 | 440.0 | 5.93× faster |
| diagflat | 32 elements | 2,506.5 | 422.5 | 5.93× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,840.0 | 310.0 | 5.94× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,130.0 | 190.0 | 5.95× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,060.0 | 1,675.0 | 6.01× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,355.0 | 1,720.0 | 6.02× faster |
| Output reuse: sum | 8 × 3, float64 | 1,390.0 | 230.0 | 6.04× faster |
| Output reuse: amin | 512 × 3, float64 | 8,500.1 | 1,400.0 | 6.07× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,080.0 | 1,660.0 | 6.07× faster |
| unique: return index, return counts, return inverse | 512 elements | 18,060.0 | 2,970.0 | 6.08× faster |
| isclose | 1,024 elements | 11,472.5 | 1,882.5 | 6.09× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,170.0 | 840.0 | 6.15× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 170.0 | 6.24× faster |
| argmax | 3 elements | 811.0 | 129.0 | 6.29× faster |
| Output reuse: amax | 8 × 3, float64 | 1,455.0 | 230.0 | 6.33× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,330.0 | 210.0 | 6.33× faster |
| Output reuse: prod | 8 × 3, float64 | 1,330.0 | 210.0 | 6.33× faster |
| searchsorted | 3 elements | 719.5 | 113.5 | 6.34× faster |
| Output reuse: amin | 8 × 3, float64 | 1,465.0 | 230.0 | 6.37× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 3,000.0 | 470.0 | 6.38× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,445.0 | 2,090.0 | 6.43× faster |
| around | 3 elements | 776.0 | 120.0 | 6.47× faster |
| argmin | 3 elements | 840.0 | 129.5 | 6.49× faster |
| sum | 1,024 elements | 1,170.8 | 179.0 | 6.54× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,880.0 | 440.0 | 6.55× faster |
| zeros like | 1,024 elements | 980.6 | 149.0 | 6.58× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,705.0 | 410.0 | 6.60× faster |
| Output reuse: any | 8 × 3, float64 | 1,390.0 | 210.0 | 6.62× faster |
| random.uniform | 3 elements | 1,096.5 | 165.5 | 6.63× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,990.0 | 300.0 | 6.63× faster |
| ones | 3 elements | 572.8 | 86.2 | 6.65× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,810.0 | 270.0 | 6.70× faster |
| linspace | 1,024 elements | 3,289.0 | 484.1 | 6.79× faster |
| Output reuse: all | 8 × 3, float64 | 1,360.0 | 200.0 | 6.80× faster |
| tile | 1,024 elements | 2,199.5 | 322.5 | 6.82× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,330.0 | 195.0 | 6.82× faster |
| ones like | 3 elements | 780.0 | 112.0 | 6.96× faster |
| allclose | 1,024 elements | 12,101.5 | 1,733.5 | 6.98× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 29,945.0 | 4,250.0 | 7.05× faster |
| unique: return index | 8 elements | 2,960.0 | 420.0 | 7.05× faster |
| diagflat | 3 elements | 2,253.0 | 316.5 | 7.12× faster |
| linspace: dtype=int64 | 8 samples | 3,280.0 | 460.0 | 7.13× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,360.0 | 190.0 | 7.16× faster |
| argsort | 3 elements, non-monotonic | 953.0 | 132.5 | 7.19× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,250.0 | 1,000.0 | 7.25× faster |
| round | 3 elements | 666.6 | 91.8 | 7.26× faster |
| linspace: dtype=float64 | 8 samples | 2,850.0 | 390.0 | 7.31× faster |
| outer | 3 elements | 1,105.0 | 151.0 | 7.32× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,770.0 | 240.0 | 7.38× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,325.0 | 1,670.0 | 7.38× faster |
| isneginf | 3 elements | 835.0 | 113.0 | 7.39× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,115.0 | 150.0 | 7.43× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.0 | 900.0 | 7.44× faster |
| any | 3 elements | 1,199.5 | 161.0 | 7.45× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,645.0 | 3,440.0 | 7.45× faster |
| ptp | 3 elements | 1,396.5 | 187.0 | 7.47× faster |
| zeros like | 3 elements | 688.0 | 91.9 | 7.49× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,650.0 | 3,420.0 | 7.50× faster |
| linspace: retstep=True | 8 samples | 2,635.0 | 350.0 | 7.53× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 900.0 | 7.56× faster |
| linspace: dtype=bool | 8 samples | 3,050.0 | 400.0 | 7.62× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 900.0 | 7.67× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 900.0 | 7.67× faster |
| linspace: endpoint=False | 8 samples | 2,460.0 | 320.0 | 7.69× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,235.0 | 3,635.0 | 7.77× faster |
| prod | 3 elements | 948.0 | 122.0 | 7.77× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,790.0 | 230.0 | 7.78× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,250.0 | 800.0 | 7.81× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 27,930.0 | 3,570.0 | 7.82× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,605.1 | 3,640.0 | 7.86× faster |
| nansum | 1,024 elements, finite/NaN | 4,368.0 | 548.5 | 7.96× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 900.0 | 8.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 900.0 | 8.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,250.0 | 900.0 | 8.06× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 29,145.1 | 3,590.0 | 8.12× faster |
| cumsum | 3 elements | 1,038.0 | 127.5 | 8.14× faster |
| any | 1,024 elements | 1,348.5 | 160.5 | 8.40× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,995.0 | 3,440.0 | 8.43× faster |
| amax | 3 elements | 960.1 | 112.7 | 8.52× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,450.0 | 750.0 | 8.60× faster |
| squared distance | 3 elements | 660.8 | 76.8 | 8.60× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| mean | 1,024 elements | 1,870.5 | 216.5 | 8.64× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 750.0 | 8.67× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 750.0 | 8.67× faster |
| amin | 3 elements | 911.6 | 104.9 | 8.69× faster |
| Arguments: interp period | 8 elements | 6,305.0 | 720.0 | 8.76× faster |
| cumprod | 3 elements | 956.8 | 107.9 | 8.87× faster |
| indices | 2 × 2 | 1,756.5 | 198.0 | 8.87× faster |
| 2D vector squared distance | pre-existing rows | 651.2 | 73.4 | 8.87× faster |
| 3D vector squared distance | pre-existing rows | 648.0 | 72.8 | 8.90× faster |
| sum | 3 elements | 1,017.7 | 113.5 | 8.97× faster |
| 2D vector length (norm) | pre-existing rows | 756.9 | 84.2 | 8.99× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,535.0 | 170.0 | 9.03× faster |
| 3D vector length (norm) | pre-existing rows | 764.8 | 84.0 | 9.10× faster |
| linalg.norm | 3 elements | 764.2 | 83.8 | 9.12× faster |
| cross | 1,024 × 3 | 16,442.0 | 1,799.5 | 9.14× faster |
| isposinf | 3 elements | 1,033.0 | 113.0 | 9.14× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,930.0 | 210.0 | 9.19× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,470.0 | 265.0 | 9.32× faster |
| clip | 3 elements | 1,310.9 | 140.6 | 9.32× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,000.0 | 750.0 | 9.33× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,460.0 | 260.0 | 9.46× faster |
| Output reuse: ptp | 8 × 3, float64 | 2,000.0 | 210.0 | 9.52× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 700.0 | 9.71× faster |
| Output reuse: any | 512 × 3, float64 | 4,880.0 | 500.0 | 9.76× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,760.0 | 180.0 | 9.78× faster |
| interp.periodic | 3 elements | 5,607.0 | 569.5 | 9.85× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 700.0 | 9.86× faster |
| fabs | 1,024 elements | 2,186.5 | 221.0 | 9.89× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,990.0 | 200.0 | 9.95× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,090.0 | 310.0 | 9.97× faster |
| roll | 1,024 elements | 4,874.5 | 480.5 | 10.14× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 600.0 | 10.17× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 600.0 | 10.17× faster |
| 3D vector distance | pre-existing rows | 1,041.6 | 101.8 | 10.23× faster |
| distance | 3 elements | 1,114.0 | 107.1 | 10.40× faster |
| all | 3 elements | 1,200.0 | 115.1 | 10.43× faster |
| Output reuse: mean | 8 × 3, float64 | 2,510.0 | 240.0 | 10.46× faster |
| 2D vector distance | pre-existing rows | 1,079.6 | 103.1 | 10.47× faster |
| Output reuse: all | 512 × 3, float64 | 5,005.0 | 470.0 | 10.65× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 600.0 | 10.67× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,500.0 | 600.0 | 10.83× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,500.0 | 600.0 | 10.83× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,500.0 | 600.0 | 10.83× faster |
| nansum | 3 elements, finite/NaN | 2,288.0 | 208.0 | 11.00× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,495.0 | 770.0 | 11.03× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,105.0 | 190.0 | 11.08× faster |
| mean | 3 elements | 1,673.5 | 150.5 | 11.12× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,783.5 | 1,859.0 | 11.18× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,300.0 | 650.0 | 11.23× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,732.5 | 1,736.5 | 11.36× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,000.0 | 600.0 | 11.67× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,895.0 | 230.0 | 12.59× faster |
| Output reuse: var | 8 × 3, float64 | 5,345.0 | 410.0 | 13.04× faster |
| 2D vector normalization | pre-existing rows | 1,185.1 | 90.5 | 13.10× faster |
| determinant | 3 × 3 | 1,515.4 | 115.4 | 13.13× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,985.0 | 2,200.0 | 13.18× faster |
| random.randint | 3 elements | 2,729.0 | 206.0 | 13.25× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,475.0 | 2,060.0 | 13.34× faster |
| linspace | 3 elements | 2,560.6 | 189.9 | 13.48× faster |
| mean function: out | 512 × 4 × 3, float64 | 29,395.0 | 2,155.0 | 13.64× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,860.0 | 2,040.0 | 13.66× faster |
| linalg.det | 3 × 3 | 1,593.5 | 116.3 | 13.70× faster |
| Output reuse: std | 8 × 3, float64 | 5,895.0 | 430.0 | 13.71× faster |
| 3D vector normalization | pre-existing rows | 1,235.6 | 88.9 | 13.90× faster |
| unique: return counts | 8 elements | 5,350.0 | 380.0 | 14.08× faster |
| normalize | 3 elements | 1,226.7 | 87.1 | 14.08× faster |
| argwhere | 3 elements | 1,629.5 | 113.5 | 14.36× faster |
| tile | 3 elements | 1,943.0 | 133.0 | 14.61× faster |
| roll | 3 elements | 4,184.0 | 286.0 | 14.63× faster |
| Arguments: unique equal nan | 8 elements | 5,270.0 | 360.0 | 14.64× faster |
| nanmin | 3 elements, finite/NaN | 1,673.0 | 112.5 | 14.87× faster |
| nanmax | 3 elements, finite/NaN | 1,677.5 | 111.0 | 15.11× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,940.0 | 520.0 | 15.27× faster |
| Array protocol: contains | 3 int64 elements | 1,006.0 | 64.5 | 15.60× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,465.0 | 350.0 | 15.61× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,240.0 | 590.0 | 15.66× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,750.0 | 360.0 | 15.97× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,710.0 | 1,580.0 | 16.27× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,590.1 | 1,560.0 | 16.40× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,535.0 | 1,610.0 | 16.48× faster |
| Arguments: var correction | 8 × 3, float64 | 5,705.0 | 330.0 | 17.29× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,965.0 | 330.0 | 18.08× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,705.0 | 315.0 | 18.11× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 28,025.0 | 1,540.0 | 18.20× faster |
| Arguments: std correction | 8 × 3, float64 | 6,030.1 | 330.0 | 18.27× faster |
| Arguments: unique options | 8 elements | 9,890.0 | 535.0 | 18.49× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,170.0 | 840.0 | 19.25× faster |
| unique | 3 elements | 4,700.0 | 197.5 | 23.80× faster |
| std | 3 elements | 5,478.0 | 226.5 | 24.19× faster |
| isclose | 3 elements | 8,780.5 | 283.0 | 31.03× faster |
| unique: axis=0, return counts | 512 × 2 | 145,455.1 | 4,510.0 | 32.25× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 148,780.1 | 4,465.0 | 33.32× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,875.0 | 610.0 | 34.22× faster |
| unique: axis=0, return index | 8 × 2 | 16,865.0 | 490.0 | 34.42× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 23,575.1 | 650.0 | 36.27× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 191,975.2 | 5,290.0 | 36.29× faster |
| unique: axis=0, return counts | 8 × 2 | 18,085.0 | 470.0 | 38.48× faster |
| unique: axis=0, return index | 512 × 2 | 148,645.1 | 3,840.0 | 38.71× faster |
| allclose | 3 elements | 9,900.5 | 155.5 | 63.67× faster |
| 3D vector cross product | pre-existing rows | 11,014.0 | 90.5 | 121.70× faster |
| cross | 3 elements | 11,136.0 | 90.3 | 123.32× faster |
| Array protocol: repr | 3 int64 elements | 13,041.5 | 103.9 | 125.52× faster |
| coplanar | 4 points | 13,425.5 | 50.5 | 265.85× faster |
| coplanar | 1,024 points | 695,740.1 | 976.0 | 712.85× faster |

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

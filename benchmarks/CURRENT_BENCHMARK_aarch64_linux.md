# nvarray full benchmark (aarch64, linux)

**2026-12-15 19:21 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1990/1997**
Median nvarray vs NumPy: **2.30× faster** · Average nvarray vs NumPy: **3.94× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 1,024 elements | 68.5 | 72.0 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 69.5 | 72.5 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 69.5 | 70.5 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 53.5 | 53.8 | 1.01× slower |
| Array protocol: len | 1,024 int64 elements | 53.5 | 53.5 | same speed |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 140.0 | same speed |
| asarray | 1,024 elements | 69.5 | 69.5 | same speed |
| Array method: tolist | 3 elements | 133.1 | 126.5 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 213.7 | 202.3 | 1.06× faster |
| Array method: tolist | 1,024 elements | 16,402.1 | 15,380.1 | 1.07× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 86,734.1 | 81,251.1 | 1.07× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 70,322.5 | 64,086.7 | 1.10× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 75,106.0 | 68,350.5 | 1.10× faster |
| Array method: tolist.rows | 3 × 3 float64 | 229.0 | 207.5 | 1.10× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,312.1 | 1,184.3 | 1.11× faster |
| Arguments: fromiter count | 512 Python integers | 7,875.0 | 7,080.0 | 1.11× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,067.1 | 51,156.1 | 1.12× faster |
| Array method: tobytes | 3 elements | 98.6 | 87.3 | 1.13× faster |
| fromiter | 1,024 elements | 13,547.6 | 11,983.6 | 1.13× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| Arguments: array copy | 8 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,500.0 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,529.6 | 1,312.4 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,400.0 | 1.17× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 151.5 | 129.0 | 1.17× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 135.0 | 1.19× faster |
| interp | 1,024 elements | 3,277.5 | 2,746.0 | 1.19× faster |
| Array protocol: reversed | 3 int64 elements | 296.3 | 247.4 | 1.20× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 500.0 | 1.20× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 500.0 | 1.20× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 500.0 | 1.20× faster |
| Array method: transpose | 1,024 elements | 185.5 | 154.5 | 1.20× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 2,400.0 | 1.21× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,400.0 | 1.21× faster |
| Output reuse: sqrt | 512 × 3, float64 | 800.1 | 660.0 | 1.21× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,240.1 | 10,610.1 | 1.25× faster |
| Array method: transpose | 3 elements | 193.0 | 154.5 | 1.25× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 800.0 | 1.25× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Array method: prod | 1,024 elements | 1,769.5 | 1,414.5 | 1.25× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,170.1 | 10,510.1 | 1.25× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,300.0 | 8,200.0 | 1.26× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,410.1 | 10,530.1 | 1.27× faster |
| Array method: ravel | 3 elements | 111.5 | 87.2 | 1.28× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,500.0 | 1.28× faster |
| Array method: ravel | 1,024 elements | 111.6 | 87.0 | 1.28× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| in-place power | 1,024 elements | 900.0 | 700.0 | 1.29× faster |
| hypot | 1,024 elements | 4,260.2 | 3,306.7 | 1.29× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,020.0 | 790.0 | 1.29× faster |
| Output reuse: sign | 512 × 3, float64 | 1,020.0 | 790.0 | 1.29× faster |
| true divide | 1,024 elements | 484.6 | 374.0 | 1.30× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 7,700.0 | 1.30× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 2,000.0 | 1.30× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| zeros | 1,024 elements | 232.1 | 176.6 | 1.31× faster |
| Array method: reshape | 1,024 elements | 176.4 | 133.5 | 1.32× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| Output reuse: isnan | 512 × 3, float64 | 480.0 | 360.0 | 1.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 2,300.0 | 1.35× faster |
| in-place mod | 1,024 elements | 2,300.0 | 1,700.0 | 1.35× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,520.0 | 5,525.0 | 1.36× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,090.0 | 800.0 | 1.36× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 950.0 | 1.37× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,310.0 | 950.0 | 1.38× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 2,100.0 | 1.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.5 | 2,100.0 | 1.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 6,800.0 | 1.38× faster |
| unique | 1,024 elements | 8,312.6 | 6,011.4 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 650.0 | 1.38× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 650.0 | 1.38× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 650.0 | 1.38× faster |
| integer floor divide | 1,024 elements, int64 | 1,202.4 | 864.5 | 1.39× faster |
| minimum | 1,024 elements | 457.9 | 329.2 | 1.39× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| Output reuse: isinf | 512 × 3, float64 | 490.0 | 350.0 | 1.40× faster |
| random.seed | seed value | 1,333.5 | 951.5 | 1.40× faster |
| sign | 1,024 elements | 727.6 | 518.8 | 1.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,550.0 | 6,800.0 | 1.40× faster |
| sqrt | 1,024 elements | 596.8 | 424.5 | 1.41× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.1 | 220.0 | 1.41× faster |
| maximum | 1,024 elements | 458.9 | 324.9 | 1.41× faster |
| count nonzero | 1,024 elements | 512.5 | 362.5 | 1.41× faster |
| multiply | 1,024 elements | 455.7 | 322.2 | 1.41× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| subtract | 1,024 elements | 463.3 | 326.8 | 1.42× faster |
| divide | 1,024 elements | 482.9 | 339.9 | 1.42× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,100.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 210.0 | 1.43× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,457.8 | 1,017.2 | 1.43× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,040.0 | 3,515.0 | 1.43× faster |
| divmod | 1,024 elements | 5,216.7 | 3,628.1 | 1.44× faster |
| Arguments: fromiter count | 8 Python integers | 590.0 | 410.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 900.0 | 1.44× faster |
| arange | 1,024 elements | 691.4 | 478.2 | 1.45× faster |
| nvarray | 1,024 elements | 223.5 | 154.5 | 1.45× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,260.0 | 870.0 | 1.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 2,000.0 | 1.45× faster |
| Output reuse: radians | 8 × 3, float64 | 320.0 | 220.0 | 1.45× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,400.0 | 1.46× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 2,600.0 | 1.46× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 2,600.0 | 1.46× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.5 | 650.0 | 1.46× faster |
| Output reuse: divmod | 8 × 3, float64 | 835.0 | 570.0 | 1.46× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,500.0 | 1.47× faster |
| logical xor | 1,024 elements | 879.3 | 596.1 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,300.0 | 1.48× faster |
| integer mod | 1,024 elements, int64 | 1,640.6 | 1,108.2 | 1.48× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,750.0 | 3,200.0 | 1.48× faster |
| sqrt out | 512 elements | 520.0 | 350.0 | 1.49× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,813.5 | 1,893.4 | 1.49× faster |
| add | 1,024 elements | 482.8 | 324.9 | 1.49× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,700.0 | 1,815.1 | 1.49× faster |
| empty | 1,024 elements | 174.8 | 117.5 | 1.49× faster |
| nvarray | 3 elements | 143.0 | 96.1 | 1.49× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,350.0 | 2,250.0 | 1.49× faster |
| arctan | 1,024 elements | 3,441.5 | 2,302.0 | 1.50× faster |
| squeeze | 1 × 3 | 229.5 | 153.5 | 1.50× faster |
| concatenate | 3 elements | 422.0 | 281.5 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,050.0 | 700.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,750.0 | 2,500.0 | 1.50× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 750.0 | 500.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 3,100.0 | 1.52× faster |
| flip | 3 elements | 347.5 | 229.0 | 1.52× faster |
| isnan | 1,024 elements | 359.0 | 236.5 | 1.52× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 820.0 | 540.0 | 1.52× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,240.0 | 3,450.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 2,500.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 2,500.0 | 1.52× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 380.0 | 250.0 | 1.52× faster |
| random.rand | 1,024 elements | 3,853.5 | 2,533.0 | 1.52× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 830.0 | 545.0 | 1.52× faster |
| where(condition): 1d | 8 elements | 320.1 | 210.0 | 1.52× faster |
| float64 | scalar 3 | 123.5 | 81.0 | 1.52× faster |
| integer divmod | 1,024 elements, int64 | 1,928.3 | 1,264.7 | 1.52× faster |
| float64 | scalar 1,024 | 124.5 | 81.5 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,500.0 | 3,600.0 | 1.53× faster |
| operator.floordiv | 1,024 elements | 1,258.7 | 823.4 | 1.53× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 780.0 | 510.0 | 1.53× faster |
| atleast 1d | 3 elements | 249.5 | 163.0 | 1.53× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,530.0 | 4,915.0 | 1.53× faster |
| pow | 1,024 elements | 7,159.1 | 4,664.1 | 1.53× faster |
| Array method: reshape | 3 elements | 176.4 | 114.9 | 1.54× faster |
| operator.divmod | 1,024 elements | 1,961.1 | 1,277.3 | 1.54× faster |
| integer remainder | 1,024 elements, int64 | 1,633.4 | 1,062.7 | 1.54× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 650.0 | 1.54× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| isinf | 1,024 elements | 363.0 | 235.5 | 1.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,850.0 | 1,200.0 | 1.54× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,955.1 | 3,860.0 | 1.54× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 2,200.5 | 1.55× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 2,200.0 | 1.55× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 2,200.0 | 1.55× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,700.0 | 1,100.0 | 1.55× faster |
| flip | 1,024 elements | 352.5 | 228.0 | 1.55× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,550.0 | 1.55× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,830.0 | 2,465.0 | 1.55× faster |
| less | 1,024 elements | 425.8 | 273.9 | 1.55× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| Output reuse: add | 512 × 3, float64 | 700.0 | 450.0 | 1.56× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 840.0 | 540.0 | 1.56× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,970.0 | 3,830.0 | 1.56× faster |
| Output reuse: trunc | 512 × 3, float64 | 500.0 | 320.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,750.5 | 2,400.0 | 1.56× faster |
| iterable | 1,024 elements | 113.5 | 72.5 | 1.57× faster |
| Output reuse: isfinite | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| integer greater equal | 1,024 elements, int64 | 423.9 | 269.8 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 2,800.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,100.0 | 700.0 | 1.57× faster |
| empty | 3 elements | 137.7 | 87.5 | 1.57× faster |
| array | 3 elements | 237.8 | 151.1 | 1.57× faster |
| zeros | 3 elements | 141.7 | 90.0 | 1.57× faster |
| var | 1,024 elements | 5,514.0 | 3,502.0 | 1.57× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 980.0 | 620.0 | 1.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 950.0 | 600.0 | 1.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 950.0 | 600.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,750.0 | 3,000.0 | 1.58× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,330.0 | 840.0 | 1.58× faster |
| Array method: astype | 1,024 elements | 463.9 | 292.7 | 1.58× faster |
| Array protocol: unpickle | 3 int64 elements | 2,514.6 | 1,585.2 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,700.0 | 6,100.0 | 1.59× faster |
| iterable | 3 elements | 114.5 | 72.0 | 1.59× faster |
| Output reuse: multiply | 512 × 3, float64 | 700.0 | 440.0 | 1.59× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,480.1 | 4,700.1 | 1.59× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,101.0 | 7,600.0 | 1.59× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,050.5 | 6,300.0 | 1.60× faster |
| indices | 32 × 32 | 2,348.5 | 1,469.5 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,250.0 | 1.60× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 3,000.0 | 1.60× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,500.0 | 1.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 750.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 500.0 | 1.60× faster |
| Output reuse: log1p | 8 × 3, float64 | 400.0 | 250.0 | 1.60× faster |
| Output reuse: subtract | 512 × 3, float64 | 720.0 | 450.0 | 1.60× faster |
| power | 1,024 elements | 6,821.7 | 4,256.3 | 1.60× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,100.1 | 1,930.0 | 1.61× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,300.0 | 1.61× faster |
| Output reuse: arctan | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| integer less | 1,024 elements, int64 | 421.1 | 261.4 | 1.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,450.0 | 900.0 | 1.61× faster |
| round.decimals | 1,024 elements | 2,310.5 | 1,430.0 | 1.62× faster |
| Output reuse: abs | 512 × 3, float64 | 485.0 | 300.0 | 1.62× faster |
| integer operator.less equal | 1,024 elements, int64 | 444.2 | 274.7 | 1.62× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,750.5 | 1.62× faster |
| less equal | 1,024 elements | 443.5 | 273.9 | 1.62× faster |
| integer greater | 1,024 elements, int64 | 444.4 | 274.4 | 1.62× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,800.0 | 1.62× faster |
| Arguments: transpose axes | 512 × 3, float64 | 470.0 | 290.0 | 1.62× faster |
| floor divide | 1,024 elements | 4,889.5 | 3,016.6 | 1.62× faster |
| atleast 1d | 1,024 elements | 241.0 | 148.5 | 1.62× faster |
| integer less equal | 1,024 elements, int64 | 421.6 | 259.6 | 1.62× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,600.0 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| radians | 3 elements | 233.6 | 143.5 | 1.63× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 9,500.0 | 1.63× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,900.0 | 1.63× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.5 | 1,900.0 | 1.63× faster |
| equal | 1,024 elements | 448.5 | 274.8 | 1.63× faster |
| Array method: copy | 3 elements | 175.3 | 107.3 | 1.63× faster |
| greater | 1,024 elements | 426.6 | 261.1 | 1.63× faster |
| Output reuse: round | 512 × 3, float64 | 1,030.0 | 630.0 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 550.0 | 1.64× faster |
| Arguments: take clip | 512 × 3, float64 | 2,015.0 | 1,230.0 | 1.64× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,900.0 | 3,600.0 | 1.64× faster |
| integer equal | 1,024 elements, int64 | 428.8 | 261.6 | 1.64× faster |
| Output reuse: rint | 512 × 3, float64 | 500.0 | 305.0 | 1.64× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 755.0 | 460.0 | 1.64× faster |
| Arguments: transpose axes | 8 × 3, float64 | 460.0 | 280.0 | 1.64× faster |
| Output reuse: square | 512 × 3, float64 | 510.0 | 310.0 | 1.65× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,700.0 | 1.65× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 7,100.0 | 1.65× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,440.0 | 1,480.0 | 1.65× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,700.5 | 1.65× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,757.1 | 1,065.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 2,000.0 | 1.65× faster |
| Output reuse: log | 8 × 3, float64 | 380.0 | 230.0 | 1.65× faster |
| Output reuse: log2 | 8 × 3, float64 | 380.0 | 230.0 | 1.65× faster |
| around.decimals | 1,024 elements | 2,172.0 | 1,314.0 | 1.65× faster |
| Arguments: take clip | 8 × 3, float64 | 810.0 | 490.0 | 1.65× faster |
| Arguments: bincount weights | 8 elements | 430.0 | 260.0 | 1.65× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,650.5 | 1,600.0 | 1.66× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 6,700.0 | 1.66× faster |
| Arguments: astype dtype | 512 × 3, float64 | 630.0 | 380.0 | 1.66× faster |
| sin out | 8 elements | 340.0 | 205.0 | 1.66× faster |
| integer operator.greater equal | 1,024 elements, int64 | 443.1 | 267.1 | 1.66× faster |
| remainder | 1,024 elements | 4,936.0 | 2,975.0 | 1.66× faster |
| add | 3 elements | 262.0 | 157.7 | 1.66× faster |
| mod | 1,024 elements | 4,938.1 | 2,972.2 | 1.66× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,650.5 | 5,800.0 | 1.66× faster |
| pow | 3 elements | 278.9 | 167.5 | 1.67× faster |
| integer operator.less | 1,024 elements, int64 | 437.8 | 262.8 | 1.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,500.0 | 900.0 | 1.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,000.0 | 600.0 | 1.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,000.0 | 600.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 2,700.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: trunc | 8 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| Output reuse: square | 8 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| Output reuse: negative | 512 × 3, float64 | 500.0 | 300.0 | 1.67× faster |
| Output reuse: floor | 512 × 3, float64 | 500.0 | 300.0 | 1.67× faster |
| Output reuse: ceil | 512 × 3, float64 | 500.0 | 300.0 | 1.67× faster |
| Output reuse: signbit | 512 × 3, float64 | 450.0 | 270.0 | 1.67× faster |
| var | 3 elements | 4,919.5 | 2,941.5 | 1.67× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,350.0 | 2,600.0 | 1.67× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 385.0 | 230.0 | 1.67× faster |
| Array method: copy | 1,024 elements | 348.9 | 208.1 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 2,200.0 | 1.68× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 6,600.0 | 1.68× faster |
| bincount | 3 elements | 241.5 | 143.5 | 1.68× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,330.0 | 790.0 | 1.68× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,560.1 | 9,240.0 | 1.68× faster |
| log1p | 1,024 elements | 4,992.5 | 2,964.0 | 1.68× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.5 | 5,400.0 | 1.69× faster |
| Output reuse: log | 512 × 3, float64 | 5,290.1 | 3,135.0 | 1.69× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,970.0 | 4,130.0 | 1.69× faster |
| fmax | 1,024 elements | 452.5 | 268.0 | 1.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 2,250.0 | 1.69× faster |
| Array method: all | 1,024 elements | 829.7 | 490.9 | 1.69× faster |
| fmin | 1,024 elements | 455.5 | 269.5 | 1.69× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,370.0 | 810.0 | 1.69× faster |
| Array method: flatten | 3 elements | 191.8 | 113.4 | 1.69× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| Arguments: bincount weights | 512 elements | 1,000.0 | 590.0 | 1.69× faster |
| Output reuse: arcsin | 8 × 3, float64 | 390.0 | 230.0 | 1.70× faster |
| integer operator.equal | 1,024 elements, int64 | 451.3 | 266.1 | 1.70× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,550.0 | 1,500.0 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 850.0 | 500.0 | 1.70× faster |
| vecdot | 1,024 elements | 843.5 | 496.0 | 1.70× faster |
| prod | 1,024 elements | 2,325.5 | 1,366.5 | 1.70× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,400.0 | 1.70× faster |
| Output reuse: maximum | 512 × 3, float64 | 920.0 | 540.0 | 1.70× faster |
| mod | 3 elements | 277.8 | 162.9 | 1.71× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,900.0 | 5,800.0 | 1.71× faster |
| deg2rad | 3 elements | 232.5 | 136.2 | 1.71× faster |
| fabs | 3 elements | 239.0 | 140.0 | 1.71× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 470.0 | 275.0 | 1.71× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 3,100.0 | 1.71× faster |
| take | 1,024 elements | 1,358.5 | 794.0 | 1.71× faster |
| Output reuse: divide | 512 × 3, float64 | 770.0 | 450.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 2,800.0 | 1.71× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,800.0 | 1.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| greater equal | 1,024 elements | 446.7 | 260.5 | 1.71× faster |
| Array method: flatten | 1,024 elements | 341.7 | 199.0 | 1.72× faster |
| left shift | 1,024 elements | 527.5 | 307.0 | 1.72× faster |
| rad2deg | 3 elements | 249.4 | 145.1 | 1.72× faster |
| remainder | 3 elements | 281.7 | 163.7 | 1.72× faster |
| Output reuse: minimum | 512 × 3, float64 | 930.0 | 540.0 | 1.72× faster |
| fmin.different | 1,024 elements | 418.0 | 242.5 | 1.72× faster |
| where(condition): 2d | 8 × 2 | 500.0 | 290.0 | 1.72× faster |
| logical or | 1,024 elements | 770.0 | 446.4 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,450.0 | 2,000.0 | 1.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,900.0 | 1,100.0 | 1.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,800.5 | 2,200.0 | 1.73× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,590.0 | 920.0 | 1.73× faster |
| power | 3 elements | 289.9 | 167.6 | 1.73× faster |
| multiply | 3 elements | 276.9 | 160.0 | 1.73× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,250.0 | 1,300.0 | 1.73× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,300.0 | 7,100.5 | 1.73× faster |
| degrees | 3 elements | 237.6 | 136.9 | 1.74× faster |
| log2 | 1,024 elements | 3,643.0 | 2,089.0 | 1.74× faster |
| log | 1,024 elements | 3,653.0 | 2,092.0 | 1.75× faster |
| ndim | 3 elements | 160.0 | 91.5 | 1.75× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 2,400.0 | 1.75× faster |
| Output reuse: expm1 | 8 × 3, float64 | 385.0 | 220.0 | 1.75× faster |
| Output reuse: take | 8 × 3, float64 | 1,120.0 | 640.0 | 1.75× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,740.1 | 4,420.0 | 1.75× faster |
| arcsinh | 1,024 elements | 7,246.0 | 4,132.5 | 1.75× faster |
| fromiter | 3 elements | 428.5 | 244.0 | 1.76× faster |
| Output reuse: equal | 512 × 3, float64 | 615.0 | 350.0 | 1.76× faster |
| concatenate | 1,024 elements | 862.5 | 490.5 | 1.76× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 535.0 | 304.0 | 1.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,250.0 | 1.76× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 405.0 | 230.0 | 1.76× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,220.4 | 2,396.6 | 1.76× faster |
| trunc | 1,024 elements | 399.0 | 226.5 | 1.76× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 2,100.0 | 1.76× faster |
| Output reuse: exp | 8 × 3, float64 | 370.0 | 210.0 | 1.76× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 514.3 | 291.8 | 1.76× faster |
| not equal | 1,024 elements | 461.5 | 261.5 | 1.76× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,650.0 | 1,500.0 | 1.77× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 3,000.0 | 1.77× faster |
| Arguments: empty like shape | 8 × 3, float64 | 380.0 | 215.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| subtract | 3 elements | 271.1 | 153.1 | 1.77× faster |
| Output reuse: tan | 8 × 3, float64 | 390.0 | 220.0 | 1.77× faster |
| integer not equal | 1,024 elements, int64 | 466.5 | 262.3 | 1.78× faster |
| 2D vector component-wise multiplication | pre-existing rows | 286.4 | 160.7 | 1.78× faster |
| integer multiply | 1,024 elements, int64 | 635.3 | 356.1 | 1.78× faster |
| integer operator.greater | 1,024 elements, int64 | 469.9 | 263.2 | 1.79× faster |
| frombuffer.writable | 3 elements | 183.0 | 102.5 | 1.79× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,250.0 | 700.0 | 1.79× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,000.0 | 560.0 | 1.79× faster |
| Output reuse: less equal | 512 × 3, float64 | 625.0 | 350.0 | 1.79× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,020.0 | 1,130.0 | 1.79× faster |
| ndim | 1,024 elements | 161.0 | 90.0 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,900.0 | 1.79× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,590.0 | 3,120.0 | 1.79× faster |
| 3D vector component-wise multiplication | pre-existing rows | 288.3 | 160.9 | 1.79× faster |
| trunc | 3 elements | 244.0 | 136.0 | 1.79× faster |
| bitwise or | 1,024 elements | 521.0 | 289.6 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| in-place floor divide | 3 elements | 900.0 | 500.0 | 1.80× faster |
| in-place mod | 3 elements | 900.0 | 500.0 | 1.80× faster |
| signbit | 1,024 elements | 335.0 | 186.0 | 1.80× faster |
| logical and | 1,024 elements | 774.7 | 429.4 | 1.80× faster |
| Arguments: take wrap | 8 × 3, float64 | 830.0 | 460.0 | 1.80× faster |
| square | 1,024 elements | 392.5 | 217.5 | 1.80× faster |
| log | 3 elements | 244.0 | 135.0 | 1.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,350.0 | 1,300.0 | 1.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,350.5 | 1,300.0 | 1.81× faster |
| frombuffer.writable | 1,024 elements | 184.5 | 102.0 | 1.81× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,300.0 | 1.81× faster |
| bitwise and | 1,024 elements | 524.4 | 289.1 | 1.81× faster |
| isfinite | 1,024 elements | 368.0 | 202.5 | 1.82× faster |
| integer operator.subtract | 1,024 elements, int64 | 539.6 | 296.9 | 1.82× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,000.0 | 550.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 2,200.0 | 1.82× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 400.0 | 220.0 | 1.82× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 165.0 | 1.82× faster |
| Output reuse: concatenate | 8 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| integer subtract | 1,024 elements, int64 | 523.1 | 287.3 | 1.82× faster |
| sqrt out | 8 elements | 310.0 | 170.0 | 1.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 1,700.0 | 1.82× faster |
| Output reuse: negative | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: isinf | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: greater | 512 × 3, float64 | 620.0 | 340.0 | 1.82× faster |
| Output reuse: log10 | 8 × 3, float64 | 420.0 | 230.0 | 1.83× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 630.0 | 345.0 | 1.83× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 530.0 | 290.0 | 1.83× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 242.4 | 132.6 | 1.83× faster |
| Output reuse: less | 512 × 3, float64 | 640.0 | 350.0 | 1.83× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,300.0 | 1.83× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,250.0 | 5,600.0 | 1.83× faster |
| right shift | 1,024 elements | 609.5 | 332.7 | 1.83× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: clip | 512 × 3, float64 | 1,875.0 | 1,020.0 | 1.84× faster |
| operator.xor | 1,024 elements | 528.8 | 287.6 | 1.84× faster |
| operator.right shift | 1,024 elements | 592.8 | 322.2 | 1.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 650.0 | 1.85× faster |
| fmin | 3 elements | 271.5 | 147.0 | 1.85× faster |
| unique: return counts | 512 elements | 7,445.0 | 4,030.0 | 1.85× faster |
| integer operator.multiply | 1,024 elements, int64 | 660.4 | 357.4 | 1.85× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 6,600.0 | 1.85× faster |
| 2D vector addition | pre-existing rows | 287.0 | 155.2 | 1.85× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 11,100.1 | 6,000.0 | 1.85× faster |
| bitwise xor | 1,024 elements | 537.6 | 290.5 | 1.85× faster |
| fmax | 3 elements | 266.5 | 144.0 | 1.85× faster |
| 3D vector addition | pre-existing rows | 288.8 | 155.6 | 1.86× faster |
| floor divide | 3 elements | 274.6 | 147.9 | 1.86× faster |
| Output reuse: tan | 512 × 3, float64 | 5,830.1 | 3,140.0 | 1.86× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,775.3 | 16,035.2 | 1.86× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 2,800.0 | 1.86× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 700.0 | 1.86× faster |
| Arguments: empty like shape | 512 × 3, float64 | 390.0 | 210.0 | 1.86× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 530.0 | 285.0 | 1.86× faster |
| arctan2 | 3 elements | 279.9 | 150.3 | 1.86× faster |
| rint | 1,024 elements | 387.5 | 208.0 | 1.86× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,100.0 | 2,200.5 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 2,200.0 | 1.86× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,100.0 | 2,200.0 | 1.86× faster |
| atleast 2d | 3 elements | 389.5 | 209.0 | 1.86× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,850.0 | 2,600.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,500.5 | 1.87× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,400.0 | 6,100.0 | 1.87× faster |
| operator.left shift | 1,024 elements | 573.5 | 306.4 | 1.87× faster |
| Output reuse: fmin | 512 × 3, float64 | 880.0 | 470.0 | 1.87× faster |
| copysign | 3 elements | 258.5 | 138.0 | 1.87× faster |
| arcsinh | 3 elements | 267.0 | 142.5 | 1.87× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,250.0 | 2,800.0 | 1.88× faster |
| Output reuse: sqrt | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: sinh | 8 × 3, float64 | 450.0 | 240.0 | 1.88× faster |
| Output reuse: floor | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: rint | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: signbit | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: invert | 8 × 3, int64 | 300.0 | 160.0 | 1.88× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,500.5 | 5,600.0 | 1.88× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12,100.0 | 6,450.5 | 1.88× faster |
| integer minimum | 1,024 elements, int64 | 480.8 | 256.2 | 1.88× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,700.0 | 1.88× faster |
| Output reuse: sign | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| sinh | 3 elements | 252.0 | 133.5 | 1.89× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,000.0 | 4,230.0 | 1.89× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 2,800.0 | 1.89× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 530.0 | 280.0 | 1.89× faster |
| exp | 1,024 elements | 3,199.5 | 1,689.0 | 1.89× faster |
| 2D vector subtraction | pre-existing rows | 304.1 | 160.5 | 1.89× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,000.0 | 5,800.0 | 1.90× faster |
| square | 3 elements | 248.5 | 131.0 | 1.90× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,200.5 | 5,900.0 | 1.90× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,400.0 | 6,000.5 | 1.90× faster |
| Output reuse: cos | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| random.uniform | 1,024 elements | 4,845.0 | 2,548.5 | 1.90× faster |
| 3D vector subtraction | pre-existing rows | 307.6 | 161.3 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,350.5 | 2,800.0 | 1.91× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| Output reuse: vecdot | 8 × 3, float64 | 575.0 | 300.0 | 1.92× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,640.2 | 15,985.2 | 1.92× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 595.0 | 310.0 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: fmax | 512 × 3, float64 | 885.0 | 460.0 | 1.92× faster |
| bincount | 1,024 elements | 1,247.0 | 648.0 | 1.92× faster |
| ceil | 1,024 elements | 402.2 | 208.9 | 1.93× faster |
| rint | 3 elements | 233.0 | 121.0 | 1.93× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,600.0 | 5,500.0 | 1.93× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,400.0 | 2,800.0 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,350.0 | 700.0 | 1.93× faster |
| Output reuse: floor divide | 8 × 3, float64 | 540.0 | 280.0 | 1.93× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,200.5 | 5,800.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| Output reuse: invert | 512 × 3, int64 | 580.0 | 300.0 | 1.93× faster |
| integer operator.not equal | 1,024 elements, int64 | 510.9 | 264.2 | 1.93× faster |
| logical not | 1,024 elements | 691.7 | 357.6 | 1.93× faster |
| Output reuse: exp | 512 × 3, float64 | 4,880.0 | 2,520.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: abs | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: ceil | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: isfinite | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: isnan | 8 × 3, float64 | 310.1 | 160.0 | 1.94× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 640.0 | 330.1 | 1.94× faster |
| integer true divide | 1,024 elements, int64 | 1,304.5 | 672.4 | 1.94× faster |
| empty like | 3 elements | 210.5 | 108.5 | 1.94× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,300.0 | 5,300.0 | 1.94× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,300.0 | 5,300.0 | 1.94× faster |
| integer pow | 1,024 elements, int64 | 1,593.7 | 819.4 | 1.94× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,900.0 | 5,600.0 | 1.95× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 960.0 | 490.0 | 1.96× faster |
| Arguments: astype dtype | 8 × 3, float64 | 275.0 | 140.0 | 1.96× faster |
| integer power | 1,024 elements, int64 | 1,517.3 | 772.3 | 1.96× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,200.0 | 5,700.0 | 1.96× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,550.1 | 3,330.0 | 1.97× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,950.5 | 1,500.0 | 1.97× faster |
| Output reuse: greater equal | 512 × 3, float64 | 670.0 | 340.0 | 1.97× faster |
| true divide | 3 elements | 258.4 | 131.1 | 1.97× faster |
| log10 | 3 elements | 246.5 | 125.0 | 1.97× faster |
| diagonal | 1 × 3 | 525.5 | 266.0 | 1.98× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,325.0 | 670.0 | 1.98× faster |
| divide | 3 elements | 259.0 | 130.8 | 1.98× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,900.5 | 5,500.0 | 1.98× faster |
| floor | 1,024 elements | 413.6 | 208.6 | 1.98× faster |
| where(condition): 1d | 512 elements | 1,150.0 | 580.0 | 1.98× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 5,900.0 | 1.98× faster |
| Array method: max | 1,024 elements | 480.0 | 241.9 | 1.98× faster |
| integer divide | 1,024 elements, int64 | 1,267.1 | 638.1 | 1.99× faster |
| integer operator.power | 1,024 elements, int64 | 1,534.7 | 771.6 | 1.99× faster |
| log1p | 3 elements | 245.0 | 123.0 | 1.99× faster |
| integer add | 1,024 elements, int64 | 490.2 | 245.5 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 2,600.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 2,600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,400.0 | 5,700.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,350.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,350.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,100.0 | 1,550.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,150.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,300.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: tobytes order | 8 × 3, float64 | 310.0 | 155.0 | 2.00× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 640.0 | 320.0 | 2.00× faster |
| Output reuse: arccos | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: fabs | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| operator.divmod | 3 elements | 602.5 | 301.2 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.5 | 1,400.0 | 2.00× faster |
| diagonal | 32 × 32 | 533.0 | 266.0 | 2.00× faster |
| expm1 | 3 elements | 241.5 | 120.5 | 2.00× faster |
| interp.periodic | 1,024 elements | 24,842.2 | 12,374.6 | 2.01× faster |
| copy | 1,024 elements | 464.0 | 230.5 | 2.01× faster |
| ceil | 3 elements | 235.2 | 116.8 | 2.01× faster |
| arctan | 3 elements | 239.0 | 118.5 | 2.02× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,320.0 | 1,150.0 | 2.02× faster |
| linalg.norm | 1,024 elements | 1,220.1 | 604.6 | 2.02× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 369.5 | 183.0 | 2.02× faster |
| log2 | 3 elements | 238.5 | 118.0 | 2.02× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 32,405.3 | 16,030.2 | 2.02× faster |
| exp | 3 elements | 233.5 | 115.5 | 2.02× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 16,000.0 | 7,900.0 | 2.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,900.0 | 10,800.0 | 2.03× faster |
| Output reuse: not equal | 512 × 3, float64 | 690.0 | 340.0 | 2.03× faster |
| fmin.different | 3 elements | 236.5 | 116.5 | 2.03× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,500.0 | 5,650.0 | 2.04× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,850.0 | 1,400.0 | 2.04× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,850.0 | 1,400.0 | 2.04× faster |
| isscalar | 3 elements | 532.5 | 261.5 | 2.04× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,200.0 | 5,500.0 | 2.04× faster |
| Output reuse: remainder | 8 × 3, float64 | 530.0 | 260.0 | 2.04× faster |
| atleast 2d | 1,024 elements | 434.5 | 213.0 | 2.04× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,299.5 | 635.4 | 2.05× faster |
| integer pow | 3 elements, int64 | 259.8 | 126.9 | 2.05× faster |
| integer maximum | 1,024 elements, int64 | 491.7 | 240.1 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 2,000.0 | 2.05× faster |
| Output reuse: left shift | 512 × 3, int64 | 820.0 | 400.0 | 2.05× faster |
| arcsin | 3 elements | 248.5 | 121.0 | 2.05× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,100.0 | 5,400.5 | 2.06× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| logical or | 3 elements | 267.5 | 130.0 | 2.06× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,500.0 | 1,700.0 | 2.06× faster |
| normalize | 1,024 elements | 1,928.5 | 935.6 | 2.06× faster |
| isscalar | 1,024 elements | 532.0 | 258.0 | 2.06× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,500.5 | 2.07× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| Array method: astype | 3 elements | 234.6 | 113.5 | 2.07× faster |
| Output reuse: power | 512 × 3, float64 | 10,695.1 | 5,170.1 | 2.07× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,450.0 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,450.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| expm1 | 1,024 elements | 3,802.0 | 1,835.0 | 2.07× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,350.0 | 2.07× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,300.0 | 2.08× faster |
| right shift | 3 elements | 262.6 | 126.3 | 2.08× faster |
| arange | 3 elements | 323.2 | 155.3 | 2.08× faster |
| negative | 1,024 elements | 396.3 | 190.4 | 2.08× faster |
| signbit | 3 elements | 237.5 | 114.0 | 2.08× faster |
| integer divmod | 3 elements, int64 | 602.6 | 289.0 | 2.09× faster |
| minimum | 3 elements | 262.4 | 125.8 | 2.09× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,900.5 | 5,700.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,100.0 | 2.09× faster |
| absolute | 1,024 elements | 405.1 | 193.4 | 2.09× faster |
| Array protocol: pickle | 3 int64 elements | 4,085.1 | 1,949.3 | 2.10× faster |
| size | 3 elements | 197.0 | 94.0 | 2.10× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,070.0 | 510.0 | 2.10× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,200.0 | 2,000.0 | 2.10× faster |
| size | 1,024 elements | 198.5 | 94.5 | 2.10× faster |
| logical xor | 3 elements | 278.4 | 132.4 | 2.10× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,300.0 | 6,800.0 | 2.10× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,200.0 | 5,800.0 | 2.10× faster |
| isnan | 3 elements | 243.0 | 115.5 | 2.10× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,600.0 | 760.0 | 2.11× faster |
| column stack | 1,024 elements | 1,756.0 | 833.5 | 2.11× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,950.0 | 1,400.0 | 2.11× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,950.0 | 1,400.0 | 2.11× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 2,800.0 | 2.11× faster |
| in-place floor divide | 1,024 elements | 1,900.0 | 900.0 | 2.11× faster |
| Output reuse: take | 512 × 3, float64 | 2,090.0 | 990.0 | 2.11× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,100.0 | 6,200.0 | 2.11× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 930.0 | 440.0 | 2.11× faster |
| Output reuse: right shift | 8 × 3, int64 | 550.0 | 260.0 | 2.12× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,750.5 | 1,300.0 | 2.12× faster |
| tan | 1,024 elements | 4,427.3 | 2,089.9 | 2.12× faster |
| integer floor divide | 3 elements, int64 | 257.8 | 121.4 | 2.12× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,900.0 | 5,600.0 | 2.12× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 850.0 | 400.0 | 2.12× faster |
| maximum | 3 elements | 270.6 | 127.3 | 2.13× faster |
| Array method: min | 1,024 elements | 490.3 | 230.3 | 2.13× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,150.0 | 5,700.0 | 2.13× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| arcsin | 1,024 elements | 5,165.5 | 2,420.0 | 2.13× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,600.0 | 5,900.0 | 2.14× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,700.0 | 2,200.0 | 2.14× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 940.0 | 440.0 | 2.14× faster |
| floor | 3 elements | 247.2 | 115.7 | 2.14× faster |
| integer power | 3 elements, int64 | 258.5 | 120.8 | 2.14× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.5 | 1,400.0 | 2.14× faster |
| hypot | 3 elements | 269.1 | 125.5 | 2.14× faster |
| integer not equal | 3 elements, int64 | 270.1 | 125.9 | 2.15× faster |
| integer operator.add | 1,024 elements, int64 | 537.2 | 250.3 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,350.0 | 2.15× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,350.0 | 2.15× faster |
| left shift | 3 elements | 262.0 | 121.7 | 2.15× faster |
| bitwise xor | 3 elements | 262.1 | 121.7 | 2.15× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,400.0 | 650.0 | 2.15× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,900.0 | 3,200.0 | 2.16× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 410.0 | 190.0 | 2.16× faster |
| isinf | 3 elements | 246.0 | 114.0 | 2.16× faster |
| Output reuse: left shift | 8 × 3, int64 | 540.0 | 250.0 | 2.16× faster |
| abs | 1,024 elements | 405.0 | 187.3 | 2.16× faster |
| integer less | 3 elements, int64 | 274.0 | 126.6 | 2.16× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| squeeze | 1 × 16 × 64 | 234.0 | 108.0 | 2.17× faster |
| frombuffer | 1,024 elements | 221.0 | 102.0 | 2.17× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,010.3 | 15,205.1 | 2.17× faster |
| bitwise or | 3 elements | 265.7 | 122.3 | 2.17× faster |
| Output reuse: right shift | 512 × 3, int64 | 870.0 | 400.0 | 2.17× faster |
| frombuffer | 3 elements | 221.0 | 101.5 | 2.18× faster |
| integer greater | 3 elements, int64 | 260.4 | 119.3 | 2.18× faster |
| integer equal | 3 elements, int64 | 265.1 | 121.2 | 2.19× faster |
| copy | 3 elements | 311.5 | 142.0 | 2.19× faster |
| isfinite | 3 elements | 250.5 | 114.0 | 2.20× faster |
| integer less equal | 3 elements, int64 | 262.5 | 119.4 | 2.20× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,500.0 | 2.20× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,530.0 | 695.0 | 2.20× faster |
| less | 3 elements | 283.8 | 128.9 | 2.20× faster |
| integer greater equal | 3 elements, int64 | 262.5 | 119.2 | 2.20× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,850.0 | 2,200.0 | 2.20× faster |
| integer multiply | 3 elements, int64 | 257.6 | 116.8 | 2.21× faster |
| integer negative | 1,024 elements, int64 | 415.1 | 188.1 | 2.21× faster |
| Output reuse: hypot | 8 × 3, float64 | 530.0 | 240.0 | 2.21× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,050.5 | 5,900.0 | 2.21× faster |
| not equal | 3 elements | 264.6 | 119.6 | 2.21× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,400.0 | 2.21× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,040.1 | 4,980.0 | 2.22× faster |
| logical and | 3 elements | 281.1 | 126.6 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 450.0 | 2.22× faster |
| arccos | 3 elements | 240.7 | 108.3 | 2.22× faster |
| greater | 3 elements | 266.4 | 119.7 | 2.23× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,900.0 | 1,750.5 | 2.23× faster |
| integer minimum | 3 elements, int64 | 265.5 | 119.1 | 2.23× faster |
| tan | 3 elements | 239.8 | 107.5 | 2.23× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,900.0 | 1,300.0 | 2.23× faster |
| integer operator.negative | 1,024 elements, int64 | 416.1 | 186.3 | 2.23× faster |
| greater equal | 3 elements | 267.6 | 119.8 | 2.23× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,300.0 | 5,500.0 | 2.24× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,300.0 | 5,500.0 | 2.24× faster |
| sin | 3 elements | 240.4 | 107.4 | 2.24× faster |
| cos | 3 elements | 238.5 | 106.5 | 2.24× faster |
| integer remainder | 3 elements, int64 | 259.7 | 115.7 | 2.24× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,900.0 | 5,300.0 | 2.25× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,000.0 | 4,450.0 | 2.25× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,250.0 | 5,450.5 | 2.25× faster |
| Output reuse: expm1 | 512 × 3, float64 | 6,160.0 | 2,740.0 | 2.25× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,350.0 | 600.0 | 2.25× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| integer add | 3 elements, int64 | 259.2 | 115.1 | 2.25× faster |
| less equal | 3 elements | 288.4 | 127.9 | 2.25× faster |
| empty like | 1,024 elements | 237.5 | 105.0 | 2.26× faster |
| bitwise and | 3 elements | 277.7 | 122.7 | 2.26× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,000.0 | 5,300.0 | 2.26× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,200.5 | 9,800.0 | 2.27× faster |
| Output reuse: stack | 512 × 3, float64 | 4,780.0 | 2,110.0 | 2.27× faster |
| equal | 3 elements | 275.1 | 121.4 | 2.27× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 4,400.0 | 2.27× faster |
| 2D vector component-wise division | pre-existing rows | 296.5 | 130.4 | 2.27× faster |
| operator.left shift | 3 elements | 291.3 | 128.1 | 2.27× faster |
| 3D vector component-wise division | pre-existing rows | 282.9 | 124.3 | 2.28× faster |
| operator.xor | 3 elements | 292.5 | 128.2 | 2.28× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,215.1 | 970.0 | 2.28× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| in-place bitwise xor | 3 elements | 800.0 | 350.0 | 2.29× faster |
| in-place left shift | 3 elements | 800.0 | 350.0 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,600.5 | 4,200.0 | 2.29× faster |
| integer negative | 3 elements, int64 | 231.3 | 101.1 | 2.29× faster |
| integer subtract | 3 elements, int64 | 278.9 | 121.7 | 2.29× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,150.0 | 500.0 | 2.30× faster |
| Output reuse: cos | 512 × 3, float64 | 5,530.1 | 2,400.0 | 2.30× faster |
| positive | 3 elements | 246.4 | 106.9 | 2.30× faster |
| integer positive | 3 elements, int64 | 242.5 | 105.2 | 2.31× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,585.1 | 3,290.0 | 2.31× faster |
| Output reuse: power | 8 × 3, float64 | 600.0 | 260.0 | 2.31× faster |
| logical not | 3 elements | 247.2 | 107.1 | 2.31× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,700.0 | 4,200.0 | 2.31× faster |
| integer operator.remainder | 3 elements, int64 | 283.1 | 122.2 | 2.32× faster |
| invert | 3 elements | 232.1 | 100.0 | 2.32× faster |
| arccos | 1,024 elements | 4,428.2 | 1,906.5 | 2.32× faster |
| copysign | 1,024 elements | 715.0 | 307.0 | 2.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,400.0 | 600.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,400.0 | 600.0 | 2.33× faster |
| integer maximum | 3 elements, int64 | 257.8 | 110.3 | 2.34× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,100.0 | 470.0 | 2.34× faster |
| integer operator.less | 3 elements, int64 | 283.4 | 121.0 | 2.34× faster |
| integer abs | 3 elements, int64 | 237.2 | 101.2 | 2.34× faster |
| integer operator.power | 3 elements, int64 | 279.9 | 119.3 | 2.35× faster |
| bitwise not | 3 elements | 233.0 | 99.0 | 2.35× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,300.0 | 3,100.0 | 2.35× faster |
| bitwise invert | 3 elements | 232.3 | 98.6 | 2.36× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,150.5 | 6,000.0 | 2.36× faster |
| integer operator.greater equal | 3 elements, int64 | 283.5 | 120.0 | 2.36× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 1,900.0 | 2.37× faster |
| Output reuse: add | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| Output reuse: divide | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| Output reuse: minimum | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| log10 | 1,024 elements | 5,266.5 | 2,219.5 | 2.37× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,450.0 | 2,715.0 | 2.38× faster |
| integer operator.less equal | 3 elements, int64 | 285.9 | 120.1 | 2.38× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,300.0 | 2.38× faster |
| integer mod | 3 elements, int64 | 277.2 | 116.2 | 2.39× faster |
| integer operator.greater | 3 elements, int64 | 285.6 | 119.6 | 2.39× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,150.0 | 900.0 | 2.39× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,150.0 | 900.0 | 2.39× faster |
| integer operator.positive | 1,024 elements, int64 | 473.1 | 197.8 | 2.39× faster |
| Output reuse: subtract | 8 × 3, float64 | 455.0 | 190.0 | 2.39× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 750.0 | 2.40× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,320.0 | 550.0 | 2.40× faster |
| integer operator.bitwise or | 3 elements, int64 | 295.7 | 122.8 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,100.0 | 1,700.0 | 2.41× faster |
| integer absolute | 3 elements, int64 | 245.0 | 101.3 | 2.42× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,600.0 | 1,900.0 | 2.42× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 950.0 | 2.42× faster |
| Output reuse: multiply | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,100.0 | 8,300.0 | 2.42× faster |
| integer operator.bitwise and | 3 elements, int64 | 309.2 | 127.6 | 2.42× faster |
| integer operator.equal | 3 elements, int64 | 292.2 | 120.5 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 17,000.0 | 7,000.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 450.0 | 185.0 | 2.43× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 450.0 | 2.44× faster |
| operator.floordiv | 3 elements | 298.9 | 122.2 | 2.45× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,960.1 | 1,210.0 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,050.5 | 4,100.0 | 2.45× faster |
| sqrt | 3 elements | 234.4 | 95.6 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,080.0 | 440.0 | 2.45× faster |
| integer operator.not equal | 3 elements, int64 | 299.0 | 121.8 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,950.0 | 1,200.0 | 2.46× faster |
| absolute | 3 elements | 238.0 | 96.8 | 2.46× faster |
| 2D vector unary plus | pre-existing rows | 252.8 | 102.8 | 2.46× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| 3D vector unary plus | pre-existing rows | 256.5 | 104.2 | 2.46× faster |
| integer abs | 1,024 elements, int64 | 478.8 | 194.5 | 2.46× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,060.0 | 430.0 | 2.47× faster |
| bitwise invert | 1,024 elements | 490.2 | 198.5 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,200.0 | 1,700.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 850.0 | 2.47× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| Output reuse: fmax | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| integer operator.invert | 1,024 elements, int64 | 494.0 | 199.7 | 2.47× faster |
| vstack | 1,024 elements | 1,737.5 | 702.0 | 2.48× faster |
| sign | 3 elements | 251.3 | 101.4 | 2.48× faster |
| invert | 1,024 elements | 493.3 | 198.7 | 2.48× faster |
| Output reuse: round | 8 × 3, float64 | 770.0 | 310.0 | 2.48× faster |
| searchsorted | 1,024 elements | 9,236.1 | 3,716.5 | 2.49× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 460.0 | 185.0 | 2.49× faster |
| bool | scalar 1,024 | 183.0 | 73.5 | 2.49× faster |
| Array method: prod | 3 elements | 452.0 | 181.0 | 2.50× faster |
| 3D vector absolute value | pre-existing rows | 234.8 | 94.0 | 2.50× faster |
| repeat | 1,024 elements | 1,861.0 | 744.5 | 2.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 4,000.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,750.5 | 1,100.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,750.5 | 700.0 | 2.50× faster |
| integer operator.subtract | 3 elements, int64 | 303.1 | 121.2 | 2.50× faster |
| array equiv | 1,024 elements | 1,230.5 | 492.0 | 2.50× faster |
| bitwise not | 1,024 elements | 476.0 | 190.1 | 2.50× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,080.0 | 830.0 | 2.51× faster |
| bool | scalar 3 | 185.5 | 74.0 | 2.51× faster |
| result type | 1,024 elements | 172.0 | 68.6 | 2.51× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,205.0 | 480.0 | 2.51× faster |
| integer positive | 1,024 elements, int64 | 479.2 | 190.8 | 2.51× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 22,550.5 | 8,950.0 | 2.52× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,500.0 | 990.0 | 2.53× faster |
| 2D vector absolute value | pre-existing rows | 235.5 | 93.1 | 2.53× faster |
| integer operator.add | 3 elements, int64 | 292.0 | 115.4 | 2.53× faster |
| abs | 3 elements | 239.5 | 94.6 | 2.53× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,500.0 | 2.53× faster |
| unravel index | 1,024 elements | 1,781.5 | 702.5 | 2.54× faster |
| operator.right shift | 3 elements | 305.7 | 120.5 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,300.0 | 2.54× faster |
| integer operator.multiply | 3 elements, int64 | 295.7 | 116.4 | 2.54× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,450.0 | 4,900.0 | 2.54× faster |
| integer operator.positive | 3 elements, int64 | 251.4 | 98.8 | 2.54× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| negative | 3 elements | 248.1 | 97.2 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,700.0 | 3,800.0 | 2.55× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,635.0 | 640.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| Output reuse: maximum | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| integer operator.invert | 3 elements, int64 | 251.6 | 98.4 | 2.56× faster |
| shape | 1,024 elements | 182.5 | 71.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,600.0 | 4,900.0 | 2.57× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 700.0 | 2.57× faster |
| column stack | 3 elements | 1,176.5 | 457.5 | 2.57× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,100.0 | 4,700.0 | 2.57× faster |
| Arguments: tobytes order | 512 × 3, float64 | 850.1 | 330.0 | 2.58× faster |
| integer operator.negative | 3 elements, int64 | 255.4 | 99.1 | 2.58× faster |
| integer operator.absolute | 1,024 elements, int64 | 474.8 | 184.2 | 2.58× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,800.0 | 3,800.0 | 2.58× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| integer absolute | 1,024 elements, int64 | 480.4 | 185.4 | 2.59× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,200.0 | 4,700.0 | 2.60× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,220.0 | 470.0 | 2.60× faster |
| shape | 3 elements | 183.0 | 70.5 | 2.60× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 8,340.0 | 3,210.0 | 2.60× faster |
| Array method: max | 3 elements | 391.3 | 150.6 | 2.60× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,500.0 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,080.1 | 800.0 | 2.60× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,960.0 | 1,520.0 | 2.61× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 2,300.0 | 2.61× faster |
| Output reuse: fmin | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| Output reuse: copysign | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| Output reuse: less | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| array equal | 1,024 elements | 1,074.0 | 411.0 | 2.61× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| Output reuse: sum | 512 × 3, float64 | 4,710.1 | 1,800.0 | 2.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,050.0 | 400.0 | 2.62× faster |
| where(condition): 2d | 512 × 2 | 4,200.1 | 1,600.0 | 2.63× faster |
| unravel index | 3 elements | 512.0 | 194.5 | 2.63× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,800.0 | 4,100.0 | 2.63× faster |
| round.decimals | 3 elements | 1,625.0 | 615.0 | 2.64× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,850.0 | 700.0 | 2.64× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,850.0 | 700.0 | 2.64× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,650.0 | 1,000.0 | 2.65× faster |
| result type | 3 elements | 181.8 | 68.6 | 2.65× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 2,300.0 | 2.65× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,780.0 | 1,425.1 | 2.65× faster |
| nonzero | 3 elements | 435.5 | 163.5 | 2.66× faster |
| around.decimals | 3 elements | 1,665.0 | 624.5 | 2.67× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,200.0 | 4,200.0 | 2.67× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,200.0 | 4,200.0 | 2.67× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,800.0 | 1,800.0 | 2.67× faster |
| diag | 32 elements | 1,019.0 | 382.0 | 2.67× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,245.0 | 840.0 | 2.67× faster |
| sinh | 1,024 elements | 6,423.5 | 2,401.5 | 2.67× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,700.0 | 635.0 | 2.68× faster |
| Array method: min | 3 elements | 389.9 | 145.2 | 2.69× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 4,000.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| cos | 1,024 elements | 4,343.9 | 1,605.9 | 2.70× faster |
| 3D vector negation | pre-existing rows | 255.9 | 94.6 | 2.71× faster |
| Arguments: unique equal nan | 512 elements | 7,170.1 | 2,650.0 | 2.71× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,600.0 | 1,700.0 | 2.71× faster |
| Output reuse: equal | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 700.0 | 2.71× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,240.0 | 820.0 | 2.73× faster |
| Output reuse: positive | 512 × 3, float64 | 820.0 | 300.0 | 2.73× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,800.1 | 1,390.0 | 2.73× faster |
| sin out | 512 elements | 2,380.0 | 870.0 | 2.74× faster |
| Output reuse: greater equal | 8 × 3, float64 | 465.1 | 170.0 | 2.74× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,150.0 | 420.0 | 2.74× faster |
| Output reuse: sin | 512 × 3, float64 | 5,870.1 | 2,140.0 | 2.74× faster |
| 2D vector negation | pre-existing rows | 257.1 | 93.7 | 2.74× faster |
| reshape | 1,024 elements | 505.0 | 184.0 | 2.74× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,340.0 | 850.0 | 2.75× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,900.0 | 690.0 | 2.75× faster |
| integer operator.absolute | 3 elements, int64 | 265.0 | 96.2 | 2.75× faster |
| Array method: any | 3 elements | 744.0 | 269.5 | 2.76× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,905.1 | 690.0 | 2.76× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,700.0 | 1,700.0 | 2.76× faster |
| Output reuse: not equal | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| Output reuse: less equal | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| Output reuse: greater | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| full | 1,024 elements | 737.0 | 266.5 | 2.77× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 650.0 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,500.0 | 4,500.0 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,500.0 | 4,500.0 | 2.78× faster |
| stack | 1,024 elements | 1,803.2 | 648.9 | 2.78× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,170.0 | 420.0 | 2.79× faster |
| arctan2 | 1,024 elements | 8,855.9 | 3,171.0 | 2.79× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 810.1 | 290.0 | 2.79× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 850.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 850.0 | 2.82× faster |
| outer | 1,024 elements | 6,414.0 | 2,271.0 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,150.0 | 4,300.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| Arguments: index range | 512 × 3, float64 | 18,030.1 | 6,360.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,200.0 | 4,300.0 | 2.84× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,350.0 | 6,100.0 | 2.84× faster |
| sin | 1,024 elements | 4,059.1 | 1,426.6 | 2.85× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 287.5 | 101.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,200.0 | 420.0 | 2.86× faster |
| Output reuse: stack | 8 × 3, float64 | 1,705.0 | 595.0 | 2.87× faster |
| Output reuse: sinh | 512 × 3, float64 | 10,280.1 | 3,580.0 | 2.87× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,500.0 | 2,600.5 | 2.88× faster |
| vstack | 3 elements | 1,338.5 | 464.0 | 2.88× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,300.0 | 5,300.0 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| nanmin | 1,024 elements, finite/NaN | 1,779.0 | 615.5 | 2.89× faster |
| divmod | 3 elements | 576.4 | 199.0 | 2.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,100.0 | 2,100.0 | 2.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,100.0 | 2,100.0 | 2.90× faster |
| full like | 1,024 elements | 862.0 | 296.0 | 2.91× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,750.0 | 600.0 | 2.92× faster |
| Output reuse: std | 512 × 3, float64 | 14,960.1 | 5,125.1 | 2.92× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,500.0 | 5,300.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| intp | scalar 1,024 | 212.5 | 72.5 | 2.93× faster |
| int64 | scalar 3 | 215.5 | 73.5 | 2.93× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,350.0 | 800.0 | 2.94× faster |
| nonzero | 1,024 elements | 2,484.5 | 845.5 | 2.94× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,000.5 | 5,100.0 | 2.94× faster |
| transpose | 1 × 3 | 309.0 | 105.0 | 2.94× faster |
| diag | 3 elements | 770.0 | 261.5 | 2.94× faster |
| array equiv | 3 elements | 1,047.5 | 355.5 | 2.95× faster |
| eye | 2 × 2 | 773.5 | 262.5 | 2.95× faster |
| ones | 1,024 elements | 837.7 | 283.4 | 2.96× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,100.0 | 5,100.0 | 2.96× faster |
| transpose | 16 × 64 | 312.5 | 105.5 | 2.96× faster |
| intp | scalar 3 | 213.5 | 72.0 | 2.97× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,315.0 | 780.0 | 2.97× faster |
| int64 | scalar 1,024 | 215.5 | 72.5 | 2.97× faster |
| Arguments: interp period | 512 elements | 9,865.1 | 3,310.1 | 2.98× faster |
| all | 1,024 elements | 1,404.7 | 470.5 | 2.99× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| Arguments: reshape copy | 8 × 3, float64 | 870.0 | 290.0 | 3.00× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 421.6 | 139.8 | 3.02× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,650.5 | 2,200.0 | 3.02× faster |
| eye | 32 × 32 | 1,098.5 | 361.0 | 3.04× faster |
| nanmax | 1,024 elements, finite/NaN | 1,889.5 | 620.5 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,700.0 | 2,200.0 | 3.05× faster |
| flatnonzero | 1,024 elements | 2,799.5 | 913.0 | 3.07× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| array equal | 3 elements | 847.5 | 275.0 | 3.08× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,100.5 | 2,300.0 | 3.09× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,670.0 | 540.0 | 3.09× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,100.0 | 1,000.0 | 3.10× faster |
| Output reuse: clip | 8 × 3, float64 | 1,460.0 | 470.0 | 3.11× faster |
| random.randint | 1,024 elements | 8,777.1 | 2,819.5 | 3.11× faster |
| reshape | 3 elements | 523.5 | 167.5 | 3.13× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,200.0 | 2,300.0 | 3.13× faster |
| Array protocol: iter | 3 int64 elements | 499.5 | 159.2 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,400.0 | 4,900.0 | 3.14× faster |
| diff | 1,024 elements | 1,620.5 | 515.5 | 3.14× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| isneginf | 1,024 elements | 1,096.5 | 347.5 | 3.16× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,500.0 | 4,900.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,850.0 | 900.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.5 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.5 | 600.0 | 3.17× faster |
| squared distance | 1,024 elements | 1,336.4 | 421.4 | 3.17× faster |
| count nonzero | 3 elements | 251.0 | 79.0 | 3.18× faster |
| Arguments: std correction | 512 × 3, float64 | 14,965.1 | 4,710.0 | 3.18× faster |
| Array method: sum | 1,024 elements | 534.0 | 168.0 | 3.18× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,700.0 | 2,100.0 | 3.19× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,050.0 | 640.0 | 3.20× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,105.1 | 4,710.0 | 3.21× faster |
| random.rand | 3 elements | 402.5 | 125.5 | 3.21× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,100.0 | 4,700.0 | 3.21× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,050.0 | 3.22× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,100.0 | 2,200.0 | 3.23× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 650.0 | 3.23× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,050.0 | 3.24× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,950.5 | 600.0 | 3.25× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,300.0 | 4,700.0 | 3.26× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,500.0 | 2,300.0 | 3.26× faster |
| Array protocol: repr | 1,024 int64 elements | 17,815.1 | 5,451.6 | 3.27× faster |
| fliplr | 3 elements | 276.5 | 84.5 | 3.27× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,200.0 | 2,200.0 | 3.27× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,135.0 | 650.0 | 3.28× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,750.0 | 2,050.0 | 3.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,600.0 | 2,300.0 | 3.30× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,450.0 | 1,950.0 | 3.31× faster |
| fliplr | 1,024 elements | 278.0 | 84.0 | 3.31× faster |
| sort | 3 elements, non-monotonic | 575.0 | 173.5 | 3.31× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 1,900.0 | 3.32× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 630.0 | 190.0 | 3.32× faster |
| argmax | 1,024 elements | 1,051.0 | 316.0 | 3.33× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,650.5 | 2,300.0 | 3.33× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,230.0 | 670.0 | 3.33× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 1,050.5 | 3.33× faster |
| stack | 3 elements | 1,364.1 | 409.3 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,300.0 | 690.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.5 | 600.0 | 3.33× faster |
| Output reuse: mean | 512 × 3, float64 | 6,005.0 | 1,800.0 | 3.34× faster |
| positive | 1,024 elements | 671.7 | 200.7 | 3.35× faster |
| trace | 32 × 32 | 824.5 | 246.0 | 3.35× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,280.0 | 680.0 | 3.35× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,250.0 | 3.36× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,750.0 | 2,000.0 | 3.38× faster |
| cumprod | 1,024 elements | 4,441.6 | 1,315.1 | 3.38× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,450.5 | 2,200.0 | 3.39× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,050.0 | 900.0 | 3.39× faster |
| diff | 3 elements | 1,372.5 | 405.0 | 3.39× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| trace | 1 × 3 | 800.0 | 235.0 | 3.40× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,350.0 | 3.41× faster |
| Arguments: std ddof | 512 × 3, float64 | 16,055.1 | 4,710.0 | 3.41× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| linspace: dtype=float64 | 512 samples | 3,625.0 | 1,060.0 | 3.42× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,300.0 | 380.0 | 3.42× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,100.0 | 3.43× faster |
| Arguments: index range | 8 × 3, float64 | 1,580.0 | 460.1 | 3.43× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,140.0 | 330.0 | 3.45× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,300.0 | 3.46× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,300.0 | 3.46× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,600.0 | 1,900.0 | 3.47× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,100.0 | 3.48× faster |
| Array method: any | 1,024 elements | 933.5 | 268.5 | 3.48× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,000.0 | 1,150.5 | 3.48× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,150.0 | 900.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,890.0 | 540.0 | 3.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,800.0 | 800.0 | 3.50× faster |
| matmul | 3 elements | 495.4 | 141.3 | 3.51× faster |
| identity | 32 × 32 | 1,520.0 | 433.5 | 3.51× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.1 | 610.0 | 3.51× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.0 | 2,050.0 | 3.51× faster |
| broadcast arrays | 1,024 elements | 933.0 | 264.5 | 3.53× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,870.0 | 530.0 | 3.53× faster |
| ix  | 1,024 elements | 1,737.7 | 490.7 | 3.54× faster |
| vecdot | 3 elements | 406.0 | 114.5 | 3.55× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| broadcast arrays | 3 elements | 919.0 | 257.0 | 3.58× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| flatnonzero | 3 elements | 793.0 | 220.0 | 3.60× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,840.0 | 510.0 | 3.61× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,155.1 | 320.0 | 3.61× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,600.5 | 2,100.0 | 3.62× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,820.0 | 1,330.0 | 3.62× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| frombuffer.offset | 3 elements | 418.0 | 115.0 | 3.63× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 550.0 | 3.64× faster |
| frombuffer.offset | 1,024 elements | 418.5 | 114.5 | 3.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,400.0 | 1,200.0 | 3.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 552.6 | 150.4 | 3.67× faster |
| moveaxis | 16 × 64 | 2,026.5 | 549.5 | 3.69× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 581.8 | 157.4 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D vector addition | indexed row, tuple as left operand | 558.8 | 150.9 | 3.70× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 556.8 | 150.3 | 3.70× faster |
| linspace: dtype=int64 | 512 samples | 4,380.1 | 1,180.0 | 3.71× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,035.1 | 2,430.0 | 3.72× faster |
| 3D vector addition | indexed row, tuple as left operand | 569.0 | 152.5 | 3.73× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,205.0 | 590.0 | 3.74× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 566.9 | 151.6 | 3.74× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,245.0 | 600.0 | 3.74× faster |
| 2D vector addition | indexed row, tuple as right operand | 558.4 | 149.2 | 3.74× faster |
| Array method: sum | 3 elements | 393.4 | 105.0 | 3.75× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,750.0 | 1,000.0 | 3.75× faster |
| broadcast shapes | 1,024 elements | 888.5 | 236.5 | 3.76× faster |
| ones like | 1,024 elements | 1,043.0 | 277.5 | 3.76× faster |
| distance | 1,024 elements | 1,788.1 | 475.4 | 3.76× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 554.3 | 147.3 | 3.76× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,700.0 | 3.76× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.5 | 1,700.0 | 3.77× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 545.7 | 144.8 | 3.77× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 564.2 | 149.7 | 3.77× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 583.3 | 154.1 | 3.79× faster |
| moveaxis | 1 × 3 | 2,059.5 | 544.0 | 3.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,100.0 | 1,340.0 | 3.81× faster |
| Output reuse: argmax | 8 × 3, float64 | 800.0 | 210.0 | 3.81× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,210.1 | 580.0 | 3.81× faster |
| Array protocol: reversed | 1,024 int64 elements | 27,015.7 | 7,086.8 | 3.81× faster |
| meshgrid | two 32-element vectors | 7,825.6 | 2,052.0 | 3.81× faster |
| broadcast shapes | 3 elements | 898.5 | 235.0 | 3.82× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,180.1 | 830.0 | 3.83× faster |
| hstack | 1,024 elements | 1,409.0 | 367.7 | 3.83× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,380.0 | 360.0 | 3.83× faster |
| ix  | 3 elements | 1,790.6 | 467.0 | 3.83× faster |
| ravel multi index | 3 elements | 613.5 | 160.0 | 3.83× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,140.0 | 1,340.1 | 3.84× faster |
| Arguments: full like shape | 8 × 3, float64 | 960.0 | 250.0 | 3.84× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 650.0 | 3.85× faster |
| Output reuse: var | 512 × 3, float64 | 14,390.1 | 3,735.0 | 3.85× faster |
| Output reuse: argmin | 8 × 3, float64 | 810.0 | 210.0 | 3.86× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 581.7 | 150.6 | 3.86× faster |
| Arguments: searchsorted right | 512 elements | 850.0 | 220.0 | 3.86× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,975.0 | 1,545.0 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,400.0 | 3,200.0 | 3.88× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,860.0 | 480.0 | 3.88× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 599.9 | 154.8 | 3.88× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 566.3 | 146.1 | 3.88× faster |
| Array protocol: iter | 1,024 int64 elements | 28,547.7 | 7,347.3 | 3.89× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,500.0 | 900.5 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.5 | 900.0 | 3.89× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,950.0 | 500.0 | 3.90× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,950.5 | 500.0 | 3.90× faster |
| integer true divide | 3 elements, int64 | 560.4 | 143.5 | 3.91× faster |
| linspace: retstep=True | 512 samples | 3,410.0 | 870.1 | 3.92× faster |
| where | 3 elements | 523.7 | 133.6 | 3.92× faster |
| linspace: dtype=bool | 512 samples | 4,000.0 | 1,020.0 | 3.92× faster |
| integer divide | 3 elements, int64 | 546.6 | 139.2 | 3.93× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,600.0 | 3,200.0 | 3.94× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,970.0 | 500.0 | 3.94× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 598.2 | 151.4 | 3.95× faster |
| Output reuse: radians | 512 × 3, float64 | 1,780.0 | 450.0 | 3.96× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 950.0 | 240.0 | 3.96× faster |
| integer operator.matmul | 3 elements, int64 | 509.5 | 128.5 | 3.96× faster |
| deg2rad | 1,024 elements | 1,206.0 | 304.1 | 3.97× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,390.0 | 350.0 | 3.97× faster |
| 3D vector addition | indexed row, tuple as right operand | 590.2 | 148.6 | 3.97× faster |
| isposinf | 1,024 elements | 1,373.5 | 345.0 | 3.98× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,400.0 | 3,100.0 | 4.00× faster |
| Arguments: ones like shape | 8 × 3, float64 | 960.0 | 240.0 | 4.00× faster |
| identity | 2 × 2 | 1,216.0 | 303.5 | 4.01× faster |
| rollaxis | 16 × 64 | 497.5 | 124.0 | 4.01× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 476.8 | 118.3 | 4.03× faster |
| 2D vector subtraction | existing row, tuple as left operand | 477.8 | 118.2 | 4.04× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,800.0 | 3,150.0 | 4.06× faster |
| rollaxis | 1 × 3 | 504.5 | 124.0 | 4.07× faster |
| Output reuse: amax | 512 × 3, float64 | 8,655.1 | 2,120.0 | 4.08× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 900.0 | 220.0 | 4.09× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,110.0 | 1,000.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,810.0 | 440.0 | 4.11× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D vector addition | existing row, tuple as left operand | 484.7 | 117.1 | 4.14× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,485.2 | 7,360.1 | 4.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,700.0 | 650.0 | 4.15× faster |
| where | 1,024 elements | 1,168.7 | 281.1 | 4.16× faster |
| radians | 1,024 elements | 1,268.5 | 304.9 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,545.1 | 370.0 | 4.18× faster |
| take | 3 elements | 657.0 | 156.5 | 4.20× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 475.9 | 112.8 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 3D vector addition | existing row, tuple as left operand | 498.4 | 118.0 | 4.22× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,495.1 | 3,410.0 | 4.25× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,445.2 | 6,915.0 | 4.26× faster |
| Arguments: searchsorted right | 8 elements | 810.0 | 190.0 | 4.26× faster |
| Output reuse: prod | 512 × 3, float64 | 4,310.0 | 1,010.0 | 4.27× faster |
| Array method: all | 3 elements | 653.7 | 153.0 | 4.27× faster |
| integer operator.true divide | 3 elements, int64 | 605.1 | 141.6 | 4.27× faster |
| 2D vector subtraction | existing row, tuple as right operand | 488.3 | 114.0 | 4.28× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,300.0 | 1,000.0 | 4.30× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 492.3 | 114.4 | 4.30× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,595.1 | 600.0 | 4.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,375.1 | 1,700.0 | 4.34× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 500.4 | 115.1 | 4.35× faster |
| matmul | 1,024 elements | 969.7 | 221.8 | 4.37× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,925.1 | 440.0 | 4.38× faster |
| round | 1,024 elements | 920.3 | 210.0 | 4.38× faster |
| ptp | 1,024 elements | 1,634.0 | 372.5 | 4.39× faster |
| 3D vector subtraction | existing row, tuple as left operand | 501.2 | 114.0 | 4.40× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 472.7 | 107.4 | 4.40× faster |
| 2D vector addition | existing row, tuple as right operand | 490.7 | 111.3 | 4.41× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,750.5 | 850.0 | 4.41× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 502.3 | 113.7 | 4.42× faster |
| zeros like: dtype=bool | 8 elements | 840.0 | 190.0 | 4.42× faster |
| 3D vector subtraction | existing row, tuple as right operand | 496.0 | 111.9 | 4.43× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,950.2 | 6,305.0 | 4.43× faster |
| operator.matmul | 3 elements | 432.5 | 97.5 | 4.44× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,550.0 | 800.0 | 4.44× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,425.0 | 320.0 | 4.45× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,415.0 | 990.0 | 4.46× faster |
| Arguments: var correction | 512 × 3, float64 | 15,300.1 | 3,430.0 | 4.46× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,615.0 | 810.0 | 4.46× faster |
| expand dims | 3 elements | 1,181.0 | 264.0 | 4.47× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,110.0 | 695.0 | 4.47× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,705.1 | 380.0 | 4.49× faster |
| expand dims | 1,024 elements | 1,181.5 | 263.0 | 4.49× faster |
| Arguments: var ddof | 512 × 3, float64 | 15,420.1 | 3,430.0 | 4.50× faster |
| full like | 3 elements | 609.5 | 135.5 | 4.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| broadcast to | 3 elements | 1,560.0 | 345.5 | 4.52× faster |
| unique: return index | 512 elements | 8,860.1 | 1,960.0 | 4.52× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 503.4 | 111.1 | 4.53× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,675.3 | 6,285.0 | 4.56× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,790.0 | 390.0 | 4.59× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,300.0 | 500.0 | 4.60× faster |
| cumsum | 1,024 elements | 4,650.5 | 1,010.0 | 4.60× faster |
| full | 3 elements | 483.5 | 105.0 | 4.60× faster |
| 3D vector addition | existing row, tuple as right operand | 518.0 | 112.4 | 4.61× faster |
| around | 1,024 elements | 909.5 | 197.0 | 4.62× faster |
| broadcast to | 1,024 elements | 1,605.5 | 347.5 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| zeros like: dtype=bool | 512 elements | 880.0 | 190.0 | 4.63× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 519.7 | 112.1 | 4.64× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,740.0 | 1,020.0 | 4.65× faster |
| operator.matmul | 1,024 elements | 870.5 | 187.0 | 4.66× faster |
| zeros like: dtype=int | 8 elements | 840.1 | 180.0 | 4.67× faster |
| clip | 1,024 elements | 1,783.8 | 381.8 | 4.67× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,590.0 | 340.0 | 4.68× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,750.5 | 800.0 | 4.69× faster |
| degrees | 1,024 elements | 1,205.0 | 255.1 | 4.72× faster |
| array split | 1,024 elements | 4,376.5 | 925.0 | 4.73× faster |
| linspace: endpoint=False | 512 samples | 3,050.0 | 640.0 | 4.77× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 750.0 | 4.80× faster |
| argwhere | 1,024 elements | 3,578.8 | 744.3 | 4.81× faster |
| rad2deg | 1,024 elements | 1,273.3 | 263.0 | 4.84× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,520.1 | 520.1 | 4.85× faster |
| interp.unordered | 3 elements | 548.5 | 113.0 | 4.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| zeros like: dtype=float | 8 elements | 830.0 | 170.0 | 4.88× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,750.0 | 2,400.0 | 4.90× faster |
| array | 1,024 elements | 19,484.1 | 3,945.9 | 4.94× faster |
| array split | 3 elements | 3,810.0 | 770.0 | 4.95× faster |
| interp | 3 elements | 553.0 | 111.5 | 4.96× faster |
| meshgrid | two 3-element vectors | 7,101.0 | 1,426.5 | 4.98× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,545.0 | 510.0 | 4.99× faster |
| zeros like: dtype=float | 512 elements | 1,000.0 | 200.0 | 5.00× faster |
| split | 1,024 elements | 4,928.0 | 982.0 | 5.02× faster |
| unique with inverse indices | 512 elements, int64, reversed | 12,050.0 | 2,400.0 | 5.02× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,525.0 | 500.0 | 5.05× faster |
| inner | 1,024 elements | 898.0 | 177.0 | 5.07× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,930.0 | 380.0 | 5.08× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 5,000.1 | 980.0 | 5.10× faster |
| Array method: mean | 1,024 elements | 1,697.5 | 332.0 | 5.11× faster |
| repeat | 3 elements | 674.5 | 131.5 | 5.13× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,575.0 | 500.0 | 5.15× faster |
| squared length | 1,024 elements | 842.6 | 163.4 | 5.16× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,355.0 | 650.0 | 5.16× faster |
| split | 3 elements | 4,443.0 | 860.0 | 5.17× faster |
| 2D vector dot product | pre-existing rows | 379.6 | 73.4 | 5.17× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,810.0 | 930.0 | 5.17× faster |
| zeros like: dtype=int | 512 elements | 1,010.0 | 195.0 | 5.18× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,905.0 | 1,330.0 | 5.19× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,040.0 | 200.0 | 5.20× faster |
| dot | 1,024 elements | 812.7 | 156.2 | 5.20× faster |
| 3D vector dot product | pre-existing rows | 387.1 | 74.0 | 5.23× faster |
| std | 1,024 elements | 5,910.0 | 1,128.5 | 5.24× faster |
| inner | 3 elements | 474.0 | 90.5 | 5.24× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,100.0 | 210.0 | 5.24× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,010.0 | 190.0 | 5.32× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,570.0 | 1,800.0 | 5.32× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,610.1 | 490.0 | 5.33× faster |
| amax | 1,024 elements | 1,098.6 | 204.7 | 5.37× faster |
| Array method: mean | 3 elements | 1,468.0 | 272.5 | 5.39× faster |
| linalg.det | 32 × 32 | 6,359.5 | 1,179.7 | 5.39× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,190.0 | 590.0 | 5.41× faster |
| dot | 3 elements | 395.2 | 73.0 | 5.41× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,300.0 | 240.0 | 5.42× faster |
| amin | 1,024 elements | 1,101.8 | 203.1 | 5.42× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D vector cross product | pre-existing rows | 398.5 | 72.7 | 5.48× faster |
| determinant | 32 × 32 | 6,491.9 | 1,181.8 | 5.49× faster |
| hstack | 3 elements | 941.5 | 169.5 | 5.55× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,780.1 | 500.0 | 5.56× faster |
| Output reuse: amax | 8 × 3, float64 | 1,405.0 | 250.0 | 5.62× faster |
| Output reuse: isneginf | 8 × 3, float64 | 900.1 | 160.0 | 5.63× faster |
| squared length | 3 elements | 410.6 | 72.8 | 5.64× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,920.0 | 340.0 | 5.65× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,925.0 | 340.0 | 5.66× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,025.1 | 180.0 | 5.69× faster |
| Output reuse: amin | 512 × 3, float64 | 8,500.1 | 1,490.0 | 5.70× faster |
| Output reuse: prod | 8 × 3, float64 | 1,280.0 | 220.0 | 5.82× faster |
| Output reuse: sum | 8 × 3, float64 | 1,340.0 | 230.0 | 5.83× faster |
| isclose | 1,024 elements | 10,254.6 | 1,749.0 | 5.86× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,745.1 | 1,320.0 | 5.87× faster |
| argmin | 1,024 elements | 1,071.0 | 182.0 | 5.88× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,475.1 | 1,780.0 | 5.88× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,240.1 | 1,730.1 | 5.92× faster |
| 2D vector squared length | pre-existing rows | 408.8 | 69.0 | 5.92× faster |
| ravel multi index | 1,024 elements | 3,732.0 | 628.0 | 5.94× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,230.1 | 1,720.0 | 5.95× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,235.1 | 2,880.0 | 5.98× faster |
| diagflat | 32 elements | 2,658.5 | 442.5 | 6.01× faster |
| Array protocol: contains | 1,024 int64 elements | 1,292.7 | 214.1 | 6.04× faster |
| Output reuse: amin | 8 × 3, float64 | 1,390.0 | 230.0 | 6.04× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,780.0 | 450.0 | 6.18× faster |
| 3D vector squared length | pre-existing rows | 435.8 | 70.5 | 6.18× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,950.0 | 475.0 | 6.21× faster |
| Output reuse: all | 8 × 3, float64 | 1,310.0 | 210.0 | 6.24× faster |
| Arguments: unique options | 512 elements | 18,120.1 | 2,890.1 | 6.27× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,430.1 | 2,280.0 | 6.33× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,830.0 | 440.1 | 6.43× faster |
| zeros like | 1,024 elements | 955.6 | 148.5 | 6.44× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,060.0 | 320.0 | 6.44× faster |
| argmax | 3 elements | 772.0 | 119.5 | 6.46× faster |
| ones | 3 elements | 599.7 | 92.2 | 6.50× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,655.2 | 3,895.0 | 6.59× faster |
| around | 3 elements | 765.0 | 116.0 | 6.59× faster |
| sum | 1,024 elements | 1,136.5 | 172.3 | 6.60× faster |
| random.uniform | 3 elements | 1,089.5 | 165.0 | 6.60× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,190.0 | 180.0 | 6.61× faster |
| argmin | 3 elements | 785.0 | 118.0 | 6.65× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 28,215.3 | 4,230.0 | 6.67× faster |
| linspace: dtype=int64 | 8 samples | 3,670.0 | 550.0 | 6.67× faster |
| Output reuse: any | 8 × 3, float64 | 1,405.0 | 210.0 | 6.69× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,340.0 | 200.0 | 6.70× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,495.0 | 820.0 | 6.70× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,140.0 | 170.0 | 6.71× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,280.0 | 190.0 | 6.74× faster |
| unique: return index | 8 elements | 2,965.0 | 440.0 | 6.74× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,890.0 | 280.0 | 6.75× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,130.0 | 165.0 | 6.85× faster |
| ones like | 3 elements | 777.5 | 112.5 | 6.91× faster |
| linspace | 1,024 elements | 3,545.8 | 512.2 | 6.92× faster |
| round | 3 elements | 692.1 | 98.7 | 7.01× faster |
| allclose | 1,024 elements | 11,580.1 | 1,642.0 | 7.05× faster |
| linspace: dtype=float64 | 8 samples | 3,250.0 | 460.0 | 7.07× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,800.0 | 1,800.0 | 7.11× faster |
| tile | 1,024 elements | 2,213.5 | 309.5 | 7.15× faster |
| searchsorted | 3 elements | 656.0 | 91.5 | 7.17× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| isneginf | 3 elements | 826.0 | 113.5 | 7.28× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,310.1 | 1,805.1 | 7.37× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,710.2 | 3,460.0 | 7.43× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,340.1 | 180.0 | 7.45× faster |
| diagflat | 3 elements | 2,449.5 | 329.0 | 7.45× faster |
| linspace: dtype=bool | 8 samples | 3,465.0 | 465.0 | 7.45× faster |
| ptp | 3 elements | 1,459.0 | 195.0 | 7.48× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,500.0 | 1,000.0 | 7.50× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,500.0 | 1,000.0 | 7.50× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,820.0 | 240.0 | 7.58× faster |
| zeros like | 3 elements | 749.3 | 98.7 | 7.59× faster |
| outer | 3 elements | 1,147.0 | 151.0 | 7.60× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,600.0 | 1,000.0 | 7.60× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,600.5 | 1,000.0 | 7.60× faster |
| linspace: endpoint=False | 8 samples | 2,600.0 | 340.0 | 7.65× faster |
| any | 3 elements | 1,283.0 | 167.0 | 7.68× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,700.0 | 1,650.0 | 7.70× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,955.2 | 3,630.0 | 7.70× faster |
| argsort | 3 elements, non-monotonic | 982.5 | 127.0 | 7.74× faster |
| linspace: retstep=True | 8 samples | 3,020.0 | 390.0 | 7.74× faster |
| interp.unordered | 1,024 elements | 42,126.3 | 5,430.5 | 7.76× faster |
| cumsum | 3 elements | 1,044.5 | 134.5 | 7.77× faster |
| prod | 3 elements | 1,001.5 | 127.0 | 7.89× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,100.0 | 900.0 | 7.89× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,100.0 | 900.0 | 7.89× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,440.2 | 3,475.0 | 7.90× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,820.0 | 230.0 | 7.91× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,945.3 | 3,645.0 | 7.94× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,200.0 | 900.0 | 8.00× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,045.2 | 3,490.0 | 8.04× faster |
| Arguments: interp period | 8 elements | 6,430.0 | 800.0 | 8.04× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,450.0 | 180.0 | 8.06× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,740.2 | 3,440.0 | 8.06× faster |
| cumprod | 3 elements | 971.7 | 118.4 | 8.21× faster |
| nansum | 1,024 elements, finite/NaN | 4,744.5 | 575.5 | 8.24× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,600.0 | 800.0 | 8.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,700.0 | 800.0 | 8.38× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,860.0 | 220.0 | 8.45× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 800.0 | 8.50× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,850.0 | 800.0 | 8.56× faster |
| amax | 3 elements | 985.6 | 114.9 | 8.58× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 850.0 | 8.59× faster |
| cross | 1,024 × 3 | 16,396.1 | 1,891.5 | 8.67× faster |
| mean | 1,024 elements | 1,978.0 | 226.0 | 8.75× faster |
| any | 1,024 elements | 1,448.5 | 164.5 | 8.81× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,860.0 | 210.0 | 8.86× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 800.0 | 8.88× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,100.0 | 800.0 | 8.88× faster |
| amin | 3 elements | 1,011.0 | 112.8 | 8.96× faster |
| isposinf | 3 elements | 1,012.0 | 112.5 | 9.00× faster |
| 2D vector squared distance | pre-existing rows | 665.1 | 73.5 | 9.05× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,300.0 | 800.0 | 9.12× faster |
| 3D vector squared distance | pre-existing rows | 665.2 | 72.8 | 9.14× faster |
| sum | 3 elements | 1,000.7 | 109.3 | 9.16× faster |
| squared distance | 3 elements | 665.7 | 72.4 | 9.19× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,960.0 | 210.0 | 9.33× faster |
| interp.periodic | 3 elements | 5,633.5 | 599.0 | 9.40× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,600.0 | 700.0 | 9.43× faster |
| fabs | 1,024 elements | 2,127.0 | 223.0 | 9.54× faster |
| indices | 2 × 2 | 1,793.5 | 186.5 | 9.62× faster |
| roll | 1,024 elements | 4,783.5 | 496.0 | 9.64× faster |
| Output reuse: any | 512 × 3, float64 | 5,230.1 | 540.0 | 9.69× faster |
| 2D vector length (norm) | pre-existing rows | 782.8 | 80.0 | 9.78× faster |
| 3D vector length (norm) | pre-existing rows | 775.4 | 79.0 | 9.82× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,470.1 | 250.0 | 9.88× faster |
| linalg.norm | 3 elements | 779.4 | 78.7 | 9.90× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,490.0 | 250.0 | 9.96× faster |
| clip | 3 elements | 1,459.7 | 146.4 | 9.97× faster |
| all | 3 elements | 1,207.1 | 121.0 | 9.98× faster |
| Output reuse: all | 512 × 3, float64 | 5,070.1 | 505.1 | 10.04× faster |
| 3D vector distance | pre-existing rows | 1,079.9 | 105.5 | 10.24× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 650.0 | 10.31× faster |
| 2D vector distance | pre-existing rows | 1,090.2 | 105.4 | 10.34× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,760.0 | 170.0 | 10.35× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 9,190.1 | 880.0 | 10.44× faster |
| distance | 3 elements | 1,096.6 | 104.7 | 10.47× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 600.0 | 10.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,300.5 | 600.0 | 10.50× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,400.0 | 700.0 | 10.57× faster |
| Output reuse: mean | 8 × 3, float64 | 2,440.0 | 230.0 | 10.61× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,895.6 | 1,867.5 | 10.65× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,500.0 | 700.0 | 10.71× faster |
| nansum | 3 elements, finite/NaN | 2,412.5 | 218.0 | 11.07× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,700.0 | 600.0 | 11.17× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 600.0 | 11.17× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,250.0 | 290.0 | 11.21× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,679.1 | 1,659.0 | 11.26× faster |
| mean | 3 elements | 1,811.5 | 158.0 | 11.47× faster |
| linalg.det | 3 × 3 | 1,551.5 | 131.5 | 11.80× faster |
| determinant | 3 × 3 | 1,627.7 | 137.7 | 11.82× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,130.0 | 180.0 | 11.83× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,790.0 | 220.0 | 12.68× faster |
| Output reuse: std | 8 × 3, float64 | 5,785.0 | 450.0 | 12.86× faster |
| Output reuse: var | 8 × 3, float64 | 5,490.1 | 425.0 | 12.92× faster |
| linspace | 3 elements | 2,744.1 | 211.4 | 12.98× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,925.3 | 2,210.0 | 13.09× faster |
| unique: return counts | 8 elements | 5,290.0 | 400.0 | 13.22× faster |
| normalize | 3 elements | 1,215.8 | 91.6 | 13.27× faster |
| random.randint | 3 elements | 2,735.5 | 203.5 | 13.44× faster |
| 3D vector normalization | pre-existing rows | 1,242.3 | 92.2 | 13.47× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,925.2 | 2,060.0 | 13.56× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 29,440.3 | 2,170.0 | 13.57× faster |
| 2D vector normalization | pre-existing rows | 1,250.9 | 92.1 | 13.58× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,895.3 | 2,110.0 | 13.69× faster |
| argwhere | 3 elements | 1,615.2 | 116.0 | 13.92× faster |
| Arguments: unique equal nan | 8 elements | 5,475.1 | 390.0 | 14.04× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,630.1 | 610.0 | 14.15× faster |
| roll | 3 elements | 4,469.0 | 308.0 | 14.51× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,090.1 | 620.0 | 14.66× faster |
| tile | 3 elements | 1,993.0 | 131.0 | 15.21× faster |
| nanmin | 3 elements, finite/NaN | 1,703.5 | 109.5 | 15.56× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,700.1 | 360.0 | 15.83× faster |
| nanmax | 3 elements, finite/NaN | 1,741.5 | 109.0 | 15.98× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,880.2 | 1,600.0 | 16.18× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,990.1 | 370.0 | 16.19× faster |
| Array protocol: contains | 3 int64 elements | 1,098.5 | 67.5 | 16.27× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 27,245.2 | 1,670.1 | 16.31× faster |
| Arguments: unique options | 8 elements | 9,645.1 | 580.0 | 16.63× faster |
| sum function: out | 512 × 4 × 3, float64 | 27,860.2 | 1,650.0 | 16.88× faster |
| Arguments: var correction | 8 × 3, float64 | 5,920.0 | 340.0 | 17.41× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 28,930.2 | 1,655.0 | 17.48× faster |
| Arguments: std correction | 8 × 3, float64 | 6,250.1 | 350.0 | 17.86× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,895.1 | 330.0 | 17.86× faster |
| Arguments: std dtype | 8 × 3, float64 | 6,190.1 | 340.0 | 18.21× faster |
| Output reuse: ptp | 512 × 3, float64 | 17,570.1 | 850.0 | 20.67× faster |
| unique | 3 elements | 5,000.0 | 229.3 | 21.81× faster |
| std | 3 elements | 5,140.0 | 218.5 | 23.52× faster |
| unique: axis=0, return index | 8 × 2 | 16,455.1 | 540.0 | 30.47× faster |
| unique: axis=0, return counts | 512 × 2 | 136,801.1 | 4,350.1 | 31.45× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 21,105.2 | 670.0 | 31.50× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,560.1 | 690.0 | 32.70× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 148,921.2 | 4,530.0 | 32.87× faster |
| isclose | 3 elements | 8,398.1 | 246.0 | 34.14× faster |
| unique: axis=0, return counts | 8 × 2 | 18,740.1 | 530.0 | 35.36× faster |
| unique: axis=0, return index | 512 × 2 | 140,406.1 | 3,910.1 | 35.91× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 188,886.3 | 5,100.0 | 37.04× faster |
| allclose | 3 elements | 9,651.6 | 146.5 | 65.88× faster |
| 3D vector cross product | pre-existing rows | 11,109.6 | 95.2 | 116.70× faster |
| cross | 3 elements | 11,358.6 | 94.4 | 120.32× faster |
| Array protocol: repr | 3 int64 elements | 13,697.1 | 111.9 | 122.40× faster |
| coplanar | 4 points | 13,456.1 | 51.5 | 261.28× faster |
| coplanar | 1,024 points | 702,556.6 | 977.0 | 719.10× faster |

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

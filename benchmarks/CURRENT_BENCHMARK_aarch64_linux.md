# nvarray full benchmark (aarch64, linux)

**2026-12-15 18:54 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1993/1997**
Median nvarray vs NumPy: **2.22× faster** · Average nvarray vs NumPy: **3.86× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 1,024 elements | 66.0 | 69.5 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 66.0 | 68.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 67.5 | 69.5 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 66.0 | 66.5 | 1.01× slower |
| Array method: tolist | 3 elements | 128.0 | 127.9 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 56.3 | 56.1 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 53.6 | 53.4 | 1.00× faster |
| Arguments: asarray copy | 8 × 3, float64 | 145.0 | 140.0 | 1.04× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,235.5 | 1,180.2 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 210.7 | 201.2 | 1.05× faster |
| Array method: tolist | 1,024 elements | 16,408.6 | 15,517.1 | 1.06× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 74,926.4 | 69,454.3 | 1.08× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,617.7 | 53,290.1 | 1.08× faster |
| Array protocol: reversed | 3 int64 elements | 278.2 | 255.7 | 1.09× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 88,879.1 | 80,752.0 | 1.10× faster |
| Array method: tobytes | 3 elements | 96.7 | 87.4 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,386.9 | 64,340.8 | 1.11× faster |
| Arguments: array copy | 512 × 3, float64 | 145.0 | 130.0 | 1.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,500.0 | 1.12× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,467.2 | 1,292.9 | 1.13× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,450.0 | 1.14× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Output reuse: sqrt | 512 × 3, float64 | 800.0 | 700.0 | 1.14× faster |
| Array method: transpose | 1,024 elements | 180.5 | 155.5 | 1.16× faster |
| interp | 1,024 elements | 3,265.5 | 2,794.0 | 1.17× faster |
| zeros | 1,024 elements | 199.6 | 170.4 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 237.0 | 201.5 | 1.18× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,950.0 | 2,500.0 | 1.18× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 146.0 | 123.5 | 1.18× faster |
| Array method: transpose | 3 elements | 185.5 | 156.0 | 1.19× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,035.1 | 10,785.1 | 1.21× faster |
| Arguments: fromiter count | 512 Python integers | 6,950.1 | 5,690.1 | 1.22× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 900.0 | 1.22× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.5 | 900.0 | 1.22× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,040.0 | 850.0 | 1.22× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 2,600.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 985.0 | 800.0 | 1.23× faster |
| Array method: prod | 1,024 elements | 1,658.5 | 1,344.0 | 1.23× faster |
| Output reuse: sign | 512 × 3, float64 | 970.1 | 780.0 | 1.24× faster |
| Array method: reshape | 1,024 elements | 167.3 | 134.1 | 1.25× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 800.0 | 1.25× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 7,750.0 | 1.25× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 2,600.0 | 1.27× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,240.1 | 10,425.1 | 1.27× faster |
| empty | 1,024 elements | 140.3 | 109.9 | 1.28× faster |
| Array method: ravel | 3 elements | 113.3 | 88.2 | 1.28× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| in-place power | 1,024 elements | 900.0 | 700.0 | 1.29× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 350.0 | 1.29× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,325.1 | 10,335.1 | 1.29× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,700.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 650.0 | 500.0 | 1.30× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 7,300.0 | 1.30× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 2,300.0 | 1.30× faster |
| Array method: ravel | 1,024 elements | 113.9 | 87.3 | 1.30× faster |
| nvarray | 3 elements | 128.7 | 98.5 | 1.31× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,050.0 | 800.0 | 1.31× faster |
| Output reuse: isinf | 512 × 3, float64 | 460.0 | 350.0 | 1.31× faster |
| integer remainder | 1,024 elements, int64 | 1,619.4 | 1,231.4 | 1.32× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 2,500.0 | 1.32× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 2,500.0 | 1.32× faster |
| integer mod | 1,024 elements, int64 | 1,624.1 | 1,230.0 | 1.32× faster |
| arange | 1,024 elements | 621.4 | 468.2 | 1.33× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,345.5 | 1,012.8 | 1.33× faster |
| subtract | 1,024 elements | 429.6 | 322.6 | 1.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 750.0 | 1.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 750.0 | 1.33× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,657.0 | 1,232.1 | 1.34× faster |
| true divide | 1,024 elements | 456.2 | 338.1 | 1.35× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,700.0 | 2,000.0 | 1.35× faster |
| sqrt | 1,024 elements | 584.3 | 432.1 | 1.35× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 850.0 | 1.35× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,470.0 | 5,520.1 | 1.35× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 880.0 | 650.0 | 1.35× faster |
| Output reuse: isfinite | 512 × 3, float64 | 420.0 | 310.0 | 1.35× faster |
| multiply | 1,024 elements | 435.0 | 321.0 | 1.36× faster |
| divide | 1,024 elements | 453.9 | 334.8 | 1.36× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 700.0 | 1.36× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 950.0 | 700.0 | 1.36× faster |
| hypot | 1,024 elements | 4,262.0 | 3,129.6 | 1.36× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,300.0 | 950.0 | 1.37× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 7,200.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 550.0 | 400.0 | 1.38× faster |
| minimum | 1,024 elements | 445.5 | 324.0 | 1.38× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.5 | 800.0 | 1.38× faster |
| fromiter | 1,024 elements | 13,677.7 | 9,925.1 | 1.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,000.0 | 7,250.5 | 1.38× faster |
| Output reuse: divmod | 8 × 3, float64 | 800.0 | 580.0 | 1.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,100.0 | 1.38× faster |
| sign | 1,024 elements | 715.9 | 518.0 | 1.38× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 650.0 | 1.38× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,250.0 | 900.0 | 1.39× faster |
| Output reuse: degrees | 8 × 3, float64 | 320.0 | 230.0 | 1.39× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 740.0 | 530.0 | 1.40× faster |
| Output reuse: square | 512 × 3, float64 | 475.0 | 340.0 | 1.40× faster |
| add | 1,024 elements | 449.9 | 321.8 | 1.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| Arguments: transpose axes | 512 × 3, float64 | 420.0 | 300.0 | 1.40× faster |
| unique | 1,024 elements | 8,665.3 | 6,186.7 | 1.40× faster |
| count nonzero | 1,024 elements | 510.0 | 363.0 | 1.40× faster |
| maximum | 1,024 elements | 455.9 | 324.1 | 1.41× faster |
| random.seed | seed value | 1,339.5 | 951.0 | 1.41× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 220.0 | 1.41× faster |
| concatenate | 3 elements | 379.0 | 268.5 | 1.41× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 290.0 | 1.41× faster |
| empty | 3 elements | 124.7 | 88.1 | 1.42× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| nvarray | 1,024 elements | 202.4 | 142.3 | 1.42× faster |
| zeros | 3 elements | 128.5 | 90.2 | 1.42× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.5 | 1.43× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,100.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| sqrt out | 512 elements | 500.0 | 350.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| Arguments: fromiter count | 8 Python integers | 600.0 | 420.0 | 1.43× faster |
| logical xor | 1,024 elements | 853.7 | 596.2 | 1.43× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 790.0 | 550.0 | 1.44× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 790.0 | 550.0 | 1.44× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 790.0 | 550.0 | 1.44× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 800.0 | 1.44× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,150.0 | 800.0 | 1.44× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,970.0 | 3,450.1 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 900.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 900.0 | 1.44× faster |
| arctan | 1,024 elements | 3,395.5 | 2,345.0 | 1.45× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 2,000.0 | 1.45× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 2,000.0 | 1.45× faster |
| Arguments: transpose axes | 8 × 3, float64 | 450.0 | 310.0 | 1.45× faster |
| atleast 1d | 1,024 elements | 203.5 | 139.5 | 1.46× faster |
| Arguments: astype dtype | 512 × 3, float64 | 570.0 | 390.0 | 1.46× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,575.0 | 2,440.0 | 1.47× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,500.0 | 1.47× faster |
| Output reuse: add | 512 × 3, float64 | 660.0 | 450.0 | 1.47× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 320.0 | 1.47× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 720.0 | 490.0 | 1.47× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 1,700.0 | 1.47× faster |
| remainder | 3 elements | 248.8 | 168.9 | 1.47× faster |
| where(condition): 1d | 8 elements | 310.0 | 210.0 | 1.48× faster |
| Output reuse: logical not | 8 × 3, float64 | 310.0 | 210.0 | 1.48× faster |
| Arguments: empty like shape | 8 × 3, float64 | 340.0 | 230.0 | 1.48× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,690.0 | 1,815.0 | 1.48× faster |
| flip | 1,024 elements | 345.0 | 232.5 | 1.48× faster |
| operator.floordiv | 1,024 elements | 1,283.8 | 864.8 | 1.48× faster |
| less equal | 1,024 elements | 407.7 | 273.3 | 1.49× faster |
| deg2rad | 3 elements | 212.3 | 141.9 | 1.50× faster |
| atleast 1d | 3 elements | 203.5 | 136.0 | 1.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,000.0 | 3,340.0 | 1.50× faster |
| greater | 1,024 elements | 400.1 | 266.8 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 750.0 | 500.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 390.0 | 260.0 | 1.50× faster |
| Arguments: bincount weights | 8 elements | 420.0 | 280.0 | 1.50× faster |
| integer floor divide | 1,024 elements, int64 | 1,230.8 | 820.2 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.5 | 700.0 | 1.50× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,793.4 | 1,861.1 | 1.50× faster |
| operator.divmod | 1,024 elements | 1,915.6 | 1,275.1 | 1.50× faster |
| radians | 3 elements | 214.5 | 142.7 | 1.50× faster |
| integer divmod | 1,024 elements, int64 | 1,898.3 | 1,257.5 | 1.51× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,930.0 | 1,940.0 | 1.51× faster |
| Output reuse: subtract | 512 × 3, float64 | 650.0 | 430.0 | 1.51× faster |
| squeeze | 1 × 3 | 230.0 | 152.0 | 1.51× faster |
| Array method: reshape | 3 elements | 175.6 | 115.9 | 1.52× faster |
| concatenate | 1,024 elements | 698.5 | 460.5 | 1.52× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,260.0 | 830.0 | 1.52× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,865.0 | 3,860.0 | 1.52× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,800.0 | 2,500.0 | 1.52× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 2,500.0 | 1.52× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 2,500.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 2,300.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 2,300.0 | 1.52× faster |
| integer less | 1,024 elements, int64 | 398.1 | 261.3 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| Output reuse: square | 8 × 3, float64 | 290.0 | 190.0 | 1.53× faster |
| integer equal | 1,024 elements, int64 | 395.7 | 259.2 | 1.53× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 850.0 | 1.53× faster |
| greater equal | 1,024 elements | 401.3 | 262.3 | 1.53× faster |
| Array method: copy | 3 elements | 171.9 | 112.3 | 1.53× faster |
| integer greater | 1,024 elements, int64 | 398.7 | 260.1 | 1.53× faster |
| float64 | scalar 3 | 123.5 | 80.5 | 1.53× faster |
| float64 | scalar 1,024 | 123.5 | 80.5 | 1.53× faster |
| mod | 3 elements | 258.3 | 168.3 | 1.53× faster |
| Output reuse: multiply | 512 × 3, float64 | 660.1 | 430.0 | 1.54× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,170.1 | 4,670.1 | 1.54× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,150.0 | 1,400.0 | 1.54× faster |
| Output reuse: round | 512 × 3, float64 | 960.0 | 625.0 | 1.54× faster |
| Arguments: take clip | 512 × 3, float64 | 1,890.0 | 1,230.0 | 1.54× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,890.1 | 3,830.1 | 1.54× faster |
| Output reuse: abs | 512 × 3, float64 | 500.0 | 325.1 | 1.54× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 3,050.0 | 1.54× faster |
| Array method: all | 1,024 elements | 779.0 | 505.2 | 1.54× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,240.1 | 1,450.1 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,200.0 | 1.55× faster |
| integer greater equal | 1,024 elements, int64 | 405.7 | 262.4 | 1.55× faster |
| power | 3 elements | 256.5 | 165.8 | 1.55× faster |
| equal | 1,024 elements | 401.1 | 259.1 | 1.55× faster |
| indices | 32 × 32 | 2,311.0 | 1,491.0 | 1.55× faster |
| divmod | 1,024 elements | 5,460.4 | 3,522.9 | 1.55× faster |
| array | 3 elements | 222.7 | 143.5 | 1.55× faster |
| random.rand | 1,024 elements | 4,066.6 | 2,619.5 | 1.55× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| integer less equal | 1,024 elements, int64 | 405.5 | 260.6 | 1.56× faster |
| add | 3 elements | 256.9 | 164.9 | 1.56× faster |
| less | 1,024 elements | 426.3 | 273.5 | 1.56× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 250.0 | 1.56× faster |
| isnan | 1,024 elements | 367.5 | 235.5 | 1.56× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,600.0 | 1.56× faster |
| Array method: copy | 1,024 elements | 324.1 | 207.1 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| isinf | 1,024 elements | 369.0 | 235.5 | 1.57× faster |
| iterable | 3 elements | 111.5 | 71.0 | 1.57× faster |
| multiply | 3 elements | 252.9 | 161.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| var | 1,024 elements | 5,561.1 | 3,536.0 | 1.57× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,260.1 | 800.0 | 1.58× faster |
| Output reuse: divide | 512 × 3, float64 | 720.0 | 455.0 | 1.58× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 600.0 | 1.58× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,750.5 | 3,000.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,650.0 | 2,300.0 | 1.59× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,080.1 | 4,460.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| pow | 3 elements | 263.6 | 165.8 | 1.59× faster |
| subtract | 3 elements | 244.0 | 153.4 | 1.59× faster |
| Array method: astype | 1,024 elements | 461.3 | 290.0 | 1.59× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 2,200.0 | 1.59× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,200.0 | 1.59× faster |
| floor divide | 1,024 elements | 5,074.7 | 3,182.6 | 1.59× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,250.5 | 5,800.0 | 1.59× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,260.0 | 790.0 | 1.59× faster |
| degrees | 3 elements | 216.0 | 135.4 | 1.60× faster |
| rad2deg | 3 elements | 227.6 | 142.6 | 1.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 9,200.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.5 | 500.0 | 1.60× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 7,550.0 | 1.60× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,600.0 | 6,600.0 | 1.61× faster |
| integer operator.greater | 1,024 elements, int64 | 418.7 | 260.7 | 1.61× faster |
| pow | 1,024 elements | 6,805.8 | 4,236.8 | 1.61× faster |
| Output reuse: log | 512 × 3, float64 | 5,285.1 | 3,290.0 | 1.61× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,800.0 | 6,100.0 | 1.61× faster |
| iterable | 1,024 elements | 112.5 | 70.0 | 1.61× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,290.1 | 3,290.0 | 1.61× faster |
| integer operator.less equal | 1,024 elements, int64 | 418.7 | 260.3 | 1.61× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,700.0 | 2,300.0 | 1.61× faster |
| Output reuse: log | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| Output reuse: log2 | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,900.0 | 1.61× faster |
| Output reuse: concatenate | 8 × 3, float64 | 580.0 | 360.0 | 1.61× faster |
| integer operator.greater equal | 1,024 elements, int64 | 420.1 | 260.6 | 1.61× faster |
| integer operator.equal | 1,024 elements, int64 | 418.5 | 259.4 | 1.61× faster |
| var | 3 elements | 4,779.6 | 2,952.5 | 1.62× faster |
| bitwise and | 1,024 elements | 470.0 | 290.1 | 1.62× faster |
| Arguments: bincount weights | 512 elements | 940.0 | 580.0 | 1.62× faster |
| power | 1,024 elements | 6,811.5 | 4,191.7 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,300.0 | 800.0 | 1.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 585.0 | 360.0 | 1.62× faster |
| Array method: flatten | 3 elements | 177.0 | 108.8 | 1.63× faster |
| integer subtract | 1,024 elements, int64 | 487.9 | 299.8 | 1.63× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 505.0 | 310.0 | 1.63× faster |
| Output reuse: exp | 8 × 3, float64 | 375.0 | 230.0 | 1.63× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,950.5 | 6,100.0 | 1.63× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 490.3 | 300.5 | 1.63× faster |
| Arguments: take clip | 8 × 3, float64 | 850.0 | 520.0 | 1.63× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,750.0 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 550.0 | 1.64× faster |
| flip | 3 elements | 386.5 | 236.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| square | 3 elements | 247.5 | 150.5 | 1.64× faster |
| not equal | 1,024 elements | 440.2 | 267.4 | 1.65× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,600.0 | 3,400.0 | 1.65× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,600.0 | 3,400.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 2,000.0 | 1.65× faster |
| bitwise or | 1,024 elements | 472.3 | 286.1 | 1.65× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,375.2 | 9,910.1 | 1.65× faster |
| Output reuse: arctan | 8 × 3, float64 | 380.1 | 230.0 | 1.65× faster |
| mod | 1,024 elements | 4,913.7 | 2,970.3 | 1.65× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,340.0 | 810.0 | 1.65× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,750.5 | 7,100.0 | 1.66× faster |
| Array method: flatten | 1,024 elements | 327.0 | 197.4 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,650.0 | 2,200.0 | 1.66× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,335.1 | 4,420.0 | 1.66× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 482.8 | 290.1 | 1.66× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,000.0 | 600.0 | 1.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,000.0 | 600.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 6,300.0 | 1.67× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| Output reuse: trunc | 8 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 300.0 | 1.67× faster |
| integer not equal | 1,024 elements, int64 | 458.8 | 275.2 | 1.67× faster |
| 3D vector subtraction | pre-existing rows | 267.4 | 160.2 | 1.67× faster |
| integer operator.less | 1,024 elements, int64 | 434.7 | 260.1 | 1.67× faster |
| 2D vector subtraction | pre-existing rows | 269.0 | 160.9 | 1.67× faster |
| left shift | 1,024 elements | 530.2 | 316.0 | 1.68× faster |
| log1p | 1,024 elements | 5,039.1 | 2,998.0 | 1.68× faster |
| fmax | 1,024 elements | 446.5 | 265.5 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 2,200.0 | 1.68× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 505.0 | 300.0 | 1.68× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,600.0 | 5,700.0 | 1.68× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 950.0 | 1.68× faster |
| Output reuse: maximum | 512 × 3, float64 | 860.0 | 510.0 | 1.69× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| fmin | 1,024 elements | 450.0 | 266.5 | 1.69× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 225.0 | 1.69× faster |
| Output reuse: minimum | 512 × 3, float64 | 870.0 | 515.0 | 1.69× faster |
| where(condition): 2d | 8 × 2 | 490.0 | 290.0 | 1.69× faster |
| floor divide | 3 elements | 247.7 | 146.5 | 1.69× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| Output reuse: negative | 512 × 3, float64 | 525.0 | 310.0 | 1.69× faster |
| Output reuse: arcsin | 8 × 3, float64 | 390.0 | 230.0 | 1.70× faster |
| Output reuse: logical not | 512 × 3, float64 | 950.0 | 560.0 | 1.70× faster |
| trunc | 1,024 elements | 382.0 | 225.0 | 1.70× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 900.0 | 530.0 | 1.70× faster |
| Output reuse: take | 8 × 3, float64 | 1,155.0 | 680.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 850.0 | 500.0 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 5,700.0 | 1.70× faster |
| Arguments: tobytes order | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| Output reuse: negative | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| Output reuse: isfinite | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| Output reuse: signbit | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| Output reuse: invert | 8 × 3, int64 | 290.0 | 170.0 | 1.71× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 3,100.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 600.0 | 350.0 | 1.71× faster |
| Output reuse: greater equal | 512 × 3, float64 | 600.0 | 350.0 | 1.71× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.5 | 2,800.0 | 1.71× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 480.1 | 280.0 | 1.71× faster |
| around.decimals | 1,024 elements | 2,165.0 | 1,261.5 | 1.72× faster |
| prod | 1,024 elements | 2,231.5 | 1,300.0 | 1.72× faster |
| operator.xor | 1,024 elements | 494.5 | 287.9 | 1.72× faster |
| vecdot | 1,024 elements | 842.5 | 490.5 | 1.72× faster |
| bitwise xor | 1,024 elements | 493.6 | 287.2 | 1.72× faster |
| round.decimals | 1,024 elements | 2,172.5 | 1,263.5 | 1.72× faster |
| integer multiply | 1,024 elements, int64 | 650.8 | 377.9 | 1.72× faster |
| Output reuse: rint | 512 × 3, float64 | 500.0 | 290.0 | 1.72× faster |
| 2D vector addition | pre-existing rows | 263.7 | 152.9 | 1.72× faster |
| log2 | 1,024 elements | 3,602.0 | 2,088.5 | 1.72× faster |
| Array protocol: unpickle | 3 int64 elements | 2,566.8 | 1,486.1 | 1.73× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,590.0 | 920.0 | 1.73× faster |
| take | 1,024 elements | 1,339.0 | 773.5 | 1.73× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,300.0 | 7,100.0 | 1.73× faster |
| operator.left shift | 1,024 elements | 531.0 | 306.5 | 1.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,600.0 | 1,500.0 | 1.73× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 400.0 | 230.0 | 1.74× faster |
| integer operator.subtract | 1,024 elements, int64 | 514.6 | 295.8 | 1.74× faster |
| Output reuse: less | 512 × 3, float64 | 610.0 | 350.0 | 1.74× faster |
| Output reuse: greater | 512 × 3, float64 | 610.0 | 350.0 | 1.74× faster |
| 2D vector component-wise multiplication | pre-existing rows | 264.6 | 151.8 | 1.74× faster |
| sin out | 8 elements | 340.0 | 195.0 | 1.74× faster |
| 3D vector addition | pre-existing rows | 265.5 | 152.2 | 1.74× faster |
| 3D vector component-wise multiplication | pre-existing rows | 266.9 | 153.0 | 1.74× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 410.0 | 235.0 | 1.74× faster |
| arcsinh | 1,024 elements | 6,998.1 | 4,010.0 | 1.75× faster |
| remainder | 1,024 elements | 5,132.0 | 2,939.5 | 1.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.5 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 800.0 | 1.75× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,450.0 | 1,400.0 | 1.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| right shift | 1,024 elements | 552.7 | 315.6 | 1.75× faster |
| Output reuse: tan | 512 × 3, float64 | 5,815.1 | 3,310.0 | 1.76× faster |
| Output reuse: floor | 8 × 3, float64 | 290.0 | 165.0 | 1.76× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.5 | 2,900.0 | 1.76× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,540.2 | 5,990.1 | 1.76× faster |
| bincount | 3 elements | 251.0 | 142.5 | 1.76× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 2,100.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 2,100.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 2,100.0 | 1.76× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,100.0 | 1.76× faster |
| Output reuse: clip | 512 × 3, float64 | 1,780.0 | 1,010.0 | 1.76× faster |
| sqrt out | 8 elements | 300.0 | 170.0 | 1.76× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: sqrt | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: sign | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 3,000.0 | 1.77× faster |
| integer operator.not equal | 1,024 elements, int64 | 459.2 | 259.9 | 1.77× faster |
| integer operator.multiply | 1,024 elements, int64 | 641.4 | 362.7 | 1.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| copysign | 3 elements | 257.0 | 145.0 | 1.77× faster |
| logical and | 1,024 elements | 792.7 | 446.5 | 1.78× faster |
| Arguments: take wrap | 8 × 3, float64 | 870.0 | 490.0 | 1.78× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 450.0 | 1.78× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 450.0 | 1.78× faster |
| frombuffer.writable | 1,024 elements | 184.0 | 103.5 | 1.78× faster |
| frombuffer.writable | 3 elements | 185.0 | 104.0 | 1.78× faster |
| log | 1,024 elements | 3,727.5 | 2,093.5 | 1.78× faster |
| Output reuse: rint | 8 × 3, float64 | 285.0 | 160.0 | 1.78× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 5,500.0 | 1.78× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 2,300.0 | 1.78× faster |
| fabs | 3 elements | 236.5 | 132.5 | 1.78× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| Arguments: empty like shape | 512 × 3, float64 | 375.0 | 210.0 | 1.79× faster |
| fmin.different | 1,024 elements | 418.0 | 234.0 | 1.79× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 430.0 | 240.0 | 1.79× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,500.0 | 5,300.0 | 1.79× faster |
| logical or | 1,024 elements | 749.7 | 418.2 | 1.79× faster |
| operator.right shift | 1,024 elements | 567.2 | 316.2 | 1.79× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 224.7 | 125.2 | 1.79× faster |
| fromiter | 3 elements | 429.0 | 238.5 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| Output reuse: equal | 512 × 3, float64 | 630.0 | 350.0 | 1.80× faster |
| Output reuse: less equal | 512 × 3, float64 | 630.1 | 350.0 | 1.80× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,100.0 | 5,600.0 | 1.80× faster |
| arctan2 | 3 elements | 255.1 | 141.4 | 1.80× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 2,050.0 | 1.80× faster |
| isfinite | 1,024 elements | 361.0 | 200.0 | 1.80× faster |
| fmin | 3 elements | 270.0 | 149.5 | 1.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,350.0 | 1,300.0 | 1.81× faster |
| signbit | 1,024 elements | 336.5 | 186.0 | 1.81× faster |
| Output reuse: cos | 8 × 3, float64 | 380.0 | 210.0 | 1.81× faster |
| Output reuse: tan | 8 × 3, float64 | 380.0 | 210.0 | 1.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,450.0 | 800.0 | 1.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,600.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 2,150.0 | 1.81× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,700.2 | 15,820.2 | 1.81× faster |
| ceil | 1,024 elements | 371.7 | 204.5 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 2,800.0 | 1.82× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 5,600.0 | 1.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 5,600.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.5 | 2,800.0 | 1.82× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.1 | 2,530.0 | 1.82× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,700.0 | 1.82× faster |
| Output reuse: fabs | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,504.0 | 2,467.7 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,150.0 | 1.83× faster |
| Output reuse: log10 | 8 × 3, float64 | 420.0 | 230.0 | 1.83× faster |
| integer divmod | 3 elements, int64 | 543.1 | 296.8 | 1.83× faster |
| floor | 1,024 elements | 370.2 | 202.3 | 1.83× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,050.0 | 1,120.0 | 1.83× faster |
| arcsin | 1,024 elements | 4,308.0 | 2,352.5 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| logical xor | 3 elements | 255.5 | 139.1 | 1.84× faster |
| Output reuse: vecdot | 8 × 3, float64 | 570.0 | 310.0 | 1.84× faster |
| minimum | 3 elements | 243.1 | 132.1 | 1.84× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,050.0 | 2,200.0 | 1.84× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,950.0 | 1,600.0 | 1.84× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 590.0 | 320.0 | 1.84× faster |
| Output reuse: isinf | 8 × 3, float64 | 295.0 | 160.0 | 1.84× faster |
| true divide | 3 elements | 235.5 | 127.6 | 1.85× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 650.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 2,000.0 | 1.85× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 270.0 | 1.85× faster |
| divide | 3 elements | 237.1 | 128.0 | 1.85× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,300.0 | 6,100.0 | 1.85× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,300.0 | 6,100.0 | 1.85× faster |
| integer maximum | 1,024 elements, int64 | 446.7 | 241.1 | 1.85× faster |
| fmax | 3 elements | 264.5 | 142.5 | 1.86× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.0 | 5,600.0 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 700.0 | 1.86× faster |
| Output reuse: arccos | 8 × 3, float64 | 390.0 | 210.0 | 1.86× faster |
| Output reuse: floor divide | 8 × 3, float64 | 520.0 | 280.0 | 1.86× faster |
| bincount | 1,024 elements | 1,249.0 | 672.5 | 1.86× faster |
| logical not | 1,024 elements | 681.3 | 365.6 | 1.86× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,100.0 | 2,200.0 | 1.86× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,220.1 | 3,335.1 | 1.87× faster |
| arcsinh | 3 elements | 269.5 | 144.5 | 1.87× faster |
| integer pow | 3 elements, int64 | 239.4 | 128.3 | 1.87× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,810.0 | 970.0 | 1.87× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,500.0 | 1.87× faster |
| Arguments: astype dtype | 8 × 3, float64 | 280.0 | 150.0 | 1.87× faster |
| Output reuse: fmax | 512 × 3, float64 | 860.0 | 460.0 | 1.87× faster |
| Output reuse: invert | 512 × 3, int64 | 580.0 | 310.0 | 1.87× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 160.1 | 1.87× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,750.0 | 2,000.0 | 1.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 1,600.0 | 1.88× faster |
| Output reuse: sinh | 8 × 3, float64 | 450.0 | 240.0 | 1.88× faster |
| Output reuse: ceil | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| array split | 1,024 elements | 4,462.6 | 2,375.5 | 1.88× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 620.0 | 330.0 | 1.88× faster |
| rint | 1,024 elements | 382.5 | 203.5 | 1.88× faster |
| operator.divmod | 3 elements | 568.2 | 302.1 | 1.88× faster |
| ndim | 1,024 elements | 159.0 | 84.5 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,500.0 | 6,100.0 | 1.89× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,600.0 | 6,150.0 | 1.89× faster |
| ndim | 3 elements | 158.5 | 84.0 | 1.89× faster |
| unique: return counts | 512 elements | 7,615.1 | 4,035.0 | 1.89× faster |
| sinh | 3 elements | 252.0 | 133.5 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,800.0 | 1.89× faster |
| Output reuse: left shift | 8 × 3, int64 | 510.0 | 270.0 | 1.89× faster |
| integer minimum | 1,024 elements, int64 | 457.2 | 242.0 | 1.89× faster |
| Output reuse: fmin | 512 × 3, float64 | 870.0 | 460.1 | 1.89× faster |
| exp | 1,024 elements | 3,146.5 | 1,663.5 | 1.89× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,600.0 | 5,600.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.5 | 2,800.0 | 1.89× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,000.0 | 5,800.0 | 1.90× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,950.0 | 6,300.0 | 1.90× faster |
| trunc | 3 elements | 248.5 | 131.0 | 1.90× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 2,000.0 | 1.90× faster |
| Output reuse: sin | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| arange | 3 elements | 268.8 | 141.4 | 1.90× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,600.0 | 6,100.0 | 1.90× faster |
| log1p | 3 elements | 245.5 | 129.0 | 1.90× faster |
| random.uniform | 1,024 elements | 5,037.1 | 2,644.5 | 1.90× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,565.2 | 16,020.2 | 1.91× faster |
| bitwise xor | 3 elements | 242.7 | 127.1 | 1.91× faster |
| integer less | 3 elements, int64 | 243.6 | 127.2 | 1.92× faster |
| empty like | 3 elements | 205.0 | 107.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,250.0 | 1.92× faster |
| rint | 3 elements | 233.5 | 121.5 | 1.92× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 7,900.5 | 1.92× faster |
| Output reuse: right shift | 512 × 3, int64 | 790.0 | 410.0 | 1.93× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,700.0 | 5,550.5 | 1.93× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 850.0 | 440.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| integer true divide | 1,024 elements, int64 | 1,252.1 | 647.2 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,250.0 | 5,800.0 | 1.94× faster |
| maximum | 3 elements | 243.2 | 125.3 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| Output reuse: not equal | 512 × 3, float64 | 680.0 | 350.0 | 1.94× faster |
| integer power | 1,024 elements, int64 | 1,557.2 | 800.8 | 1.94× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,900.0 | 5,600.0 | 1.95× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,100.0 | 5,700.5 | 1.95× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,300.0 | 5,800.0 | 1.95× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 585.0 | 1.95× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 860.0 | 440.0 | 1.95× faster |
| integer power | 3 elements, int64 | 238.6 | 122.0 | 1.96× faster |
| copy | 1,024 elements | 448.0 | 229.0 | 1.96× faster |
| integer pow | 1,024 elements, int64 | 1,557.0 | 795.1 | 1.96× faster |
| Output reuse: remainder | 8 × 3, float64 | 510.0 | 260.1 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 2,650.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 2,700.0 | 1.96× faster |
| log10 | 3 elements | 246.5 | 125.5 | 1.96× faster |
| ceil | 3 elements | 223.8 | 113.9 | 1.96× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,400.0 | 5,800.0 | 1.97× faster |
| atleast 2d | 1,024 elements | 382.5 | 194.5 | 1.97× faster |
| interp.periodic | 1,024 elements | 24,636.8 | 12,492.1 | 1.97× faster |
| square | 1,024 elements | 426.5 | 216.0 | 1.97× faster |
| hypot | 3 elements | 243.9 | 123.5 | 1.97× faster |
| logical and | 3 elements | 259.5 | 131.3 | 1.98× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 397.5 | 201.0 | 1.98× faster |
| integer floor divide | 3 elements, int64 | 250.5 | 126.6 | 1.98× faster |
| integer divide | 1,024 elements, int64 | 1,266.9 | 640.0 | 1.98× faster |
| sin | 3 elements | 217.9 | 110.0 | 1.98× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 5,600.0 | 1.98× faster |
| integer negative | 1,024 elements, int64 | 381.7 | 192.5 | 1.98× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,390.1 | 4,230.0 | 1.98× faster |
| integer not equal | 3 elements, int64 | 241.9 | 121.8 | 1.99× faster |
| Array method: astype | 3 elements | 227.0 | 114.2 | 1.99× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,135.2 | 15,590.2 | 2.00× faster |
| Array protocol: pickle | 3 int64 elements | 3,885.3 | 1,944.3 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 600.5 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,550.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 650.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 900.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Output reuse: left shift | 512 × 3, int64 | 800.0 | 400.0 | 2.00× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.5 | 6,200.0 | 2.00× faster |
| not equal | 3 elements | 245.2 | 122.4 | 2.00× faster |
| arcsin | 3 elements | 257.5 | 128.5 | 2.00× faster |
| integer operator.power | 1,024 elements, int64 | 1,596.2 | 796.5 | 2.00× faster |
| integer greater equal | 3 elements, int64 | 243.5 | 121.5 | 2.00× faster |
| integer equal | 3 elements, int64 | 241.5 | 120.5 | 2.00× faster |
| atleast 2d | 3 elements | 386.0 | 192.5 | 2.01× faster |
| expm1 | 1,024 elements | 3,846.5 | 1,918.0 | 2.01× faster |
| less | 3 elements | 249.8 | 124.4 | 2.01× faster |
| integer add | 3 elements, int64 | 243.7 | 121.2 | 2.01× faster |
| integer operator.power | 3 elements, int64 | 259.1 | 128.7 | 2.01× faster |
| bitwise and | 3 elements | 241.4 | 119.9 | 2.01× faster |
| abs | 1,024 elements | 375.4 | 186.1 | 2.02× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,500.5 | 5,700.0 | 2.02× faster |
| array split | 3 elements | 3,782.5 | 1,872.5 | 2.02× faster |
| floor | 3 elements | 227.0 | 112.3 | 2.02× faster |
| Output reuse: take | 512 × 3, float64 | 2,085.1 | 1,030.1 | 2.02× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,850.0 | 1,900.0 | 2.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,800.0 | 10,750.5 | 2.03× faster |
| integer operator.add | 1,024 elements, int64 | 509.4 | 251.1 | 2.03× faster |
| left shift | 3 elements | 244.7 | 120.4 | 2.03× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,900.0 | 5,850.0 | 2.03× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,950.5 | 1,450.0 | 2.03× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,850.0 | 1,400.0 | 2.04× faster |
| linalg.norm | 1,024 elements | 1,203.8 | 591.3 | 2.04× faster |
| integer greater | 3 elements, int64 | 241.8 | 118.7 | 2.04× faster |
| logical or | 3 elements | 261.3 | 128.2 | 2.04× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,050.5 | 5,900.0 | 2.04× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,310.0 | 640.1 | 2.05× faster |
| arctan | 3 elements | 240.5 | 117.5 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 2,100.0 | 2.05× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,335.0 | 1,140.0 | 2.05× faster |
| integer minimum | 3 elements, int64 | 240.0 | 117.1 | 2.05× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,300.0 | 6,000.0 | 2.05× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,100.0 | 5,900.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,900.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,900.0 | 2.05× faster |
| integer negative | 3 elements, int64 | 212.9 | 103.7 | 2.05× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,600.0 | 5,650.0 | 2.05× faster |
| less equal | 3 elements | 247.7 | 120.6 | 2.05× faster |
| equal | 3 elements | 247.1 | 120.3 | 2.05× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 31,260.3 | 15,210.1 | 2.06× faster |
| normalize | 1,024 elements | 1,878.0 | 912.9 | 2.06× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,050.0 | 510.0 | 2.06× faster |
| exp | 3 elements | 237.0 | 115.0 | 2.06× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,300.0 | 1,600.0 | 2.06× faster |
| bitwise or | 3 elements | 252.9 | 122.4 | 2.07× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| Array method: min | 1,024 elements | 479.6 | 232.0 | 2.07× faster |
| tan | 3 elements | 217.1 | 105.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| log | 3 elements | 241.5 | 116.5 | 2.07× faster |
| Array method: max | 1,024 elements | 490.3 | 236.1 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,300.0 | 2.08× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,620.0 | 780.0 | 2.08× faster |
| log2 | 3 elements | 243.0 | 117.0 | 2.08× faster |
| split | 1,024 elements | 5,013.1 | 2,410.0 | 2.08× faster |
| integer add | 1,024 elements, int64 | 495.3 | 238.1 | 2.08× faster |
| greater equal | 3 elements | 253.6 | 121.8 | 2.08× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| expm1 | 3 elements | 249.0 | 119.5 | 2.08× faster |
| integer positive | 3 elements, int64 | 216.5 | 103.8 | 2.09× faster |
| greater | 3 elements | 250.8 | 120.2 | 2.09× faster |
| cos | 3 elements | 217.7 | 104.3 | 2.09× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,327.4 | 635.7 | 2.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 2,200.0 | 2.09× faster |
| copy | 3 elements | 297.0 | 142.0 | 2.09× faster |
| signbit | 3 elements | 239.5 | 114.5 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,600.0 | 6,500.0 | 2.09× faster |
| arccos | 3 elements | 229.0 | 109.3 | 2.10× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 2,100.0 | 2.10× faster |
| Output reuse: power | 512 × 3, float64 | 10,120.1 | 4,830.0 | 2.10× faster |
| integer less equal | 3 elements, int64 | 254.9 | 121.5 | 2.10× faster |
| integer operator.equal | 3 elements, int64 | 264.3 | 125.8 | 2.10× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,400.0 | 5,900.0 | 2.10× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 5,800.0 | 2.10× faster |
| tan | 1,024 elements | 4,399.8 | 2,091.0 | 2.10× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,000.0 | 5,700.0 | 2.11× faster |
| integer maximum | 3 elements, int64 | 245.9 | 116.8 | 2.11× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 2,800.0 | 2.11× faster |
| integer remainder | 3 elements, int64 | 245.5 | 116.5 | 2.11× faster |
| diagonal | 1 × 3 | 524.0 | 248.5 | 2.11× faster |
| diagonal | 32 × 32 | 528.5 | 250.5 | 2.11× faster |
| integer mod | 3 elements, int64 | 245.9 | 116.3 | 2.11× faster |
| fmin.different | 3 elements | 239.0 | 113.0 | 2.12× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,750.0 | 1,300.0 | 2.12× faster |
| absolute | 1,024 elements | 398.7 | 188.3 | 2.12× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,800.0 | 5,100.0 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,700.0 | 2.12× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,060.1 | 500.0 | 2.12× faster |
| integer subtract | 3 elements, int64 | 245.4 | 115.7 | 2.12× faster |
| integer operator.negative | 1,024 elements, int64 | 400.7 | 188.9 | 2.12× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 850.0 | 400.0 | 2.12× faster |
| frombuffer | 1,024 elements | 219.5 | 103.0 | 2.13× faster |
| negative | 1,024 elements | 397.9 | 186.6 | 2.13× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D vector component-wise division | pre-existing rows | 279.8 | 131.1 | 2.13× faster |
| right shift | 3 elements | 255.5 | 119.6 | 2.14× faster |
| frombuffer | 3 elements | 219.0 | 102.5 | 2.14× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,800.0 | 5,050.0 | 2.14× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,840.1 | 2,730.0 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| Output reuse: stack | 512 × 3, float64 | 4,750.0 | 2,215.0 | 2.14× faster |
| isnan | 3 elements | 246.0 | 114.5 | 2.15× faster |
| Output reuse: multiply | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 650.0 | 2.15× faster |
| sign | 3 elements | 219.3 | 101.8 | 2.15× faster |
| 3D vector component-wise division | pre-existing rows | 271.1 | 125.7 | 2.16× faster |
| invert | 3 elements | 214.6 | 99.3 | 2.16× faster |
| isinf | 3 elements | 245.5 | 113.5 | 2.16× faster |
| column stack | 1,024 elements | 1,680.0 | 776.5 | 2.16× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,800.5 | 2.17× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| integer operator.greater | 3 elements, int64 | 262.6 | 120.9 | 2.17× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,500.0 | 690.0 | 2.17× faster |
| Output reuse: hypot | 8 × 3, float64 | 500.0 | 230.0 | 2.17× faster |
| bitwise invert | 3 elements | 213.3 | 98.1 | 2.17× faster |
| empty like | 1,024 elements | 230.5 | 106.0 | 2.17× faster |
| squeeze | 1 × 16 × 64 | 234.0 | 107.5 | 2.18× faster |
| Output reuse: cos | 512 × 3, float64 | 5,510.1 | 2,530.0 | 2.18× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,770.1 | 1,270.0 | 2.18× faster |
| positive | 3 elements | 223.9 | 102.6 | 2.18× faster |
| integer operator.greater equal | 3 elements, int64 | 263.3 | 120.6 | 2.18× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,580.1 | 3,470.0 | 2.18× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,000.0 | 3,200.0 | 2.19× faster |
| integer multiply | 3 elements, int64 | 254.1 | 116.1 | 2.19× faster |
| integer operator.less equal | 3 elements, int64 | 263.3 | 120.2 | 2.19× faster |
| integer operator.not equal | 3 elements, int64 | 264.7 | 120.8 | 2.19× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.5 | 1,300.0 | 2.19× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: add | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 950.0 | 2.21× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 420.0 | 190.0 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,850.0 | 4,450.5 | 2.21× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,400.0 | 2.21× faster |
| isscalar | 3 elements | 529.5 | 239.0 | 2.22× faster |
| isscalar | 1,024 elements | 529.0 | 238.5 | 2.22× faster |
| nanmin | 1,024 elements, finite/NaN | 1,801.5 | 810.5 | 2.22× faster |
| integer operator.bitwise and | 3 elements, int64 | 268.6 | 120.8 | 2.22× faster |
| isfinite | 3 elements | 253.5 | 114.0 | 2.22× faster |
| size | 1,024 elements | 199.5 | 89.5 | 2.23× faster |
| integer operator.less | 3 elements, int64 | 273.5 | 122.6 | 2.23× faster |
| bitwise not | 3 elements | 218.7 | 98.0 | 2.23× faster |
| size | 3 elements | 197.5 | 88.5 | 2.23× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 6,000.0 | 2.23× faster |
| integer absolute | 3 elements, int64 | 224.3 | 100.4 | 2.23× faster |
| integer operator.bitwise or | 3 elements, int64 | 269.8 | 120.6 | 2.24× faster |
| split | 3 elements | 4,346.5 | 1,941.0 | 2.24× faster |
| sqrt | 3 elements | 211.4 | 94.4 | 2.24× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,250.0 | 2.24× faster |
| operator.xor | 3 elements | 269.5 | 120.3 | 2.24× faster |
| integer abs | 3 elements, int64 | 214.6 | 95.7 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,900.0 | 4,400.0 | 2.25× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 5,200.0 | 2.25× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| in-place right shift | 3 elements | 900.0 | 400.0 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,900.5 | 4,400.0 | 2.25× faster |
| logical not | 3 elements | 226.0 | 100.4 | 2.25× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,440.0 | 2,860.0 | 2.25× faster |
| operator.right shift | 3 elements | 266.5 | 118.0 | 2.26× faster |
| integer abs | 1,024 elements, int64 | 442.2 | 195.6 | 2.26× faster |
| Output reuse: subtract | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Output reuse: fmax | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,450.0 | 5,500.0 | 2.26× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,200.0 | 9,800.5 | 2.27× faster |
| bitwise invert | 1,024 elements | 445.9 | 196.8 | 2.27× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,500.0 | 2.27× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,020.0 | 450.0 | 2.27× faster |
| operator.left shift | 3 elements | 270.7 | 119.4 | 2.27× faster |
| Output reuse: power | 8 × 3, float64 | 590.0 | 260.1 | 2.27× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,400.0 | 5,450.0 | 2.28× faster |
| integer positive | 1,024 elements, int64 | 432.3 | 189.9 | 2.28× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,710.1 | 3,380.0 | 2.28× faster |
| integer operator.add | 3 elements, int64 | 275.8 | 120.7 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| in-place left shift | 3 elements | 800.0 | 350.0 | 2.29× faster |
| Output reuse: maximum | 8 × 3, float64 | 435.0 | 190.0 | 2.29× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,600.0 | 5,500.0 | 2.29× faster |
| integer operator.remainder | 3 elements, int64 | 278.8 | 121.5 | 2.29× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,600.0 | 2,000.0 | 2.30× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,600.0 | 2,000.0 | 2.30× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 460.0 | 200.0 | 2.30× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 8,800.0 | 2.31× faster |
| negative | 3 elements | 217.3 | 94.1 | 2.31× faster |
| copysign | 1,024 elements | 703.0 | 304.0 | 2.31× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 950.0 | 2.32× faster |
| Output reuse: divide | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: minimum | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: fmin | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| integer operator.subtract | 3 elements, int64 | 284.2 | 122.7 | 2.32× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,050.5 | 5,200.5 | 2.32× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 4,300.0 | 2.33× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,035.1 | 4,740.1 | 2.33× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 600.0 | 2.33× faster |
| integer operator.multiply | 3 elements, int64 | 284.3 | 121.7 | 2.34× faster |
| bitwise not | 1,024 elements | 436.7 | 186.9 | 2.34× faster |
| integer operator.positive | 1,024 elements, int64 | 459.4 | 196.6 | 2.34× faster |
| 2D vector unary plus | pre-existing rows | 234.6 | 100.2 | 2.34× faster |
| 3D vector unary plus | pre-existing rows | 236.1 | 100.7 | 2.34× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,200.0 | 6,900.0 | 2.35× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 470.0 | 200.0 | 2.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,000.0 | 1,700.0 | 2.35× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,555.0 | 660.0 | 2.36× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| integer operator.positive | 3 elements, int64 | 244.0 | 103.5 | 2.36× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,040.0 | 440.0 | 2.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.5 | 1,100.0 | 2.36× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 1,900.0 | 2.37× faster |
| operator.floordiv | 3 elements | 283.2 | 119.5 | 2.37× faster |
| 2D vector absolute value | pre-existing rows | 217.7 | 91.8 | 2.37× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,560.0 | 1,500.1 | 2.37× faster |
| abs | 3 elements | 217.7 | 91.7 | 2.37× faster |
| invert | 1,024 elements | 445.9 | 187.4 | 2.38× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 1,050.0 | 2.38× faster |
| integer operator.negative | 3 elements, int64 | 234.8 | 98.5 | 2.38× faster |
| absolute | 3 elements | 218.6 | 91.7 | 2.38× faster |
| Output reuse: round | 8 × 3, float64 | 740.0 | 310.0 | 2.39× faster |
| arccos | 1,024 elements | 4,326.7 | 1,811.4 | 2.39× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,150.0 | 900.0 | 2.39× faster |
| Output reuse: copysign | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,200.0 | 500.0 | 2.40× faster |
| integer operator.invert | 3 elements, int64 | 231.9 | 96.6 | 2.40× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,000.0 | 7,900.0 | 2.41× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,300.0 | 540.0 | 2.41× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,050.0 | 435.0 | 2.41× faster |
| vstack | 1,024 elements | 1,589.0 | 658.0 | 2.41× faster |
| integer absolute | 1,024 elements, int64 | 453.6 | 187.1 | 2.42× faster |
| result type | 3 elements | 173.8 | 71.6 | 2.43× faster |
| searchsorted | 1,024 elements | 9,113.6 | 3,754.0 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| Arguments: sort descending | 512 × 3, float64 | 10,090.1 | 4,130.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,100.0 | 450.0 | 2.44× faster |
| Output reuse: less | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,450.0 | 1,000.0 | 2.45× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 760.0 | 310.0 | 2.45× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,035.0 | 830.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 3D vector absolute value | pre-existing rows | 227.4 | 92.4 | 2.46× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.5 | 1,300.0 | 2.46× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 450.0 | 2.47× faster |
| integer operator.invert | 1,024 elements, int64 | 455.8 | 184.7 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,200.0 | 1,700.0 | 2.47× faster |
| Arguments: tobytes order | 512 × 3, float64 | 840.0 | 340.0 | 2.47× faster |
| repeat | 1,024 elements | 1,857.0 | 749.0 | 2.48× faster |
| log10 | 1,024 elements | 5,419.1 | 2,177.0 | 2.49× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,250.0 | 1,300.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,750.0 | 1,100.0 | 2.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,250.0 | 900.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| Output reuse: less equal | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| result type | 1,024 elements | 173.3 | 69.1 | 2.51× faster |
| integer operator.absolute | 1,024 elements, int64 | 458.9 | 182.8 | 2.51× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,100.0 | 4,000.0 | 2.52× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,400.0 | 4,900.0 | 2.53× faster |
| Array method: prod | 3 elements | 442.0 | 174.5 | 2.53× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,460.0 | 970.0 | 2.54× faster |
| Array method: min | 3 elements | 371.8 | 146.6 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,600.0 | 4,950.0 | 2.55× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,680.0 | 660.0 | 2.55× faster |
| Arguments: reshape copy | 8 × 3, float64 | 790.0 | 310.0 | 2.55× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,950.5 | 1,550.0 | 2.55× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,200.0 | 4,000.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| integer operator.absolute | 3 elements, int64 | 241.5 | 94.5 | 2.56× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,150.0 | 840.0 | 2.56× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,050.0 | 800.0 | 2.56× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,570.0 | 1,390.0 | 2.57× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,050.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,300.0 | 4,000.0 | 2.58× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,060.0 | 800.0 | 2.58× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,970.0 | 1,540.0 | 2.58× faster |
| 2D vector negation | pre-existing rows | 236.3 | 91.6 | 2.58× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,400.5 | 4,800.0 | 2.58× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,190.0 | 460.0 | 2.59× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,850.5 | 3,800.0 | 2.59× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,365.1 | 910.0 | 2.60× faster |
| unravel index | 3 elements | 508.5 | 195.5 | 2.60× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,750.0 | 4,900.0 | 2.60× faster |
| Array method: max | 3 elements | 391.4 | 150.4 | 2.60× faster |
| Output reuse: sin | 512 × 3, float64 | 5,860.1 | 2,250.1 | 2.60× faster |
| Arguments: unique equal nan | 512 elements | 6,930.1 | 2,660.1 | 2.61× faster |
| diag | 32 elements | 958.0 | 367.5 | 2.61× faster |
| 3D vector negation | pre-existing rows | 240.5 | 92.2 | 2.61× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,350.0 | 900.0 | 2.61× faster |
| Output reuse: not equal | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| bool | scalar 3 | 185.5 | 71.0 | 2.61× faster |
| cos | 1,024 elements | 4,193.5 | 1,604.3 | 2.61× faster |
| unravel index | 1,024 elements | 1,795.0 | 686.5 | 2.61× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 650.0 | 2.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| where(condition): 2d | 512 × 2 | 4,160.0 | 1,590.1 | 2.62× faster |
| round.decimals | 3 elements | 1,581.5 | 604.0 | 2.62× faster |
| shape | 1,024 elements | 182.0 | 69.5 | 2.62× faster |
| Output reuse: stack | 8 × 3, float64 | 1,665.0 | 635.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| Output reuse: sum | 512 × 3, float64 | 4,760.1 | 1,810.0 | 2.63× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,050.0 | 2,300.0 | 2.63× faster |
| shape | 3 elements | 183.0 | 69.5 | 2.63× faster |
| column stack | 3 elements | 1,118.5 | 424.5 | 2.63× faster |
| bool | scalar 1,024 | 187.5 | 71.0 | 2.64× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,300.0 | 3,900.0 | 2.64× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,850.0 | 700.0 | 2.64× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,170.0 | 820.0 | 2.65× faster |
| Output reuse: equal | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| Output reuse: greater | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| Output reuse: greater equal | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| sinh | 1,024 elements | 6,436.6 | 2,429.5 | 2.65× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 4,000.0 | 2.65× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 4,000.0 | 2.65× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 2,300.0 | 2.65× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.1 | 690.0 | 2.65× faster |
| array equiv | 1,024 elements | 1,264.0 | 476.5 | 2.65× faster |
| around.decimals | 3 elements | 1,578.0 | 592.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 750.0 | 2.67× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,550.0 | 2,800.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| reshape | 1,024 elements | 502.5 | 185.5 | 2.71× faster |
| sin out | 512 elements | 2,360.0 | 870.0 | 2.71× faster |
| nonzero | 3 elements | 416.5 | 153.5 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| array equal | 1,024 elements | 1,069.5 | 393.0 | 2.72× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,750.1 | 3,580.0 | 2.72× faster |
| full | 1,024 elements | 727.5 | 266.0 | 2.73× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,650.0 | 1,700.0 | 2.74× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.0 | 950.0 | 2.74× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,160.0 | 420.0 | 2.76× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 650.0 | 2.77× faster |
| sin | 1,024 elements | 3,945.3 | 1,424.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| Arguments: index range | 512 × 3, float64 | 17,665.2 | 6,355.0 | 2.78× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,170.0 | 420.0 | 2.79× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,170.0 | 420.0 | 2.79× faster |
| arctan2 | 1,024 elements | 8,430.6 | 3,012.7 | 2.80× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,600.0 | 4,500.0 | 2.80× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,600.5 | 4,500.0 | 2.80× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 291.5 | 104.0 | 2.80× faster |
| nonzero | 1,024 elements | 2,283.5 | 811.5 | 2.81× faster |
| Output reuse: positive | 512 × 3, float64 | 875.1 | 310.0 | 2.82× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,700.0 | 2.82× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,620.0 | 1,990.0 | 2.82× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| vstack | 3 elements | 1,280.0 | 451.0 | 2.84× faster |
| Output reuse: std | 512 × 3, float64 | 14,730.1 | 5,160.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| count nonzero | 3 elements | 223.0 | 78.0 | 2.86× faster |
| diag | 3 elements | 750.5 | 262.5 | 2.86× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,200.0 | 5,300.5 | 2.87× faster |
| Arguments: interp period | 512 elements | 9,540.1 | 3,325.1 | 2.87× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,350.5 | 4,300.0 | 2.87× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 399.0 | 138.8 | 2.87× faster |
| Output reuse: clip | 8 × 3, float64 | 1,410.1 | 490.0 | 2.88× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,200.0 | 2,500.0 | 2.88× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,000.0 | 4,500.0 | 2.89× faster |
| Array method: any | 3 elements | 714.0 | 247.0 | 2.89× faster |
| all | 1,024 elements | 1,318.5 | 456.0 | 2.89× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 5,700.0 | 2.89× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,260.0 | 780.0 | 2.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,000.0 | 2.90× faster |
| divmod | 3 elements | 571.2 | 196.9 | 2.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,100.0 | 2,100.0 | 2.90× faster |
| full like | 1,024 elements | 862.0 | 296.5 | 2.91× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,600.0 | 550.0 | 2.91× faster |
| nanmax | 1,024 elements, finite/NaN | 1,784.0 | 612.5 | 2.91× faster |
| ones | 1,024 elements | 836.9 | 287.3 | 2.91× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,850.0 | 635.0 | 2.91× faster |
| eye | 32 × 32 | 993.5 | 341.0 | 2.91× faster |
| transpose | 16 × 64 | 310.5 | 106.5 | 2.92× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 600.0 | 2.92× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,140.0 | 730.0 | 2.93× faster |
| Array protocol: iter | 1,024 int64 elements | 21,468.7 | 7,303.5 | 2.94× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,050.5 | 5,100.0 | 2.95× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,500.0 | 5,250.5 | 2.95× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,200.0 | 2,100.0 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,500.0 | 2,200.0 | 2.95× faster |
| transpose | 1 × 3 | 315.5 | 106.5 | 2.96× faster |
| stack | 1,024 elements | 1,812.0 | 611.1 | 2.97× faster |
| Array protocol: iter | 3 int64 elements | 446.7 | 150.4 | 2.97× faster |
| eye | 2 × 2 | 742.5 | 248.5 | 2.99× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,850.0 | 5,300.0 | 2.99× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 800.5 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| Arguments: index range | 8 × 3, float64 | 1,450.0 | 480.0 | 3.02× faster |
| sort | 3 elements, non-monotonic | 556.0 | 183.5 | 3.03× faster |
| squared distance | 1,024 elements | 1,261.9 | 416.1 | 3.03× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,950.0 | 1,300.0 | 3.04× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.0 | 2,200.0 | 3.05× faster |
| intp | scalar 3 | 213.5 | 70.0 | 3.05× faster |
| flatnonzero | 1,024 elements | 2,633.0 | 863.0 | 3.05× faster |
| int64 | scalar 1,024 | 213.0 | 69.5 | 3.06× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,693.2 | 7,072.9 | 3.07× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 650.5 | 3.07× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| intp | scalar 1,024 | 214.0 | 69.5 | 3.08× faster |
| reshape | 3 elements | 521.0 | 169.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| array equiv | 3 elements | 1,044.5 | 337.5 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 2,100.0 | 3.10× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 1,000.0 | 3.10× faster |
| int64 | scalar 3 | 215.5 | 69.5 | 3.10× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,850.0 | 2,200.0 | 3.11× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,255.0 | 720.0 | 3.13× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 502.2 | 159.9 | 3.14× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.1 | 675.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,050.0 | 3.14× faster |
| diff | 1,024 elements | 1,598.5 | 507.5 | 3.15× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,500.0 | 4,900.0 | 3.16× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,925.2 | 4,715.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 491.5 | 155.1 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 2,300.0 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,300.0 | 3.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 850.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,000.0 | 2,200.0 | 3.18× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,100.0 | 3.18× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,035.2 | 4,725.1 | 3.18× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 605.0 | 190.0 | 3.18× faster |
| Array method: sum | 1,024 elements | 537.4 | 168.3 | 3.19× faster |
| isneginf | 1,024 elements | 1,111.5 | 348.0 | 3.19× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,050.0 | 640.0 | 3.20× faster |
| positive | 1,024 elements | 641.9 | 199.9 | 3.21× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,600.0 | 4,850.5 | 3.22× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,060.0 | 640.0 | 3.22× faster |
| Array protocol: repr | 1,024 int64 elements | 17,595.6 | 5,465.0 | 3.22× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,900.0 | 900.0 | 3.22× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 509.7 | 158.0 | 3.23× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,260.0 | 390.0 | 3.23× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,100.0 | 340.0 | 3.24× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| array equal | 3 elements | 843.5 | 259.5 | 3.25× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 516.2 | 158.6 | 3.25× faster |
| matmul | 3 elements | 476.1 | 146.1 | 3.26× faster |
| linspace: dtype=float64 | 512 samples | 3,300.0 | 1,010.0 | 3.27× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,200.0 | 3.27× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.5 | 2,200.0 | 3.27× faster |
| 2D vector addition | indexed row, tuple as left operand | 513.2 | 156.5 | 3.28× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| random.rand | 3 elements | 454.0 | 138.0 | 3.29× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,150.5 | 4,900.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| trace | 32 × 32 | 761.0 | 230.5 | 3.30× faster |
| Arguments: full like shape | 8 × 3, float64 | 860.0 | 260.0 | 3.31× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,550.5 | 4,700.0 | 3.31× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 525.8 | 158.5 | 3.32× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 2,200.0 | 3.32× faster |
| Output reuse: mean | 512 × 3, float64 | 5,980.0 | 1,800.1 | 3.32× faster |
| fliplr | 1,024 elements | 273.0 | 82.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,350.0 | 3.33× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,800.0 | 540.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,350.0 | 1,300.0 | 3.35× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 870.0 | 260.0 | 3.35× faster |
| Arguments: ones like shape | 8 × 3, float64 | 870.0 | 260.0 | 3.35× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,050.0 | 2,100.0 | 3.36× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,250.0 | 3.36× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 508.5 | 151.2 | 3.36× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| 3D vector addition | indexed row, tuple as right operand | 524.9 | 155.8 | 3.37× faster |
| random.randint | 1,024 elements | 9,697.6 | 2,873.5 | 3.37× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,080.0 | 320.0 | 3.38× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,300.5 | 3.38× faster |
| Arguments: std correction | 512 × 3, float64 | 15,895.2 | 4,690.1 | 3.39× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 506.7 | 148.9 | 3.40× faster |
| outer | 1,024 elements | 7,700.6 | 2,262.5 | 3.40× faster |
| stack | 3 elements | 1,388.9 | 407.8 | 3.41× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 508.3 | 149.2 | 3.41× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 518.3 | 152.0 | 3.41× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 850.0 | 3.41× faster |
| fliplr | 3 elements | 280.0 | 82.0 | 3.41× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,250.0 | 950.0 | 3.42× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,815.1 | 530.0 | 3.42× faster |
| ix  | 1,024 elements | 1,737.5 | 506.5 | 3.43× faster |
| trace | 1 × 3 | 753.0 | 219.5 | 3.43× faster |
| cumprod | 1,024 elements | 4,737.0 | 1,380.8 | 3.43× faster |
| 2D vector addition | indexed row, tuple as right operand | 508.3 | 147.7 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,200.0 | 1,800.0 | 3.44× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 511.4 | 148.4 | 3.45× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| 3D vector addition | indexed row, tuple as left operand | 525.4 | 152.0 | 3.46× faster |
| Array method: sum | 3 elements | 368.1 | 106.4 | 3.46× faster |
| argmax | 1,024 elements | 1,050.0 | 302.5 | 3.47× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 519.3 | 149.6 | 3.47× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 950.0 | 3.47× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,300.0 | 2,100.0 | 3.48× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,100.0 | 3.48× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 800.0 | 230.0 | 3.48× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| Array method: any | 1,024 elements | 870.5 | 248.5 | 3.50× faster |
| linspace: dtype=int64 | 512 samples | 4,010.0 | 1,140.0 | 3.52× faster |
| where | 3 elements | 477.2 | 135.6 | 3.52× faster |
| flatnonzero | 3 elements | 748.0 | 212.5 | 3.52× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,300.0 | 3.54× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 524.8 | 148.2 | 3.54× faster |
| Output reuse: argmin | 8 × 3, float64 | 780.0 | 220.0 | 3.55× faster |
| Output reuse: argmax | 8 × 3, float64 | 780.0 | 220.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,200.0 | 900.0 | 3.56× faster |
| frombuffer.offset | 3 elements | 409.0 | 115.0 | 3.56× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,180.0 | 610.0 | 3.57× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,150.0 | 600.0 | 3.58× faster |
| Arguments: searchsorted right | 512 elements | 790.0 | 220.0 | 3.59× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 428.1 | 119.1 | 3.59× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| frombuffer.offset | 1,024 elements | 414.0 | 115.0 | 3.60× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,800.0 | 3.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,350.5 | 1,200.0 | 3.63× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,220.0 | 610.0 | 3.64× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 850.0 | 3.65× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,920.0 | 800.0 | 3.65× faster |
| moveaxis | 16 × 64 | 2,013.0 | 550.5 | 3.66× faster |
| vecdot | 3 elements | 410.5 | 112.0 | 3.67× faster |
| broadcast arrays | 3 elements | 920.0 | 251.0 | 3.67× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,870.0 | 510.0 | 3.67× faster |
| 2D vector addition | existing row, tuple as left operand | 428.0 | 116.6 | 3.67× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,800.0 | 490.0 | 3.67× faster |
| ix  | 3 elements | 1,661.0 | 452.1 | 3.67× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,150.0 | 585.0 | 3.68× faster |
| ones like | 1,024 elements | 1,026.5 | 279.0 | 3.68× faster |
| 3D vector subtraction | existing row, tuple as left operand | 442.2 | 119.7 | 3.69× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| broadcast arrays | 1,024 elements | 929.0 | 250.5 | 3.71× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,600.0 | 700.0 | 3.71× faster |
| moveaxis | 1 × 3 | 2,040.5 | 549.0 | 3.72× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D vector subtraction | existing row, tuple as left operand | 448.8 | 120.1 | 3.74× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,200.5 | 3.75× faster |
| linspace: dtype=bool | 512 samples | 3,580.0 | 955.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| where | 1,024 elements | 1,055.3 | 280.9 | 3.76× faster |
| integer divide | 3 elements, int64 | 531.5 | 141.3 | 3.76× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,280.0 | 340.0 | 3.76× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,230.1 | 590.0 | 3.78× faster |
| identity | 32 × 32 | 1,394.0 | 368.0 | 3.79× faster |
| deg2rad | 1,024 elements | 1,234.7 | 325.8 | 3.79× faster |
| hstack | 1,024 elements | 1,355.0 | 357.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| integer operator.matmul | 3 elements, int64 | 471.5 | 124.0 | 3.80× faster |
| ravel multi index | 3 elements | 619.5 | 161.5 | 3.84× faster |
| radians | 1,024 elements | 1,215.1 | 316.6 | 3.84× faster |
| 2D vector subtraction | existing row, tuple as right operand | 435.4 | 113.2 | 3.85× faster |
| integer true divide | 3 elements, int64 | 531.4 | 137.9 | 3.85× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,890.0 | 490.1 | 3.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,700.0 | 700.0 | 3.86× faster |
| diff | 3 elements | 1,358.5 | 352.0 | 3.86× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,400.0 | 3,200.0 | 3.88× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,400.0 | 3,200.0 | 3.88× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 441.5 | 113.7 | 3.88× faster |
| meshgrid | two 32-element vectors | 7,911.6 | 2,037.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| linspace: retstep=True | 512 samples | 3,200.0 | 820.0 | 3.90× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,510.1 | 2,435.0 | 3.91× faster |
| broadcast shapes | 1,024 elements | 894.5 | 228.5 | 3.91× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,150.0 | 800.0 | 3.94× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,150.0 | 800.0 | 3.94× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 450.0 | 114.0 | 3.95× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,750.5 | 950.0 | 3.95× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,950.0 | 1,000.0 | 3.95× faster |
| Output reuse: radians | 512 × 3, float64 | 1,780.0 | 450.0 | 3.96× faster |
| 3D vector addition | existing row, tuple as left operand | 452.6 | 114.3 | 3.96× faster |
| 3D vector addition | existing row, tuple as right operand | 450.9 | 112.8 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,800.0 | 3,200.0 | 4.00× faster |
| zeros like: dtype=bool | 8 elements | 800.0 | 200.0 | 4.00× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,520.0 | 380.0 | 4.00× faster |
| Arguments: searchsorted right | 8 elements | 800.0 | 200.0 | 4.00× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 448.2 | 111.7 | 4.01× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 440.7 | 109.8 | 4.01× faster |
| Output reuse: amax | 512 × 3, float64 | 8,525.1 | 2,120.0 | 4.02× faster |
| rollaxis | 1 × 3 | 503.0 | 125.0 | 4.02× faster |
| matmul | 1,024 elements | 885.5 | 219.5 | 4.03× faster |
| Output reuse: var | 512 × 3, float64 | 15,020.2 | 3,720.0 | 4.04× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 458.3 | 113.2 | 4.05× faster |
| rollaxis | 16 × 64 | 504.5 | 124.5 | 4.05× faster |
| Array method: all | 3 elements | 612.8 | 151.2 | 4.05× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,980.1 | 980.0 | 4.06× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,600.0 | 3,100.0 | 4.06× faster |
| isposinf | 1,024 elements | 1,409.5 | 346.5 | 4.07× faster |
| integer operator.true divide | 3 elements, int64 | 579.8 | 142.4 | 4.07× faster |
| 2D vector addition | existing row, tuple as right operand | 461.3 | 113.2 | 4.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,900.0 | 1,200.0 | 4.08× faster |
| distance | 1,024 elements | 1,829.8 | 448.1 | 4.08× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 1,000.0 | 4.10× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 950.0 | 4.11× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,825.1 | 440.0 | 4.15× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,540.0 | 610.0 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 471.7 | 113.2 | 4.17× faster |
| 3D vector subtraction | existing row, tuple as right operand | 482.1 | 115.3 | 4.18× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,490.0 | 355.1 | 4.20× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| identity | 2 × 2 | 1,134.5 | 269.5 | 4.21× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,520.0 | 360.0 | 4.22× faster |
| take | 3 elements | 673.5 | 159.5 | 4.22× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,000.1 | 710.0 | 4.23× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 29,635.2 | 7,005.1 | 4.23× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,490.2 | 6,945.0 | 4.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,050.0 | 950.0 | 4.26× faster |
| unique: return index | 512 elements | 8,610.0 | 2,015.0 | 4.27× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,190.0 | 980.1 | 4.28× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 466.6 | 109.0 | 4.28× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| Output reuse: prod | 512 × 3, float64 | 4,330.1 | 1,010.0 | 4.29× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,505.1 | 3,370.1 | 4.30× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,550.0 | 360.0 | 4.31× faster |
| Arguments: var correction | 512 × 3, float64 | 14,395.2 | 3,340.1 | 4.31× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| zeros like: dtype=int | 8 elements | 780.1 | 180.0 | 4.33× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,460.2 | 3,330.1 | 4.34× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,310.0 | 530.0 | 4.36× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,920.0 | 440.0 | 4.36× faster |
| zeros like: dtype=float | 8 elements | 790.0 | 180.0 | 4.39× faster |
| cumsum | 1,024 elements | 4,421.0 | 1,005.5 | 4.40× faster |
| expand dims | 3 elements | 1,180.5 | 268.0 | 4.40× faster |
| clip | 1,024 elements | 1,682.5 | 381.3 | 4.41× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,590.0 | 810.0 | 4.43× faster |
| expand dims | 1,024 elements | 1,185.0 | 266.5 | 4.45× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,660.2 | 5,995.0 | 4.45× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,690.0 | 380.0 | 4.45× faster |
| zeros like: dtype=bool | 512 elements | 890.0 | 200.0 | 4.45× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,330.1 | 970.0 | 4.46× faster |
| operator.matmul | 3 elements | 432.5 | 96.5 | 4.48× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,050.0 | 900.0 | 4.50× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 800.0 | 4.50× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,405.1 | 1,640.0 | 4.52× faster |
| ptp | 1,024 elements | 1,574.5 | 348.5 | 4.52× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,900.0 | 2,400.0 | 4.54× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,610.2 | 6,290.0 | 4.55× faster |
| full like | 3 elements | 617.0 | 135.5 | 4.55× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 900.0 | 4.56× faster |
| linspace: endpoint=False | 512 samples | 2,870.0 | 630.0 | 4.56× faster |
| degrees | 1,024 elements | 1,188.0 | 259.9 | 4.57× faster |
| dot | 3 elements | 353.5 | 77.2 | 4.58× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,300.0 | 500.0 | 4.60× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| argwhere | 1,024 elements | 3,594.9 | 772.7 | 4.65× faster |
| interp.unordered | 3 elements | 549.0 | 118.0 | 4.65× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,770.0 | 380.0 | 4.66× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,460.0 | 525.0 | 4.69× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,750.0 | 800.0 | 4.69× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,750.5 | 800.0 | 4.69× faster |
| round | 1,024 elements | 866.3 | 184.7 | 4.69× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,300.0 | 2,400.0 | 4.71× faster |
| broadcast to | 1,024 elements | 1,629.5 | 344.0 | 4.74× faster |
| 2D vector cross product | pre-existing rows | 349.6 | 73.7 | 4.74× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,990.1 | 630.0 | 4.75× faster |
| around | 1,024 elements | 942.5 | 198.5 | 4.75× faster |
| array | 1,024 elements | 18,414.1 | 3,837.5 | 4.80× faster |
| meshgrid | two 3-element vectors | 7,212.1 | 1,503.0 | 4.80× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,705.0 | 980.1 | 4.80× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,850.0 | 800.0 | 4.81× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 6,750.5 | 1,400.0 | 4.82× faster |
| full | 3 elements | 496.5 | 102.5 | 4.84× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,725.1 | 975.0 | 4.85× faster |
| zeros like: dtype=int | 512 elements | 970.0 | 200.0 | 4.85× faster |
| broadcast to | 3 elements | 1,657.0 | 341.5 | 4.85× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,395.0 | 490.0 | 4.89× faster |
| operator.matmul | 1,024 elements | 877.5 | 179.5 | 4.89× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,030.0 | 210.0 | 4.90× faster |
| Arguments: prod dtype | 512 × 3, float64 | 5,020.0 | 1,020.0 | 4.92× faster |
| repeat | 3 elements | 637.5 | 129.5 | 4.92× faster |
| interp | 3 elements | 554.5 | 112.5 | 4.93× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,320.0 | 470.0 | 4.94× faster |
| broadcast shapes | 3 elements | 1,197.5 | 242.5 | 4.94× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,000.1 | 200.0 | 5.00× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,905.1 | 380.0 | 5.01× faster |
| 3D vector dot product | pre-existing rows | 370.0 | 73.5 | 5.03× faster |
| Array method: mean | 1,024 elements | 1,556.5 | 307.0 | 5.07× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,250.1 | 640.1 | 5.08× faster |
| rad2deg | 1,024 elements | 1,253.8 | 246.9 | 5.08× faster |
| inner | 1,024 elements | 897.0 | 175.5 | 5.11× faster |
| squared length | 1,024 elements | 829.8 | 162.2 | 5.12× faster |
| Output reuse: logical xor | 8 × 3, float64 | 975.0 | 190.0 | 5.13× faster |
| inner | 3 elements | 464.5 | 90.0 | 5.16× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,890.0 | 1,330.0 | 5.18× faster |
| 2D vector dot product | pre-existing rows | 378.4 | 72.7 | 5.20× faster |
| std | 1,024 elements | 5,903.1 | 1,129.5 | 5.23× faster |
| amax | 1,024 elements | 1,035.8 | 197.2 | 5.25× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,000.1 | 190.0 | 5.26× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,505.1 | 1,800.0 | 5.28× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,915.0 | 360.0 | 5.32× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,715.0 | 510.0 | 5.32× faster |
| dot | 1,024 elements | 839.6 | 157.6 | 5.33× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,840.0 | 530.0 | 5.36× faster |
| linalg.det | 32 × 32 | 6,341.6 | 1,180.1 | 5.37× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,935.0 | 360.0 | 5.38× faster |
| 3D vector squared length | pre-existing rows | 395.7 | 73.4 | 5.39× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,350.0 | 250.0 | 5.40× faster |
| hstack | 3 elements | 961.4 | 175.9 | 5.47× faster |
| zeros like: dtype=float | 512 elements | 1,040.0 | 190.0 | 5.47× faster |
| amin | 1,024 elements | 1,070.7 | 194.7 | 5.50× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,300.1 | 1,320.0 | 5.53× faster |
| determinant | 32 × 32 | 6,685.1 | 1,206.6 | 5.54× faster |
| Output reuse: isneginf | 8 × 3, float64 | 890.0 | 160.1 | 5.56× faster |
| squared length | 3 elements | 387.9 | 69.5 | 5.58× faster |
| ones | 3 elements | 542.5 | 96.9 | 5.60× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,910.0 | 340.0 | 5.62× faster |
| Output reuse: sum | 8 × 3, float64 | 1,350.0 | 240.0 | 5.62× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,840.0 | 500.0 | 5.68× faster |
| argmin | 1,024 elements | 1,044.0 | 183.5 | 5.69× faster |
| Output reuse: amin | 512 × 3, float64 | 8,530.1 | 1,490.0 | 5.72× faster |
| Arguments: unique options | 512 elements | 16,590.2 | 2,890.1 | 5.74× faster |
| Array method: mean | 3 elements | 1,409.5 | 244.5 | 5.76× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,370.1 | 1,775.0 | 5.84× faster |
| isclose | 1,024 elements | 10,254.1 | 1,751.5 | 5.85× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,085.1 | 1,720.0 | 5.86× faster |
| ravel multi index | 1,024 elements | 3,717.0 | 629.5 | 5.90× faster |
| diagflat | 32 elements | 2,505.5 | 424.0 | 5.91× faster |
| Output reuse: prod | 8 × 3, float64 | 1,305.0 | 220.0 | 5.93× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,070.0 | 180.0 | 5.94× faster |
| Output reuse: all | 8 × 3, float64 | 1,320.0 | 220.0 | 6.00× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,710.0 | 450.0 | 6.02× faster |
| zeros like | 1,024 elements | 918.0 | 151.7 | 6.05× faster |
| Array protocol: contains | 1,024 int64 elements | 1,243.9 | 205.2 | 6.06× faster |
| 2D vector squared length | pre-existing rows | 417.6 | 68.7 | 6.08× faster |
| Output reuse: amax | 8 × 3, float64 | 1,430.0 | 235.0 | 6.09× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,050.0 | 500.0 | 6.10× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,710.0 | 280.0 | 6.11× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,750.0 | 450.0 | 6.11× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,705.0 | 1,740.0 | 6.15× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,460.1 | 2,180.0 | 6.17× faster |
| Output reuse: any | 8 × 3, float64 | 1,360.0 | 220.0 | 6.18× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 170.0 | 6.24× faster |
| Output reuse: amin | 8 × 3, float64 | 1,435.1 | 230.0 | 6.24× faster |
| linspace: dtype=int64 | 8 samples | 3,280.0 | 520.0 | 6.31× faster |
| linspace | 1,024 elements | 3,128.6 | 494.8 | 6.32× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,275.0 | 200.0 | 6.38× faster |
| sum | 1,024 elements | 1,108.4 | 172.5 | 6.43× faster |
| unique: return index | 8 elements | 2,830.1 | 440.0 | 6.43× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,240.0 | 810.0 | 6.47× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,045.1 | 160.1 | 6.53× faster |
| random.uniform | 3 elements | 1,166.0 | 178.0 | 6.55× faster |
| unique: return index, return counts, return inverse | 512 elements | 18,940.2 | 2,870.0 | 6.60× faster |
| around | 3 elements | 746.0 | 113.0 | 6.60× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,290.0 | 195.0 | 6.62× faster |
| argmin | 3 elements | 789.0 | 119.0 | 6.63× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 28,125.2 | 4,240.0 | 6.63× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,070.2 | 4,080.0 | 6.63× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,075.2 | 4,230.0 | 6.64× faster |
| linspace: dtype=float64 | 8 samples | 2,885.0 | 430.0 | 6.71× faster |
| argsort | 3 elements, non-monotonic | 883.0 | 131.5 | 6.71× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,900.2 | 4,275.0 | 6.76× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 1,000.0 | 6.80× faster |
| linspace: retstep=True | 8 samples | 2,645.0 | 385.0 | 6.87× faster |
| allclose | 1,024 elements | 11,607.1 | 1,683.0 | 6.90× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,000.0 | 6.90× faster |
| ones like | 3 elements | 775.5 | 112.0 | 6.92× faster |
| searchsorted | 3 elements | 640.5 | 92.5 | 6.92× faster |
| linspace: dtype=bool | 8 samples | 3,060.0 | 440.0 | 6.95× faster |
| round | 3 elements | 718.7 | 102.3 | 7.03× faster |
| tile | 1,024 elements | 2,240.0 | 317.0 | 7.07× faster |
| argmax | 3 elements | 839.0 | 118.5 | 7.08× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,150.0 | 1,000.0 | 7.15× faster |
| diagflat | 3 elements | 2,321.0 | 324.5 | 7.15× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,360.0 | 190.0 | 7.16× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.5 | 950.0 | 7.16× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,360.1 | 1,710.0 | 7.23× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,750.0 | 240.0 | 7.29× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 1,000.0 | 7.30× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,100.0 | 1,650.0 | 7.33× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,840.2 | 3,515.0 | 7.35× faster |
| linspace: endpoint=False | 8 samples | 2,430.0 | 330.0 | 7.36× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,800.0 | 1,600.0 | 7.38× faster |
| isneginf | 3 elements | 833.5 | 113.0 | 7.38× faster |
| outer | 3 elements | 1,105.0 | 149.0 | 7.42× faster |
| zeros like | 3 elements | 701.0 | 94.5 | 7.42× faster |
| cumsum | 3 elements | 1,022.0 | 136.5 | 7.49× faster |
| ptp | 3 elements | 1,388.0 | 184.5 | 7.52× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 28,855.2 | 3,805.0 | 7.58× faster |
| Arguments: interp period | 8 elements | 6,085.1 | 800.0 | 7.61× faster |
| interp.unordered | 1,024 elements | 41,423.5 | 5,423.6 | 7.64× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 900.0 | 7.67× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 26,575.2 | 3,460.0 | 7.68× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,810.0 | 235.0 | 7.70× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,950.0 | 900.0 | 7.72× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.5 | 900.0 | 7.78× faster |
| any | 3 elements | 1,203.5 | 154.0 | 7.81× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,305.2 | 3,470.0 | 7.87× faster |
| prod | 3 elements | 966.0 | 122.0 | 7.92× faster |
| nansum | 1,024 elements, finite/NaN | 4,358.1 | 543.0 | 8.03× faster |
| amin | 3 elements | 917.0 | 113.9 | 8.05× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,480.0 | 180.0 | 8.22× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 800.0 | 8.25× faster |
| cumprod | 3 elements | 1,009.1 | 122.2 | 8.26× faster |
| amax | 3 elements | 918.4 | 109.8 | 8.36× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,700.0 | 800.0 | 8.38× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,930.0 | 230.0 | 8.39× faster |
| 2D vector squared distance | pre-existing rows | 614.9 | 73.1 | 8.41× faster |
| sum | 3 elements | 942.5 | 111.3 | 8.47× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 850.0 | 8.47× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| 3D vector squared distance | pre-existing rows | 620.5 | 72.3 | 8.58× faster |
| squared distance | 3 elements | 624.2 | 72.4 | 8.62× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,950.0 | 800.0 | 8.69× faster |
| mean | 1,024 elements | 1,894.5 | 215.5 | 8.79× faster |
| indices | 2 × 2 | 1,678.5 | 189.0 | 8.88× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,875.0 | 210.0 | 8.93× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,330.0 | 260.0 | 8.96× faster |
| any | 1,024 elements | 1,384.5 | 153.5 | 9.02× faster |
| clip | 3 elements | 1,374.4 | 150.7 | 9.12× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| cross | 1,024 × 3 | 16,422.1 | 1,790.5 | 9.17× faster |
| isposinf | 3 elements | 1,036.5 | 113.0 | 9.17× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,350.5 | 800.0 | 9.19× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,670.0 | 180.0 | 9.28× faster |
| roll | 1,024 elements | 4,486.1 | 476.5 | 9.41× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,360.0 | 250.0 | 9.44× faster |
| Output reuse: any | 512 × 3, float64 | 5,205.0 | 550.0 | 9.46× faster |
| linalg.norm | 3 elements | 752.2 | 78.5 | 9.58× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.5 | 650.0 | 9.69× faster |
| fabs | 1,024 elements | 2,137.0 | 220.0 | 9.71× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,850.0 | 700.0 | 9.79× faster |
| interp.periodic | 3 elements | 5,564.6 | 565.5 | 9.84× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,185.1 | 220.0 | 9.93× faster |
| Output reuse: mean | 8 × 3, float64 | 2,395.1 | 240.0 | 9.98× faster |
| 2D vector length (norm) | pre-existing rows | 796.2 | 78.9 | 10.09× faster |
| all | 3 elements | 1,191.4 | 118.0 | 10.10× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,500.1 | 840.0 | 10.12× faster |
| 3D vector distance | pre-existing rows | 1,055.5 | 104.1 | 10.14× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 600.0 | 10.17× faster |
| 3D vector length (norm) | pre-existing rows | 805.1 | 79.0 | 10.19× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,085.0 | 300.0 | 10.28× faster |
| distance | 3 elements | 1,125.3 | 109.2 | 10.30× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,200.0 | 600.0 | 10.33× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,200.5 | 600.0 | 10.33× faster |
| 2D vector distance | pre-existing rows | 1,111.1 | 104.3 | 10.65× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,815.7 | 1,853.0 | 10.69× faster |
| mean | 3 elements | 1,637.5 | 152.5 | 10.74× faster |
| determinant | 3 × 3 | 1,496.0 | 138.0 | 10.84× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,020.0 | 185.0 | 10.92× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 14,820.2 | 1,350.0 | 10.98× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,700.0 | 600.0 | 11.17× faster |
| nansum | 3 elements, finite/NaN | 2,289.5 | 203.5 | 11.25× faster |
| linalg.det | 3 × 3 | 1,482.2 | 131.6 | 11.26× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 15,390.2 | 1,350.1 | 11.40× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,796.2 | 1,646.5 | 11.42× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 29,780.2 | 2,595.0 | 11.48× faster |
| Output reuse: cumprod | 512 × 3, float64 | 15,440.2 | 1,320.0 | 11.70× faster |
| Output reuse: all | 512 × 3, float64 | 5,855.0 | 500.0 | 11.71× faster |
| Output reuse: cumsum | 512 × 3, float64 | 15,470.2 | 1,320.0 | 11.72× faster |
| normalize | 3 elements | 1,174.7 | 99.0 | 11.87× faster |
| random.randint | 3 elements | 2,823.5 | 237.0 | 11.91× faster |
| 3D vector normalization | pre-existing rows | 1,188.2 | 99.3 | 11.97× faster |
| Output reuse: var | 8 × 3, float64 | 5,265.1 | 440.0 | 11.97× faster |
| Output reuse: std | 8 × 3, float64 | 5,550.0 | 460.0 | 12.07× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,780.1 | 230.0 | 12.09× faster |
| Arguments: unique equal nan | 8 elements | 4,960.1 | 410.0 | 12.10× faster |
| linspace | 3 elements | 2,415.0 | 197.5 | 12.23× faster |
| argwhere | 3 elements | 1,527.3 | 120.4 | 12.69× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,960.0 | 610.0 | 13.05× faster |
| 2D vector normalization | pre-existing rows | 1,252.7 | 95.0 | 13.19× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,720.2 | 2,100.0 | 13.20× faster |
| unique: return counts | 8 elements | 5,665.0 | 420.0 | 13.49× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,010.2 | 2,065.0 | 13.56× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 29,675.2 | 2,100.1 | 14.13× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,700.1 | 400.0 | 14.25× faster |
| roll | 3 elements | 4,207.0 | 288.5 | 14.58× faster |
| tile | 3 elements | 1,925.0 | 130.5 | 14.75× faster |
| Array protocol: contains | 3 int64 elements | 1,006.9 | 68.1 | 14.79× faster |
| Arguments: var correction | 8 × 3, float64 | 5,385.0 | 360.0 | 14.96× faster |
| Arguments: std correction | 8 × 3, float64 | 5,620.1 | 370.0 | 15.19× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,275.1 | 610.0 | 15.21× faster |
| Arguments: unique options | 8 elements | 9,285.2 | 610.0 | 15.22× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,990.1 | 390.0 | 15.36× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,610.0 | 365.0 | 15.37× faster |
| nanmax | 3 elements, finite/NaN | 1,672.5 | 108.0 | 15.49× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,330.1 | 340.0 | 15.68× faster |
| nanmin | 3 elements, finite/NaN | 1,674.0 | 106.0 | 15.79× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,805.2 | 1,590.1 | 16.23× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,995.2 | 1,590.0 | 16.35× faster |
| sum function: out | 512 × 4 × 3, float64 | 28,070.2 | 1,650.0 | 17.01× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 28,260.3 | 1,660.0 | 17.02× faster |
| unique | 3 elements | 4,701.0 | 235.2 | 19.99× faster |
| Output reuse: ptp | 512 × 3, float64 | 17,090.2 | 850.1 | 20.10× faster |
| std | 3 elements | 5,116.6 | 208.0 | 24.60× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,645.2 | 710.0 | 29.08× faster |
| unique: axis=0, return index | 8 × 2 | 16,000.1 | 520.0 | 30.77× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 23,170.2 | 720.0 | 32.18× faster |
| unique: axis=0, return counts | 512 × 2 | 143,586.0 | 4,460.1 | 32.19× faster |
| unique: axis=0, return counts | 8 × 2 | 18,360.1 | 560.0 | 32.79× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 150,041.1 | 4,560.1 | 32.90× faster |
| isclose | 3 elements | 8,347.1 | 243.0 | 34.35× faster |
| unique: axis=0, return index | 512 × 2 | 140,451.0 | 3,860.0 | 36.39× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 192,747.3 | 5,040.1 | 38.24× faster |
| allclose | 3 elements | 9,474.6 | 140.0 | 67.68× faster |
| Array protocol: repr | 3 int64 elements | 12,924.6 | 112.2 | 115.19× faster |
| 3D vector cross product | pre-existing rows | 11,059.6 | 95.2 | 116.17× faster |
| cross | 3 elements | 11,693.1 | 95.1 | 122.96× faster |
| coplanar | 4 points | 13,492.7 | 51.0 | 264.56× faster |
| coplanar | 1,024 points | 689,822.3 | 978.0 | 705.34× faster |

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

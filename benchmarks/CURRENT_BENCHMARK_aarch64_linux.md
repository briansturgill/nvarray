# nvarray full benchmark (aarch64, linux)

**2026-12-16 01:02 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1989/1997**
Median nvarray vs NumPy: **2.30× faster** · Average nvarray vs NumPy: **3.96× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 68.0 | 72.0 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 66.5 | 69.5 | 1.05× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.7 | 55.9 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 67.0 | 68.5 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 67.0 | 68.0 | 1.01× slower |
| Array protocol: len | 3 int64 elements | 53.4 | 53.4 | same speed |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 140.0 | same speed |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 140.0 | same speed |
| Array method: tolist.rows | 1,024 × 3 float64 | 88,369.0 | 86,882.5 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 225.4 | 218.7 | 1.03× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 74,072.5 | 71,264.0 | 1.04× faster |
| Array method: tolist | 3 elements | 131.2 | 125.2 | 1.05× faster |
| Array method: tolist | 1,024 elements | 16,358.0 | 15,475.5 | 1.06× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Array method: tobytes | 3 elements | 102.2 | 92.2 | 1.11× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,384.3 | 1,218.9 | 1.14× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 77,654.5 | 68,212.5 | 1.14× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,220.2 | 1,066.3 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 220.0 | 191.5 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 268.5 | 231.8 | 1.16× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 145.0 | 122.0 | 1.19× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 60,682.5 | 51,001.5 | 1.19× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 3,950.0 | 1.19× faster |
| Array method: transpose | 3 elements | 195.0 | 163.0 | 1.20× faster |
| Output reuse: sign | 512 × 3, float64 | 1,000.0 | 830.0 | 1.20× faster |
| Array method: transpose | 1,024 elements | 193.0 | 159.5 | 1.21× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Array method: prod | 1,024 elements | 1,667.5 | 1,347.0 | 1.24× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 7,750.0 | 1.25× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,040.0 | 10,340.0 | 1.26× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,295.0 | 10,490.0 | 1.27× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,050.0 | 10,255.0 | 1.27× faster |
| Array method: reshape | 1,024 elements | 175.3 | 136.8 | 1.28× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 900.0 | 700.0 | 1.29× faster |
| Output reuse: isinf | 512 × 3, float64 | 470.0 | 365.0 | 1.29× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,290.0 | 1,000.0 | 1.29× faster |
| Output reuse: isnan | 512 × 3, float64 | 480.0 | 370.0 | 1.30× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 2,000.0 | 1.30× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 650.0 | 500.0 | 1.30× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 7,300.0 | 1.30× faster |
| zeros | 1,024 elements | 201.7 | 154.6 | 1.30× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 800.0 | 1.31× faster |
| true divide | 1,024 elements | 452.7 | 344.9 | 1.31× faster |
| Array method: ravel | 3 elements | 116.6 | 88.6 | 1.32× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,030.0 | 780.0 | 1.32× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| Arguments: fromiter count | 512 Python integers | 6,950.0 | 5,210.0 | 1.33× faster |
| Output reuse: sqrt | 512 × 3, float64 | 835.0 | 620.0 | 1.35× faster |
| subtract | 1,024 elements | 430.2 | 319.0 | 1.35× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,700.0 | 2,000.0 | 1.35× faster |
| in-place mod | 1,024 elements | 2,300.0 | 1,700.0 | 1.35× faster |
| unique | 1,024 elements | 8,184.2 | 6,029.1 | 1.36× faster |
| minimum | 1,024 elements | 432.6 | 318.5 | 1.36× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,780.0 | 2,780.0 | 1.36× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,460.0 | 5,470.0 | 1.36× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,384.2 | 1,014.4 | 1.36× faster |
| hypot | 1,024 elements | 4,440.0 | 3,246.4 | 1.37× faster |
| sign | 1,024 elements | 698.6 | 508.1 | 1.37× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| Array method: ravel | 1,024 elements | 117.2 | 85.0 | 1.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,100.0 | 1.38× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 3,400.0 | 1.38× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,000.0 | 8,650.0 | 1.39× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 7,100.0 | 1.39× faster |
| arange | 1,024 elements | 653.8 | 467.6 | 1.40× faster |
| count nonzero | 1,024 elements | 507.0 | 362.5 | 1.40× faster |
| nvarray | 1,024 elements | 202.0 | 144.3 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| fromiter | 1,024 elements | 13,467.5 | 9,571.0 | 1.41× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,030.0 | 730.0 | 1.41× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 850.0 | 1.41× faster |
| divide | 1,024 elements | 456.1 | 322.7 | 1.41× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,050.0 | 1.41× faster |
| multiply | 1,024 elements | 452.0 | 319.5 | 1.41× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,100.0 | 7,100.0 | 1.42× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,005.0 | 3,510.0 | 1.43× faster |
| add | 1,024 elements | 430.1 | 301.2 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| in-place power | 1,024 elements | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: radians | 8 × 3, float64 | 300.0 | 210.0 | 1.43× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 210.0 | 1.43× faster |
| Output reuse: multiply | 512 × 3, float64 | 630.0 | 440.0 | 1.43× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,220.0 | 850.0 | 1.44× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 790.0 | 550.0 | 1.44× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,860.0 | 1,990.0 | 1.44× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 800.0 | 1.44× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 800.0 | 1.44× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 785.0 | 545.0 | 1.44× faster |
| integer floor divide | 1,024 elements, int64 | 1,305.3 | 904.0 | 1.44× faster |
| flip | 1,024 elements | 345.5 | 238.0 | 1.45× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,140.0 | 4,910.0 | 1.45× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 550.0 | 1.45× faster |
| maximum | 1,024 elements | 456.3 | 312.8 | 1.46× faster |
| random.seed | seed value | 1,392.0 | 951.5 | 1.46× faster |
| sqrt | 1,024 elements | 575.6 | 393.4 | 1.46× faster |
| random.rand | 1,024 elements | 3,821.0 | 2,611.0 | 1.46× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 2,250.0 | 1.47× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| integer less equal | 1,024 elements, int64 | 436.0 | 297.1 | 1.47× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 800.0 | 545.0 | 1.47× faster |
| logical xor | 1,024 elements | 853.6 | 581.3 | 1.47× faster |
| flip | 3 elements | 344.0 | 234.0 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,900.0 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,900.0 | 1.47× faster |
| divmod | 1,024 elements | 5,411.9 | 3,666.7 | 1.48× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 210.0 | 1.48× faster |
| Output reuse: square | 512 × 3, float64 | 480.0 | 325.0 | 1.48× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 370.0 | 250.0 | 1.48× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 740.0 | 500.0 | 1.48× faster |
| Arguments: astype dtype | 512 × 3, float64 | 570.0 | 385.0 | 1.48× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,225.0 | 1,500.0 | 1.48× faster |
| Output reuse: isfinite | 512 × 3, float64 | 460.0 | 310.0 | 1.48× faster |
| Arguments: take clip | 512 × 3, float64 | 1,870.0 | 1,260.0 | 1.48× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,050.0 | 3,400.0 | 1.49× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,350.0 | 3,600.0 | 1.49× faster |
| concatenate | 3 elements | 394.0 | 265.0 | 1.49× faster |
| operator.floordiv | 1,024 elements | 1,269.0 | 851.5 | 1.49× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 710.0 | 475.0 | 1.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,735.5 | 1,820.3 | 1.50× faster |
| Array method: reshape | 3 elements | 175.5 | 116.7 | 1.50× faster |
| isnan | 1,024 elements | 360.0 | 239.0 | 1.51× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 890.0 | 590.0 | 1.51× faster |
| Output reuse: divmod | 8 × 3, float64 | 800.0 | 530.0 | 1.51× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,820.0 | 3,850.0 | 1.51× faster |
| Output reuse: round | 512 × 3, float64 | 930.0 | 615.0 | 1.51× faster |
| empty | 1,024 elements | 149.8 | 99.0 | 1.51× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,800.0 | 3,830.0 | 1.51× faster |
| integer greater | 1,024 elements, int64 | 434.5 | 286.6 | 1.52× faster |
| sqrt out | 512 elements | 470.0 | 310.0 | 1.52× faster |
| operator.divmod | 1,024 elements | 1,914.6 | 1,260.8 | 1.52× faster |
| float64 | scalar 3 | 124.0 | 81.5 | 1.52× faster |
| Output reuse: add | 512 × 3, float64 | 670.0 | 440.0 | 1.52× faster |
| Output reuse: subtract | 512 × 3, float64 | 670.0 | 440.0 | 1.52× faster |
| concatenate | 1,024 elements | 702.0 | 461.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| Arguments: bincount weights | 512 elements | 930.0 | 610.0 | 1.52× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 3,400.0 | 1.53× faster |
| isinf | 1,024 elements | 362.0 | 236.5 | 1.53× faster |
| squeeze | 1 × 3 | 246.5 | 161.0 | 1.53× faster |
| pow | 1,024 elements | 6,797.7 | 4,426.9 | 1.54× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 280.0 | 1.54× faster |
| Output reuse: signbit | 512 × 3, float64 | 430.0 | 280.0 | 1.54× faster |
| Output reuse: minimum | 512 × 3, float64 | 830.0 | 540.0 | 1.54× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 650.0 | 1.54× faster |
| float64 | scalar 1,024 | 124.0 | 80.5 | 1.54× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,400.0 | 1.54× faster |
| atleast 1d | 1,024 elements | 208.5 | 135.0 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,200.0 | 1.55× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,550.0 | 1.55× faster |
| zeros | 3 elements | 134.8 | 86.9 | 1.55× faster |
| iterable | 1,024 elements | 116.5 | 75.0 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 450.0 | 1.56× faster |
| Arguments: bincount weights | 8 elements | 405.0 | 260.0 | 1.56× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,600.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,646.1 | 1,051.6 | 1.57× faster |
| atleast 1d | 3 elements | 206.0 | 131.5 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| var | 1,024 elements | 5,507.0 | 3,515.0 | 1.57× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,240.0 | 790.0 | 1.57× faster |
| nvarray | 3 elements | 134.4 | 85.6 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| Arguments: empty like shape | 8 × 3, float64 | 330.0 | 210.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,800.0 | 3,050.0 | 1.57× faster |
| integer operator.less | 1,024 elements, int64 | 412.8 | 262.3 | 1.57× faster |
| Output reuse: rint | 512 × 3, float64 | 480.0 | 305.0 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,050.0 | 1,300.0 | 1.58× faster |
| Arguments: fromiter count | 8 Python integers | 600.0 | 380.0 | 1.58× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,280.0 | 810.0 | 1.58× faster |
| Output reuse: trunc | 512 × 3, float64 | 490.0 | 310.0 | 1.58× faster |
| Output reuse: floor | 512 × 3, float64 | 490.0 | 310.0 | 1.58× faster |
| Output reuse: ceil | 512 × 3, float64 | 490.0 | 310.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 2,150.0 | 1.58× faster |
| var | 3 elements | 4,758.5 | 3,007.5 | 1.58× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 600.0 | 1.58× faster |
| integer divmod | 1,024 elements, int64 | 2,136.9 | 1,348.5 | 1.58× faster |
| Output reuse: maximum | 512 × 3, float64 | 840.0 | 530.0 | 1.58× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| integer less | 1,024 elements, int64 | 441.9 | 278.2 | 1.59× faster |
| Arguments: transpose axes | 8 × 3, float64 | 445.0 | 280.0 | 1.59× faster |
| greater | 1,024 elements | 403.9 | 254.1 | 1.59× faster |
| log1p | 1,024 elements | 5,125.0 | 3,223.5 | 1.59× faster |
| iterable | 3 elements | 117.0 | 73.5 | 1.59× faster |
| empty | 3 elements | 130.1 | 81.6 | 1.59× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 9,200.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| where(condition): 1d | 8 elements | 320.0 | 200.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| integer equal | 1,024 elements, int64 | 454.0 | 283.1 | 1.60× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,750.0 | 6,700.0 | 1.60× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,200.0 | 7,600.0 | 1.61× faster |
| equal | 1,024 elements | 400.4 | 249.3 | 1.61× faster |
| Output reuse: log | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| less equal | 1,024 elements | 403.6 | 250.5 | 1.61× faster |
| power | 1,024 elements | 6,815.4 | 4,220.5 | 1.61× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,700.0 | 6,000.0 | 1.62× faster |
| Array method: astype | 1,024 elements | 448.0 | 277.0 | 1.62× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,500.0 | 3,400.0 | 1.62× faster |
| Array method: copy | 1,024 elements | 328.8 | 203.1 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 2,100.0 | 1.62× faster |
| integer greater equal | 1,024 elements, int64 | 434.7 | 268.2 | 1.62× faster |
| less | 1,024 elements | 405.1 | 249.9 | 1.62× faster |
| Output reuse: divide | 512 × 3, float64 | 730.0 | 450.0 | 1.62× faster |
| arctan | 1,024 elements | 3,434.5 | 2,115.0 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| greater equal | 1,024 elements | 403.4 | 247.9 | 1.63× faster |
| integer remainder | 1,024 elements, int64 | 1,857.9 | 1,141.1 | 1.63× faster |
| indices | 32 × 32 | 2,362.0 | 1,449.5 | 1.63× faster |
| sin out | 8 elements | 310.0 | 190.0 | 1.63× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,800.0 | 6,000.0 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 550.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 550.0 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,800.0 | 6,600.0 | 1.64× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,800.0 | 1.64× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,800.0 | 7,200.0 | 1.64× faster |
| integer operator.greater | 1,024 elements, int64 | 417.6 | 254.8 | 1.64× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,150.0 | 700.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| Array method: all | 1,024 elements | 780.4 | 475.0 | 1.64× faster |
| remainder | 1,024 elements | 5,123.3 | 3,116.3 | 1.64× faster |
| Array method: copy | 3 elements | 170.4 | 103.6 | 1.64× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,235.0 | 750.0 | 1.65× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,230.0 | 3,170.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 2,000.0 | 1.65× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,900.0 | 6,000.0 | 1.65× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,900.0 | 6,000.0 | 1.65× faster |
| left shift | 1,024 elements | 501.2 | 303.6 | 1.65× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 2,300.0 | 1.65× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,520.0 | 920.0 | 1.65× faster |
| pow | 3 elements | 256.3 | 155.0 | 1.65× faster |
| floor divide | 1,024 elements | 4,873.5 | 2,946.2 | 1.65× faster |
| integer operator.equal | 1,024 elements, int64 | 413.5 | 249.9 | 1.65× faster |
| integer operator.greater equal | 1,024 elements, int64 | 417.8 | 252.4 | 1.66× faster |
| multiply | 3 elements | 242.3 | 146.1 | 1.66× faster |
| integer mod | 1,024 elements, int64 | 1,881.3 | 1,133.4 | 1.66× faster |
| integer operator.less equal | 1,024 elements, int64 | 418.1 | 251.6 | 1.66× faster |
| Array method: flatten | 1,024 elements | 333.1 | 199.9 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: log1p | 8 × 3, float64 | 400.0 | 240.0 | 1.67× faster |
| Output reuse: square | 8 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| Output reuse: abs | 512 × 3, float64 | 500.0 | 300.0 | 1.67× faster |
| Array protocol: unpickle | 3 int64 elements | 2,472.5 | 1,482.4 | 1.67× faster |
| rad2deg | 3 elements | 214.7 | 128.6 | 1.67× faster |
| array | 3 elements | 216.5 | 129.5 | 1.67× faster |
| deg2rad | 3 elements | 213.0 | 127.3 | 1.67× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,900.0 | 7,100.0 | 1.68× faster |
| integer multiply | 1,024 elements, int64 | 615.8 | 367.1 | 1.68× faster |
| Output reuse: logical not | 512 × 3, float64 | 990.0 | 590.0 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,800.0 | 1.68× faster |
| add | 3 elements | 240.6 | 143.2 | 1.68× faster |
| radians | 3 elements | 214.4 | 127.6 | 1.68× faster |
| Output reuse: log2 | 8 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| degrees | 3 elements | 215.9 | 128.3 | 1.68× faster |
| fmax | 1,024 elements | 445.0 | 264.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,350.0 | 800.0 | 1.69× faster |
| round.decimals | 1,024 elements | 2,142.5 | 1,269.5 | 1.69× faster |
| mod | 1,024 elements | 4,940.0 | 2,923.9 | 1.69× faster |
| arcsinh | 1,024 elements | 6,912.0 | 4,089.0 | 1.69× faster |
| prod | 1,024 elements | 2,193.5 | 1,297.5 | 1.69× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 6,200.0 | 1.69× faster |
| around.decimals | 1,024 elements | 2,146.0 | 1,267.0 | 1.69× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 2,300.0 | 1.70× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 2,300.0 | 1.70× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 2,300.0 | 1.70× faster |
| bitwise and | 1,024 elements | 471.6 | 277.8 | 1.70× faster |
| log2 | 1,024 elements | 3,592.0 | 2,114.5 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,330.0 | 8,995.0 | 1.70× faster |
| subtract | 3 elements | 245.4 | 143.8 | 1.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,050.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,600.0 | 5,600.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| Output reuse: equal | 512 × 3, float64 | 600.0 | 350.0 | 1.71× faster |
| Output reuse: less | 512 × 3, float64 | 600.0 | 350.0 | 1.71× faster |
| operator.xor | 1,024 elements | 485.5 | 283.2 | 1.71× faster |
| Output reuse: arcsin | 8 × 3, float64 | 395.0 | 230.0 | 1.72× faster |
| arcsin | 1,024 elements | 4,092.5 | 2,380.5 | 1.72× faster |
| fmin | 1,024 elements | 453.5 | 263.5 | 1.72× faster |
| copysign | 3 elements | 256.5 | 149.0 | 1.72× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,400.0 | 1.72× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,550.0 | 900.0 | 1.72× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,450.0 | 1.72× faster |
| bincount | 3 elements | 244.0 | 141.5 | 1.72× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 380.0 | 220.0 | 1.73× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| integer subtract | 1,024 elements, int64 | 470.5 | 272.0 | 1.73× faster |
| vecdot | 1,024 elements | 844.5 | 488.0 | 1.73× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 5,600.0 | 1.73× faster |
| Output reuse: greater | 512 × 3, float64 | 590.0 | 340.0 | 1.74× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,500.0 | 7,200.0 | 1.74× faster |
| Arguments: take clip | 8 × 3, float64 | 820.0 | 470.0 | 1.74× faster |
| power | 3 elements | 270.3 | 154.9 | 1.74× faster |
| mod | 3 elements | 252.8 | 144.7 | 1.75× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,600.0 | 7,200.0 | 1.75× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| remainder | 3 elements | 251.0 | 143.3 | 1.75× faster |
| not equal | 1,024 elements | 439.1 | 250.6 | 1.75× faster |
| Array method: flatten | 3 elements | 173.7 | 99.1 | 1.75× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 482.6 | 275.3 | 1.75× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 2,850.0 | 1.75× faster |
| isfinite | 1,024 elements | 352.0 | 200.5 | 1.76× faster |
| take | 1,024 elements | 1,369.5 | 779.5 | 1.76× faster |
| trunc | 3 elements | 235.5 | 134.0 | 1.76× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,600.0 | 6,600.0 | 1.76× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 580.0 | 330.0 | 1.76× faster |
| Output reuse: sqrt | 8 × 3, float64 | 290.0 | 165.0 | 1.76× faster |
| Output reuse: negative | 512 × 3, float64 | 510.0 | 290.0 | 1.76× faster |
| signbit | 1,024 elements | 330.0 | 187.5 | 1.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,350.0 | 1,900.0 | 1.76× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 900.0 | 510.0 | 1.76× faster |
| Output reuse: less equal | 512 × 3, float64 | 600.0 | 340.0 | 1.76× faster |
| Output reuse: greater equal | 512 × 3, float64 | 600.0 | 340.0 | 1.76× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,500.0 | 1.77× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 3,000.0 | 1.77× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,305.0 | 4,130.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| log | 1,024 elements | 3,651.0 | 2,062.0 | 1.77× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,725.0 | 4,360.0 | 1.77× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 2,200.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 2,200.0 | 1.77× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,700.0 | 6,600.0 | 1.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,350.0 | 1.78× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 490.0 | 275.0 | 1.78× faster |
| fromiter | 3 elements | 433.0 | 243.0 | 1.78× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 410.0 | 230.0 | 1.78× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,178.8 | 2,342.5 | 1.78× faster |
| 3D vector subtraction | pre-existing rows | 265.9 | 149.0 | 1.78× faster |
| fabs | 3 elements | 236.5 | 132.5 | 1.78× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,000.0 | 5,600.0 | 1.79× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,000.0 | 5,600.0 | 1.79× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| bitwise xor | 1,024 elements | 488.1 | 273.3 | 1.79× faster |
| frombuffer.writable | 1,024 elements | 186.0 | 104.0 | 1.79× faster |
| integer operator.not equal | 1,024 elements, int64 | 477.6 | 266.9 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,900.0 | 1.79× faster |
| fmin.different | 1,024 elements | 419.0 | 234.0 | 1.79× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,550.0 | 6,450.0 | 1.79× faster |
| bitwise or | 1,024 elements | 491.2 | 274.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,450.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 1,450.0 | 1.79× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,600.0 | 5,900.0 | 1.80× faster |
| operator.left shift | 1,024 elements | 523.2 | 290.7 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,800.0 | 1,000.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,945.0 | 1,080.0 | 1.80× faster |
| Output reuse: fmax | 512 × 3, float64 | 830.0 | 460.0 | 1.80× faster |
| Output reuse: fmin | 512 × 3, float64 | 830.0 | 460.0 | 1.80× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,200.0 | 6,200.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,600.0 | 1.81× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,600.0 | 6,400.0 | 1.81× faster |
| sqrt out | 8 elements | 290.0 | 160.0 | 1.81× faster |
| Output reuse: negative | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| frombuffer.writable | 3 elements | 188.5 | 104.0 | 1.81× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,700.0 | 5,900.0 | 1.81× faster |
| Output reuse: log | 512 × 3, float64 | 5,570.0 | 3,065.0 | 1.82× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 550.0 | 1.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| Output reuse: signbit | 8 × 3, float64 | 300.0 | 165.0 | 1.82× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,565.0 | 3,060.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,800.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 2,800.0 | 1.82× faster |
| where(condition): 2d | 8 × 2 | 510.0 | 280.0 | 1.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,700.0 | 1.82× faster |
| Output reuse: sign | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| square | 1,024 elements | 395.0 | 216.5 | 1.82× faster |
| integer maximum | 1,024 elements, int64 | 446.5 | 244.2 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| operator.right shift | 1,024 elements | 560.7 | 305.8 | 1.83× faster |
| right shift | 1,024 elements | 555.7 | 302.8 | 1.84× faster |
| integer operator.multiply | 1,024 elements, int64 | 632.5 | 344.6 | 1.84× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,300.0 | 6,700.0 | 1.84× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,540.0 | 3,560.0 | 1.84× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 529.8 | 288.2 | 1.84× faster |
| integer not equal | 1,024 elements, int64 | 494.2 | 268.8 | 1.84× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,300.0 | 5,600.0 | 1.84× faster |
| 2D vector component-wise multiplication | pre-existing rows | 264.7 | 143.9 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,900.0 | 1.84× faster |
| Output reuse: concatenate | 8 × 3, float64 | 590.0 | 320.0 | 1.84× faster |
| 3D vector addition | pre-existing rows | 263.7 | 143.0 | 1.84× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,090.0 | 15,220.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 850.0 | 460.0 | 1.85× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 610.0 | 330.0 | 1.85× faster |
| logical or | 1,024 elements | 787.2 | 425.8 | 1.85× faster |
| integer operator.subtract | 1,024 elements, int64 | 523.1 | 282.9 | 1.85× faster |
| trunc | 1,024 elements | 387.5 | 209.5 | 1.85× faster |
| Output reuse: sin | 8 × 3, float64 | 370.0 | 200.0 | 1.85× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 2,700.0 | 1.85× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,150.0 | 1,700.0 | 1.85× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 630.0 | 340.0 | 1.85× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 5,500.0 | 1.85× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,790.0 | 4,200.0 | 1.85× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 6,200.0 | 1.85× faster |
| floor | 1,024 elements | 372.2 | 200.5 | 1.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 390.0 | 210.0 | 1.86× faster |
| 2D vector addition | pre-existing rows | 263.1 | 141.6 | 1.86× faster |
| ceil | 1,024 elements | 365.3 | 196.5 | 1.86× faster |
| divide | 3 elements | 235.6 | 126.6 | 1.86× faster |
| fmax | 3 elements | 268.0 | 144.0 | 1.86× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 11,100.0 | 5,960.0 | 1.86× faster |
| random.uniform | 1,024 elements | 4,805.5 | 2,578.5 | 1.86× faster |
| rint | 1,024 elements | 379.5 | 203.5 | 1.86× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| 3D vector component-wise multiplication | pre-existing rows | 279.9 | 149.9 | 1.87× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 6,100.0 | 1.87× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 860.0 | 460.0 | 1.87× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,300.0 | 5,500.0 | 1.87× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,750.0 | 2,000.0 | 1.88× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 750.0 | 400.0 | 1.88× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 750.0 | 400.0 | 1.88× faster |
| Arguments: tobytes order | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: cos | 8 × 3, float64 | 375.0 | 200.0 | 1.88× faster |
| Output reuse: trunc | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: floor | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: ceil | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: isfinite | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| square | 3 elements | 240.0 | 128.0 | 1.88× faster |
| arcsinh | 3 elements | 255.0 | 136.0 | 1.88× faster |
| unique: return counts | 512 elements | 7,560.0 | 4,030.0 | 1.88× faster |
| logical and | 1,024 elements | 790.5 | 421.0 | 1.88× faster |
| Output reuse: fabs | 8 × 3, float64 | 310.0 | 165.0 | 1.88× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,900.0 | 5,800.0 | 1.88× faster |
| Output reuse: arccos | 8 × 3, float64 | 395.0 | 210.0 | 1.88× faster |
| integer minimum | 1,024 elements, int64 | 459.0 | 244.0 | 1.88× faster |
| 2D vector subtraction | pre-existing rows | 264.5 | 140.4 | 1.88× faster |
| sinh | 3 elements | 252.0 | 133.5 | 1.89× faster |
| ndim | 1,024 elements | 168.0 | 89.0 | 1.89× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,600.0 | 5,600.0 | 1.89× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,650.0 | 1,400.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 530.0 | 280.0 | 1.89× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 530.0 | 280.0 | 1.89× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 220.9 | 116.5 | 1.90× faster |
| ndim | 3 elements | 168.0 | 88.5 | 1.90× faster |
| fmin | 3 elements | 273.5 | 144.0 | 1.90× faster |
| atleast 2d | 3 elements | 378.0 | 199.0 | 1.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,900.0 | 1,000.0 | 1.90× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,280.0 | 1,200.0 | 1.90× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,300.0 | 5,400.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| Arguments: take wrap | 8 × 3, float64 | 840.0 | 440.0 | 1.91× faster |
| Output reuse: log10 | 8 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| rint | 3 elements | 230.5 | 120.5 | 1.91× faster |
| Output reuse: sinh | 8 × 3, float64 | 440.0 | 230.0 | 1.91× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,110.0 | 15,205.0 | 1.91× faster |
| atleast 2d | 1,024 elements | 376.5 | 196.5 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,400.0 | 4,900.0 | 1.92× faster |
| integer power | 1,024 elements, int64 | 1,637.2 | 852.2 | 1.92× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,200.0 | 5,300.0 | 1.92× faster |
| Output reuse: not equal | 512 × 3, float64 | 655.0 | 340.0 | 1.93× faster |
| Output reuse: left shift | 512 × 3, int64 | 790.0 | 410.0 | 1.93× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,850.0 | 960.0 | 1.93× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 540.0 | 280.0 | 1.93× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,000.0 | 5,700.0 | 1.93× faster |
| empty like | 3 elements | 207.5 | 107.5 | 1.93× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,450.0 | 1.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,500.0 | 4,900.0 | 1.94× faster |
| exp | 1,024 elements | 3,150.0 | 1,621.0 | 1.94× faster |
| Output reuse: clip | 512 × 3, float64 | 1,810.0 | 930.0 | 1.95× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 2,000.0 | 1.95× faster |
| Output reuse: tan | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| Output reuse: right shift | 512 × 3, int64 | 780.0 | 400.0 | 1.95× faster |
| integer negative | 1,024 elements, int64 | 358.2 | 183.4 | 1.95× faster |
| linalg.norm | 1,024 elements | 1,185.5 | 606.9 | 1.95× faster |
| Output reuse: tan | 512 × 3, float64 | 6,110.0 | 3,125.0 | 1.96× faster |
| Array method: min | 1,024 elements | 469.2 | 239.7 | 1.96× faster |
| integer divide | 1,024 elements, int64 | 1,213.6 | 618.1 | 1.96× faster |
| log1p | 3 elements | 242.5 | 123.5 | 1.96× faster |
| log10 | 3 elements | 245.5 | 125.0 | 1.96× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,750.0 | 1,400.0 | 1.96× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,750.0 | 1,400.0 | 1.96× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,950.0 | 1,500.0 | 1.97× faster |
| arctan2 | 3 elements | 256.3 | 130.3 | 1.97× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,273.0 | 644.7 | 1.97× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 5,600.0 | 1.98× faster |
| Output reuse: take | 8 × 3, float64 | 1,130.0 | 570.0 | 1.98× faster |
| arcsin | 3 elements | 245.0 | 123.5 | 1.98× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 6,250.0 | 1.98× faster |
| floor divide | 3 elements | 249.8 | 125.7 | 1.99× faster |
| Array method: max | 1,024 elements | 480.7 | 241.3 | 1.99× faster |
| Output reuse: power | 512 × 3, float64 | 10,120.0 | 5,075.0 | 1.99× faster |
| integer operator.power | 1,024 elements, int64 | 1,591.2 | 797.2 | 2.00× faster |
| bincount | 1,024 elements | 1,283.5 | 643.0 | 2.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,200.0 | 2,100.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,800.0 | 2,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,550.0 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,800.0 | 5,400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 550.0 | 2.00× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,400.0 | 7,700.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 900.0 | 450.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 900.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 550.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 580.0 | 290.0 | 2.00× faster |
| Output reuse: floor divide | 8 × 3, float64 | 520.0 | 260.0 | 2.00× faster |
| Output reuse: invert | 8 × 3, int64 | 320.0 | 160.0 | 2.00× faster |
| Output reuse: invert | 512 × 3, int64 | 600.0 | 300.0 | 2.00× faster |
| expm1 | 3 elements | 244.0 | 122.0 | 2.00× faster |
| integer operator.negative | 1,024 elements, int64 | 375.6 | 187.3 | 2.01× faster |
| true divide | 3 elements | 248.9 | 124.0 | 2.01× faster |
| log2 | 3 elements | 239.0 | 119.0 | 2.01× faster |
| abs | 1,024 elements | 362.2 | 180.2 | 2.01× faster |
| logical not | 1,024 elements | 672.3 | 333.8 | 2.01× faster |
| Output reuse: exp | 512 × 3, float64 | 4,855.0 | 2,410.0 | 2.01× faster |
| integer true divide | 1,024 elements, int64 | 1,340.3 | 663.3 | 2.02× faster |
| arctan | 3 elements | 241.5 | 119.5 | 2.02× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,450.0 | 2,200.0 | 2.02× faster |
| copy | 1,024 elements | 483.5 | 239.0 | 2.02× faster |
| operator.divmod | 3 elements | 577.6 | 285.4 | 2.02× faster |
| logical xor | 3 elements | 247.3 | 121.6 | 2.03× faster |
| where(condition): 1d | 512 elements | 1,200.0 | 590.0 | 2.03× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,850.0 | 1,400.0 | 2.04× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,850.0 | 1,400.0 | 2.04× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,900.0 | 5,350.5 | 2.04× faster |
| log | 3 elements | 241.5 | 118.5 | 2.04× faster |
| not equal | 3 elements | 248.7 | 122.0 | 2.04× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,800.0 | 10,200.0 | 2.04× faster |
| Output reuse: remainder | 8 × 3, float64 | 510.0 | 250.0 | 2.04× faster |
| arange | 3 elements | 269.0 | 131.7 | 2.04× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 31,055.0 | 15,200.0 | 2.04× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 2,100.0 | 2.05× faster |
| integer equal | 3 elements, int64 | 260.4 | 127.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,900.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,900.0 | 2.05× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,700.0 | 5,700.0 | 2.05× faster |
| integer pow | 1,024 elements, int64 | 1,659.0 | 808.1 | 2.05× faster |
| absolute | 1,024 elements | 373.1 | 181.6 | 2.05× faster |
| Array method: astype | 3 elements | 222.8 | 108.0 | 2.06× faster |
| integer add | 1,024 elements, int64 | 488.4 | 236.6 | 2.06× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,380.0 | 15,185.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,550.0 | 2,200.0 | 2.07× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,450.0 | 2.07× faster |
| fmin.different | 3 elements | 239.0 | 115.5 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,800.0 | 2,800.0 | 2.07× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,300.0 | 2.08× faster |
| exp | 3 elements | 243.0 | 117.0 | 2.08× faster |
| Output reuse: right shift | 8 × 3, int64 | 520.0 | 250.0 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,250.0 | 600.0 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,600.0 | 6,500.0 | 2.09× faster |
| less equal | 3 elements | 249.5 | 119.2 | 2.09× faster |
| diagonal | 1 × 3 | 521.0 | 248.5 | 2.10× faster |
| Output reuse: take | 512 × 3, float64 | 2,055.0 | 980.0 | 2.10× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,490.0 | 710.0 | 2.10× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,050.0 | 500.0 | 2.10× faster |
| Array protocol: pickle | 3 int64 elements | 4,010.5 | 1,909.7 | 2.10× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,220.0 | 580.0 | 2.10× faster |
| column stack | 1,024 elements | 1,661.5 | 789.5 | 2.10× faster |
| signbit | 3 elements | 240.0 | 114.0 | 2.11× faster |
| isinf | 3 elements | 239.0 | 113.5 | 2.11× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,950.0 | 1,400.0 | 2.11× faster |
| logical and | 3 elements | 248.9 | 117.9 | 2.11× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,250.0 | 5,800.0 | 2.11× faster |
| logical or | 3 elements | 260.3 | 123.2 | 2.11× faster |
| maximum | 3 elements | 248.6 | 117.5 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| integer floor divide | 3 elements, int64 | 267.8 | 126.4 | 2.12× faster |
| integer divmod | 3 elements, int64 | 636.7 | 300.5 | 2.12× faster |
| Output reuse: left shift | 8 × 3, int64 | 530.0 | 250.0 | 2.12× faster |
| diagonal | 32 × 32 | 529.0 | 249.5 | 2.12× faster |
| normalize | 1,024 elements | 1,944.0 | 916.8 | 2.12× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,300.0 | 5,800.0 | 2.12× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 403.5 | 190.0 | 2.12× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,800.0 | 3,200.0 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 1,600.0 | 2.12× faster |
| isscalar | 3 elements | 541.5 | 254.5 | 2.13× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,550.0 | 2.13× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,900.0 | 2,300.0 | 2.13× faster |
| floor | 3 elements | 216.7 | 101.6 | 2.13× faster |
| frombuffer | 3 elements | 223.0 | 104.5 | 2.13× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,600.0 | 5,900.0 | 2.14× faster |
| isfinite | 3 elements | 243.5 | 114.0 | 2.14× faster |
| expm1 | 1,024 elements | 3,862.5 | 1,807.5 | 2.14× faster |
| isscalar | 1,024 elements | 529.0 | 247.5 | 2.14× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,000.0 | 2.14× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,000.0 | 2.14× faster |
| frombuffer | 1,024 elements | 221.5 | 103.5 | 2.14× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 2,050.0 | 2.15× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,100.0 | 6,100.0 | 2.15× faster |
| ceil | 3 elements | 217.8 | 101.4 | 2.15× faster |
| 2D vector component-wise division | pre-existing rows | 266.2 | 123.7 | 2.15× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| hypot | 3 elements | 242.3 | 112.3 | 2.16× faster |
| integer operator.add | 1,024 elements, int64 | 524.5 | 242.5 | 2.16× faster |
| negative | 1,024 elements | 392.8 | 181.5 | 2.16× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,000.0 | 6,000.0 | 2.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,040.0 | 480.0 | 2.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| isnan | 3 elements | 246.0 | 113.5 | 2.17× faster |
| Output reuse: stack | 512 × 3, float64 | 4,715.0 | 2,175.0 | 2.17× faster |
| minimum | 3 elements | 244.4 | 112.7 | 2.17× faster |
| left shift | 3 elements | 247.0 | 113.8 | 2.17× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,600.0 | 5,800.0 | 2.17× faster |
| squeeze | 1 × 16 × 64 | 236.0 | 108.5 | 2.18× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,750.0 | 5,400.0 | 2.18× faster |
| integer not equal | 3 elements, int64 | 275.6 | 126.6 | 2.18× faster |
| 3D vector component-wise division | pre-existing rows | 271.7 | 124.8 | 2.18× faster |
| tan | 3 elements | 223.0 | 102.4 | 2.18× faster |
| integer greater equal | 3 elements, int64 | 263.8 | 121.1 | 2.18× faster |
| bitwise or | 3 elements | 241.4 | 110.7 | 2.18× faster |
| bitwise xor | 3 elements | 238.9 | 109.5 | 2.18× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 550.0 | 2.18× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,000.0 | 5,500.0 | 2.18× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,900.0 | 5,450.5 | 2.18× faster |
| size | 1,024 elements | 207.0 | 94.5 | 2.19× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,400.0 | 5,200.0 | 2.19× faster |
| integer pow | 3 elements, int64 | 268.5 | 122.4 | 2.19× faster |
| integer multiply | 3 elements, int64 | 247.9 | 112.9 | 2.20× faster |
| empty like | 1,024 elements | 235.0 | 107.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Arguments: astype dtype | 8 × 3, float64 | 275.0 | 125.0 | 2.20× faster |
| greater equal | 3 elements | 257.9 | 117.2 | 2.20× faster |
| cos | 3 elements | 218.2 | 99.1 | 2.20× faster |
| integer less equal | 3 elements, int64 | 265.7 | 120.0 | 2.21× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| right shift | 3 elements | 241.9 | 109.2 | 2.22× faster |
| size | 3 elements | 209.5 | 94.5 | 2.22× faster |
| equal | 3 elements | 255.7 | 115.2 | 2.22× faster |
| arccos | 3 elements | 218.3 | 98.3 | 2.22× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 9,500.0 | 2.22× faster |
| bitwise and | 3 elements | 244.2 | 109.9 | 2.22× faster |
| greater | 3 elements | 248.5 | 111.7 | 2.22× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,400.0 | 8,700.0 | 2.23× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,770.0 | 1,240.0 | 2.23× faster |
| interp.periodic | 1,024 elements | 24,626.5 | 11,017.5 | 2.24× faster |
| sin | 3 elements | 218.3 | 97.4 | 2.24× faster |
| invert | 3 elements | 212.6 | 94.7 | 2.24× faster |
| integer power | 3 elements, int64 | 272.7 | 121.3 | 2.25× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 2,800.0 | 2.25× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| in-place bitwise or | 3 elements | 900.0 | 400.0 | 2.25× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,575.0 | 700.0 | 2.25× faster |
| bitwise not | 3 elements | 213.8 | 94.8 | 2.26× faster |
| Output reuse: subtract | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| tan | 1,024 elements | 4,733.2 | 2,087.2 | 2.27× faster |
| integer remainder | 3 elements, int64 | 273.5 | 120.5 | 2.27× faster |
| copy | 3 elements | 328.0 | 144.5 | 2.27× faster |
| integer add | 3 elements, int64 | 254.1 | 111.9 | 2.27× faster |
| Output reuse: hypot | 8 × 3, float64 | 500.0 | 220.0 | 2.27× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,450.0 | 2.28× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 410.0 | 180.0 | 2.28× faster |
| bitwise invert | 3 elements | 215.8 | 94.7 | 2.28× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 2,800.0 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,400.0 | 2.29× faster |
| Output reuse: expm1 | 512 × 3, float64 | 6,150.0 | 2,690.0 | 2.29× faster |
| integer mod | 3 elements, int64 | 267.3 | 116.6 | 2.29× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 1,700.0 | 2.29× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,240.0 | 540.0 | 2.30× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,150.0 | 500.0 | 2.30× faster |
| less | 3 elements | 260.8 | 113.3 | 2.30× faster |
| integer positive | 3 elements, int64 | 213.3 | 92.5 | 2.31× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,650.0 | 5,050.0 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,600.0 | 2.31× faster |
| integer subtract | 3 elements, int64 | 245.1 | 105.5 | 2.32× faster |
| integer abs | 1,024 elements, int64 | 431.9 | 185.8 | 2.32× faster |
| integer negative | 3 elements, int64 | 219.5 | 94.2 | 2.33× faster |
| integer operator.not equal | 3 elements, int64 | 276.0 | 118.3 | 2.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,030.0 | 440.0 | 2.34× faster |
| positive | 3 elements | 216.6 | 92.4 | 2.34× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,080.0 | 460.0 | 2.35× faster |
| copysign | 1,024 elements | 701.5 | 298.5 | 2.35× faster |
| Output reuse: add | 8 × 3, float64 | 435.0 | 185.0 | 2.35× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,150.0 | 6,000.0 | 2.36× faster |
| Output reuse: power | 8 × 3, float64 | 590.0 | 250.0 | 2.36× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,100.0 | 2.36× faster |
| integer positive | 1,024 elements, int64 | 436.8 | 184.5 | 2.37× faster |
| arccos | 1,024 elements | 4,273.5 | 1,804.8 | 2.37× faster |
| result type | 3 elements | 174.8 | 73.8 | 2.37× faster |
| Arguments: tobytes order | 512 × 3, float64 | 830.0 | 350.0 | 2.37× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| integer operator.equal | 3 elements, int64 | 271.0 | 114.0 | 2.38× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,900.0 | 2,900.0 | 2.38× faster |
| integer less | 3 elements, int64 | 283.6 | 119.0 | 2.38× faster |
| integer operator.greater equal | 3 elements, int64 | 267.9 | 112.4 | 2.38× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,555.0 | 1,490.0 | 2.39× faster |
| operator.floordiv | 3 elements | 276.7 | 115.9 | 2.39× faster |
| Output reuse: divide | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| Output reuse: maximum | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| Output reuse: minimum | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| logical not | 3 elements | 221.7 | 92.3 | 2.40× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,010.0 | 420.0 | 2.40× faster |
| integer absolute | 1,024 elements, int64 | 447.1 | 185.6 | 2.41× faster |
| integer absolute | 3 elements, int64 | 217.8 | 90.4 | 2.41× faster |
| Output reuse: cos | 512 × 3, float64 | 5,810.0 | 2,410.0 | 2.41× faster |
| Output reuse: vecdot | 8 × 3, float64 | 700.0 | 290.0 | 2.41× faster |
| vstack | 1,024 elements | 1,594.0 | 659.5 | 2.42× faster |
| where(condition): 2d | 512 × 2 | 4,380.0 | 1,810.0 | 2.42× faster |
| integer operator.power | 3 elements, int64 | 262.9 | 108.6 | 2.42× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| Output reuse: fmin | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| sign | 3 elements | 230.3 | 95.1 | 2.42× faster |
| integer greater | 3 elements, int64 | 284.1 | 117.2 | 2.42× faster |
| 2D vector absolute value | pre-existing rows | 221.0 | 91.1 | 2.43× faster |
| searchsorted | 1,024 elements | 9,140.0 | 3,765.0 | 2.43× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,015.0 | 830.0 | 2.43× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| Array method: prod | 3 elements | 447.5 | 184.0 | 2.43× faster |
| integer maximum | 3 elements, int64 | 246.3 | 101.1 | 2.44× faster |
| operator.xor | 3 elements | 278.3 | 114.2 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,600.0 | 3,115.0 | 2.44× faster |
| integer operator.less equal | 3 elements, int64 | 278.6 | 114.1 | 2.44× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,050.0 | 430.0 | 2.44× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,370.0 | 970.0 | 2.44× faster |
| integer operator.less | 3 elements, int64 | 277.4 | 113.5 | 2.44× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 450.0 | 2.44× faster |
| result type | 1,024 elements | 173.5 | 70.9 | 2.45× faster |
| integer operator.bitwise or | 3 elements, int64 | 269.7 | 110.2 | 2.45× faster |
| log10 | 1,024 elements | 5,285.5 | 2,158.0 | 2.45× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,150.0 | 7,800.0 | 2.46× faster |
| negative | 3 elements | 217.0 | 88.2 | 2.46× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| 3D vector absolute value | pre-existing rows | 218.4 | 88.6 | 2.47× faster |
| integer operator.positive | 1,024 elements, int64 | 455.3 | 184.7 | 2.47× faster |
| integer operator.bitwise and | 3 elements, int64 | 275.8 | 111.8 | 2.47× faster |
| integer minimum | 3 elements, int64 | 262.8 | 106.5 | 2.47× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 850.0 | 2.47× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 850.0 | 2.47× faster |
| integer operator.greater | 3 elements, int64 | 277.2 | 112.2 | 2.47× faster |
| Output reuse: multiply | 8 × 3, float64 | 445.0 | 180.0 | 2.47× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,990.0 | 3,230.0 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,400.0 | 4,200.0 | 2.48× faster |
| Arguments: unique equal nan | 512 elements | 6,955.0 | 2,805.0 | 2.48× faster |
| operator.left shift | 3 elements | 271.1 | 109.3 | 2.48× faster |
| sqrt | 3 elements | 215.9 | 87.0 | 2.48× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,450.0 | 2.48× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,450.0 | 3,800.0 | 2.49× faster |
| bitwise invert | 1,024 elements | 440.8 | 177.1 | 2.49× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,200.0 | 6,500.0 | 2.49× faster |
| invert | 1,024 elements | 444.4 | 178.2 | 2.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,000.0 | 6,400.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,750.0 | 700.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,775.0 | 2,710.0 | 2.50× faster |
| operator.right shift | 3 elements | 271.0 | 108.3 | 2.50× faster |
| integer operator.invert | 1,024 elements, int64 | 452.3 | 180.5 | 2.51× faster |
| shape | 1,024 elements | 182.0 | 72.5 | 2.51× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,200.5 | 6,450.0 | 2.51× faster |
| Array method: max | 3 elements | 387.0 | 153.9 | 2.51× faster |
| repeat | 1,024 elements | 1,968.0 | 782.5 | 2.52× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,550.0 | 2.52× faster |
| integer abs | 3 elements, int64 | 225.9 | 89.7 | 2.52× faster |
| absolute | 3 elements | 220.9 | 87.7 | 2.52× faster |
| abs | 3 elements | 221.3 | 87.8 | 2.52× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,900.0 | 5,900.0 | 2.53× faster |
| bitwise not | 1,024 elements | 441.7 | 174.4 | 2.53× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,950.0 | 5,900.0 | 2.53× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,400.0 | 4,100.0 | 2.54× faster |
| integer operator.remainder | 3 elements, int64 | 272.3 | 107.3 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,550.0 | 610.0 | 2.54× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,450.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| Output reuse: fmax | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,250.0 | 2.56× faster |
| integer operator.invert | 3 elements, int64 | 233.5 | 91.2 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,050.0 | 800.0 | 2.56× faster |
| integer operator.positive | 3 elements, int64 | 242.3 | 94.5 | 2.56× faster |
| integer operator.add | 3 elements, int64 | 267.5 | 104.3 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,500.0 | 3,700.0 | 2.57× faster |
| integer operator.multiply | 3 elements, int64 | 273.1 | 106.3 | 2.57× faster |
| integer operator.negative | 3 elements, int64 | 235.6 | 91.7 | 2.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 3D vector unary plus | pre-existing rows | 231.7 | 90.0 | 2.57× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,450.0 | 950.0 | 2.58× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 750.0 | 290.0 | 2.59× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 850.0 | 2.59× faster |
| unravel index | 3 elements | 501.0 | 193.5 | 2.59× faster |
| column stack | 3 elements | 1,116.5 | 431.0 | 2.59× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,760.0 | 1,450.0 | 2.59× faster |
| integer operator.absolute | 1,024 elements, int64 | 460.3 | 177.4 | 2.59× faster |
| bool | scalar 1,024 | 185.0 | 71.0 | 2.61× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,250.0 | 2.61× faster |
| integer operator.subtract | 3 elements, int64 | 285.4 | 109.2 | 2.61× faster |
| unravel index | 1,024 elements | 1,784.0 | 682.5 | 2.61× faster |
| Array method: min | 3 elements | 390.2 | 149.2 | 2.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| Output reuse: round | 8 × 3, float64 | 785.0 | 300.0 | 2.62× faster |
| 2D vector unary plus | pre-existing rows | 234.8 | 89.7 | 2.62× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,800.0 | 4,500.0 | 2.62× faster |
| 2D vector negation | pre-existing rows | 234.5 | 89.4 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| Output reuse: copysign | 8 × 3, float64 | 460.0 | 175.0 | 2.63× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,920.0 | 1,490.0 | 2.63× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 4,100.0 | 2.63× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| cos | 1,024 elements | 4,206.5 | 1,594.9 | 2.64× faster |
| shape | 3 elements | 182.0 | 69.0 | 2.64× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 4,050.0 | 2.64× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 4,200.0 | 2.64× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,850.0 | 700.0 | 2.64× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 420.0 | 2.64× faster |
| Output reuse: sum | 512 × 3, float64 | 4,750.0 | 1,790.0 | 2.65× faster |
| array equiv | 1,024 elements | 1,273.0 | 478.5 | 2.66× faster |
| integer operator.absolute | 3 elements, int64 | 232.8 | 87.5 | 2.66× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| bool | scalar 3 | 191.0 | 71.5 | 2.67× faster |
| sinh | 1,024 elements | 6,422.0 | 2,404.0 | 2.67× faster |
| sin out | 512 elements | 2,250.0 | 840.0 | 2.68× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,950.0 | 1,100.0 | 2.68× faster |
| full | 1,024 elements | 709.5 | 264.5 | 2.68× faster |
| ones | 1,024 elements | 770.3 | 287.1 | 2.68× faster |
| around.decimals | 3 elements | 1,576.5 | 587.5 | 2.68× faster |
| round.decimals | 3 elements | 1,594.5 | 594.0 | 2.68× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,935.0 | 720.0 | 2.69× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 850.0 | 2.71× faster |
| Output reuse: equal | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| Output reuse: not equal | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,110.0 | 410.0 | 2.71× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,800.0 | 4,350.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,100.0 | 405.0 | 2.72× faster |
| nonzero | 3 elements | 418.0 | 153.0 | 2.73× faster |
| array equal | 1,024 elements | 1,076.5 | 394.0 | 2.73× faster |
| diag | 32 elements | 958.5 | 349.0 | 2.75× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,750.0 | 1,000.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,950.0 | 4,700.0 | 2.76× faster |
| sin | 1,024 elements | 3,913.7 | 1,419.4 | 2.76× faster |
| Arguments: reshape copy | 8 × 3, float64 | 800.0 | 290.0 | 2.76× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,050.0 | 2.76× faster |
| Output reuse: less | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| Output reuse: less equal | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| Output reuse: greater | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| Output reuse: greater equal | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,135.0 | 410.0 | 2.77× faster |
| reshape | 1,024 elements | 541.5 | 195.5 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,175.0 | 780.0 | 2.79× faster |
| Array method: any | 3 elements | 725.0 | 260.0 | 2.79× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| arctan2 | 1,024 elements | 8,381.4 | 2,991.7 | 2.80× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,825.0 | 650.0 | 2.81× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 303.5 | 108.0 | 2.81× faster |
| count nonzero | 3 elements | 220.0 | 78.0 | 2.82× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,800.0 | 1,700.0 | 2.82× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,850.0 | 655.0 | 2.82× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,180.0 | 770.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,270.0 | 800.0 | 2.84× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,100.0 | 2,500.0 | 2.84× faster |
| Arguments: index range | 512 × 3, float64 | 17,980.0 | 6,320.0 | 2.84× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,100.0 | 4,600.0 | 2.85× faster |
| outer | 1,024 elements | 6,463.5 | 2,263.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,000.0 | 4,200.0 | 2.86× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,300.0 | 5,700.0 | 2.86× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,545.0 | 540.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,150.0 | 1,100.0 | 2.86× faster |
| Output reuse: sin | 512 × 3, float64 | 6,160.0 | 2,150.0 | 2.87× faster |
| full like | 1,024 elements | 850.0 | 296.5 | 2.87× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,190.0 | 415.0 | 2.87× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 1,150.0 | 2.87× faster |
| vstack | 3 elements | 1,286.0 | 448.0 | 2.87× faster |
| all | 1,024 elements | 1,299.6 | 452.1 | 2.87× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,100.0 | 4,200.0 | 2.88× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,645.0 | 570.0 | 2.89× faster |
| Arguments: interp period | 512 elements | 9,380.0 | 3,250.0 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,600.0 | 900.0 | 2.89× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.0 | 900.0 | 2.89× faster |
| Output reuse: sinh | 512 × 3, float64 | 10,260.0 | 3,550.0 | 2.89× faster |
| 3D vector negation | pre-existing rows | 247.8 | 85.2 | 2.91× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 600.0 | 2.92× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 600.0 | 2.92× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,750.0 | 600.0 | 2.92× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,700.0 | 1,600.0 | 2.94× faster |
| diag | 3 elements | 758.0 | 258.0 | 2.94× faster |
| eye | 32 × 32 | 1,008.0 | 341.5 | 2.95× faster |
| Output reuse: positive | 512 × 3, float64 | 860.0 | 290.0 | 2.97× faster |
| Array method: sum | 1,024 elements | 529.7 | 178.5 | 2.97× faster |
| transpose | 1 × 3 | 314.5 | 105.5 | 2.98× faster |
| nanmax | 1,024 elements, finite/NaN | 1,827.5 | 612.0 | 2.99× faster |
| nanmin | 1,024 elements, finite/NaN | 1,832.5 | 613.5 | 2.99× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| transpose | 16 × 64 | 316.5 | 105.5 | 3.00× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,840.0 | 4,935.0 | 3.01× faster |
| Output reuse: std | 512 × 3, float64 | 14,630.0 | 4,850.0 | 3.02× faster |
| int64 | scalar 3 | 214.5 | 71.0 | 3.02× faster |
| int64 | scalar 1,024 | 213.5 | 70.5 | 3.03× faster |
| intp | scalar 1,024 | 213.5 | 70.5 | 3.03× faster |
| array equiv | 3 elements | 1,043.0 | 343.0 | 3.04× faster |
| intp | scalar 3 | 214.5 | 70.5 | 3.04× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,130.0 | 700.0 | 3.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,240.0 | 735.0 | 3.05× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,750.0 | 900.0 | 3.06× faster |
| eye | 2 × 2 | 744.5 | 243.0 | 3.06× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,650.0 | 850.0 | 3.12× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,650.0 | 850.0 | 3.12× faster |
| reshape | 3 elements | 555.0 | 178.0 | 3.12× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 800.0 | 3.12× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 800.0 | 3.12× faster |
| isneginf | 1,024 elements | 1,084.0 | 346.5 | 3.13× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,200.0 | 2,300.0 | 3.13× faster |
| squared distance | 1,024 elements | 1,347.7 | 430.5 | 3.13× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| diff | 1,024 elements | 1,610.5 | 512.5 | 3.14× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,300.0 | 2,000.0 | 3.15× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,250.0 | 2,300.0 | 3.15× faster |
| Array protocol: iter | 1,024 int64 elements | 22,001.0 | 6,978.6 | 3.15× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,695.0 | 4,960.0 | 3.16× faster |
| stack | 1,024 elements | 1,797.2 | 567.9 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,150.0 | 5,100.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 850.0 | 3.18× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,700.0 | 2,100.0 | 3.19× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,085.0 | 2,220.0 | 3.19× faster |
| random.rand | 3 elements | 409.0 | 128.0 | 3.20× faster |
| divmod | 3 elements | 547.1 | 171.2 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| random.randint | 1,024 elements | 8,781.0 | 2,741.5 | 3.20× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,700.0 | 2,400.0 | 3.21× faster |
| Output reuse: stack | 8 × 3, float64 | 1,750.0 | 545.0 | 3.21× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,750.0 | 2,100.0 | 3.21× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,100.0 | 2,200.0 | 3.23× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 390.4 | 120.9 | 3.23× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 650.0 | 3.23× faster |
| Output reuse: clip | 8 × 3, float64 | 1,455.0 | 450.0 | 3.23× faster |
| Array protocol: reversed | 1,024 int64 elements | 22,872.5 | 7,068.0 | 3.24× faster |
| sort | 3 elements, non-monotonic | 610.5 | 188.5 | 3.24× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,200.0 | 5,000.0 | 3.24× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| Arguments: index range | 8 × 3, float64 | 1,430.0 | 440.0 | 3.25× faster |
| Array method: sum | 3 elements | 366.7 | 112.5 | 3.26× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,650.0 | 4,800.0 | 3.26× faster |
| Array protocol: repr | 1,024 int64 elements | 17,697.5 | 5,419.8 | 3.27× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,830.0 | 560.0 | 3.27× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,200.0 | 2,200.0 | 3.27× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,800.0 | 550.0 | 3.27× faster |
| positive | 1,024 elements | 604.2 | 184.3 | 3.28× faster |
| Array protocol: iter | 3 int64 elements | 457.3 | 139.2 | 3.29× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,250.0 | 380.0 | 3.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,850.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,600.0 | 2,300.0 | 3.30× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,650.0 | 800.0 | 3.31× faster |
| Output reuse: mean | 512 × 3, float64 | 5,940.0 | 1,790.0 | 3.32× faster |
| array equal | 3 elements | 846.5 | 255.0 | 3.32× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,260.0 | 680.0 | 3.32× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| fliplr | 3 elements | 275.5 | 82.5 | 3.34× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,350.0 | 1,000.0 | 3.35× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,700.0 | 2,000.0 | 3.35× faster |
| Arguments: std correction | 512 × 3, float64 | 15,680.0 | 4,680.0 | 3.35× faster |
| trace | 32 × 32 | 768.5 | 229.0 | 3.36× faster |
| cumprod | 1,024 elements | 4,611.3 | 1,372.7 | 3.36× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| matmul | 3 elements | 449.9 | 133.2 | 3.38× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,300.0 | 3.38× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,300.0 | 3.38× faster |
| trace | 1 × 3 | 755.0 | 223.0 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 1,150.0 | 3.39× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,800.0 | 2,000.0 | 3.40× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 630.0 | 185.0 | 3.41× faster |
| fliplr | 1,024 elements | 278.0 | 81.5 | 3.41× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,150.0 | 1,800.0 | 3.42× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,050.0 | 600.0 | 3.42× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,030.0 | 300.0 | 3.43× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,925.0 | 560.0 | 3.44× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,100.0 | 900.0 | 3.44× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,550.0 | 1,900.0 | 3.45× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,300.0 | 3.46× faster |
| argmax | 1,024 elements | 1,045.5 | 301.5 | 3.47× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,050.0 | 590.0 | 3.47× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 800.0 | 230.0 | 3.48× faster |
| linspace: dtype=float64 | 512 samples | 3,585.0 | 1,030.0 | 3.48× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,100.0 | 4,600.0 | 3.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,700.0 | 2,200.0 | 3.50× faster |
| moveaxis | 1 × 3 | 2,113.5 | 602.5 | 3.51× faster |
| Arguments: searchsorted right | 512 elements | 775.0 | 220.0 | 3.52× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,150.0 | 610.0 | 3.52× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,570.0 | 1,580.0 | 3.53× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 500.0 | 141.7 | 3.53× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 1,950.0 | 3.54× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 1,950.0 | 3.54× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,300.0 | 3.54× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,770.0 | 500.0 | 3.54× faster |
| frombuffer.offset | 3 elements | 412.5 | 116.5 | 3.54× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| Array method: any | 1,024 elements | 876.5 | 246.5 | 3.56× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| 2D vector addition | indexed row, tuple as left operand | 508.8 | 142.2 | 3.58× faster |
| nonzero | 1,024 elements | 2,284.0 | 637.5 | 3.58× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,150.0 | 600.0 | 3.58× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 860.0 | 240.0 | 3.58× faster |
| Arguments: full like shape | 8 × 3, float64 | 860.0 | 240.0 | 3.58× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,080.0 | 580.0 | 3.59× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 498.4 | 138.9 | 3.59× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| broadcast arrays | 1,024 elements | 945.0 | 262.5 | 3.60× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,805.0 | 500.0 | 3.61× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,250.0 | 900.0 | 3.61× faster |
| frombuffer.offset | 1,024 elements | 419.0 | 116.0 | 3.61× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,900.0 | 800.0 | 3.62× faster |
| Arguments: ones like shape | 8 × 3, float64 | 870.0 | 240.0 | 3.62× faster |
| flatnonzero | 3 elements | 766.0 | 211.0 | 3.63× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 1,900.0 | 3.63× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,200.0 | 1,700.0 | 3.65× faster |
| ones like | 1,024 elements | 1,032.5 | 283.0 | 3.65× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,050.0 | 560.0 | 3.66× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 3D vector addition | indexed row, tuple as left operand | 524.9 | 142.9 | 3.67× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 1,900.0 | 3.68× faster |
| vecdot | 3 elements | 402.0 | 109.0 | 3.69× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,850.0 | 500.0 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,350.0 | 900.0 | 3.72× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 533.4 | 143.1 | 3.73× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 530.2 | 142.0 | 3.73× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,905.0 | 510.0 | 3.74× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 8,800.0 | 2,350.0 | 3.74× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| Output reuse: radians | 512 × 3, float64 | 1,765.0 | 470.0 | 3.76× faster |
| stack | 3 elements | 1,369.0 | 364.4 | 3.76× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,090.0 | 290.0 | 3.76× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 512.2 | 136.2 | 3.76× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,700.0 | 3.76× faster |
| integer true divide | 3 elements, int64 | 525.4 | 139.5 | 3.77× faster |
| broadcast arrays | 3 elements | 1,008.0 | 267.5 | 3.77× faster |
| distance | 1,024 elements | 1,725.5 | 457.7 | 3.77× faster |
| broadcast shapes | 1,024 elements | 923.0 | 244.5 | 3.78× faster |
| linspace: dtype=int64 | 512 samples | 4,305.0 | 1,140.0 | 3.78× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,115.0 | 560.0 | 3.78× faster |
| ix  | 1,024 elements | 1,647.3 | 435.8 | 3.78× faster |
| ravel multi index | 3 elements | 609.0 | 161.0 | 3.78× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 509.3 | 134.4 | 3.79× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 540.8 | 142.5 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,050.0 | 800.0 | 3.81× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,050.0 | 800.0 | 3.81× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,200.0 | 1,100.0 | 3.82× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,325.0 | 3,750.0 | 3.82× faster |
| hstack | 1,024 elements | 1,339.0 | 347.3 | 3.86× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,740.0 | 450.0 | 3.87× faster |
| linspace: dtype=bool | 512 samples | 3,795.0 | 980.0 | 3.87× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,400.0 | 3,200.0 | 3.88× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,400.0 | 3,200.0 | 3.88× faster |
| flatnonzero | 1,024 elements | 2,715.5 | 700.5 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,750.0 | 1,220.0 | 3.89× faster |
| meshgrid | two 32-element vectors | 7,912.5 | 2,030.5 | 3.90× faster |
| identity | 32 × 32 | 1,446.5 | 371.0 | 3.90× faster |
| Arguments: searchsorted right | 8 elements | 780.0 | 200.0 | 3.90× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,970.0 | 2,300.0 | 3.90× faster |
| diff | 3 elements | 1,369.5 | 351.0 | 3.90× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,930.0 | 750.0 | 3.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,300.0 | 1,100.0 | 3.91× faster |
| moveaxis | 16 × 64 | 2,207.0 | 564.5 | 3.91× faster |
| linspace: retstep=True | 512 samples | 3,285.0 | 840.0 | 3.91× faster |
| broadcast shapes | 3 elements | 946.0 | 241.5 | 3.92× faster |
| 2D vector addition | indexed row, tuple as right operand | 513.0 | 130.8 | 3.92× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 504.4 | 128.6 | 3.92× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,150.0 | 800.0 | 3.94× faster |
| Output reuse: var | 512 × 3, float64 | 14,225.0 | 3,610.0 | 3.94× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,130.0 | 540.0 | 3.94× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 525.5 | 133.1 | 3.95× faster |
| Output reuse: argmin | 8 × 3, float64 | 830.0 | 210.0 | 3.95× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,470.0 | 370.0 | 3.97× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 518.9 | 130.6 | 3.97× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,330.0 | 1,340.0 | 3.98× faster |
| Arguments: var ddof | 512 × 3, float64 | 15,130.0 | 3,800.0 | 3.98× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 523.1 | 131.2 | 3.99× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 528.4 | 132.4 | 3.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,800.0 | 3,200.0 | 4.00× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,295.0 | 1,320.0 | 4.01× faster |
| where | 1,024 elements | 1,071.9 | 266.7 | 4.02× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,500.0 | 3,100.0 | 4.03× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,925.0 | 1,220.0 | 4.04× faster |
| matmul | 1,024 elements | 882.8 | 218.4 | 4.04× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,650.0 | 900.0 | 4.06× faster |
| deg2rad | 1,024 elements | 1,179.4 | 290.1 | 4.07× faster |
| radians | 1,024 elements | 1,181.5 | 290.6 | 4.07× faster |
| identity | 2 × 2 | 1,096.0 | 268.0 | 4.09× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 432.8 | 105.8 | 4.09× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,270.0 | 310.0 | 4.10× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,420.0 | 590.0 | 4.10× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,765.0 | 430.0 | 4.10× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,365.0 | 1,060.0 | 4.12× faster |
| 2D vector addition | existing row, tuple as left operand | 434.5 | 105.3 | 4.13× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 425.1 | 102.7 | 4.14× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 441.6 | 106.6 | 4.14× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 29,160.0 | 7,035.0 | 4.14× faster |
| take | 3 elements | 698.5 | 168.5 | 4.15× faster |
| Output reuse: argmax | 8 × 3, float64 | 830.0 | 200.0 | 4.15× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,750.0 | 900.0 | 4.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| rollaxis | 16 × 64 | 517.0 | 124.0 | 4.17× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 436.9 | 104.7 | 4.17× faster |
| 3D vector addition | indexed row, tuple as right operand | 552.8 | 132.4 | 4.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| Array method: all | 3 elements | 610.7 | 145.3 | 4.20× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 437.0 | 103.7 | 4.21× faster |
| where | 3 elements | 511.9 | 121.4 | 4.22× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 445.9 | 105.7 | 4.22× faster |
| ix  | 3 elements | 1,755.9 | 416.2 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| Output reuse: amax | 512 × 3, float64 | 8,480.0 | 2,000.0 | 4.24× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,510.0 | 6,950.0 | 4.25× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,360.0 | 320.0 | 4.25× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 430.0 | 100.8 | 4.27× faster |
| 3D vector addition | existing row, tuple as left operand | 453.1 | 106.1 | 4.27× faster |
| 2D vector subtraction | existing row, tuple as right operand | 442.9 | 103.6 | 4.28× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| Arguments: var correction | 512 × 3, float64 | 14,965.0 | 3,490.0 | 4.29× faster |
| 2D vector addition | existing row, tuple as right operand | 444.4 | 103.5 | 4.29× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,650.0 | 850.0 | 4.29× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,150.0 | 500.0 | 4.30× faster |
| integer operator.matmul | 3 elements, int64 | 511.6 | 118.2 | 4.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| integer divide | 3 elements, int64 | 547.3 | 126.0 | 4.34× faster |
| 2D vector subtraction | existing row, tuple as left operand | 454.3 | 104.5 | 4.35× faster |
| integer operator.true divide | 3 elements, int64 | 537.6 | 123.6 | 4.35× faster |
| expand dims | 3 elements | 1,237.0 | 284.0 | 4.36× faster |
| 3D vector addition | existing row, tuple as right operand | 454.1 | 104.1 | 4.36× faster |
| 2D vector cross product | pre-existing rows | 346.0 | 79.1 | 4.37× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,200.0 | 960.0 | 4.38× faster |
| cumsum | 1,024 elements | 4,405.5 | 1,005.5 | 4.38× faster |
| 3D vector subtraction | existing row, tuple as left operand | 462.9 | 105.4 | 4.39× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 380.0 | 4.42× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| operator.matmul | 3 elements | 430.0 | 97.0 | 4.43× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,550.0 | 800.0 | 4.44× faster |
| ptp | 1,024 elements | 1,556.0 | 350.5 | 4.44× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,510.0 | 5,970.0 | 4.44× faster |
| zeros like: dtype=bool | 8 elements | 845.0 | 190.0 | 4.45× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,735.0 | 390.0 | 4.45× faster |
| unique: return index | 512 elements | 8,565.0 | 1,920.0 | 4.46× faster |
| 3D vector dot product | pre-existing rows | 347.3 | 77.5 | 4.48× faster |
| round | 1,024 elements | 851.1 | 189.9 | 4.48× faster |
| 3D vector subtraction | existing row, tuple as right operand | 468.2 | 104.3 | 4.49× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 480.2 | 106.8 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,860.0 | 635.0 | 4.50× faster |
| around | 1,024 elements | 898.5 | 199.0 | 4.52× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,240.0 | 1,160.0 | 4.52× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,770.0 | 390.0 | 4.54× faster |
| full like | 3 elements | 604.5 | 133.0 | 4.55× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 550.0 | 4.55× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,285.0 | 720.0 | 4.56× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,075.0 | 5,930.0 | 4.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 6,400.0 | 1,400.0 | 4.57× faster |
| linspace: endpoint=False | 512 samples | 3,000.0 | 655.1 | 4.58× faster |
| isposinf | 1,024 elements | 1,593.0 | 347.0 | 4.59× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,455.0 | 315.0 | 4.62× faster |
| full | 3 elements | 473.5 | 102.5 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| broadcast to | 1,024 elements | 1,677.0 | 361.0 | 4.65× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,490.0 | 320.0 | 4.66× faster |
| rollaxis | 1 × 3 | 580.0 | 124.0 | 4.68× faster |
| dot | 3 elements | 345.4 | 73.7 | 4.69× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,440.0 | 520.0 | 4.69× faster |
| zeros like | 1,024 elements | 904.5 | 192.7 | 4.69× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,205.0 | 895.0 | 4.70× faster |
| zeros like: dtype=bool | 512 elements | 895.0 | 190.0 | 4.71× faster |
| argwhere | 1,024 elements | 3,452.0 | 730.1 | 4.73× faster |
| clip | 1,024 elements | 1,647.0 | 348.3 | 4.73× faster |
| broadcast to | 3 elements | 1,700.0 | 359.0 | 4.74× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,815.0 | 380.0 | 4.78× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 750.0 | 4.80× faster |
| 2D vector dot product | pre-existing rows | 367.5 | 76.5 | 4.80× faster |
| array split | 1,024 elements | 4,403.0 | 912.5 | 4.83× faster |
| operator.matmul | 1,024 elements | 871.5 | 180.5 | 4.83× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,600.0 | 2,400.0 | 4.83× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,600.0 | 2,400.0 | 4.83× faster |
| interp | 1,024 elements | 3,396.0 | 700.5 | 4.85× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,910.0 | 1,010.0 | 4.86× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,905.0 | 1,620.0 | 4.88× faster |
| zeros like: dtype=float | 8 elements | 830.0 | 170.0 | 4.88× faster |
| interp | 3 elements | 561.5 | 115.0 | 4.88× faster |
| interp.unordered | 3 elements | 565.0 | 115.0 | 4.91× faster |
| Output reuse: prod | 512 × 3, float64 | 4,690.0 | 950.0 | 4.94× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,890.0 | 380.0 | 4.97× faster |
| dot | 1,024 elements | 824.5 | 165.3 | 4.99× faster |
| array | 1,024 elements | 18,385.0 | 3,682.9 | 4.99× faster |
| split | 1,024 elements | 5,185.5 | 1,038.5 | 4.99× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 800.0 | 5.00× faster |
| zeros like: dtype=int | 8 elements | 850.0 | 170.0 | 5.00× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,850.0 | 970.0 | 5.00× faster |
| rad2deg | 1,024 elements | 1,180.7 | 235.6 | 5.01× faster |
| degrees | 1,024 elements | 1,178.6 | 234.7 | 5.02× faster |
| repeat | 3 elements | 690.5 | 137.5 | 5.02× faster |
| squared length | 1,024 elements | 816.6 | 161.9 | 5.04× faster |
| Array method: mean | 1,024 elements | 1,561.5 | 308.5 | 5.06× faster |
| inner | 3 elements | 459.5 | 90.5 | 5.08× faster |
| meshgrid | two 3-element vectors | 7,274.5 | 1,423.5 | 5.11× faster |
| Arguments: prod dtype | 512 × 3, float64 | 5,170.0 | 1,010.0 | 5.12× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| array split | 3 elements | 4,050.5 | 787.5 | 5.14× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,475.0 | 480.0 | 5.16× faster |
| inner | 1,024 elements | 905.5 | 175.5 | 5.16× faster |
| zeros like: dtype=float | 512 elements | 1,035.0 | 200.0 | 5.17× faster |
| split | 3 elements | 4,669.5 | 901.0 | 5.18× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,955.0 | 570.0 | 5.18× faster |
| std | 1,024 elements | 6,075.0 | 1,170.0 | 5.19× faster |
| Output reuse: vecdot | 512 × 3, float64 | 9,530.0 | 1,820.0 | 5.24× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| Output reuse: nanmin | 512 × 3, float64 | 8,990.0 | 1,700.0 | 5.29× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,060.0 | 200.0 | 5.30× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,750.0 | 330.0 | 5.30× faster |
| 2D vector squared length | pre-existing rows | 386.6 | 72.3 | 5.35× faster |
| amin | 1,024 elements | 1,011.6 | 187.6 | 5.39× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,880.0 | 1,270.0 | 5.42× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,330.0 | 430.0 | 5.42× faster |
| zeros like: dtype=int | 512 elements | 1,030.0 | 190.0 | 5.42× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,740.0 | 320.0 | 5.44× faster |
| Output reuse: isneginf | 8 × 3, float64 | 870.0 | 160.0 | 5.44× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,265.0 | 600.0 | 5.44× faster |
| determinant | 32 × 32 | 6,700.0 | 1,231.0 | 5.44× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,090.0 | 200.0 | 5.45× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,305.0 | 1,340.0 | 5.45× faster |
| linalg.det | 32 × 32 | 6,364.6 | 1,167.2 | 5.45× faster |
| amax | 1,024 elements | 1,018.1 | 186.7 | 5.45× faster |
| Arguments: unique options | 512 elements | 16,390.0 | 3,000.0 | 5.46× faster |
| squared length | 3 elements | 388.0 | 69.9 | 5.55× faster |
| Array method: mean | 3 elements | 1,394.5 | 250.5 | 5.57× faster |
| 3D vector squared length | pre-existing rows | 384.5 | 69.0 | 5.57× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,060.0 | 190.0 | 5.58× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,010.0 | 180.0 | 5.61× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,670.0 | 470.0 | 5.68× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,575.0 | 450.0 | 5.72× faster |
| ravel multi index | 1,024 elements | 3,693.0 | 644.5 | 5.73× faster |
| Array protocol: contains | 1,024 int64 elements | 1,171.3 | 204.3 | 5.73× faster |
| argmin | 1,024 elements | 1,045.0 | 182.0 | 5.74× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,340.0 | 230.0 | 5.83× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,925.0 | 2,880.0 | 5.88× faster |
| isclose | 1,024 elements | 10,289.0 | 1,731.0 | 5.94× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,070.0 | 180.0 | 5.94× faster |
| Output reuse: sum | 8 × 3, float64 | 1,380.0 | 230.0 | 6.00× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,325.0 | 1,720.0 | 6.00× faster |
| Output reuse: amin | 512 × 3, float64 | 8,480.0 | 1,410.0 | 6.01× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,120.0 | 1,680.0 | 6.02× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,715.0 | 450.0 | 6.03× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,105.0 | 1,670.0 | 6.05× faster |
| hstack | 3 elements | 893.1 | 146.9 | 6.08× faster |
| argmax | 3 elements | 762.5 | 125.0 | 6.10× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,930.0 | 310.0 | 6.23× faster |
| expand dims | 1,024 elements | 1,756.5 | 281.0 | 6.25× faster |
| ones | 3 elements | 540.6 | 86.1 | 6.28× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,040.0 | 165.0 | 6.30× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,810.0 | 445.0 | 6.31× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,705.0 | 270.0 | 6.31× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,045.0 | 2,215.0 | 6.34× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,270.0 | 200.0 | 6.35× faster |
| Output reuse: prod | 8 × 3, float64 | 1,340.0 | 210.0 | 6.38× faster |
| Output reuse: amax | 8 × 3, float64 | 1,470.0 | 230.0 | 6.39× faster |
| around | 3 elements | 740.5 | 114.0 | 6.50× faster |
| argmin | 3 elements | 773.0 | 119.0 | 6.50× faster |
| linspace | 1,024 elements | 3,118.6 | 468.3 | 6.66× faster |
| Output reuse: amin | 8 × 3, float64 | 1,470.0 | 220.0 | 6.68× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,710.0 | 405.0 | 6.69× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,745.0 | 410.0 | 6.70× faster |
| random.uniform | 3 elements | 1,088.5 | 162.5 | 6.70× faster |
| Output reuse: all | 8 × 3, float64 | 1,340.0 | 200.0 | 6.70× faster |
| interp.unordered | 1,024 elements | 39,368.5 | 5,774.5 | 6.82× faster |
| sum | 1,024 elements | 1,173.9 | 171.5 | 6.84× faster |
| ones like | 3 elements | 768.0 | 111.5 | 6.89× faster |
| diagflat | 32 elements | 2,930.0 | 423.0 | 6.93× faster |
| Output reuse: any | 8 × 3, float64 | 1,390.0 | 200.0 | 6.95× faster |
| unique: return index | 8 elements | 2,790.0 | 400.0 | 6.98× faster |
| allclose | 1,024 elements | 11,428.0 | 1,637.5 | 6.98× faster |
| tile | 1,024 elements | 2,299.5 | 328.5 | 7.00× faster |
| searchsorted | 3 elements | 645.5 | 92.0 | 7.02× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,700.0 | 1,800.0 | 7.06× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,130.0 | 160.0 | 7.06× faster |
| linspace: dtype=int64 | 8 samples | 3,535.0 | 500.0 | 7.07× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,100.0 | 1,000.0 | 7.10× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,280.0 | 180.0 | 7.11× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| argsort | 3 elements, non-monotonic | 921.0 | 127.5 | 7.22× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,250.0 | 1,000.0 | 7.25× faster |
| round | 3 elements | 659.0 | 90.8 | 7.26× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,830.0 | 1,760.0 | 7.29× faster |
| outer | 3 elements | 1,099.0 | 150.0 | 7.33× faster |
| diagflat | 3 elements | 2,328.0 | 316.0 | 7.37× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,730.0 | 3,440.0 | 7.48× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,500.0 | 1,000.0 | 7.50× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,725.0 | 3,430.0 | 7.50× faster |
| ptp | 3 elements | 1,391.5 | 185.0 | 7.52× faster |
| isneginf | 3 elements | 843.5 | 112.0 | 7.53× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,600.0 | 1,000.0 | 7.60× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,600.0 | 1,000.0 | 7.60× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,750.0 | 230.0 | 7.61× faster |
| linspace: endpoint=False | 8 samples | 2,600.0 | 340.0 | 7.65× faster |
| linspace: dtype=bool | 8 samples | 3,290.0 | 430.0 | 7.65× faster |
| linspace: retstep=True | 8 samples | 2,800.0 | 365.0 | 7.67× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,700.0 | 1,000.0 | 7.70× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,990.0 | 3,620.0 | 7.73× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,405.0 | 180.0 | 7.81× faster |
| zeros like | 3 elements | 674.6 | 86.0 | 7.84× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,685.0 | 3,390.0 | 7.87× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,040.0 | 3,410.0 | 7.93× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,700.0 | 1,600.0 | 7.94× faster |
| prod | 3 elements | 965.5 | 121.5 | 7.95× faster |
| any | 3 elements | 1,238.0 | 155.5 | 7.96× faster |
| nansum | 1,024 elements, finite/NaN | 4,352.5 | 545.0 | 7.99× faster |
| cumsum | 3 elements | 1,018.0 | 127.0 | 8.02× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,900.0 | 3,465.0 | 8.05× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,780.0 | 220.0 | 8.09× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| isposinf | 3 elements | 1,025.0 | 125.5 | 8.17× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,600.0 | 800.0 | 8.25× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 28,250.0 | 3,410.0 | 8.28× faster |
| Arguments: interp period | 8 elements | 6,115.0 | 735.0 | 8.32× faster |
| squared distance | 3 elements | 608.2 | 72.8 | 8.35× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,890.0 | 3,440.0 | 8.40× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,855.0 | 220.0 | 8.43× faster |
| 3D vector squared distance | pre-existing rows | 615.8 | 73.0 | 8.44× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,480.0 | 175.0 | 8.46× faster |
| cross | 1,024 × 3 | 16,151.0 | 1,906.5 | 8.47× faster |
| roll | 1,024 elements | 4,530.5 | 532.5 | 8.51× faster |
| 2D vector squared distance | pre-existing rows | 622.1 | 73.0 | 8.52× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,850.0 | 800.0 | 8.56× faster |
| mean | 1,024 elements | 1,840.5 | 214.0 | 8.60× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| cumprod | 3 elements | 936.8 | 108.0 | 8.67× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,950.0 | 800.0 | 8.69× faster |
| sum | 3 elements | 945.3 | 108.6 | 8.70× faster |
| amin | 3 elements | 907.2 | 104.1 | 8.71× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 800.0 | 8.75× faster |
| amax | 3 elements | 937.6 | 107.1 | 8.75× faster |
| any | 1,024 elements | 1,368.5 | 155.5 | 8.80× faster |
| 2D vector distance | pre-existing rows | 1,025.4 | 115.4 | 8.89× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,250.0 | 700.0 | 8.93× faster |
| linspace: dtype=float64 | 8 samples | 3,750.0 | 420.0 | 8.93× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 800.0 | 9.12× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,920.0 | 210.0 | 9.14× faster |
| indices | 2 × 2 | 1,703.5 | 186.0 | 9.16× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,330.0 | 250.0 | 9.32× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,335.0 | 250.0 | 9.34× faster |
| 2D vector length (norm) | pre-existing rows | 745.5 | 79.8 | 9.34× faster |
| 3D vector distance | pre-existing rows | 1,020.0 | 108.7 | 9.38× faster |
| clip | 3 elements | 1,378.9 | 145.2 | 9.50× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,910.0 | 200.0 | 9.55× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 700.0 | 9.57× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 700.0 | 9.57× faster |
| fabs | 1,024 elements | 2,121.0 | 221.0 | 9.60× faster |
| linalg.norm | 3 elements | 752.9 | 78.2 | 9.63× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,740.0 | 180.0 | 9.67× faster |
| Output reuse: any | 512 × 3, float64 | 4,895.0 | 500.0 | 9.79× faster |
| 3D vector length (norm) | pre-existing rows | 785.9 | 79.7 | 9.86× faster |
| interp.periodic | 3 elements | 5,624.5 | 567.0 | 9.92× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,050.0 | 600.0 | 10.08× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 600.0 | 10.17× faster |
| all | 3 elements | 1,124.0 | 108.4 | 10.37× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,990.0 | 190.0 | 10.47× faster |
| distance | 3 elements | 1,097.5 | 103.2 | 10.63× faster |
| Output reuse: mean | 8 × 3, float64 | 2,475.0 | 230.0 | 10.76× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,230.0 | 300.0 | 10.77× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,939.5 | 1,844.5 | 10.81× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,500.0 | 600.0 | 10.83× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,845.0 | 810.0 | 10.92× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,600.0 | 600.0 | 11.00× faster |
| mean | 3 elements | 1,661.0 | 150.5 | 11.04× faster |
| nansum | 3 elements, finite/NaN | 2,368.0 | 205.0 | 11.55× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,050.0 | 600.0 | 11.75× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,787.5 | 1,631.5 | 12.13× faster |
| Output reuse: all | 512 × 3, float64 | 5,835.0 | 470.0 | 12.41× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,450.0 | 600.0 | 12.42× faster |
| Output reuse: std | 8 × 3, float64 | 5,555.0 | 440.0 | 12.62× faster |
| determinant | 3 × 3 | 1,507.4 | 118.3 | 12.74× faster |
| normalize | 3 elements | 1,200.7 | 93.3 | 12.87× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,510.0 | 2,070.0 | 13.29× faster |
| linalg.det | 3 × 3 | 1,575.2 | 118.4 | 13.30× faster |
| linspace | 3 elements | 2,423.6 | 181.8 | 13.33× faster |
| Output reuse: var | 8 × 3, float64 | 5,280.0 | 395.0 | 13.37× faster |
| Arguments: unique equal nan | 8 elements | 4,960.0 | 370.0 | 13.41× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,910.0 | 2,080.0 | 13.42× faster |
| random.randint | 3 elements | 2,681.0 | 197.0 | 13.61× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,035.0 | 2,050.0 | 13.68× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,880.0 | 210.0 | 13.71× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,230.0 | 2,040.0 | 13.84× faster |
| 2D vector normalization | pre-existing rows | 1,229.3 | 88.1 | 13.95× faster |
| unique: return counts | 8 elements | 5,350.0 | 380.0 | 14.08× faster |
| 3D vector normalization | pre-existing rows | 1,283.7 | 89.0 | 14.42× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,255.0 | 560.0 | 14.74× faster |
| roll | 3 elements | 4,218.0 | 284.0 | 14.85× faster |
| argwhere | 3 elements | 1,598.9 | 106.0 | 15.08× faster |
| nanmax | 3 elements, finite/NaN | 1,670.0 | 109.5 | 15.25× faster |
| tile | 3 elements | 2,117.0 | 137.5 | 15.40× faster |
| Array protocol: contains | 3 int64 elements | 998.7 | 64.5 | 15.48× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,705.0 | 365.0 | 15.63× faster |
| Arguments: var correction | 8 × 3, float64 | 5,335.0 | 340.0 | 15.69× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,655.0 | 360.0 | 15.71× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,760.0 | 550.0 | 15.93× faster |
| nanmin | 3 elements, finite/NaN | 1,690.0 | 106.0 | 15.94× faster |
| Arguments: std correction | 8 × 3, float64 | 5,655.0 | 350.0 | 16.16× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,990.0 | 370.0 | 16.19× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,755.0 | 1,580.0 | 16.30× faster |
| Arguments: unique options | 8 elements | 9,220.0 | 555.0 | 16.61× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,925.0 | 1,560.0 | 16.62× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,355.0 | 310.0 | 17.27× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,785.0 | 1,545.0 | 17.34× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,880.0 | 1,550.0 | 17.34× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,230.0 | 800.0 | 20.29× faster |
| unique | 3 elements | 4,800.0 | 196.9 | 24.38× faster |
| std | 3 elements | 5,202.0 | 203.5 | 25.56× faster |
| unique: axis=0, return counts | 512 × 2 | 135,920.0 | 4,485.0 | 30.31× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,230.0 | 655.0 | 30.89× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 157,960.1 | 4,780.0 | 33.05× faster |
| unique: axis=0, return index | 8 × 2 | 16,025.0 | 470.0 | 34.10× faster |
| isclose | 3 elements | 8,311.5 | 242.0 | 34.35× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 23,250.0 | 660.0 | 35.23× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 187,565.0 | 5,260.0 | 35.66× faster |
| unique: axis=0, return index | 512 × 2 | 139,265.1 | 3,840.0 | 36.27× faster |
| unique: axis=0, return counts | 8 × 2 | 18,015.0 | 480.0 | 37.53× faster |
| allclose | 3 elements | 9,416.0 | 140.5 | 67.02× faster |
| 3D vector cross product | pre-existing rows | 10,853.0 | 100.3 | 108.21× faster |
| cross | 3 elements | 10,991.0 | 92.0 | 119.47× faster |
| Array protocol: repr | 3 int64 elements | 12,968.5 | 103.7 | 125.06× faster |
| coplanar | 4 points | 13,483.5 | 50.5 | 267.00× faster |
| coplanar | 1,024 points | 693,766.0 | 976.0 | 710.83× faster |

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

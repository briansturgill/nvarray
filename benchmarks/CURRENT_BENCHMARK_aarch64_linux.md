# nvarray full benchmark (aarch64, linux)

**2026-12-15 19:38 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1988/1997**
Median nvarray vs NumPy: **2.29× faster** · Average nvarray vs NumPy: **3.93× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 69.5 | 72.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 71.0 | 73.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 71.0 | 73.5 | 1.04× slower |
| fromiter **NumPy wins** | 1,024 elements | 13,542.1 | 13,938.7 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 70.0 | 71.5 | 1.02× slower |
| Array method: tolist.rows **NumPy wins** | 1,024 × 3 float64 | 88,671.9 | 89,174.9 | 1.01× slower |
| Array protocol: len | 1,024 int64 elements | 53.4 | 53.4 | same speed |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 140.0 | same speed |
| Arguments: asarray copy | 8 × 3, float64 | 140.0 | 140.0 | same speed |
| Array protocol: len | 3 int64 elements | 53.5 | 53.4 | 1.00× faster |
| Array method: tolist | 3 elements | 129.1 | 123.5 | 1.05× faster |
| Array method: tolist | 1,024 elements | 16,126.1 | 15,382.6 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 214.9 | 204.9 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 75,166.8 | 70,713.8 | 1.06× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 73,361.3 | 68,027.7 | 1.08× faster |
| Array method: tobytes | 3 elements | 101.7 | 93.5 | 1.09× faster |
| Array method: transpose | 3 elements | 190.0 | 171.5 | 1.11× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,939.1 | 51,923.1 | 1.12× faster |
| Array method: tolist.rows | 3 × 3 float64 | 220.5 | 194.5 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,279.7 | 1,120.7 | 1.14× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,396.7 | 1,221.0 | 1.14× faster |
| Arguments: fromiter count | 512 Python integers | 7,330.0 | 6,395.1 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 267.2 | 232.9 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.1 | 130.0 | 1.15× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 153.5 | 132.0 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,400.5 | 1.17× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,400.0 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,400.0 | 1.17× faster |
| interp | 1,024 elements | 3,297.0 | 2,809.5 | 1.17× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,075.1 | 11,110.1 | 1.18× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,850.0 | 2,400.0 | 1.19× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 600.0 | 500.0 | 1.20× faster |
| Array method: transpose | 1,024 elements | 190.5 | 158.5 | 1.20× faster |
| Output reuse: sqrt | 512 × 3, float64 | 820.0 | 670.0 | 1.22× faster |
| Array method: prod | 1,024 elements | 1,669.0 | 1,335.5 | 1.25× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| in-place power | 3 elements | 500.0 | 400.0 | 1.25× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,155.1 | 10,500.1 | 1.25× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,343.9 | 1,069.0 | 1.26× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 135.0 | 1.26× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| in-place power | 1,024 elements | 900.0 | 700.0 | 1.29× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 990.0 | 770.0 | 1.29× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,430.1 | 10,430.1 | 1.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 2,400.0 | 1.29× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 850.0 | 1.29× faster |
| squeeze | 1 × 3 | 241.5 | 185.5 | 1.30× faster |
| Array method: reshape | 1,024 elements | 165.3 | 126.9 | 1.30× faster |
| Output reuse: sign | 512 × 3, float64 | 1,030.0 | 790.0 | 1.30× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,150.0 | 2,400.0 | 1.31× faster |
| unique | 1,024 elements | 8,311.2 | 6,329.7 | 1.31× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 7,600.5 | 1.32× faster |
| sqrt | 1,024 elements | 580.6 | 440.9 | 1.32× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,300.0 | 7,800.0 | 1.32× faster |
| hypot | 1,024 elements | 4,433.3 | 3,341.6 | 1.33× faster |
| Array method: ravel | 1,024 elements | 112.3 | 84.3 | 1.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 750.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 450.0 | 1.33× faster |
| add | 1,024 elements | 430.9 | 321.9 | 1.34× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,150.0 | 1.35× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,700.0 | 2,000.0 | 1.35× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,350.0 | 1,000.0 | 1.35× faster |
| multiply | 1,024 elements | 433.5 | 320.4 | 1.35× faster |
| concatenate | 3 elements | 426.5 | 314.5 | 1.36× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 700.0 | 1.36× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,360.1 | 1,000.0 | 1.36× faster |
| sign | 1,024 elements | 695.9 | 510.9 | 1.36× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,050.0 | 770.0 | 1.36× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 2,050.0 | 1.37× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,600.0 | 1.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,100.0 | 1.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 6,800.0 | 1.38× faster |
| minimum | 1,024 elements | 435.4 | 314.8 | 1.38× faster |
| zeros | 1,024 elements | 211.5 | 152.9 | 1.38× faster |
| flip | 3 elements | 362.5 | 262.0 | 1.38× faster |
| flip | 1,024 elements | 367.5 | 265.5 | 1.38× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 650.0 | 1.38× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 650.0 | 1.38× faster |
| Output reuse: isinf | 512 × 3, float64 | 485.0 | 350.0 | 1.39× faster |
| maximum | 1,024 elements | 433.3 | 311.7 | 1.39× faster |
| Array method: ravel | 3 elements | 117.5 | 84.4 | 1.39× faster |
| subtract | 1,024 elements | 425.3 | 304.6 | 1.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 6,800.0 | 1.40× faster |
| arange | 1,024 elements | 623.7 | 445.7 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 350.0 | 250.0 | 1.40× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 700.0 | 500.0 | 1.40× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,650.5 | 2,600.0 | 1.40× faster |
| count nonzero | 1,024 elements | 510.0 | 362.0 | 1.41× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 850.0 | 1.41× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 850.0 | 1.41× faster |
| atleast 1d | 1,024 elements | 221.0 | 156.5 | 1.41× faster |
| divide | 1,024 elements | 454.7 | 320.4 | 1.42× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,677.2 | 1,884.8 | 1.42× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 210.0 | 1.43× faster |
| Output reuse: isnan | 512 × 3, float64 | 500.0 | 350.0 | 1.43× faster |
| true divide | 1,024 elements | 458.1 | 320.5 | 1.43× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,470.0 | 5,210.1 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 2,300.0 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 2,300.0 | 1.43× faster |
| atleast 1d | 3 elements | 217.0 | 151.0 | 1.44× faster |
| nvarray | 3 elements | 129.0 | 89.4 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,300.0 | 900.0 | 1.44× faster |
| arctan | 1,024 elements | 3,697.5 | 2,556.5 | 1.45× faster |
| random.seed | seed value | 1,376.5 | 951.5 | 1.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 2,000.0 | 1.45× faster |
| integer floor divide | 1,024 elements, int64 | 1,243.6 | 856.5 | 1.45× faster |
| logical xor | 1,024 elements | 854.7 | 588.4 | 1.45× faster |
| concatenate | 1,024 elements | 748.0 | 514.5 | 1.45× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 2,200.0 | 1.45× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 2,600.0 | 1.46× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 2,600.0 | 1.46× faster |
| empty | 1,024 elements | 150.2 | 102.7 | 1.46× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 750.0 | 1.47× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,250.0 | 850.0 | 1.47× faster |
| Arguments: fromiter count | 8 Python integers | 560.0 | 380.0 | 1.47× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 210.0 | 1.48× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 210.0 | 1.48× faster |
| var | 3 elements | 5,066.5 | 3,430.5 | 1.48× faster |
| var | 1,024 elements | 5,920.1 | 4,007.0 | 1.48× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 800.0 | 540.0 | 1.48× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 890.0 | 600.0 | 1.48× faster |
| sqrt out | 512 elements | 490.0 | 330.0 | 1.48× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,760.0 | 2,530.0 | 1.49× faster |
| nvarray | 1,024 elements | 214.3 | 143.4 | 1.49× faster |
| Array method: reshape | 3 elements | 165.3 | 110.6 | 1.49× faster |
| random.rand | 1,024 elements | 3,770.0 | 2,519.5 | 1.50× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 900.0 | 600.5 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| Arguments: bincount weights | 8 elements | 390.0 | 260.0 | 1.50× faster |
| isinf | 1,024 elements | 383.5 | 255.5 | 1.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,000.1 | 3,330.1 | 1.50× faster |
| operator.floordiv | 1,024 elements | 1,222.8 | 812.4 | 1.51× faster |
| integer divmod | 1,024 elements, int64 | 1,989.5 | 1,321.4 | 1.51× faster |
| divmod | 1,024 elements | 5,185.4 | 3,443.5 | 1.51× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,810.1 | 3,845.1 | 1.51× faster |
| float64 | scalar 1,024 | 124.0 | 82.0 | 1.51× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,800.0 | 3,835.0 | 1.51× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 3,100.0 | 1.52× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,250.0 | 3,460.0 | 1.52× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 790.0 | 520.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.5 | 2,300.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,600.0 | 1,700.0 | 1.53× faster |
| float64 | scalar 3 | 124.0 | 81.0 | 1.53× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 720.0 | 470.0 | 1.53× faster |
| Arguments: transpose axes | 8 × 3, float64 | 430.0 | 280.0 | 1.54× faster |
| operator.divmod | 1,024 elements | 1,970.7 | 1,283.1 | 1.54× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 650.0 | 1.54× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 650.0 | 1.54× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,080.0 | 2,000.0 | 1.54× faster |
| integer mod | 1,024 elements, int64 | 1,618.5 | 1,050.4 | 1.54× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 6,100.0 | 1.54× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 3,050.0 | 1.54× faster |
| isnan | 1,024 elements | 397.5 | 257.0 | 1.55× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 3,100.0 | 1.55× faster |
| integer remainder | 1,024 elements, int64 | 1,626.7 | 1,050.4 | 1.55× faster |
| Arguments: astype dtype | 512 × 3, float64 | 590.0 | 380.0 | 1.55× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,325.0 | 1,495.1 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 450.0 | 1.56× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 450.0 | 1.56× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 450.0 | 1.56× faster |
| zeros | 3 elements | 128.7 | 82.7 | 1.56× faster |
| Array method: all | 1,024 elements | 779.0 | 500.1 | 1.56× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 2,500.0 | 1.56× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 2,500.0 | 1.56× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 250.0 | 1.56× faster |
| Arguments: take clip | 512 × 3, float64 | 1,970.0 | 1,260.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| Output reuse: divmod | 8 × 3, float64 | 830.0 | 530.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,680.1 | 1,710.0 | 1.57× faster |
| frombuffer.writable | 3 elements | 185.0 | 118.0 | 1.57× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 800.0 | 510.0 | 1.57× faster |
| round.decimals | 1,024 elements | 2,126.5 | 1,355.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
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
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,450.0 | 7,900.0 | 1.58× faster |
| integer less | 1,024 elements, int64 | 398.0 | 252.5 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 2,150.0 | 1.58× faster |
| integer equal | 1,024 elements, int64 | 398.7 | 251.9 | 1.58× faster |
| less | 1,024 elements | 429.0 | 271.0 | 1.58× faster |
| fromiter | 3 elements | 423.5 | 267.5 | 1.58× faster |
| iterable | 1,024 elements | 119.0 | 75.0 | 1.59× faster |
| Array method: copy | 1,024 elements | 317.7 | 200.0 | 1.59× faster |
| iterable | 3 elements | 120.0 | 75.5 | 1.59× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,550.0 | 1,600.0 | 1.59× faster |
| frombuffer.writable | 1,024 elements | 188.5 | 118.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| where(condition): 1d | 8 elements | 320.0 | 200.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| empty | 3 elements | 130.8 | 81.6 | 1.60× faster |
| integer greater | 1,024 elements, int64 | 399.8 | 249.4 | 1.60× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,800.0 | 1.60× faster |
| Output reuse: round | 512 × 3, float64 | 930.0 | 580.0 | 1.60× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,300.0 | 810.0 | 1.60× faster |
| integer operator.equal | 1,024 elements, int64 | 417.9 | 260.3 | 1.61× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,900.0 | 1.61× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,800.0 | 1.61× faster |
| Output reuse: square | 8 × 3, float64 | 290.0 | 180.0 | 1.61× faster |
| Output reuse: trunc | 512 × 3, float64 | 500.0 | 310.0 | 1.61× faster |
| integer operator.less | 1,024 elements, int64 | 417.1 | 258.5 | 1.61× faster |
| equal | 1,024 elements | 404.2 | 250.3 | 1.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| Output reuse: abs | 512 × 3, float64 | 485.0 | 300.0 | 1.62× faster |
| greater equal | 1,024 elements | 403.6 | 249.5 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 2,100.0 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,900.0 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 2,900.0 | 1.62× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,560.0 | 4,660.1 | 1.62× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,250.0 | 5,700.0 | 1.62× faster |
| vecdot | 1,024 elements | 845.5 | 521.0 | 1.62× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,210.0 | 745.0 | 1.62× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,600.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| Output reuse: multiply | 512 × 3, float64 | 685.1 | 420.0 | 1.63× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,300.0 | 5,700.0 | 1.63× faster |
| sin out | 8 elements | 310.0 | 190.0 | 1.63× faster |
| bincount | 3 elements | 253.0 | 155.0 | 1.63× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 9,050.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 550.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 550.0 | 1.64× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 550.0 | 1.64× faster |
| Output reuse: log2 | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| fmax | 1,024 elements | 451.0 | 275.5 | 1.64× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,716.2 | 1,048.3 | 1.64× faster |
| greater | 1,024 elements | 407.0 | 248.6 | 1.64× faster |
| integer operator.less equal | 1,024 elements, int64 | 434.1 | 264.9 | 1.64× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,100.5 | 2,500.0 | 1.64× faster |
| integer less equal | 1,024 elements, int64 | 425.8 | 259.6 | 1.64× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,510.0 | 920.0 | 1.64× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 700.0 | 1.64× faster |
| Arguments: transpose axes | 512 × 3, float64 | 460.0 | 280.0 | 1.64× faster |
| Output reuse: add | 512 × 3, float64 | 690.0 | 420.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.5 | 1,400.0 | 1.64× faster |
| Output reuse: square | 512 × 3, float64 | 510.0 | 310.0 | 1.65× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,650.0 | 1.65× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,600.0 | 3,400.0 | 1.65× faster |
| bitwise xor | 1,024 elements | 498.4 | 302.5 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 2,000.0 | 1.65× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 2,000.0 | 1.65× faster |
| Array method: astype | 1,024 elements | 462.6 | 280.3 | 1.65× faster |
| fmin | 1,024 elements | 454.0 | 275.0 | 1.65× faster |
| Output reuse: arcsin | 8 × 3, float64 | 380.0 | 230.0 | 1.65× faster |
| floor divide | 1,024 elements | 4,859.0 | 2,940.6 | 1.65× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,300.0 | 2,600.0 | 1.65× faster |
| integer operator.greater | 1,024 elements, int64 | 416.1 | 251.4 | 1.66× faster |
| Output reuse: isfinite | 512 × 3, float64 | 480.0 | 290.0 | 1.66× faster |
| indices | 32 × 32 | 2,477.0 | 1,495.5 | 1.66× faster |
| less equal | 1,024 elements | 413.4 | 249.5 | 1.66× faster |
| Arguments: take clip | 8 × 3, float64 | 780.0 | 470.0 | 1.66× faster |
| power | 1,024 elements | 7,076.8 | 4,262.3 | 1.66× faster |
| pow | 3 elements | 272.3 | 163.9 | 1.66× faster |
| mod | 3 elements | 251.6 | 151.3 | 1.66× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 7,450.5 | 1.66× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.5 | 6,300.5 | 1.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,000.0 | 600.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 6,300.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| Arguments: empty like shape | 8 × 3, float64 | 350.0 | 210.0 | 1.67× faster |
| Arguments: bincount weights | 512 elements | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: floor | 512 × 3, float64 | 500.0 | 300.0 | 1.67× faster |
| Output reuse: signbit | 512 × 3, float64 | 450.0 | 270.0 | 1.67× faster |
| Output reuse: subtract | 512 × 3, float64 | 700.0 | 420.0 | 1.67× faster |
| Array method: copy | 3 elements | 166.7 | 100.0 | 1.67× faster |
| operator.xor | 1,024 elements | 478.1 | 286.7 | 1.67× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,350.0 | 4,400.1 | 1.67× faster |
| around.decimals | 1,024 elements | 2,259.0 | 1,351.5 | 1.67× faster |
| remainder | 1,024 elements | 4,854.6 | 2,904.1 | 1.67× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,600.0 | 3,350.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 2,150.5 | 1.67× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,480.0 | 4,460.0 | 1.68× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,310.0 | 780.0 | 1.68× faster |
| Output reuse: log | 8 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| radians | 3 elements | 213.9 | 127.1 | 1.68× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,200.0 | 1,900.0 | 1.68× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 5,400.0 | 1.69× faster |
| integer greater equal | 1,024 elements, int64 | 421.4 | 249.9 | 1.69× faster |
| Output reuse: maximum | 512 × 3, float64 | 860.0 | 510.0 | 1.69× faster |
| Output reuse: minimum | 512 × 3, float64 | 860.0 | 510.0 | 1.69× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,350.0 | 800.0 | 1.69× faster |
| add | 3 elements | 243.4 | 144.2 | 1.69× faster |
| integer multiply | 1,024 elements, int64 | 637.7 | 377.7 | 1.69× faster |
| take | 1,024 elements | 1,445.5 | 855.5 | 1.69× faster |
| subtract | 3 elements | 243.0 | 143.8 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 650.5 | 1.69× faster |
| array | 3 elements | 220.6 | 130.4 | 1.69× faster |
| pow | 1,024 elements | 7,110.6 | 4,202.5 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 2,000.0 | 1.70× faster |
| Output reuse: negative | 512 × 3, float64 | 510.0 | 300.0 | 1.70× faster |
| Output reuse: ceil | 512 × 3, float64 | 510.0 | 300.0 | 1.70× faster |
| integer subtract | 1,024 elements, int64 | 485.8 | 285.3 | 1.70× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,400.0 | 1.70× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 460.0 | 270.0 | 1.70× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 375.0 | 220.0 | 1.70× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,700.0 | 1.71× faster |
| copysign | 3 elements | 257.0 | 150.5 | 1.71× faster |
| deg2rad | 3 elements | 224.4 | 131.4 | 1.71× faster |
| atleast 2d | 1,024 elements | 394.5 | 231.0 | 1.71× faster |
| Array method: flatten | 3 elements | 177.6 | 103.8 | 1.71× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,230.1 | 9,485.1 | 1.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| isfinite | 1,024 elements | 378.0 | 220.5 | 1.71× faster |
| multiply | 3 elements | 248.5 | 144.9 | 1.71× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 6,750.0 | 1.72× faster |
| log | 1,024 elements | 3,858.0 | 2,242.0 | 1.72× faster |
| trunc | 1,024 elements | 398.0 | 231.0 | 1.72× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,450.0 | 1.72× faster |
| Output reuse: rint | 512 × 3, float64 | 500.0 | 290.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,400.0 | 2,550.0 | 1.73× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| integer not equal | 1,024 elements, int64 | 457.1 | 264.3 | 1.73× faster |
| log1p | 1,024 elements | 5,132.5 | 2,966.0 | 1.73× faster |
| fabs | 3 elements | 247.5 | 143.0 | 1.73× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 483.6 | 279.3 | 1.73× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 750.5 | 1.73× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| 3D vector subtraction | pre-existing rows | 264.2 | 152.4 | 1.73× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 481.5 | 277.3 | 1.74× faster |
| power | 3 elements | 272.6 | 156.8 | 1.74× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 400.0 | 230.0 | 1.74× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,400.0 | 3,100.0 | 1.74× faster |
| trunc | 3 elements | 246.5 | 141.5 | 1.74× faster |
| arcsinh | 1,024 elements | 7,475.1 | 4,287.0 | 1.74× faster |
| degrees | 3 elements | 220.9 | 126.6 | 1.74× faster |
| fmax | 3 elements | 275.5 | 157.5 | 1.75× faster |
| log2 | 1,024 elements | 3,680.5 | 2,103.5 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| sqrt out | 8 elements | 280.0 | 160.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 490.0 | 280.0 | 1.75× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,250.5 | 3,000.0 | 1.75× faster |
| integer operator.greater equal | 1,024 elements, int64 | 439.9 | 251.3 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.5 | 800.0 | 1.75× faster |
| not equal | 1,024 elements | 442.4 | 252.6 | 1.75× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,347.9 | 2,481.6 | 1.75× faster |
| Array protocol: unpickle | 3 int64 elements | 2,518.8 | 1,436.8 | 1.75× faster |
| left shift | 1,024 elements | 514.7 | 293.5 | 1.75× faster |
| square | 3 elements | 260.5 | 148.5 | 1.75× faster |
| fmin.different | 1,024 elements | 425.5 | 242.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,400.0 | 2,500.0 | 1.76× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,250.0 | 1.76× faster |
| rad2deg | 3 elements | 236.9 | 134.4 | 1.76× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,250.1 | 4,110.0 | 1.76× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,700.0 | 1.76× faster |
| Output reuse: trunc | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: signbit | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 2,150.0 | 1.77× faster |
| Output reuse: logical not | 512 × 3, float64 | 990.0 | 560.0 | 1.77× faster |
| square | 1,024 elements | 412.0 | 233.0 | 1.77× faster |
| mod | 1,024 elements | 5,159.7 | 2,917.4 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| prod | 1,024 elements | 2,418.0 | 1,366.5 | 1.77× faster |
| remainder | 3 elements | 250.2 | 141.3 | 1.77× faster |
| signbit | 1,024 elements | 359.5 | 203.0 | 1.77× faster |
| diagonal | 1 × 3 | 502.5 | 283.5 | 1.77× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 2,200.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 2,200.0 | 1.77× faster |
| 2D vector subtraction | pre-existing rows | 266.4 | 150.1 | 1.77× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 450.0 | 1.78× faster |
| integer operator.subtract | 1,024 elements, int64 | 494.1 | 277.6 | 1.78× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,450.0 | 2,500.0 | 1.78× faster |
| fmin | 3 elements | 268.0 | 150.5 | 1.78× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.0 | 320.0 | 1.78× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,850.5 | 1,600.0 | 1.78× faster |
| Output reuse: log | 512 × 3, float64 | 5,550.1 | 3,115.0 | 1.78× faster |
| Output reuse: log10 | 8 × 3, float64 | 410.0 | 230.0 | 1.78× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,570.0 | 3,120.0 | 1.79× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,250.0 | 700.0 | 1.79× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 500.0 | 280.0 | 1.79× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 280.0 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,500.5 | 5,300.0 | 1.79× faster |
| Output reuse: sign | 8 × 3, float64 | 305.0 | 170.0 | 1.79× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 610.0 | 340.0 | 1.79× faster |
| random.uniform | 1,024 elements | 4,692.5 | 2,614.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.5 | 1,500.0 | 1.80× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,050.0 | 2,800.0 | 1.80× faster |
| diagonal | 32 × 32 | 508.5 | 281.5 | 1.81× faster |
| 3D vector component-wise multiplication | pre-existing rows | 264.8 | 146.5 | 1.81× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,350.0 | 1,300.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,300.0 | 1.81× faster |
| rint | 1,024 elements | 399.5 | 220.5 | 1.81× faster |
| Output reuse: sqrt | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: floor | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: ceil | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: isnan | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: isinf | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| empty like | 3 elements | 214.0 | 118.0 | 1.81× faster |
| operator.right shift | 1,024 elements | 557.3 | 307.2 | 1.81× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 590.0 | 325.1 | 1.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,450.0 | 1,900.0 | 1.82× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| atleast 2d | 3 elements | 406.5 | 223.5 | 1.82× faster |
| integer minimum | 1,024 elements, int64 | 437.1 | 239.8 | 1.82× faster |
| arcsinh | 3 elements | 268.0 | 147.0 | 1.82× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,700.0 | 1.82× faster |
| Arguments: tobytes order | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: less equal | 512 × 3, float64 | 620.0 | 340.0 | 1.82× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,670.1 | 4,205.1 | 1.82× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 6,300.0 | 1.83× faster |
| arcsin | 1,024 elements | 4,310.0 | 2,361.0 | 1.83× faster |
| integer operator.not equal | 1,024 elements, int64 | 456.0 | 249.7 | 1.83× faster |
| integer maximum | 1,024 elements, int64 | 425.5 | 232.6 | 1.83× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,300.0 | 1.83× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,300.0 | 1.83× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,995.0 | 1,090.0 | 1.83× faster |
| logical and | 1,024 elements | 755.9 | 412.5 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: divide | 512 × 3, float64 | 770.0 | 420.0 | 1.83× faster |
| 2D vector addition | pre-existing rows | 264.0 | 143.6 | 1.84× faster |
| Arguments: take wrap | 8 × 3, float64 | 810.0 | 440.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 650.0 | 1.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D vector component-wise multiplication | pre-existing rows | 263.3 | 142.6 | 1.85× faster |
| Output reuse: exp | 512 × 3, float64 | 4,620.0 | 2,500.0 | 1.85× faster |
| Output reuse: less | 512 × 3, float64 | 610.0 | 330.0 | 1.85× faster |
| Output reuse: greater equal | 512 × 3, float64 | 610.1 | 330.0 | 1.85× faster |
| Arguments: empty like shape | 512 × 3, float64 | 370.0 | 200.0 | 1.85× faster |
| operator.left shift | 1,024 elements | 543.5 | 293.7 | 1.85× faster |
| logical or | 1,024 elements | 793.5 | 428.7 | 1.85× faster |
| ndim | 3 elements | 169.5 | 91.5 | 1.85× faster |
| log10 | 3 elements | 249.5 | 134.5 | 1.86× faster |
| bitwise and | 1,024 elements | 516.4 | 278.3 | 1.86× faster |
| 3D vector addition | pre-existing rows | 265.2 | 142.9 | 1.86× faster |
| sinh | 3 elements | 271.0 | 146.0 | 1.86× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 11,120.1 | 5,990.1 | 1.86× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 2,800.0 | 1.86× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 700.0 | 1.86× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,900.0 | 6,400.0 | 1.86× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 930.0 | 500.0 | 1.86× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,500.0 | 1.87× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 560.0 | 300.0 | 1.87× faster |
| integer operator.multiply | 1,024 elements, int64 | 652.9 | 349.7 | 1.87× faster |
| Output reuse: sinh | 8 × 3, float64 | 430.0 | 230.0 | 1.87× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: isfinite | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: invert | 8 × 3, int64 | 300.0 | 160.0 | 1.88× faster |
| floor | 1,024 elements | 390.5 | 207.9 | 1.88× faster |
| exp | 1,024 elements | 3,361.0 | 1,789.0 | 1.88× faster |
| Output reuse: equal | 512 × 3, float64 | 620.0 | 330.0 | 1.88× faster |
| Output reuse: greater | 512 × 3, float64 | 620.0 | 330.0 | 1.88× faster |
| bitwise or | 1,024 elements | 524.0 | 278.7 | 1.88× faster |
| Array method: flatten | 1,024 elements | 361.1 | 191.8 | 1.88× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 221.1 | 117.4 | 1.88× faster |
| right shift | 1,024 elements | 577.8 | 306.7 | 1.88× faster |
| Output reuse: clip | 512 × 3, float64 | 1,790.0 | 950.0 | 1.88× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,000.0 | 5,300.0 | 1.89× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 2,650.0 | 1.89× faster |
| ceil | 1,024 elements | 375.1 | 198.8 | 1.89× faster |
| unique: return counts | 512 elements | 7,170.1 | 3,800.0 | 1.89× faster |
| rint | 3 elements | 245.5 | 130.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 2,700.0 | 1.89× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,900.0 | 6,300.0 | 1.89× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,400.0 | 5,500.0 | 1.89× faster |
| frombuffer | 1,024 elements | 220.5 | 116.5 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| Output reuse: take | 8 × 3, float64 | 1,080.0 | 570.0 | 1.89× faster |
| ndim | 1,024 elements | 171.5 | 90.5 | 1.90× faster |
| bincount | 1,024 elements | 1,253.0 | 661.0 | 1.90× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,000.5 | 5,800.0 | 1.90× faster |
| arcsin | 3 elements | 259.0 | 136.5 | 1.90× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,200.0 | 5,900.0 | 1.90× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,400.0 | 6,001.0 | 1.90× faster |
| Output reuse: cos | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,815.2 | 15,160.1 | 1.90× faster |
| frombuffer | 3 elements | 220.5 | 116.0 | 1.90× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,850.5 | 5,700.0 | 1.90× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,100.0 | 5,300.0 | 1.91× faster |
| expm1 | 3 elements | 254.5 | 133.5 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| Array method: min | 1,024 elements | 445.5 | 232.1 | 1.92× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 2,600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| Arguments: astype dtype | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: tan | 8 × 3, float64 | 385.1 | 200.0 | 1.93× faster |
| Output reuse: floor divide | 8 × 3, float64 | 520.0 | 270.0 | 1.93× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| floor divide | 3 elements | 249.7 | 129.4 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: fabs | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| log1p | 3 elements | 248.0 | 128.0 | 1.94× faster |
| integer true divide | 1,024 elements, int64 | 1,209.8 | 624.0 | 1.94× faster |
| integer divide | 1,024 elements, int64 | 1,212.0 | 624.5 | 1.94× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,560.0 | 3,370.0 | 1.95× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,700.0 | 6,000.0 | 1.95× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 6,000.0 | 1.95× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| Output reuse: arccos | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| log | 3 elements | 255.5 | 131.0 | 1.95× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,645.3 | 15,195.2 | 1.95× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 430.0 | 220.0 | 1.95× faster |
| Output reuse: fmax | 512 × 3, float64 | 860.0 | 440.0 | 1.95× faster |
| Output reuse: fmin | 512 × 3, float64 | 860.0 | 440.0 | 1.95× faster |
| linalg.norm | 1,024 elements | 1,213.3 | 620.2 | 1.96× faster |
| negative | 1,024 elements | 374.4 | 191.2 | 1.96× faster |
| Output reuse: tan | 512 × 3, float64 | 6,150.1 | 3,140.0 | 1.96× faster |
| true divide | 3 elements | 237.6 | 121.2 | 1.96× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 2,700.0 | 1.96× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,000.0 | 5,600.0 | 1.96× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,750.0 | 1,400.0 | 1.96× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,750.0 | 1,400.0 | 1.96× faster |
| integer power | 1,024 elements, int64 | 1,508.6 | 767.9 | 1.96× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,200.0 | 5,700.0 | 1.96× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,810.0 | 920.0 | 1.97× faster |
| logical not | 1,024 elements | 707.5 | 359.4 | 1.97× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,050.2 | 15,760.1 | 1.97× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,650.5 | 5,400.0 | 1.97× faster |
| divide | 3 elements | 239.9 | 121.6 | 1.97× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 920.0 | 465.0 | 1.98× faster |
| interp.periodic | 1,024 elements | 24,978.3 | 12,611.1 | 1.98× faster |
| Output reuse: vecdot | 8 × 3, float64 | 565.0 | 285.0 | 1.98× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,231.3 | 620.4 | 1.98× faster |
| integer operator.power | 1,024 elements, int64 | 1,536.4 | 773.5 | 1.99× faster |
| arange | 3 elements | 284.5 | 143.2 | 1.99× faster |
| fmin.different | 3 elements | 236.5 | 119.0 | 1.99× faster |
| log2 | 3 elements | 246.5 | 124.0 | 1.99× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 379.5 | 190.5 | 1.99× faster |
| operator.divmod | 3 elements | 564.2 | 282.6 | 2.00× faster |
| normalize | 1,024 elements | 1,836.1 | 919.6 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,600.5 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,550.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,350.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,350.0 | 2.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,000.0 | 6,500.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| where(condition): 1d | 512 elements | 1,220.0 | 610.0 | 2.00× faster |
| where(condition): 2d | 8 × 2 | 530.0 | 265.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 650.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 250.0 | 2.00× faster |
| Output reuse: invert | 512 × 3, int64 | 580.1 | 290.0 | 2.00× faster |
| squeeze | 1 × 16 × 64 | 252.5 | 126.0 | 2.00× faster |
| Array method: astype | 3 elements | 229.5 | 114.3 | 2.01× faster |
| minimum | 3 elements | 245.4 | 122.2 | 2.01× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,250.0 | 5,600.0 | 2.01× faster |
| exp | 3 elements | 246.5 | 122.5 | 2.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 7,550.5 | 2.01× faster |
| logical xor | 3 elements | 246.7 | 122.3 | 2.02× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,400.5 | 5,650.5 | 2.02× faster |
| column stack | 1,024 elements | 1,791.0 | 886.0 | 2.02× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 930.0 | 460.0 | 2.02× faster |
| integer divmod | 3 elements, int64 | 542.6 | 267.4 | 2.03× faster |
| Output reuse: not equal | 512 × 3, float64 | 690.0 | 340.0 | 2.03× faster |
| arctan2 | 3 elements | 270.3 | 133.1 | 2.03× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,400.0 | 2.04× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,400.0 | 2.04× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,400.0 | 2.04× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.5 | 1,400.0 | 2.04× faster |
| hypot | 3 elements | 246.0 | 120.8 | 2.04× faster |
| Array method: max | 1,024 elements | 469.6 | 230.6 | 2.04× faster |
| Array protocol: pickle | 3 int64 elements | 3,746.0 | 1,837.9 | 2.04× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,800.0 | 10,200.0 | 2.04× faster |
| isfinite | 3 elements | 256.0 | 125.5 | 2.04× faster |
| integer pow | 1,024 elements, int64 | 1,553.8 | 760.6 | 2.04× faster |
| signbit | 3 elements | 254.5 | 124.5 | 2.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,500.5 | 2,200.0 | 2.05× faster |
| arctan | 3 elements | 267.0 | 130.5 | 2.05× faster |
| Output reuse: left shift | 512 × 3, int64 | 800.0 | 390.0 | 2.05× faster |
| Output reuse: right shift | 512 × 3, int64 | 800.0 | 390.0 | 2.05× faster |
| left shift | 3 elements | 243.8 | 118.8 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,900.0 | 2.05× faster |
| empty like | 1,024 elements | 242.0 | 117.5 | 2.06× faster |
| right shift | 3 elements | 243.9 | 118.3 | 2.06× faster |
| copy | 1,024 elements | 512.5 | 248.5 | 2.06× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 1,600.0 | 2.06× faster |
| Output reuse: power | 512 × 3, float64 | 10,150.1 | 4,920.1 | 2.06× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,280.0 | 620.0 | 2.06× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 640.0 | 310.0 | 2.06× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.5 | 1,500.0 | 2.07× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,450.0 | 2.07× faster |
| copy | 3 elements | 324.0 | 156.5 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| expm1 | 1,024 elements | 4,062.5 | 1,959.5 | 2.07× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,350.5 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,350.0 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,350.0 | 2.07× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,000.0 | 5,300.5 | 2.08× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,000.0 | 5,300.0 | 2.08× faster |
| isnan | 3 elements | 260.5 | 125.5 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,300.0 | 2.08× faster |
| integer floor divide | 3 elements, int64 | 242.5 | 116.7 | 2.08× faster |
| Output reuse: remainder | 8 × 3, float64 | 520.0 | 250.0 | 2.08× faster |
| integer negative | 1,024 elements, int64 | 379.1 | 182.2 | 2.08× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,700.0 | 6,100.0 | 2.08× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,250.0 | 600.0 | 2.08× faster |
| isinf | 3 elements | 259.5 | 124.5 | 2.08× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,400.0 | 1,150.0 | 2.09× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,900.0 | 5,700.0 | 2.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,100.0 | 2.09× faster |
| ceil | 3 elements | 217.1 | 103.4 | 2.10× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,300.0 | 6,800.0 | 2.10× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,850.5 | 6,100.0 | 2.11× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,600.5 | 5,500.0 | 2.11× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,800.0 | 2.11× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,500.0 | 710.0 | 2.11× faster |
| absolute | 1,024 elements | 387.2 | 183.0 | 2.12× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,200.0 | 3,400.0 | 2.12× faster |
| 3D vector component-wise division | pre-existing rows | 259.9 | 122.7 | 2.12× faster |
| isscalar | 3 elements | 532.0 | 251.0 | 2.12× faster |
| Output reuse: left shift | 8 × 3, int64 | 530.0 | 250.0 | 2.12× faster |
| integer less equal | 3 elements, int64 | 247.0 | 116.5 | 2.12× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,300.0 | 5,800.0 | 2.12× faster |
| logical or | 3 elements | 252.3 | 118.8 | 2.12× faster |
| bitwise xor | 3 elements | 240.5 | 113.2 | 2.12× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,750.0 | 6,000.0 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.5 | 1,600.0 | 2.13× faster |
| 2D vector component-wise division | pre-existing rows | 259.8 | 122.1 | 2.13× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| bitwise or | 3 elements | 241.0 | 112.9 | 2.13× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 32,475.3 | 15,200.1 | 2.14× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,450.0 | 2.14× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,000.0 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| integer negative | 3 elements, int64 | 213.8 | 99.7 | 2.14× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,860.1 | 2,730.0 | 2.15× faster |
| floor | 3 elements | 229.1 | 106.7 | 2.15× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,750.5 | 5,000.0 | 2.15× faster |
| abs | 1,024 elements | 390.2 | 181.2 | 2.15× faster |
| size | 3 elements | 208.0 | 96.5 | 2.16× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,250.0 | 2.16× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,250.0 | 2.16× faster |
| maximum | 3 elements | 250.2 | 115.7 | 2.16× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,040.0 | 480.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| size | 1,024 elements | 208.0 | 96.0 | 2.17× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,540.0 | 710.0 | 2.17× faster |
| Output reuse: hypot | 8 × 3, float64 | 500.0 | 230.0 | 2.17× faster |
| tan | 1,024 elements | 4,588.9 | 2,109.6 | 2.18× faster |
| integer equal | 3 elements, int64 | 256.9 | 118.1 | 2.18× faster |
| integer operator.add | 1,024 elements, int64 | 494.7 | 226.9 | 2.18× faster |
| logical and | 3 elements | 253.6 | 116.3 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 550.0 | 2.18× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 550.0 | 2.18× faster |
| integer power | 3 elements, int64 | 243.2 | 111.3 | 2.19× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,950.0 | 1,350.0 | 2.19× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 2,700.0 | 2.19× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 1,600.0 | 2.19× faster |
| less | 3 elements | 250.2 | 114.2 | 2.19× faster |
| cos | 3 elements | 219.2 | 99.9 | 2.19× faster |
| integer add | 1,024 elements, int64 | 503.6 | 229.5 | 2.19× faster |
| sin | 3 elements | 230.6 | 105.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: copysign | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| greater equal | 3 elements | 247.8 | 112.1 | 2.21× faster |
| equal | 3 elements | 250.0 | 113.0 | 2.21× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| integer multiply | 3 elements, int64 | 256.1 | 115.6 | 2.22× faster |
| integer pow | 3 elements, int64 | 248.4 | 112.1 | 2.22× faster |
| integer not equal | 3 elements, int64 | 250.9 | 113.2 | 2.22× faster |
| integer greater | 3 elements, int64 | 246.7 | 111.2 | 2.22× faster |
| integer greater equal | 3 elements, int64 | 246.2 | 110.8 | 2.22× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 450.0 | 2.22× faster |
| Output reuse: take | 512 × 3, float64 | 2,045.0 | 920.0 | 2.22× faster |
| logical not | 3 elements | 217.8 | 97.9 | 2.22× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,450.0 | 1,100.0 | 2.23× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| Output reuse: divide | 8 × 3, float64 | 425.0 | 190.0 | 2.24× faster |
| Output reuse: minimum | 8 × 3, float64 | 425.0 | 190.0 | 2.24× faster |
| greater | 3 elements | 262.0 | 117.1 | 2.24× faster |
| integer maximum | 3 elements, int64 | 241.1 | 107.7 | 2.24× faster |
| positive | 3 elements | 217.0 | 96.9 | 2.24× faster |
| tan | 3 elements | 223.1 | 99.6 | 2.24× faster |
| integer subtract | 3 elements, int64 | 252.3 | 112.6 | 2.24× faster |
| less equal | 3 elements | 264.7 | 117.8 | 2.25× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 800.0 | 2.25× faster |
| arccos | 1,024 elements | 4,285.0 | 1,903.4 | 2.25× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,200.0 | 6,300.0 | 2.25× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 5,500.0 | 2.25× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Output reuse: add | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Output reuse: multiply | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Output reuse: subtract | 8 × 3, float64 | 430.1 | 190.0 | 2.26× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,000.0 | 5,300.0 | 2.26× faster |
| integer remainder | 3 elements, int64 | 243.0 | 107.3 | 2.26× faster |
| copysign | 1,024 elements | 707.0 | 312.0 | 2.27× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 9,300.0 | 2.27× faster |
| integer positive | 3 elements, int64 | 212.4 | 93.6 | 2.27× faster |
| integer mod | 3 elements, int64 | 245.1 | 107.7 | 2.28× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,070.0 | 470.0 | 2.28× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 4,300.0 | 2.28× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,800.0 | 4,300.0 | 2.28× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,900.0 | 5,650.0 | 2.28× faster |
| Output reuse: stack | 512 × 3, float64 | 4,730.0 | 2,070.1 | 2.28× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,200.0 | 1,400.0 | 2.29× faster |
| in-place left shift | 3 elements | 800.0 | 350.0 | 2.29× faster |
| operator.floordiv | 3 elements | 261.6 | 114.4 | 2.29× faster |
| vstack | 1,024 elements | 1,722.0 | 752.5 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,400.0 | 4,100.0 | 2.29× faster |
| bitwise invert | 3 elements | 216.1 | 94.2 | 2.29× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,700.0 | 5,100.0 | 2.29× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,700.0 | 5,100.0 | 2.29× faster |
| Output reuse: cos | 512 × 3, float64 | 5,530.1 | 2,410.0 | 2.29× faster |
| integer less | 3 elements, int64 | 258.4 | 112.2 | 2.30× faster |
| bitwise not | 3 elements | 216.3 | 93.9 | 2.30× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| Output reuse: power | 8 × 3, float64 | 600.0 | 260.0 | 2.31× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,600.5 | 2.31× faster |
| not equal | 3 elements | 263.1 | 113.7 | 2.31× faster |
| integer absolute | 1,024 elements, int64 | 445.3 | 192.3 | 2.32× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| sign | 3 elements | 221.1 | 95.4 | 2.32× faster |
| integer positive | 1,024 elements, int64 | 452.7 | 195.3 | 2.32× faster |
| integer operator.negative | 1,024 elements, int64 | 414.1 | 178.6 | 2.32× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,400.0 | 2.32× faster |
| Output reuse: fmin | 8 × 3, float64 | 430.0 | 185.0 | 2.32× faster |
| arccos | 3 elements | 230.4 | 99.0 | 2.33× faster |
| integer minimum | 3 elements, int64 | 242.3 | 104.1 | 2.33× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,040.1 | 4,740.1 | 2.33× faster |
| 3D vector absolute value | pre-existing rows | 216.7 | 92.9 | 2.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,200.0 | 2.33× faster |
| bitwise and | 3 elements | 262.5 | 112.4 | 2.34× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,400.0 | 8,300.0 | 2.34× faster |
| integer operator.bitwise or | 3 elements, int64 | 264.8 | 113.2 | 2.34× faster |
| invert | 3 elements | 218.8 | 93.5 | 2.34× faster |
| integer add | 3 elements, int64 | 258.4 | 109.9 | 2.35× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| integer absolute | 3 elements, int64 | 215.5 | 91.1 | 2.37× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,910.0 | 1,230.0 | 2.37× faster |
| integer operator.greater | 3 elements, int64 | 263.1 | 111.1 | 2.37× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 1,900.0 | 2.37× faster |
| operator.xor | 3 elements | 268.1 | 112.9 | 2.37× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| abs | 3 elements | 218.5 | 91.7 | 2.38× faster |
| Output reuse: maximum | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| unravel index | 3 elements | 539.0 | 225.5 | 2.39× faster |
| sqrt | 3 elements | 213.0 | 89.1 | 2.39× faster |
| negative | 3 elements | 230.0 | 96.2 | 2.39× faster |
| integer operator.power | 3 elements, int64 | 259.4 | 108.4 | 2.39× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,300.0 | 3,050.0 | 2.39× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,990.1 | 830.0 | 2.40× faster |
| integer operator.greater equal | 3 elements, int64 | 279.1 | 116.4 | 2.40× faster |
| integer operator.bitwise and | 3 elements, int64 | 267.6 | 111.6 | 2.40× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,020.0 | 425.0 | 2.40× faster |
| operator.left shift | 3 elements | 283.5 | 118.0 | 2.40× faster |
| integer abs | 1,024 elements, int64 | 431.7 | 179.3 | 2.41× faster |
| result type | 3 elements | 165.5 | 68.7 | 2.41× faster |
| bool | scalar 1,024 | 183.5 | 76.0 | 2.41× faster |
| integer operator.less equal | 3 elements, int64 | 277.5 | 114.7 | 2.42× faster |
| column stack | 3 elements | 1,236.5 | 511.0 | 2.42× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,375.0 | 980.0 | 2.42× faster |
| 3D vector unary plus | pre-existing rows | 231.5 | 95.5 | 2.42× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,000.0 | 1,650.0 | 2.42× faster |
| integer operator.negative | 3 elements, int64 | 232.2 | 95.7 | 2.43× faster |
| log10 | 1,024 elements | 5,315.5 | 2,190.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.5 | 1,400.0 | 2.43× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,995.0 | 3,290.0 | 2.43× faster |
| operator.right shift | 3 elements | 277.8 | 114.3 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,660.0 | 3,140.0 | 2.44× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,270.0 | 520.0 | 2.44× faster |
| bitwise not | 1,024 elements | 445.4 | 182.3 | 2.44× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,200.0 | 7,850.0 | 2.45× faster |
| invert | 1,024 elements | 444.7 | 181.8 | 2.45× faster |
| absolute | 3 elements | 217.5 | 88.8 | 2.45× faster |
| array equiv | 1,024 elements | 1,315.0 | 536.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| integer operator.multiply | 3 elements, int64 | 276.7 | 112.6 | 2.46× faster |
| repeat | 1,024 elements | 1,867.0 | 759.0 | 2.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,450.0 | 1,400.0 | 2.46× faster |
| 2D vector absolute value | pre-existing rows | 226.9 | 92.0 | 2.47× faster |
| searchsorted | 1,024 elements | 9,300.6 | 3,768.0 | 2.47× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,300.0 | 6,600.0 | 2.47× faster |
| moveaxis | 16 × 64 | 2,103.0 | 850.0 | 2.47× faster |
| integer operator.less | 3 elements, int64 | 276.2 | 111.6 | 2.47× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,850.0 | 1,150.0 | 2.48× faster |
| integer operator.positive | 1,024 elements, int64 | 449.8 | 181.3 | 2.48× faster |
| integer operator.remainder | 3 elements, int64 | 259.3 | 104.2 | 2.49× faster |
| 2D vector unary plus | pre-existing rows | 239.1 | 96.0 | 2.49× faster |
| integer abs | 3 elements, int64 | 226.8 | 91.0 | 2.49× faster |
| integer operator.not equal | 3 elements, int64 | 279.3 | 112.0 | 2.49× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,780.1 | 2,715.1 | 2.50× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 450.0 | 180.1 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,250.0 | 900.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| Output reuse: fmax | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,050.1 | 420.0 | 2.50× faster |
| nonzero | 3 elements | 414.0 | 165.5 | 2.50× faster |
| integer operator.equal | 3 elements, int64 | 280.4 | 111.8 | 2.51× faster |
| Array method: prod | 3 elements | 450.5 | 179.5 | 2.51× faster |
| unravel index | 1,024 elements | 1,914.5 | 761.5 | 2.51× faster |
| diag | 32 elements | 986.5 | 391.0 | 2.52× faster |
| Array method: max | 3 elements | 377.6 | 149.3 | 2.53× faster |
| Arguments: unique equal nan | 512 elements | 6,910.1 | 2,730.0 | 2.53× faster |
| result type | 1,024 elements | 174.0 | 68.7 | 2.53× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,500.0 | 2.53× faster |
| integer operator.subtract | 3 elements, int64 | 266.7 | 105.1 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 3,900.0 | 2.54× faster |
| bitwise invert | 1,024 elements | 466.0 | 183.4 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| around.decimals | 3 elements | 1,571.0 | 616.5 | 2.55× faster |
| 2D vector negation | pre-existing rows | 236.0 | 92.6 | 2.55× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,550.0 | 1,390.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.5 | 900.0 | 2.56× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,560.0 | 610.0 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,800.0 | 5,000.0 | 2.56× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,100.0 | 1,600.0 | 2.56× faster |
| bool | scalar 3 | 185.0 | 72.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 700.0 | 2.57× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,080.0 | 420.0 | 2.57× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,101.0 | 4,700.0 | 2.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,250.0 | 1,650.0 | 2.58× faster |
| integer operator.positive | 3 elements, int64 | 233.5 | 90.6 | 2.58× faster |
| integer operator.absolute | 3 elements, int64 | 230.7 | 89.4 | 2.58× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,550.0 | 3,700.0 | 2.58× faster |
| integer operator.absolute | 1,024 elements, int64 | 459.5 | 178.0 | 2.58× faster |
| reshape | 1,024 elements | 528.0 | 204.5 | 2.58× faster |
| Output reuse: not equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: less | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: greater | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: greater equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| diag | 3 elements | 760.5 | 293.0 | 2.60× faster |
| array equal | 1,024 elements | 1,148.5 | 442.0 | 2.60× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,500.0 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| round.decimals | 3 elements | 1,591.0 | 611.0 | 2.60× faster |
| Arguments: tobytes order | 512 × 3, float64 | 860.0 | 330.0 | 2.61× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,765.0 | 1,440.0 | 2.61× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,550.5 | 4,800.0 | 2.61× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| cos | 1,024 elements | 4,224.2 | 1,611.2 | 2.62× faster |
| Array method: min | 3 elements | 364.7 | 139.0 | 2.62× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 11,550.0 | 4,400.0 | 2.62× faster |
| where(condition): 2d | 512 × 2 | 4,130.1 | 1,570.0 | 2.63× faster |
| Arguments: reshape copy | 8 × 3, float64 | 790.0 | 300.0 | 2.63× faster |
| Output reuse: round | 8 × 3, float64 | 790.0 | 300.0 | 2.63× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,800.0 | 4,100.0 | 2.63× faster |
| integer operator.add | 3 elements, int64 | 285.6 | 108.4 | 2.63× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,200.0 | 4,250.5 | 2.63× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,100.0 | 2.64× faster |
| full | 1,024 elements | 773.0 | 293.0 | 2.64× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,850.0 | 700.0 | 2.64× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 740.0 | 280.0 | 2.64× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,900.0 | 4,500.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,950.5 | 2,250.0 | 2.64× faster |
| Output reuse: equal | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| 3D vector negation | pre-existing rows | 246.3 | 92.9 | 2.65× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,350.5 | 4,650.0 | 2.66× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,170.0 | 440.0 | 2.66× faster |
| Arguments: index range | 512 × 3, float64 | 18,050.1 | 6,770.1 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,200.0 | 2.67× faster |
| in-place bitwise or | 3 elements | 800.0 | 300.0 | 2.67× faster |
| shape | 1,024 elements | 196.0 | 73.5 | 2.67× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,200.5 | 4,200.0 | 2.67× faster |
| shape | 3 elements | 198.0 | 74.0 | 2.68× faster |
| Output reuse: less equal | 8 × 3, float64 | 455.0 | 170.0 | 2.68× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,620.0 | 605.0 | 2.68× faster |
| integer operator.invert | 1,024 elements, int64 | 481.6 | 179.5 | 2.68× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,945.0 | 720.0 | 2.70× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 850.0 | 2.71× faster |
| integer operator.invert | 3 elements, int64 | 246.3 | 90.8 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| eye | 32 × 32 | 1,086.0 | 400.0 | 2.71× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 2,200.0 | 2.73× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,500.0 | 1,650.0 | 2.73× faster |
| Output reuse: sin | 512 × 3, float64 | 5,875.0 | 2,150.0 | 2.73× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,600.0 | 950.0 | 2.74× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,700.0 | 3,900.0 | 2.74× faster |
| sin out | 512 elements | 2,250.0 | 820.0 | 2.74× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 289.5 | 105.5 | 2.74× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,200.0 | 3,700.5 | 2.76× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 650.5 | 2.77× faster |
| Output reuse: sum | 512 × 3, float64 | 4,705.1 | 1,700.0 | 2.77× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 3,900.0 | 2.77× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 660.0 | 2.77× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,910.1 | 1,410.0 | 2.77× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| Array method: sum | 1,024 elements | 511.8 | 184.2 | 2.78× faster |
| transpose | 1 × 3 | 315.5 | 113.5 | 2.78× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,170.1 | 780.0 | 2.78× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| Array method: any | 3 elements | 736.0 | 263.5 | 2.79× faster |
| array equiv | 3 elements | 1,098.5 | 393.0 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,300.0 | 4,400.0 | 2.80× faster |
| arctan2 | 1,024 elements | 8,380.2 | 2,996.0 | 2.80× faster |
| transpose | 16 × 64 | 331.5 | 118.5 | 2.80× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,270.0 | 810.0 | 2.80× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,850.0 | 660.0 | 2.80× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,710.1 | 1,680.0 | 2.80× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,900.0 | 2,100.0 | 2.81× faster |
| outer | 1,024 elements | 6,762.1 | 2,405.0 | 2.81× faster |
| count nonzero | 3 elements | 221.5 | 78.5 | 2.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,950.5 | 1,400.0 | 2.82× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 850.0 | 2.82× faster |
| nonzero | 1,024 elements | 2,307.5 | 815.5 | 2.83× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,700.5 | 600.0 | 2.83× faster |
| ones | 1,024 elements | 778.5 | 274.3 | 2.84× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,100.0 | 2,500.0 | 2.84× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,550.5 | 1,600.0 | 2.84× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,140.0 | 400.0 | 2.85× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,150.0 | 400.0 | 2.88× faster |
| Output reuse: sinh | 512 × 3, float64 | 10,290.1 | 3,570.1 | 2.88× faster |
| vstack | 3 elements | 1,501.5 | 520.5 | 2.88× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,155.0 | 400.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| eye | 2 × 2 | 839.5 | 290.5 | 2.89× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,900.0 | 5,500.0 | 2.89× faster |
| intp | scalar 3 | 217.0 | 75.0 | 2.89× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 5,700.0 | 2.89× faster |
| nanmin | 1,024 elements, finite/NaN | 1,787.5 | 617.5 | 2.89× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,200.0 | 5,250.0 | 2.90× faster |
| Output reuse: positive | 512 × 3, float64 | 840.0 | 290.0 | 2.90× faster |
| sin | 1,024 elements | 4,126.2 | 1,412.7 | 2.92× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| all | 1,024 elements | 1,299.9 | 444.4 | 2.93× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,000.0 | 4,100.0 | 2.93× faster |
| diff | 1,024 elements | 1,653.0 | 562.5 | 2.94× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,100.0 | 4,100.0 | 2.95× faster |
| reshape | 3 elements | 550.0 | 186.0 | 2.96× faster |
| full like | 1,024 elements | 946.0 | 319.5 | 2.96× faster |
| Arguments: interp period | 512 elements | 10,115.0 | 3,410.0 | 2.97× faster |
| Array protocol: iter | 1,024 int64 elements | 22,010.2 | 7,360.6 | 2.99× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,310.0 | 770.0 | 3.00× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 750.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,800.5 | 600.0 | 3.00× faster |
| nanmax | 1,024 elements, finite/NaN | 1,895.0 | 631.0 | 3.00× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,650.5 | 5,200.0 | 3.01× faster |
| int64 | scalar 1,024 | 214.0 | 71.0 | 3.01× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,270.0 | 420.0 | 3.02× faster |
| stack | 1,024 elements | 1,776.1 | 585.8 | 3.03× faster |
| sinh | 1,024 elements | 7,799.1 | 2,557.5 | 3.05× faster |
| trace | 1 × 3 | 756.5 | 248.0 | 3.05× faster |
| Output reuse: stack | 8 × 3, float64 | 1,680.1 | 550.0 | 3.05× faster |
| int64 | scalar 3 | 217.0 | 71.0 | 3.06× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,560.0 | 510.1 | 3.06× faster |
| Output reuse: std | 512 × 3, float64 | 14,810.1 | 4,840.0 | 3.06× faster |
| intp | scalar 1,024 | 217.5 | 71.0 | 3.06× faster |
| Output reuse: clip | 8 × 3, float64 | 1,410.0 | 460.0 | 3.07× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,850.0 | 600.0 | 3.08× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 384.4 | 124.6 | 3.09× faster |
| array equal | 3 elements | 905.5 | 293.0 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,800.0 | 2,200.0 | 3.09× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,925.7 | 7,076.9 | 3.10× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,550.0 | 5,000.0 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| squared distance | 1,024 elements | 1,301.7 | 418.4 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.5 | 900.0 | 3.11× faster |
| flatnonzero | 1,024 elements | 2,723.5 | 874.5 | 3.11× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,120.0 | 680.0 | 3.12× faster |
| sort | 3 elements, non-monotonic | 594.0 | 190.5 | 3.12× faster |
| trace | 32 × 32 | 783.0 | 250.5 | 3.13× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,700.0 | 5,000.0 | 3.14× faster |
| fliplr | 3 elements | 296.0 | 94.0 | 3.15× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,250.5 | 2,300.0 | 3.15× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.5 | 1,300.0 | 3.15× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 190.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,850.0 | 900.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,200.0 | 4,800.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| fliplr | 1,024 elements | 294.5 | 93.0 | 3.17× faster |
| isneginf | 1,024 elements | 1,180.0 | 372.5 | 3.17× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,715.2 | 4,950.1 | 3.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 850.0 | 3.18× faster |
| Arguments: std correction | 512 × 3, float64 | 15,695.2 | 4,940.0 | 3.18× faster |
| divmod | 3 elements | 543.1 | 170.5 | 3.19× faster |
| Array protocol: iter | 3 int64 elements | 448.8 | 140.4 | 3.20× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,150.0 | 3.21× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,220.0 | 380.0 | 3.21× faster |
| frombuffer.offset | 3 elements | 413.0 | 128.5 | 3.21× faster |
| random.randint | 1,024 elements | 8,922.1 | 2,771.0 | 3.22× faster |
| frombuffer.offset | 1,024 elements | 416.0 | 129.0 | 3.22× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,840.1 | 570.0 | 3.23× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,950.5 | 600.0 | 3.25× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,000.0 | 4,600.0 | 3.26× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,200.0 | 1,900.0 | 3.26× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,100.0 | 3.27× faster |
| Arguments: index range | 8 × 3, float64 | 1,440.0 | 440.0 | 3.27× faster |
| argmax | 1,024 elements | 1,061.5 | 323.5 | 3.28× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,100.0 | 4,600.0 | 3.28× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| Array protocol: repr | 1,024 int64 elements | 18,901.2 | 5,742.4 | 3.29× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.0 | 650.1 | 3.29× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.5 | 1,850.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,600.0 | 2,300.0 | 3.30× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,300.0 | 3.31× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,250.0 | 680.0 | 3.31× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,650.0 | 800.0 | 3.31× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,595.1 | 4,700.1 | 3.32× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,650.5 | 2,300.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.5 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| Array method: sum | 3 elements | 349.0 | 104.7 | 3.33× faster |
| identity | 32 × 32 | 1,480.0 | 442.5 | 3.34× faster |
| Array method: any | 1,024 elements | 888.5 | 264.5 | 3.36× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,750.5 | 2,000.0 | 3.38× faster |
| linspace: dtype=float64 | 512 samples | 3,285.0 | 970.0 | 3.39× faster |
| matmul | 3 elements | 450.5 | 133.0 | 3.39× faster |
| broadcast arrays | 1,024 elements | 1,001.5 | 295.0 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,450.5 | 1,900.0 | 3.40× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,150.5 | 2,100.0 | 3.40× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,900.0 | 850.0 | 3.41× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| broadcast arrays | 3 elements | 1,014.0 | 295.5 | 3.43× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,030.0 | 300.0 | 3.43× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,900.0 | 2,000.0 | 3.45× faster |
| random.rand | 3 elements | 438.5 | 127.0 | 3.45× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,780.0 | 515.0 | 3.46× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,045.0 | 590.0 | 3.47× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 498.1 | 143.5 | 3.47× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 1,900.0 | 3.47× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 800.0 | 230.0 | 3.48× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,915.0 | 550.0 | 3.48× faster |
| positive | 1,024 elements | 642.4 | 184.2 | 3.49× faster |
| Output reuse: mean | 512 × 3, float64 | 5,935.1 | 1,700.1 | 3.49× faster |
| moveaxis | 1 × 3 | 2,047.5 | 586.0 | 3.49× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 600.5 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,750.0 | 500.0 | 3.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| flatnonzero | 3 elements | 787.0 | 224.0 | 3.51× faster |
| cumprod | 1,024 elements | 4,610.0 | 1,311.6 | 3.51× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,250.0 | 3.52× faster |
| diff | 3 elements | 1,390.5 | 394.5 | 3.52× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,095.1 | 310.0 | 3.53× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,085.0 | 590.0 | 3.53× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,700.5 | 3,300.0 | 3.55× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,810.1 | 510.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,800.0 | 3.56× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,200.5 | 900.0 | 3.56× faster |
| ix  | 1,024 elements | 1,642.4 | 461.8 | 3.56× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,210.1 | 620.0 | 3.56× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,800.0 | 1,900.0 | 3.58× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,700.0 | 3.59× faster |
| meshgrid | two 32-element vectors | 7,913.1 | 2,200.5 | 3.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,000.0 | 3.60× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.5 | 2,000.0 | 3.60× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,250.0 | 900.0 | 3.61× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,915.1 | 530.0 | 3.61× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 492.2 | 135.7 | 3.63× faster |
| vecdot | 3 elements | 404.5 | 111.0 | 3.64× faster |
| linspace: dtype=int64 | 512 samples | 3,945.0 | 1,080.0 | 3.65× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 900.5 | 3.66× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| Arguments: searchsorted right | 512 elements | 810.0 | 220.0 | 3.68× faster |
| ravel multi index | 3 elements | 650.0 | 176.5 | 3.68× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 1,900.0 | 3.68× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 525.3 | 142.2 | 3.69× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 890.0 | 240.0 | 3.71× faster |
| stack | 3 elements | 1,329.2 | 357.9 | 3.71× faster |
| Arguments: searchsorted right | 8 elements | 745.0 | 200.0 | 3.73× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 528.4 | 141.8 | 3.73× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,850.0 | 2,100.0 | 3.74× faster |
| where | 1,024 elements | 1,055.8 | 282.3 | 3.74× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,500.0 | 2,000.0 | 3.75× faster |
| ones like | 1,024 elements | 1,119.5 | 298.5 | 3.75× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,110.0 | 560.0 | 3.77× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,880.0 | 1,560.0 | 3.77× faster |
| Arguments: ones like shape | 8 × 3, float64 | 905.0 | 240.0 | 3.77× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 499.4 | 132.1 | 3.78× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,650.0 | 1,230.0 | 3.78× faster |
| rollaxis | 1 × 3 | 532.0 | 140.5 | 3.79× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 517.7 | 136.6 | 3.79× faster |
| Arguments: full like shape | 8 × 3, float64 | 910.1 | 240.0 | 3.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,710.1 | 450.0 | 3.80× faster |
| linspace: dtype=bool | 512 samples | 3,575.0 | 940.0 | 3.80× faster |
| integer operator.matmul | 3 elements, int64 | 450.0 | 118.3 | 3.80× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,050.0 | 800.0 | 3.81× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,050.0 | 800.0 | 3.81× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 507.1 | 132.8 | 3.82× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 505.6 | 132.4 | 3.82× faster |
| broadcast shapes | 1,024 elements | 945.5 | 247.5 | 3.82× faster |
| rollaxis | 16 × 64 | 536.0 | 140.0 | 3.83× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,150.5 | 1,600.0 | 3.84× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,730.0 | 450.0 | 3.84× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 650.0 | 3.85× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,850.0 | 1,000.0 | 3.85× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 409.8 | 106.3 | 3.86× faster |
| linspace: retstep=True | 512 samples | 3,060.0 | 790.0 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| matmul | 1,024 elements | 882.4 | 227.4 | 3.88× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,135.0 | 550.0 | 3.88× faster |
| identity | 2 × 2 | 1,194.5 | 307.5 | 3.88× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,950.0 | 500.0 | 3.90× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 3,000.0 | 3.90× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,975.0 | 2,300.0 | 3.90× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 529.5 | 135.4 | 3.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,500.0 | 1,150.0 | 3.91× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 520.0 | 132.7 | 3.92× faster |
| ix  | 3 elements | 1,635.8 | 417.2 | 3.92× faster |
| hstack | 1,024 elements | 1,339.9 | 340.9 | 3.93× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 424.1 | 107.7 | 3.94× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 523.0 | 132.8 | 3.94× faster |
| 2D vector addition | indexed row, tuple as left operand | 533.4 | 135.3 | 3.94× faster |
| isscalar | 1,024 elements | 992.0 | 251.5 | 3.94× faster |
| 3D vector addition | indexed row, tuple as right operand | 522.4 | 132.3 | 3.95× faster |
| distance | 1,024 elements | 1,700.3 | 430.3 | 3.95× faster |
| Output reuse: argmin | 8 × 3, float64 | 830.0 | 210.0 | 3.95× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 517.8 | 131.0 | 3.95× faster |
| broadcast shapes | 3 elements | 983.5 | 248.5 | 3.96× faster |
| integer true divide | 3 elements, int64 | 514.4 | 129.9 | 3.96× faster |
| 2D vector subtraction | existing row, tuple as left operand | 423.5 | 106.9 | 3.96× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,900.0 | 3,000.0 | 3.97× faster |
| where | 3 elements | 520.1 | 131.1 | 3.97× faster |
| 2D vector addition | existing row, tuple as left operand | 424.9 | 107.1 | 3.97× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,250.1 | 315.0 | 3.97× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 424.7 | 107.0 | 3.97× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,280.0 | 1,330.0 | 3.97× faster |
| 2D vector addition | indexed row, tuple as right operand | 527.5 | 132.4 | 3.98× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,310.0 | 1,330.0 | 3.99× faster |
| take | 3 elements | 721.0 | 180.5 | 3.99× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,200.0 | 800.0 | 4.00× faster |
| isposinf | 1,024 elements | 1,493.5 | 372.0 | 4.01× faster |
| integer divide | 3 elements, int64 | 520.9 | 129.7 | 4.02× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,150.5 | 3,000.0 | 4.05× faster |
| 2D vector addition | existing row, tuple as right operand | 426.5 | 105.0 | 4.06× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,505.0 | 370.0 | 4.07× faster |
| 3D vector addition | indexed row, tuple as left operand | 551.6 | 135.6 | 4.07× faster |
| Output reuse: radians | 512 × 3, float64 | 1,790.0 | 440.0 | 4.07× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 436.6 | 107.3 | 4.07× faster |
| radians | 1,024 elements | 1,246.3 | 304.3 | 4.10× faster |
| deg2rad | 1,024 elements | 1,189.8 | 289.8 | 4.11× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| Output reuse: var | 512 × 3, float64 | 14,275.1 | 3,470.0 | 4.11× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 431.9 | 104.5 | 4.13× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,440.2 | 7,360.1 | 4.14× faster |
| Output reuse: argmax | 8 × 3, float64 | 830.0 | 200.0 | 4.15× faster |
| 3D vector addition | existing row, tuple as left operand | 437.8 | 105.2 | 4.16× faster |
| ptp | 1,024 elements | 1,652.5 | 397.0 | 4.16× faster |
| expand dims | 3 elements | 1,254.0 | 301.0 | 4.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,380.0 | 330.0 | 4.18× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,990.0 | 950.1 | 4.20× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 950.0 | 4.21× faster |
| 3D vector subtraction | existing row, tuple as left operand | 443.5 | 105.3 | 4.21× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,390.1 | 330.0 | 4.21× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,285.3 | 6,950.0 | 4.21× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,950.0 | 700.0 | 4.21× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 444.7 | 105.4 | 4.22× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| zeros like: dtype=bool | 8 elements | 845.0 | 200.0 | 4.23× faster |
| broadcast to | 1,024 elements | 1,734.0 | 409.5 | 4.23× faster |
| Output reuse: amax | 512 × 3, float64 | 8,480.1 | 2,000.1 | 4.24× faster |
| expand dims | 1,024 elements | 1,285.0 | 302.5 | 4.25× faster |
| Arguments: var ddof | 512 × 3, float64 | 15,185.1 | 3,570.1 | 4.25× faster |
| 2D vector subtraction | existing row, tuple as right operand | 449.0 | 105.2 | 4.27× faster |
| Array method: all | 3 elements | 653.3 | 153.0 | 4.27× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 449.9 | 104.8 | 4.29× faster |
| 3D vector addition | existing row, tuple as right operand | 445.8 | 103.8 | 4.29× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 445.0 | 103.6 | 4.30× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,410.0 | 560.0 | 4.30× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,150.1 | 960.0 | 4.32× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,600.0 | 600.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| full | 3 elements | 519.0 | 119.5 | 4.34× faster |
| 3D vector subtraction | existing row, tuple as right operand | 467.2 | 107.4 | 4.35× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,530.2 | 6,290.1 | 4.38× faster |
| array split | 1,024 elements | 4,477.5 | 1,022.5 | 4.38× faster |
| around | 1,024 elements | 892.0 | 203.5 | 4.38× faster |
| cumsum | 1,024 elements | 4,675.5 | 1,066.5 | 4.38× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,710.0 | 390.0 | 4.38× faster |
| broadcast to | 3 elements | 1,791.0 | 408.0 | 4.39× faster |
| full like | 3 elements | 656.5 | 149.5 | 4.39× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,615.0 | 1,040.0 | 4.44× faster |
| operator.matmul | 3 elements | 440.5 | 99.0 | 4.45× faster |
| Arguments: var dtype | 512 × 3, float64 | 15,050.1 | 3,380.0 | 4.45× faster |
| argwhere | 1,024 elements | 3,427.9 | 769.2 | 4.46× faster |
| unique: return index | 512 elements | 8,590.0 | 1,920.0 | 4.47× faster |
| Output reuse: prod | 512 × 3, float64 | 4,280.0 | 950.0 | 4.51× faster |
| integer operator.true divide | 3 elements, int64 | 536.3 | 119.0 | 4.51× faster |
| 2D vector dot product | pre-existing rows | 345.5 | 76.6 | 4.51× faster |
| 2D vector cross product | pre-existing rows | 330.8 | 72.8 | 4.54× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,320.0 | 1,610.0 | 4.55× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,055.2 | 5,940.0 | 4.55× faster |
| clip | 1,024 elements | 1,727.5 | 378.8 | 4.56× faster |
| repeat | 3 elements | 649.0 | 142.0 | 4.57× faster |
| zeros like: dtype=int | 8 elements | 780.0 | 170.0 | 4.59× faster |
| zeros like: dtype=float | 8 elements | 780.0 | 170.0 | 4.59× faster |
| array split | 3 elements | 3,857.5 | 840.5 | 4.59× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,470.0 | 320.0 | 4.59× faster |
| split | 1,024 elements | 4,982.5 | 1,084.5 | 4.59× faster |
| 3D vector dot product | pre-existing rows | 356.9 | 77.6 | 4.60× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,015.0 | 655.0 | 4.60× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,310.0 | 500.0 | 4.62× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,350.0 | 725.1 | 4.62× faster |
| interp.unordered | 3 elements | 557.0 | 120.5 | 4.62× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| dot | 3 elements | 345.7 | 74.7 | 4.63× faster |
| linspace: endpoint=False | 512 samples | 2,880.0 | 620.0 | 4.65× faster |
| meshgrid | two 3-element vectors | 7,462.6 | 1,603.0 | 4.66× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,820.0 | 390.0 | 4.67× faster |
| interp | 3 elements | 555.5 | 119.0 | 4.67× faster |
| round | 1,024 elements | 849.8 | 182.0 | 4.67× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,700.0 | 2,500.0 | 4.68× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,700.0 | 2,500.0 | 4.68× faster |
| zeros like: dtype=bool | 512 elements | 890.0 | 190.0 | 4.68× faster |
| array | 1,024 elements | 18,532.2 | 3,921.6 | 4.73× faster |
| split | 3 elements | 4,424.5 | 932.0 | 4.75× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,710.0 | 360.0 | 4.75× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,895.1 | 1,020.0 | 4.80× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,400.0 | 500.0 | 4.80× faster |
| operator.matmul | 1,024 elements | 887.5 | 184.0 | 4.82× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,460.1 | 510.0 | 4.82× faster |
| dot | 1,024 elements | 801.9 | 165.8 | 4.84× faster |
| zeros like: dtype=float | 512 elements | 970.0 | 200.0 | 4.85× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| Array method: mean | 1,024 elements | 1,589.5 | 325.0 | 4.89× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,780.0 | 360.1 | 4.94× faster |
| Arguments: var correction | 512 × 3, float64 | 18,520.1 | 3,710.0 | 4.99× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,975.0 | 990.0 | 5.03× faster |
| rad2deg | 1,024 elements | 1,243.4 | 246.8 | 5.04× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,010.0 | 200.0 | 5.05× faster |
| zeros like: dtype=int | 512 elements | 960.0 | 190.0 | 5.05× faster |
| degrees | 1,024 elements | 1,244.6 | 244.5 | 5.09× faster |
| inner | 3 elements | 489.0 | 96.0 | 5.09× faster |
| inner | 1,024 elements | 954.0 | 187.0 | 5.10× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,725.1 | 920.0 | 5.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,030.0 | 200.0 | 5.15× faster |
| amin | 1,024 elements | 1,014.0 | 195.6 | 5.18× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,350.0 | 450.0 | 5.22× faster |
| squared length | 1,024 elements | 813.1 | 154.6 | 5.26× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,900.0 | 360.0 | 5.28× faster |
| std | 1,024 elements | 6,349.6 | 1,202.5 | 5.28× faster |
| Output reuse: nanmin | 512 × 3, float64 | 8,980.1 | 1,700.0 | 5.28× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,750.0 | 330.0 | 5.30× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,970.0 | 560.0 | 5.30× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,010.0 | 190.0 | 5.32× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,450.0 | 460.0 | 5.33× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,760.0 | 330.0 | 5.33× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,310.0 | 620.0 | 5.34× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,750.0 | 700.0 | 5.36× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,020.0 | 190.0 | 5.37× faster |
| linalg.det | 32 × 32 | 6,350.4 | 1,180.1 | 5.38× faster |
| determinant | 32 × 32 | 6,343.0 | 1,174.9 | 5.40× faster |
| amax | 1,024 elements | 1,009.4 | 186.3 | 5.42× faster |
| 3D vector squared length | pre-existing rows | 381.0 | 70.0 | 5.44× faster |
| squared length | 3 elements | 379.7 | 69.3 | 5.48× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,910.1 | 1,250.0 | 5.53× faster |
| Output reuse: isneginf | 8 × 3, float64 | 890.0 | 160.0 | 5.56× faster |
| Array method: mean | 3 elements | 1,416.0 | 254.0 | 5.57× faster |
| 2D vector squared length | pre-existing rows | 389.3 | 69.0 | 5.64× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,560.0 | 450.0 | 5.69× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,700.1 | 1,340.0 | 5.75× faster |
| Array protocol: contains | 1,024 int64 elements | 1,208.5 | 209.6 | 5.77× faster |
| Arguments: unique options | 512 elements | 17,285.2 | 2,990.0 | 5.78× faster |
| hstack | 3 elements | 915.2 | 158.0 | 5.79× faster |
| ravel multi index | 1,024 elements | 3,904.5 | 673.5 | 5.80× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,725.0 | 470.0 | 5.80× faster |
| argmin | 1,024 elements | 1,084.0 | 186.5 | 5.81× faster |
| isclose | 1,024 elements | 10,411.6 | 1,781.0 | 5.85× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,205.1 | 1,745.0 | 5.85× faster |
| diagflat | 32 elements | 2,685.5 | 458.5 | 5.86× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,350.0 | 230.0 | 5.87× faster |
| zeros like | 1,024 elements | 954.0 | 161.4 | 5.91× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,760.2 | 2,835.0 | 5.91× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,070.0 | 180.0 | 5.94× faster |
| Output reuse: sum | 8 × 3, float64 | 1,310.0 | 220.0 | 5.95× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| Output reuse: amin | 512 × 3, float64 | 8,490.1 | 1,410.1 | 6.02× faster |
| Output reuse: prod | 8 × 3, float64 | 1,270.0 | 210.0 | 6.05× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,405.1 | 1,720.1 | 6.05× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,910.1 | 310.0 | 6.16× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| linspace | 1,024 elements | 3,101.6 | 499.3 | 6.21× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,060.0 | 170.0 | 6.24× faster |
| argmax | 3 elements | 779.0 | 124.0 | 6.28× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,830.1 | 450.0 | 6.29× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,070.0 | 170.0 | 6.29× faster |
| Output reuse: amax | 8 × 3, float64 | 1,450.0 | 230.0 | 6.30× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,265.0 | 200.0 | 6.33× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,780.0 | 280.0 | 6.36× faster |
| argmin | 3 elements | 798.5 | 125.5 | 6.36× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,430.0 | 850.0 | 6.39× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,690.1 | 1,670.0 | 6.40× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,490.1 | 2,105.0 | 6.41× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,700.0 | 420.0 | 6.43× faster |
| random.uniform | 3 elements | 1,125.0 | 175.0 | 6.43× faster |
| ones | 3 elements | 553.8 | 85.6 | 6.47× faster |
| sum | 1,024 elements | 1,106.5 | 170.1 | 6.50× faster |
| around | 3 elements | 779.5 | 119.5 | 6.52× faster |
| Output reuse: all | 8 × 3, float64 | 1,370.0 | 210.0 | 6.52× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,745.1 | 420.0 | 6.54× faster |
| argsort | 3 elements, non-monotonic | 925.5 | 141.5 | 6.54× faster |
| Output reuse: any | 8 × 3, float64 | 1,380.0 | 210.0 | 6.57× faster |
| ones like | 3 elements | 832.5 | 125.0 | 6.66× faster |
| Output reuse: amin | 8 × 3, float64 | 1,470.0 | 220.0 | 6.68× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 1,000.0 | 6.80× faster |
| diagflat | 3 elements | 2,354.0 | 346.0 | 6.80× faster |
| outer | 3 elements | 1,209.5 | 177.5 | 6.81× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,295.0 | 190.0 | 6.82× faster |
| linspace: dtype=int64 | 8 samples | 3,425.1 | 500.0 | 6.85× faster |
| unique: return index | 8 elements | 2,830.0 | 410.0 | 6.90× faster |
| tile | 1,024 elements | 2,205.5 | 318.0 | 6.94× faster |
| searchsorted | 3 elements | 663.5 | 95.5 | 6.95× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,255.1 | 1,760.0 | 6.96× faster |
| ptp | 3 elements | 1,471.0 | 211.0 | 6.97× faster |
| any | 3 elements | 1,262.5 | 180.0 | 7.01× faster |
| allclose | 1,024 elements | 11,554.1 | 1,646.5 | 7.02× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,270.0 | 180.0 | 7.06× faster |
| isneginf | 3 elements | 877.0 | 124.0 | 7.07× faster |
| linspace: dtype=float64 | 8 samples | 2,870.0 | 400.0 | 7.18× faster |
| round | 3 elements | 675.6 | 93.9 | 7.19× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,300.0 | 1,000.0 | 7.30× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,000.0 | 950.5 | 7.36× faster |
| unique with inverse indices | 512 elements, float64, reversed | 13,350.0 | 1,800.0 | 7.42× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,650.0 | 1,700.0 | 7.44× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,680.2 | 3,450.0 | 7.44× faster |
| interp.unordered | 1,024 elements | 41,292.4 | 5,541.6 | 7.45× faster |
| cumsum | 3 elements | 1,109.0 | 148.5 | 7.47× faster |
| linspace: dtype=bool | 8 samples | 3,085.0 | 405.0 | 7.62× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 900.0 | 7.67× faster |
| nansum | 1,024 elements, finite/NaN | 4,561.0 | 594.0 | 7.68× faster |
| Arguments: interp period | 8 elements | 5,760.1 | 750.0 | 7.68× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,715.2 | 3,600.1 | 7.70× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,850.0 | 240.0 | 7.71× faster |
| zeros like | 3 elements | 676.3 | 87.4 | 7.74× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,310.2 | 3,655.0 | 7.75× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,395.0 | 180.0 | 7.75× faster |
| 2D vector squared distance | pre-existing rows | 601.4 | 77.5 | 7.76× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 900.0 | 7.78× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,460.2 | 3,400.0 | 7.78× faster |
| linspace: retstep=True | 8 samples | 2,650.1 | 340.1 | 7.79× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 26,955.2 | 3,430.0 | 7.86× faster |
| linspace: endpoint=False | 8 samples | 2,440.1 | 310.0 | 7.87× faster |
| prod | 3 elements | 1,028.5 | 130.5 | 7.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 900.0 | 7.89× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,950.0 | 1,000.0 | 7.95× faster |
| squared distance | 3 elements | 615.7 | 76.1 | 8.09× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,870.0 | 230.0 | 8.13× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,970.2 | 3,440.0 | 8.13× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,990.3 | 3,440.0 | 8.14× faster |
| any | 1,024 elements | 1,424.0 | 175.0 | 8.14× faster |
| indices | 2 × 2 | 1,706.0 | 208.5 | 8.18× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,600.0 | 800.0 | 8.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.5 | 800.0 | 8.25× faster |
| 3D vector squared distance | pre-existing rows | 636.7 | 76.6 | 8.31× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,650.5 | 800.0 | 8.31× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 28,390.2 | 3,400.1 | 8.35× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,750.0 | 800.0 | 8.44× faster |
| amax | 3 elements | 900.0 | 106.3 | 8.47× faster |
| interp.periodic | 3 elements | 5,622.6 | 662.0 | 8.49× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| mean | 1,024 elements | 1,975.5 | 231.0 | 8.55× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,810.0 | 210.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| cumprod | 3 elements | 993.8 | 113.4 | 8.76× faster |
| sum | 3 elements | 930.9 | 106.2 | 8.77× faster |
| amin | 3 elements | 953.1 | 108.4 | 8.79× faster |
| isposinf | 3 elements | 1,090.5 | 124.0 | 8.79× faster |
| roll | 1,024 elements | 4,791.5 | 529.0 | 9.06× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,830.1 | 200.0 | 9.15× faster |
| clip | 3 elements | 1,398.7 | 152.7 | 9.16× faster |
| cross | 1,024 × 3 | 16,451.2 | 1,791.4 | 9.18× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,300.1 | 250.0 | 9.20× faster |
| 2D vector length (norm) | pre-existing rows | 740.0 | 78.8 | 9.39× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,350.0 | 250.0 | 9.40× faster |
| fabs | 1,024 elements | 2,240.0 | 238.0 | 9.41× faster |
| 3D vector length (norm) | pre-existing rows | 744.8 | 79.1 | 9.42× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,600.0 | 700.0 | 9.43× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,600.0 | 700.0 | 9.43× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,625.0 | 170.0 | 9.56× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,995.1 | 205.0 | 9.73× faster |
| linalg.norm | 3 elements | 770.2 | 79.0 | 9.75× faster |
| Output reuse: any | 512 × 3, float64 | 4,880.0 | 500.0 | 9.76× faster |
| distance | 3 elements | 1,024.9 | 102.5 | 10.00× faster |
| all | 3 elements | 1,118.5 | 111.6 | 10.02× faster |
| 2D vector distance | pre-existing rows | 1,031.3 | 102.7 | 10.04× faster |
| 3D vector distance | pre-existing rows | 1,032.1 | 102.6 | 10.06× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 600.0 | 10.17× faster |
| Output reuse: mean | 8 × 3, float64 | 2,345.1 | 230.0 | 10.20× faster |
| nansum | 3 elements, finite/NaN | 2,437.0 | 233.0 | 10.46× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,908.2 | 1,885.5 | 10.56× faster |
| mean | 3 elements | 1,762.0 | 166.5 | 10.58× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,350.0 | 600.0 | 10.58× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| Output reuse: all | 512 × 3, float64 | 5,015.1 | 470.0 | 10.67× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,600.0 | 600.0 | 11.00× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,600.0 | 600.0 | 11.00× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,980.0 | 180.0 | 11.00× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,260.0 | 290.0 | 11.24× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,965.1 | 780.0 | 11.49× faster |
| random.randint | 3 elements | 2,714.5 | 231.5 | 11.73× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,586.2 | 1,750.0 | 11.76× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,100.0 | 600.0 | 11.83× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,200.0 | 600.0 | 12.00× faster |
| determinant | 3 × 3 | 1,487.6 | 123.0 | 12.09× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,730.0 | 220.0 | 12.41× faster |
| linalg.det | 3 × 3 | 1,497.4 | 118.3 | 12.66× faster |
| Output reuse: std | 8 × 3, float64 | 5,675.1 | 430.0 | 13.20× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,665.2 | 2,080.1 | 13.30× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 29,090.2 | 2,180.0 | 13.34× faster |
| Arguments: unique equal nan | 8 elements | 4,975.1 | 370.0 | 13.45× faster |
| linspace | 3 elements | 2,467.0 | 182.7 | 13.50× faster |
| roll | 3 elements | 4,569.0 | 335.0 | 13.64× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,075.3 | 2,050.0 | 13.70× faster |
| normalize | 3 elements | 1,201.9 | 86.9 | 13.83× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,385.2 | 2,050.0 | 13.85× faster |
| 2D vector normalization | pre-existing rows | 1,222.3 | 87.2 | 14.02× faster |
| unique: return counts | 8 elements | 5,070.1 | 360.0 | 14.08× faster |
| nanmin | 3 elements, finite/NaN | 1,685.0 | 119.5 | 14.10× faster |
| Output reuse: var | 8 × 3, float64 | 5,535.1 | 390.0 | 14.19× faster |
| 3D vector normalization | pre-existing rows | 1,246.6 | 87.3 | 14.28× faster |
| argwhere | 3 elements | 1,533.3 | 106.7 | 14.37× faster |
| tile | 3 elements | 2,014.0 | 139.0 | 14.49× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,370.1 | 370.0 | 14.51× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,895.0 | 540.0 | 14.62× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,730.1 | 580.0 | 15.05× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,665.1 | 375.0 | 15.11× faster |
| nanmax | 3 elements, finite/NaN | 1,698.5 | 111.0 | 15.30× faster |
| Array protocol: contains | 3 int64 elements | 1,057.5 | 68.0 | 15.55× faster |
| Arguments: unique options | 8 elements | 8,815.1 | 565.0 | 15.60× faster |
| Arguments: var correction | 8 × 3, float64 | 5,330.1 | 340.0 | 15.68× faster |
| Arguments: std correction | 8 × 3, float64 | 5,635.1 | 350.0 | 16.10× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,685.3 | 1,590.0 | 16.15× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 27,200.2 | 1,660.1 | 16.38× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,355.0 | 325.0 | 16.48× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,610.0 | 340.0 | 16.50× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,695.2 | 1,560.0 | 17.11× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,745.2 | 1,555.0 | 17.20× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,235.2 | 800.0 | 20.29× faster |
| unique | 3 elements | 4,800.0 | 215.1 | 22.32× faster |
| std | 3 elements | 5,483.0 | 232.0 | 23.63× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,310.1 | 640.0 | 30.17× faster |
| unique: axis=0, return counts | 512 × 2 | 133,556.1 | 4,310.1 | 30.99× faster |
| isclose | 3 elements | 8,479.6 | 272.0 | 31.18× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 147,426.2 | 4,440.0 | 33.20× faster |
| unique: axis=0, return index | 8 × 2 | 16,090.1 | 470.0 | 34.23× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,895.2 | 630.0 | 34.75× faster |
| unique: axis=0, return counts | 8 × 2 | 18,085.1 | 500.0 | 36.17× faster |
| unique: axis=0, return index | 512 × 2 | 139,401.1 | 3,850.0 | 36.21× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 201,281.7 | 5,280.0 | 38.12× faster |
| allclose | 3 elements | 9,681.1 | 150.0 | 64.54× faster |
| 3D vector cross product | pre-existing rows | 10,910.1 | 90.6 | 120.42× faster |
| Array protocol: repr | 3 int64 elements | 13,726.1 | 109.2 | 125.70× faster |
| cross | 3 elements | 11,639.6 | 91.1 | 127.77× faster |
| coplanar | 4 points | 13,935.6 | 52.0 | 267.99× faster |
| coplanar | 1,024 points | 712,283.1 | 978.0 | 728.31× faster |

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

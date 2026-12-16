# nvarray full benchmark (aarch64, linux)

**2026-12-16 02:35 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **2.44× faster** · Average nvarray vs NumPy: **4.07× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 1,024 elements | 66.5 | 69.5 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 66.5 | 69.0 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 66.0 | 68.0 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 66.5 | 67.5 | 1.02× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.5 | 54.0 | 1.01× slower |
| Array protocol: len | 3 int64 elements | 53.4 | 53.4 | same speed |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 64,242.0 | 63,348.5 | 1.01× faster |
| Array method: tolist | 3 elements | 128.3 | 123.8 | 1.04× faster |
| Array method: tolist | 1,024 elements | 16,136.0 | 15,262.0 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 77,458.5 | 72,761.0 | 1.06× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 92,727.0 | 86,244.0 | 1.08× faster |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: asarray copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Array method: tobytes | 1,024 elements | 220.2 | 202.9 | 1.09× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 74,011.0 | 67,033.5 | 1.10× faster |
| Array method: tobytes | 3 elements | 101.9 | 92.0 | 1.11× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,437.4 | 1,286.9 | 1.12× faster |
| Array method: tolist.rows | 3 × 3 float64 | 229.5 | 203.0 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,221.8 | 1,070.7 | 1.14× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 141.5 | 120.5 | 1.17× faster |
| Array method: transpose | 1,024 elements | 195.0 | 166.0 | 1.17× faster |
| Array protocol: reversed | 3 int64 elements | 266.3 | 225.6 | 1.18× faster |
| Array method: transpose | 3 elements | 196.0 | 165.5 | 1.18× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Array method: prod | 1,024 elements | 1,754.0 | 1,416.0 | 1.24× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,280.0 | 1,030.0 | 1.24× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 7,800.0 | 1.24× faster |
| Output reuse: isfinite | 512 × 3, float64 | 450.0 | 360.0 | 1.25× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,040.0 | 10,325.0 | 1.26× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,280.1 | 10,515.0 | 1.26× faster |
| Output reuse: sqrt | 512 × 3, float64 | 830.0 | 655.0 | 1.27× faster |
| Arguments: astype copy | 512 × 3, float64 | 165.0 | 130.0 | 1.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 2,200.0 | 1.27× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,040.0 | 10,220.0 | 1.28× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| in-place power | 1,024 elements | 900.0 | 700.0 | 1.29× faster |
| Array method: reshape | 1,024 elements | 164.8 | 127.5 | 1.29× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 650.0 | 500.0 | 1.30× faster |
| squeeze | 1 × 3 | 227.5 | 175.0 | 1.30× faster |
| zeros | 1,024 elements | 208.2 | 159.4 | 1.31× faster |
| Array method: ravel | 3 elements | 116.6 | 89.2 | 1.31× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,550.0 | 7,300.0 | 1.31× faster |
| concatenate | 3 elements | 390.5 | 297.5 | 1.31× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,200.0 | 1.32× faster |
| Array method: ravel | 1,024 elements | 117.6 | 89.1 | 1.32× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 220.0 | 1.36× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,600.0 | 1.38× faster |
| unique | 1,024 elements | 8,277.7 | 6,020.0 | 1.38× faster |
| minimum | 1,024 elements | 458.1 | 332.3 | 1.38× faster |
| flip | 1,024 elements | 345.5 | 250.0 | 1.38× faster |
| Output reuse: isnan | 512 × 3, float64 | 470.0 | 340.0 | 1.38× faster |
| divide | 1,024 elements | 468.9 | 337.7 | 1.39× faster |
| arange | 1,024 elements | 621.6 | 446.6 | 1.39× faster |
| Output reuse: isinf | 512 × 3, float64 | 475.0 | 340.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,456.3 | 1,038.4 | 1.40× faster |
| flip | 3 elements | 349.0 | 248.0 | 1.41× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 220.0 | 1.41× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 220.0 | 1.41× faster |
| count nonzero | 1,024 elements | 510.5 | 362.0 | 1.41× faster |
| maximum | 1,024 elements | 465.7 | 329.7 | 1.41× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| atleast 1d | 1,024 elements | 206.0 | 145.0 | 1.42× faster |
| operator.divmod | 1,024 elements | 1,911.2 | 1,340.5 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| in-place power | 3 elements | 500.0 | 350.0 | 1.43× faster |
| Output reuse: divmod | 8 × 3, float64 | 800.0 | 560.0 | 1.43× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 6,900.0 | 1.43× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,470.0 | 5,200.0 | 1.44× faster |
| atleast 1d | 3 elements | 206.5 | 143.5 | 1.44× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,751.2 | 1,909.8 | 1.44× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,000.0 | 6,900.0 | 1.45× faster |
| sqrt | 1,024 elements | 575.9 | 395.1 | 1.46× faster |
| integer floor divide | 1,024 elements, int64 | 1,187.8 | 814.7 | 1.46× faster |
| logical xor | 1,024 elements | 853.9 | 583.9 | 1.46× faster |
| concatenate | 1,024 elements | 707.5 | 483.5 | 1.46× faster |
| operator.floordiv | 1,024 elements | 1,253.4 | 856.5 | 1.46× faster |
| var | 3 elements | 4,776.0 | 3,253.5 | 1.47× faster |
| isinf | 1,024 elements | 363.5 | 247.5 | 1.47× faster |
| Arguments: take clip | 512 × 3, float64 | 1,970.0 | 1,340.0 | 1.47× faster |
| Array method: reshape | 3 elements | 164.6 | 111.2 | 1.48× faster |
| true divide | 1,024 elements | 477.5 | 322.4 | 1.48× faster |
| isnan | 1,024 elements | 368.5 | 248.5 | 1.48× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,995.0 | 3,340.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,650.0 | 3,100.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 780.0 | 520.0 | 1.50× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 780.0 | 520.0 | 1.50× faster |
| var | 1,024 elements | 5,523.0 | 3,681.5 | 1.50× faster |
| pow | 1,024 elements | 6,808.7 | 4,536.4 | 1.50× faster |
| remainder | 1,024 elements | 5,148.3 | 3,427.1 | 1.50× faster |
| bincount | 3 elements | 241.5 | 160.0 | 1.51× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,865.0 | 3,880.0 | 1.51× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 3,100.0 | 1.52× faster |
| integer remainder | 1,024 elements, int64 | 1,708.9 | 1,125.6 | 1.52× faster |
| nvarray | 1,024 elements | 231.2 | 152.1 | 1.52× faster |
| empty | 1,024 elements | 156.5 | 102.9 | 1.52× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 700.0 | 460.0 | 1.52× faster |
| integer mod | 1,024 elements, int64 | 1,634.0 | 1,072.6 | 1.52× faster |
| float64 | scalar 1,024 | 123.5 | 81.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,900.0 | 1.53× faster |
| integer equal | 1,024 elements, int64 | 399.2 | 261.0 | 1.53× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,240.0 | 810.0 | 1.53× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 790.0 | 515.0 | 1.53× faster |
| float64 | scalar 3 | 123.5 | 80.5 | 1.53× faster |
| Output reuse: signbit | 512 × 3, float64 | 430.0 | 280.0 | 1.54× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,644.3 | 1,070.1 | 1.54× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,905.0 | 3,840.1 | 1.54× faster |
| Output reuse: square | 512 × 3, float64 | 500.0 | 325.0 | 1.54× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 370.0 | 240.0 | 1.54× faster |
| add | 1,024 elements | 431.1 | 279.1 | 1.54× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 2,200.0 | 1.55× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 2,200.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,200.0 | 1.55× faster |
| Output reuse: add | 512 × 3, float64 | 680.0 | 440.0 | 1.55× faster |
| Output reuse: subtract | 512 × 3, float64 | 680.0 | 440.0 | 1.55× faster |
| iterable | 1,024 elements | 110.5 | 71.5 | 1.55× faster |
| equal | 1,024 elements | 405.1 | 261.3 | 1.55× faster |
| integer divmod | 1,024 elements, int64 | 2,017.2 | 1,301.1 | 1.55× faster |
| frombuffer.writable | 1,024 elements | 192.5 | 124.0 | 1.55× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,950.0 | 1,900.0 | 1.55× faster |
| indices | 32 × 32 | 2,373.0 | 1,526.5 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 700.0 | 450.0 | 1.56× faster |
| Arguments: bincount weights | 8 elements | 390.0 | 250.0 | 1.56× faster |
| random.rand | 1,024 elements | 4,126.0 | 2,641.5 | 1.56× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,600.0 | 1.56× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,770.0 | 2,410.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| multiply | 1,024 elements | 442.1 | 280.7 | 1.57× faster |
| floor divide | 1,024 elements | 4,865.3 | 3,086.8 | 1.58× faster |
| where(condition): 1d | 8 elements | 300.0 | 190.0 | 1.58× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,280.0 | 810.0 | 1.58× faster |
| Output reuse: ceil | 512 × 3, float64 | 490.0 | 310.0 | 1.58× faster |
| integer greater equal | 1,024 elements, int64 | 434.4 | 274.8 | 1.58× faster |
| frombuffer.writable | 3 elements | 195.5 | 123.5 | 1.58× faster |
| mod | 1,024 elements | 5,129.2 | 3,233.7 | 1.59× faster |
| Arguments: transpose axes | 8 × 3, float64 | 430.0 | 270.0 | 1.59× faster |
| fmax | 1,024 elements | 448.0 | 281.0 | 1.59× faster |
| empty | 3 elements | 130.2 | 81.5 | 1.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 9,200.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,250.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,250.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| sqrt out | 512 elements | 480.0 | 300.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 720.0 | 450.0 | 1.60× faster |
| nvarray | 3 elements | 143.7 | 89.7 | 1.60× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,500.0 | 4,670.0 | 1.61× faster |
| Output reuse: multiply | 512 × 3, float64 | 675.0 | 420.0 | 1.61× faster |
| integer multiply | 1,024 elements, int64 | 630.0 | 391.5 | 1.61× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,900.0 | 1.61× faster |
| Output reuse: square | 8 × 3, float64 | 290.0 | 180.0 | 1.61× faster |
| iterable | 3 elements | 112.0 | 69.5 | 1.61× faster |
| Output reuse: floor | 512 × 3, float64 | 500.0 | 310.0 | 1.61× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,550.0 | 2,200.0 | 1.61× faster |
| Arguments: astype dtype | 512 × 3, float64 | 590.0 | 365.0 | 1.62× faster |
| less equal | 1,024 elements | 419.6 | 259.5 | 1.62× faster |
| power | 1,024 elements | 7,175.5 | 4,434.3 | 1.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,100.0 | 1.62× faster |
| array | 3 elements | 213.0 | 131.4 | 1.62× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,220.0 | 3,220.0 | 1.62× faster |
| zeros | 3 elements | 134.3 | 82.7 | 1.62× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,600.0 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 2,150.0 | 1.63× faster |
| Output reuse: abs | 512 × 3, float64 | 505.0 | 310.0 | 1.63× faster |
| arctan | 1,024 elements | 3,389.5 | 2,080.0 | 1.63× faster |
| take | 1,024 elements | 1,327.5 | 813.5 | 1.63× faster |
| Output reuse: rint | 512 × 3, float64 | 490.0 | 300.0 | 1.63× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,320.0 | 1,420.0 | 1.63× faster |
| fmin | 1,024 elements | 450.5 | 275.5 | 1.64× faster |
| integer greater | 1,024 elements, int64 | 426.0 | 260.5 | 1.64× faster |
| Array method: all | 1,024 elements | 775.9 | 474.4 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 550.0 | 1.64× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| integer less equal | 1,024 elements, int64 | 429.0 | 262.1 | 1.64× faster |
| integer subtract | 1,024 elements, int64 | 468.8 | 286.0 | 1.64× faster |
| integer less | 1,024 elements, int64 | 431.0 | 262.7 | 1.64× faster |
| greater equal | 1,024 elements | 403.4 | 245.7 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,450.0 | 2,100.0 | 1.64× faster |
| Array method: astype | 1,024 elements | 460.9 | 280.5 | 1.64× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,700.0 | 5,900.0 | 1.64× faster |
| greater | 1,024 elements | 405.6 | 246.7 | 1.64× faster |
| Output reuse: negative | 512 × 3, float64 | 510.0 | 310.0 | 1.65× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 930.0 | 565.0 | 1.65× faster |
| Output reuse: arcsin | 8 × 3, float64 | 380.0 | 230.0 | 1.65× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,749.5 | 5,900.0 | 1.65× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,400.0 | 7,500.0 | 1.65× faster |
| less | 1,024 elements | 410.2 | 247.1 | 1.66× faster |
| Output reuse: round | 512 × 3, float64 | 979.9 | 590.0 | 1.66× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,800.0 | 5,900.0 | 1.66× faster |
| Array method: flatten | 3 elements | 174.1 | 104.8 | 1.66× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,800.0 | 7,100.0 | 1.66× faster |
| round.decimals | 1,024 elements | 2,273.0 | 1,367.5 | 1.66× faster |
| integer operator.less equal | 1,024 elements, int64 | 414.5 | 249.3 | 1.66× faster |
| power | 3 elements | 257.1 | 154.6 | 1.66× faster |
| Output reuse: logical not | 512 × 3, float64 | 990.0 | 595.0 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 450.0 | 270.0 | 1.67× faster |
| Output reuse: sign | 8 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| Output reuse: trunc | 512 × 3, float64 | 500.0 | 300.0 | 1.67× faster |
| Output reuse: maximum | 512 × 3, float64 | 850.0 | 510.0 | 1.67× faster |
| integer operator.greater equal | 1,024 elements, int64 | 416.1 | 249.6 | 1.67× faster |
| pow | 3 elements | 270.9 | 162.5 | 1.67× faster |
| around.decimals | 1,024 elements | 2,293.5 | 1,371.0 | 1.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,350.0 | 2,000.0 | 1.68× faster |
| copysign | 3 elements | 258.0 | 154.0 | 1.68× faster |
| integer operator.greater | 1,024 elements, int64 | 416.0 | 248.1 | 1.68× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,900.0 | 5,900.0 | 1.68× faster |
| prod | 1,024 elements | 2,178.0 | 1,297.5 | 1.68× faster |
| bitwise xor | 1,024 elements | 493.9 | 294.1 | 1.68× faster |
| signbit | 1,024 elements | 329.5 | 196.0 | 1.68× faster |
| integer operator.less | 1,024 elements, int64 | 416.7 | 247.7 | 1.68× faster |
| Array method: copy | 3 elements | 169.1 | 100.4 | 1.68× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 590.0 | 350.0 | 1.69× faster |
| Array method: copy | 1,024 elements | 326.7 | 193.8 | 1.69× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| isfinite | 1,024 elements | 355.5 | 210.5 | 1.69× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,950.0 | 4,110.0 | 1.69× faster |
| atleast 2d | 1,024 elements | 373.0 | 220.5 | 1.69× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 650.0 | 1.69× faster |
| random.seed | seed value | 1,636.0 | 965.5 | 1.69× faster |
| arcsinh | 1,024 elements | 6,897.0 | 4,069.0 | 1.70× faster |
| Array protocol: unpickle | 3 int64 elements | 2,529.4 | 1,491.9 | 1.70× faster |
| integer operator.subtract | 1,024 elements, int64 | 483.0 | 284.6 | 1.70× faster |
| integer not equal | 1,024 elements, int64 | 435.6 | 256.5 | 1.70× faster |
| trunc | 3 elements | 245.5 | 144.5 | 1.70× faster |
| arcsin | 1,024 elements | 4,091.5 | 2,407.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 850.0 | 500.0 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,335.0 | 8,990.0 | 1.71× faster |
| Output reuse: ceil | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| Array method: flatten | 1,024 elements | 329.2 | 192.9 | 1.71× faster |
| Arguments: bincount weights | 512 elements | 990.0 | 580.0 | 1.71× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,650.0 | 1,550.0 | 1.71× faster |
| sin out | 8 elements | 325.0 | 190.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| Output reuse: minimum | 512 × 3, float64 | 875.0 | 510.0 | 1.72× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,950.0 | 2,300.0 | 1.72× faster |
| degrees | 3 elements | 226.9 | 132.1 | 1.72× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,400.0 | 1.72× faster |
| rad2deg | 3 elements | 217.4 | 126.1 | 1.72× faster |
| integer operator.multiply | 1,024 elements, int64 | 638.1 | 370.1 | 1.72× faster |
| fmin.different | 1,024 elements | 419.5 | 243.0 | 1.73× faster |
| square | 3 elements | 237.5 | 137.5 | 1.73× faster |
| subtract | 3 elements | 242.6 | 140.4 | 1.73× faster |
| Arguments: transpose axes | 512 × 3, float64 | 450.0 | 260.0 | 1.73× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 6,700.0 | 1.73× faster |
| fabs | 3 elements | 239.0 | 138.0 | 1.73× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 482.8 | 278.6 | 1.73× faster |
| bitwise and | 1,024 elements | 483.8 | 278.9 | 1.73× faster |
| square | 1,024 elements | 386.0 | 222.5 | 1.73× faster |
| multiply | 3 elements | 241.9 | 139.3 | 1.74× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,900.0 | 1.74× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,300.0 | 4,200.0 | 1.74× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,550.0 | 1.74× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,600.0 | 5,500.0 | 1.75× faster |
| ndim | 3 elements | 160.0 | 91.5 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,049.5 | 600.0 | 1.75× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,050.0 | 600.0 | 1.75× faster |
| Arguments: empty like shape | 8 × 3, float64 | 350.0 | 200.0 | 1.75× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,550.0 | 3,740.0 | 1.75× faster |
| operator.xor | 1,024 elements | 488.5 | 278.8 | 1.75× faster |
| logical not | 1,024 elements | 708.5 | 403.5 | 1.76× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 11,090.0 | 6,310.0 | 1.76× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 165.0 | 1.76× faster |
| right shift | 1,024 elements | 539.5 | 306.9 | 1.76× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 2,100.0 | 1.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,100.0 | 1.76× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,350.0 | 1,900.0 | 1.76× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 5,500.0 | 1.76× faster |
| remainder | 3 elements | 252.0 | 142.8 | 1.76× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: isfinite | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: invert | 8 × 3, int64 | 300.0 | 170.0 | 1.76× faster |
| vecdot | 1,024 elements | 863.0 | 489.0 | 1.76× faster |
| integer operator.equal | 1,024 elements, int64 | 418.8 | 237.3 | 1.76× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 530.0 | 300.0 | 1.77× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 530.0 | 300.0 | 1.77× faster |
| ndim | 1,024 elements | 159.0 | 90.0 | 1.77× faster |
| fromiter | 3 elements | 466.5 | 264.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| Arguments: take clip | 8 × 3, float64 | 780.0 | 440.0 | 1.77× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 220.0 | 1.77× faster |
| Output reuse: divide | 512 × 3, float64 | 745.0 | 420.0 | 1.77× faster |
| bitwise or | 1,024 elements | 498.3 | 280.2 | 1.78× faster |
| radians | 3 elements | 223.6 | 125.6 | 1.78× faster |
| rint | 1,024 elements | 377.5 | 212.0 | 1.78× faster |
| add | 3 elements | 251.0 | 140.6 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,250.0 | 700.0 | 1.79× faster |
| atleast 2d | 3 elements | 381.5 | 213.5 | 1.79× faster |
| Output reuse: less equal | 512 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| Output reuse: greater | 512 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,100.0 | 6,200.0 | 1.79× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,935.0 | 1,080.0 | 1.79× faster |
| not equal | 1,024 elements | 440.5 | 245.5 | 1.79× faster |
| deg2rad | 3 elements | 227.3 | 126.6 | 1.80× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 880.0 | 490.0 | 1.80× faster |
| diagonal | 32 × 32 | 508.5 | 283.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,800.0 | 1,000.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,800.0 | 6,000.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 540.0 | 300.0 | 1.80× faster |
| operator.left shift | 1,024 elements | 523.3 | 290.7 | 1.80× faster |
| mod | 3 elements | 267.7 | 148.7 | 1.80× faster |
| diagonal | 1 × 3 | 507.0 | 281.5 | 1.80× faster |
| Output reuse: equal | 512 × 3, float64 | 595.0 | 330.0 | 1.80× faster |
| Output reuse: less | 512 × 3, float64 | 595.0 | 330.0 | 1.80× faster |
| left shift | 1,024 elements | 524.4 | 290.7 | 1.80× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 504.8 | 279.7 | 1.80× faster |
| fmax | 3 elements | 277.5 | 153.5 | 1.81× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 380.0 | 210.0 | 1.81× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 210.0 | 1.81× faster |
| Output reuse: trunc | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: floor | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| integer maximum | 1,024 elements, int64 | 424.6 | 234.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 550.0 | 1.82× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 400.0 | 220.0 | 1.82× faster |
| Output reuse: greater equal | 512 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| 3D vector component-wise multiplication | pre-existing rows | 266.8 | 146.7 | 1.82× faster |
| trunc | 1,024 elements | 391.5 | 215.0 | 1.82× faster |
| Output reuse: log | 8 × 3, float64 | 365.0 | 200.0 | 1.83× faster |
| arcsinh | 3 elements | 255.5 | 140.0 | 1.83× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 6,300.0 | 1.83× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,900.0 | 5,950.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| empty like | 3 elements | 205.5 | 112.0 | 1.83× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,200.0 | 6,100.0 | 1.84× faster |
| Arguments: fromiter count | 8 Python integers | 570.0 | 310.0 | 1.84× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.0 | 310.0 | 1.84× faster |
| Arguments: tobytes order | 8 × 3, float64 | 295.0 | 160.0 | 1.84× faster |
| Output reuse: abs | 8 × 3, float64 | 295.0 | 160.0 | 1.84× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 650.0 | 1.85× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| sinh | 3 elements | 253.0 | 137.0 | 1.85× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 218.5 | 118.3 | 1.85× faster |
| fmin | 3 elements | 280.0 | 151.5 | 1.85× faster |
| Output reuse: concatenate | 8 × 3, float64 | 610.0 | 330.0 | 1.85× faster |
| logical or | 1,024 elements | 750.4 | 405.9 | 1.85× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 2,000.0 | 1.85× faster |
| Output reuse: cos | 8 × 3, float64 | 370.0 | 200.0 | 1.85× faster |
| Output reuse: log2 | 8 × 3, float64 | 370.0 | 200.0 | 1.85× faster |
| Output reuse: tan | 512 × 3, float64 | 6,125.0 | 3,310.0 | 1.85× faster |
| log10 | 3 elements | 241.5 | 130.5 | 1.85× faster |
| Output reuse: exp | 512 × 3, float64 | 4,850.0 | 2,620.0 | 1.85× faster |
| exp | 1,024 elements | 3,149.0 | 1,700.0 | 1.85× faster |
| Output reuse: floor divide | 8 × 3, float64 | 520.0 | 280.0 | 1.86× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,050.0 | 5,400.0 | 1.86× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,293.6 | 2,306.6 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 2,200.0 | 1.86× faster |
| arcsin | 3 elements | 240.5 | 129.0 | 1.86× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| operator.right shift | 1,024 elements | 567.5 | 303.9 | 1.87× faster |
| floor | 1,024 elements | 373.1 | 199.6 | 1.87× faster |
| Output reuse: sinh | 8 × 3, float64 | 430.0 | 230.0 | 1.87× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,100.0 | 5,400.0 | 1.87× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,100.0 | 5,400.0 | 1.87× faster |
| Output reuse: sign | 512 × 3, float64 | 1,010.0 | 540.0 | 1.87× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 800.0 | 1.88× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: sqrt | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: signbit | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: fabs | 8 × 3, float64 | 310.0 | 165.0 | 1.88× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,900.0 | 5,800.0 | 1.88× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 5,900.0 | 1.88× faster |
| frombuffer | 3 elements | 230.5 | 122.5 | 1.88× faster |
| rint | 3 elements | 234.5 | 124.5 | 1.88× faster |
| Array method: min | 1,024 elements | 443.3 | 234.7 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 2,700.0 | 1.89× faster |
| 2D vector subtraction | pre-existing rows | 264.1 | 139.7 | 1.89× faster |
| 3D vector subtraction | pre-existing rows | 264.9 | 140.1 | 1.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| Output reuse: tan | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| 2D vector component-wise multiplication | pre-existing rows | 265.3 | 139.6 | 1.90× faster |
| Output reuse: arccos | 8 × 3, float64 | 390.0 | 205.0 | 1.90× faster |
| subtract | 1,024 elements | 427.7 | 224.8 | 1.90× faster |
| logical and | 1,024 elements | 784.4 | 412.2 | 1.90× faster |
| integer minimum | 1,024 elements, int64 | 449.2 | 235.9 | 1.90× faster |
| Arguments: take wrap | 8 × 3, float64 | 800.0 | 420.0 | 1.90× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 400.0 | 210.0 | 1.90× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,050.0 | 1,600.0 | 1.91× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,300.0 | 5,400.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| Output reuse: fmax | 512 × 3, float64 | 840.0 | 440.0 | 1.91× faster |
| frombuffer | 1,024 elements | 233.5 | 122.0 | 1.91× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,150.0 | 600.0 | 1.92× faster |
| integer operator.not equal | 1,024 elements, int64 | 479.5 | 250.0 | 1.92× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,700.0 | 6,100.0 | 1.92× faster |
| unique: return counts | 512 elements | 7,170.0 | 3,735.1 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,250.0 | 1.92× faster |
| integer add | 1,024 elements, int64 | 467.2 | 243.3 | 1.92× faster |
| expm1 | 3 elements | 247.0 | 128.5 | 1.92× faster |
| where(condition): 2d | 8 × 2 | 500.0 | 260.0 | 1.92× faster |
| exp | 3 elements | 237.5 | 123.5 | 1.92× faster |
| copy | 1,024 elements | 459.0 | 238.5 | 1.92× faster |
| Output reuse: clip | 512 × 3, float64 | 1,790.0 | 930.0 | 1.92× faster |
| random.uniform | 1,024 elements | 4,916.5 | 2,553.0 | 1.93× faster |
| arctan | 3 elements | 241.0 | 125.0 | 1.93× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,800.0 | 5,600.0 | 1.93× faster |
| log1p | 3 elements | 248.0 | 128.5 | 1.93× faster |
| 3D vector addition | pre-existing rows | 269.5 | 139.6 | 1.93× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,450.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,500.0 | 1.93× faster |
| ceil | 1,024 elements | 395.3 | 204.3 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| sqrt out | 8 elements | 310.0 | 160.0 | 1.94× faster |
| Output reuse: not equal | 512 × 3, float64 | 640.0 | 330.0 | 1.94× faster |
| Arguments: std correction | 512 × 3, float64 | 14,995.0 | 7,730.0 | 1.94× faster |
| log | 3 elements | 243.0 | 125.0 | 1.94× faster |
| log2 | 3 elements | 243.0 | 125.0 | 1.94× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,700.0 | 5,500.0 | 1.95× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,700.0 | 5,500.0 | 1.95× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,900.0 | 1.95× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,100.0 | 5,700.0 | 1.95× faster |
| arctan2 | 3 elements | 256.6 | 131.6 | 1.95× faster |
| negative | 1,024 elements | 372.0 | 190.6 | 1.95× faster |
| Output reuse: fmin | 512 × 3, float64 | 840.0 | 430.0 | 1.95× faster |
| integer pow | 1,024 elements, int64 | 1,488.1 | 760.7 | 1.96× faster |
| 2D vector addition | pre-existing rows | 272.5 | 139.1 | 1.96× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 2,700.0 | 1.96× faster |
| integer power | 1,024 elements, int64 | 1,497.1 | 762.1 | 1.96× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 570.0 | 290.0 | 1.97× faster |
| Output reuse: std | 512 × 3, float64 | 15,460.0 | 7,860.0 | 1.97× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,150.0 | 7,700.0 | 1.97× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 610.0 | 310.0 | 1.97× faster |
| true divide | 3 elements | 235.8 | 119.4 | 1.97× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,730.0 | 3,910.0 | 1.98× faster |
| squeeze | 1 × 16 × 64 | 235.5 | 119.0 | 1.98× faster |
| integer divide | 1,024 elements, int64 | 1,307.1 | 659.9 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,900.0 | 5,500.0 | 1.98× faster |
| integer operator.power | 1,024 elements, int64 | 1,511.9 | 762.0 | 1.98× faster |
| signbit | 3 elements | 240.5 | 121.0 | 1.99× faster |
| integer operator.add | 1,024 elements, int64 | 488.6 | 245.8 | 1.99× faster |
| divide | 3 elements | 250.7 | 126.0 | 1.99× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,250.0 | 1,130.0 | 1.99× faster |
| integer negative | 1,024 elements, int64 | 363.1 | 182.2 | 1.99× faster |
| isinf | 3 elements | 245.5 | 123.0 | 2.00× faster |
| integer true divide | 1,024 elements, int64 | 1,301.9 | 651.8 | 2.00× faster |
| abs | 1,024 elements | 363.0 | 181.7 | 2.00× faster |
| log1p | 1,024 elements | 4,990.5 | 2,496.5 | 2.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 2,600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,550.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,000.0 | 6,000.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 6,200.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 650.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: remainder | 8 × 3, float64 | 520.0 | 260.0 | 2.00× faster |
| empty like | 1,024 elements | 229.0 | 114.5 | 2.00× faster |
| isfinite | 3 elements | 243.0 | 121.5 | 2.00× faster |
| linalg.norm | 1,024 elements | 1,187.4 | 593.3 | 2.00× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 394.5 | 197.0 | 2.00× faster |
| integer divmod | 3 elements, int64 | 534.4 | 266.3 | 2.01× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,249.0 | 621.9 | 2.01× faster |
| Array method: max | 1,024 elements | 450.4 | 223.2 | 2.02× faster |
| integer multiply | 3 elements, int64 | 239.0 | 118.4 | 2.02× faster |
| copy | 3 elements | 300.0 | 148.5 | 2.02× faster |
| fmin.different | 3 elements | 240.5 | 119.0 | 2.02× faster |
| operator.divmod | 3 elements | 567.8 | 280.1 | 2.03× faster |
| floor divide | 3 elements | 257.4 | 126.9 | 2.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 10,200.0 | 2.03× faster |
| integer add | 3 elements, int64 | 240.9 | 118.6 | 2.03× faster |
| logical xor | 3 elements | 244.1 | 120.1 | 2.03× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,680.0 | 7,710.0 | 2.03× faster |
| Output reuse: invert | 512 × 3, int64 | 570.0 | 280.0 | 2.04× faster |
| absolute | 1,024 elements | 374.9 | 183.8 | 2.04× faster |
| ceil | 3 elements | 220.1 | 107.9 | 2.04× faster |
| isnan | 3 elements | 250.5 | 122.5 | 2.04× faster |
| integer subtract | 3 elements, int64 | 242.2 | 118.4 | 2.05× faster |
| Output reuse: power | 512 × 3, float64 | 10,115.0 | 4,940.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,300.0 | 2,100.0 | 2.05× faster |
| Array method: astype | 3 elements | 221.6 | 108.1 | 2.05× faster |
| Output reuse: log10 | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,900.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,900.0 | 2.05× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,850.0 | 7,229.9 | 2.05× faster |
| hypot | 3 elements | 243.7 | 118.6 | 2.05× faster |
| expm1 | 1,024 elements | 3,799.0 | 1,848.5 | 2.06× faster |
| where(condition): 1d | 512 elements | 1,135.0 | 550.0 | 2.06× faster |
| logical or | 3 elements | 247.0 | 119.6 | 2.07× faster |
| column stack | 1,024 elements | 1,729.0 | 837.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,220.0 | 590.0 | 2.07× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 910.0 | 440.0 | 2.07× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,000.0 | 5,800.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| logical and | 3 elements | 246.7 | 118.7 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,250.0 | 600.0 | 2.08× faster |
| sign | 1,024 elements | 701.7 | 336.8 | 2.08× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,900.0 | 5,700.0 | 2.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| right shift | 3 elements | 245.1 | 117.2 | 2.09× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 900.0 | 430.0 | 2.09× faster |
| Array protocol: pickle | 3 int64 elements | 3,833.2 | 1,829.8 | 2.09× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,950.0 | 5,700.0 | 2.10× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,100.0 | 2.10× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,650.0 | 5,550.0 | 2.10× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,150.0 | 1,500.0 | 2.10× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,150.0 | 1,500.0 | 2.10× faster |
| in-place left shift | 1,024 elements | 1,050.0 | 500.0 | 2.10× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,149.5 | 3,400.0 | 2.10× faster |
| isscalar | 3 elements | 535.0 | 254.0 | 2.11× faster |
| isscalar | 1,024 elements | 527.0 | 250.0 | 2.11× faster |
| arange | 3 elements | 275.9 | 130.8 | 2.11× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,500.0 | 6,400.0 | 2.11× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,800.0 | 2.11× faster |
| bitwise and | 3 elements | 246.4 | 116.6 | 2.11× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,650.0 | 2,200.0 | 2.11× faster |
| tan | 1,024 elements | 4,672.7 | 2,208.9 | 2.12× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,250.0 | 2,000.0 | 2.12× faster |
| interp.periodic | 1,024 elements | 24,904.5 | 11,714.0 | 2.13× faster |
| size | 1,024 elements | 201.0 | 94.5 | 2.13× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,700.0 | 5,500.0 | 2.13× faster |
| Output reuse: hypot | 8 × 3, float64 | 490.0 | 230.0 | 2.13× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,150.0 | 5,700.0 | 2.13× faster |
| integer floor divide | 3 elements, int64 | 239.1 | 112.0 | 2.13× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,450.0 | 2.14× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,000.0 | 2.14× faster |
| size | 3 elements | 198.0 | 92.5 | 2.14× faster |
| integer operator.negative | 1,024 elements, int64 | 387.2 | 180.8 | 2.14× faster |
| Output reuse: expm1 | 512 × 3, float64 | 6,140.0 | 2,860.0 | 2.15× faster |
| floor | 3 elements | 219.3 | 102.1 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,985.0 | 920.0 | 2.16× faster |
| bitwise invert | 3 elements | 216.0 | 100.1 | 2.16× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 410.0 | 190.0 | 2.16× faster |
| bitwise or | 3 elements | 242.7 | 112.4 | 2.16× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,250.0 | 2.16× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| left shift | 3 elements | 244.1 | 112.6 | 2.17× faster |
| minimum | 3 elements | 257.8 | 118.8 | 2.17× faster |
| operator.floordiv | 3 elements | 260.5 | 119.9 | 2.17× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,700.0 | 2.18× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,450.0 | 665.0 | 2.18× faster |
| maximum | 3 elements | 258.0 | 118.3 | 2.18× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 550.0 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,100.0 | 2.18× faster |
| Output reuse: power | 8 × 3, float64 | 590.0 | 270.0 | 2.19× faster |
| integer not equal | 3 elements, int64 | 245.6 | 111.8 | 2.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 500.0 | 2.20× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,400.0 | 2,000.0 | 2.20× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| bitwise xor | 3 elements | 242.3 | 110.1 | 2.20× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,035.0 | 470.0 | 2.20× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,190.0 | 540.0 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 4,400.0 | 2.20× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,500.0 | 680.0 | 2.21× faster |
| logical not | 3 elements | 219.8 | 99.5 | 2.21× faster |
| integer power | 3 elements, int64 | 240.3 | 108.7 | 2.21× faster |
| cos | 3 elements | 219.9 | 99.4 | 2.21× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,950.0 | 5,400.0 | 2.21× faster |
| integer pow | 3 elements, int64 | 240.4 | 108.6 | 2.21× faster |
| invert | 3 elements | 219.6 | 99.2 | 2.21× faster |
| tan | 3 elements | 219.2 | 99.0 | 2.21× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,925.0 | 1,320.0 | 2.22× faster |
| normalize | 1,024 elements | 1,982.5 | 893.9 | 2.22× faster |
| integer less | 3 elements, int64 | 252.5 | 113.2 | 2.23× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| copysign | 1,024 elements | 702.5 | 314.5 | 2.23× faster |
| Output reuse: divide | 8 × 3, float64 | 425.0 | 190.0 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,300.0 | 4,600.0 | 2.24× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,649.5 | 5,200.0 | 2.24× faster |
| arccos | 3 elements | 221.5 | 98.8 | 2.24× faster |
| positive | 3 elements | 220.0 | 98.0 | 2.24× faster |
| sin | 3 elements | 221.4 | 98.6 | 2.25× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,700.0 | 5,200.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 800.0 | 2.25× faster |
| integer operator.multiply | 3 elements, int64 | 262.0 | 116.4 | 2.25× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 5,950.0 | 2.25× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,400.0 | 4,600.0 | 2.26× faster |
| Output reuse: add | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Output reuse: subtract | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Output reuse: multiply | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Output reuse: copysign | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| integer mod | 3 elements, int64 | 240.7 | 106.3 | 2.26× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 9,300.0 | 2.27× faster |
| 2D vector component-wise division | pre-existing rows | 261.4 | 115.2 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,000.0 | 4,400.0 | 2.27× faster |
| integer operator.add | 3 elements, int64 | 263.8 | 116.0 | 2.27× faster |
| vstack | 1,024 elements | 1,625.5 | 714.5 | 2.28× faster |
| less equal | 3 elements | 251.5 | 110.5 | 2.28× faster |
| integer equal | 3 elements, int64 | 245.1 | 107.6 | 2.28× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 4,300.0 | 2.28× faster |
| integer operator.subtract | 3 elements, int64 | 264.3 | 115.9 | 2.28× faster |
| bitwise not | 3 elements | 217.1 | 95.1 | 2.28× faster |
| Output reuse: minimum | 8 × 3, float64 | 435.0 | 190.0 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,400.0 | 4,100.0 | 2.29× faster |
| integer positive | 3 elements, int64 | 213.8 | 93.2 | 2.29× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,700.0 | 5,100.0 | 2.29× faster |
| Output reuse: cos | 512 × 3, float64 | 5,810.0 | 2,530.0 | 2.30× faster |
| 3D vector component-wise division | pre-existing rows | 269.1 | 117.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,150.0 | 500.0 | 2.30× faster |
| integer less equal | 3 elements, int64 | 261.6 | 113.6 | 2.30× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,060.0 | 460.0 | 2.30× faster |
| integer negative | 3 elements, int64 | 215.6 | 93.5 | 2.31× faster |
| sign | 3 elements | 231.1 | 100.1 | 2.31× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,600.0 | 2.31× faster |
| hypot | 1,024 elements | 4,458.7 | 1,924.3 | 2.32× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,250.0 | 2.32× faster |
| greater | 3 elements | 250.1 | 107.8 | 2.32× faster |
| integer operator.bitwise or | 3 elements, int64 | 256.4 | 110.5 | 2.32× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 8,300.0 | 2.33× faster |
| equal | 3 elements | 250.0 | 107.5 | 2.33× faster |
| integer positive | 1,024 elements, int64 | 435.5 | 187.1 | 2.33× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,550.0 | 4,100.0 | 2.33× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,020.0 | 4,730.0 | 2.33× faster |
| integer greater equal | 3 elements, int64 | 259.4 | 111.2 | 2.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,400.0 | 600.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| not equal | 3 elements | 249.5 | 106.9 | 2.33× faster |
| integer absolute | 1,024 elements, int64 | 432.5 | 185.3 | 2.33× faster |
| column stack | 3 elements | 1,136.0 | 486.0 | 2.34× faster |
| integer greater | 3 elements, int64 | 263.0 | 112.3 | 2.34× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,450.0 | 1,900.0 | 2.34× faster |
| integer abs | 1,024 elements, int64 | 435.2 | 185.6 | 2.34× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,100.0 | 4,300.0 | 2.35× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,300.0 | 3,100.0 | 2.35× faster |
| integer maximum | 3 elements, int64 | 240.4 | 101.9 | 2.36× faster |
| Output reuse: vecdot | 8 × 3, float64 | 720.0 | 305.0 | 2.36× faster |
| greater equal | 3 elements | 250.1 | 105.8 | 2.36× faster |
| Output reuse: maximum | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| Output reuse: fmin | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| integer operator.power | 3 elements, int64 | 259.1 | 109.3 | 2.37× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,795.0 | 2,860.0 | 2.38× faster |
| less | 3 elements | 253.1 | 106.4 | 2.38× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,300.0 | 2.38× faster |
| integer absolute | 3 elements, int64 | 215.4 | 90.3 | 2.39× faster |
| Output reuse: round | 8 × 3, float64 | 740.0 | 310.0 | 2.39× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,060.0 | 1,280.0 | 2.39× faster |
| Arguments: tobytes order | 512 × 3, float64 | 790.0 | 330.0 | 2.39× faster |
| integer abs | 3 elements, int64 | 216.6 | 90.4 | 2.40× faster |
| operator.xor | 3 elements | 265.1 | 110.6 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| integer remainder | 3 elements, int64 | 254.6 | 105.8 | 2.41× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,000.0 | 830.0 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,100.0 | 1,700.0 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,100.0 | 1,700.0 | 2.41× faster |
| result type | 1,024 elements | 164.4 | 68.1 | 2.41× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,390.0 | 990.0 | 2.41× faster |
| arccos | 1,024 elements | 4,356.9 | 1,803.5 | 2.42× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| integer operator.bitwise and | 3 elements, int64 | 266.4 | 110.1 | 2.42× faster |
| sqrt | 3 elements | 212.7 | 87.8 | 2.42× faster |
| integer minimum | 3 elements, int64 | 263.0 | 108.3 | 2.43× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,400.0 | 2.43× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,020.0 | 420.0 | 2.43× faster |
| Array method: prod | 3 elements | 444.5 | 183.0 | 2.43× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,650.0 | 1,500.0 | 2.43× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,150.0 | 2.43× faster |
| integer operator.less | 3 elements, int64 | 261.9 | 107.4 | 2.44× faster |
| repeat | 1,024 elements | 1,865.5 | 764.5 | 2.44× faster |
| integer operator.less equal | 3 elements, int64 | 263.5 | 107.8 | 2.44× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,100.0 | 450.0 | 2.44× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,100.0 | 450.0 | 2.44× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: equal | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: not equal | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: less | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: less equal | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: greater equal | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| array equiv | 1,024 elements | 1,243.0 | 508.5 | 2.44× faster |
| diag | 32 elements | 943.5 | 385.5 | 2.45× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 7,800.0 | 2.45× faster |
| unravel index | 3 elements | 515.5 | 210.5 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| integer operator.equal | 3 elements, int64 | 265.0 | 107.8 | 2.46× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,950.0 | 1,200.0 | 2.46× faster |
| operator.left shift | 3 elements | 265.5 | 107.9 | 2.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,300.0 | 2.46× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,010.0 | 410.0 | 2.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 850.0 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,450.0 | 1,800.0 | 2.47× faster |
| integer operator.not equal | 3 elements, int64 | 283.7 | 114.7 | 2.47× faster |
| Output reuse: fmax | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| divmod | 1,024 elements | 5,488.9 | 2,217.4 | 2.48× faster |
| integer operator.greater equal | 3 elements, int64 | 264.5 | 106.8 | 2.48× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,850.0 | 1,150.0 | 2.48× faster |
| nonzero | 3 elements | 413.0 | 166.5 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.0 | 3,950.0 | 2.48× faster |
| searchsorted | 1,024 elements | 9,278.5 | 3,724.0 | 2.49× faster |
| integer operator.remainder | 3 elements, int64 | 263.9 | 105.7 | 2.50× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,275.0 | 5,715.0 | 2.50× faster |
| diag | 3 elements | 731.0 | 292.5 | 2.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,250.0 | 1,300.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,200.0 | 2.50× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| Output reuse: greater | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| operator.right shift | 3 elements | 274.9 | 109.7 | 2.51× faster |
| vstack | 3 elements | 1,258.0 | 502.0 | 2.51× faster |
| Arguments: var correction | 512 × 3, float64 | 14,370.0 | 5,725.0 | 2.51× faster |
| integer operator.positive | 1,024 elements, int64 | 463.9 | 184.8 | 2.51× faster |
| cos | 1,024 elements | 4,231.0 | 1,681.8 | 2.52× faster |
| Array method: max | 3 elements | 355.9 | 141.3 | 2.52× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,150.0 | 2.52× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,560.0 | 2,200.0 | 2.53× faster |
| full | 1,024 elements | 711.5 | 281.5 | 2.53× faster |
| absolute | 3 elements | 223.6 | 88.2 | 2.54× faster |
| Output reuse: log | 512 × 3, float64 | 5,580.0 | 2,200.0 | 2.54× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,040.0 | 410.0 | 2.54× faster |
| 2D vector unary plus | pre-existing rows | 236.5 | 93.2 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 3,900.0 | 2.54× faster |
| bool | scalar 1,024 | 181.5 | 71.5 | 2.54× faster |
| invert | 1,024 elements | 450.7 | 177.5 | 2.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,400.0 | 3,700.0 | 2.54× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,200.0 | 4,800.0 | 2.54× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,200.0 | 4,800.0 | 2.54× faster |
| integer operator.greater | 3 elements, int64 | 268.2 | 105.5 | 2.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,200.0 | 1,650.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,550.0 | 1,390.0 | 2.55× faster |
| around.decimals | 3 elements | 1,661.5 | 650.5 | 2.55× faster |
| unravel index | 1,024 elements | 1,851.0 | 724.5 | 2.55× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| round.decimals | 3 elements | 1,659.0 | 649.0 | 2.56× faster |
| Output reuse: var | 512 × 3, float64 | 14,975.0 | 5,855.0 | 2.56× faster |
| integer operator.invert | 3 elements, int64 | 234.9 | 91.8 | 2.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,250.0 | 2.56× faster |
| result type | 3 elements | 174.1 | 68.0 | 2.56× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,050.0 | 800.0 | 2.56× faster |
| Array method: min | 3 elements | 354.1 | 138.0 | 2.57× faster |
| 3D vector unary plus | pre-existing rows | 233.6 | 90.9 | 2.57× faster |
| abs | 3 elements | 227.0 | 88.3 | 2.57× faster |
| log2 | 1,024 elements | 3,655.5 | 1,417.0 | 2.58× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,615.0 | 2,950.0 | 2.58× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,200.0 | 2.58× faster |
| bitwise not | 1,024 elements | 461.7 | 178.7 | 2.58× faster |
| reshape | 1,024 elements | 506.5 | 196.0 | 2.58× faster |
| bool | scalar 3 | 183.5 | 71.0 | 2.58× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,900.0 | 4,600.0 | 2.59× faster |
| integer operator.absolute | 1,024 elements, int64 | 462.4 | 178.6 | 2.59× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 1,000.0 | 2.60× faster |
| integer operator.invert | 1,024 elements, int64 | 453.2 | 174.2 | 2.60× faster |
| bitwise invert | 1,024 elements | 466.2 | 179.0 | 2.60× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 2,300.0 | 2.61× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 4,100.0 | 2.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,450.0 | 1,700.0 | 2.62× faster |
| integer operator.positive | 3 elements, int64 | 236.2 | 90.2 | 2.62× faster |
| shape | 1,024 elements | 182.0 | 69.5 | 2.62× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,100.0 | 420.0 | 2.62× faster |
| negative | 3 elements | 230.8 | 88.1 | 2.62× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,800.0 | 4,500.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| array equal | 1,024 elements | 1,089.5 | 415.0 | 2.63× faster |
| shape | 3 elements | 182.5 | 69.5 | 2.63× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,800.0 | 4,100.0 | 2.63× faster |
| 3D vector absolute value | pre-existing rows | 232.6 | 88.3 | 2.63× faster |
| log | 1,024 elements | 3,659.0 | 1,389.0 | 2.63× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,500.0 | 3,600.0 | 2.64× faster |
| integer operator.absolute | 3 elements, int64 | 233.5 | 88.4 | 2.64× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,200.0 | 2.64× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 4,200.0 | 2.64× faster |
| sin | 1,024 elements | 3,948.6 | 1,493.8 | 2.64× faster |
| Arguments: var ddof | 512 × 3, float64 | 15,205.0 | 5,750.0 | 2.64× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,535.0 | 580.0 | 2.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,150.0 | 4,200.0 | 2.65× faster |
| 2D vector negation | pre-existing rows | 238.6 | 89.8 | 2.66× faster |
| eye | 32 × 32 | 997.5 | 375.0 | 2.66× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| sinh | 1,024 elements | 6,431.0 | 2,408.5 | 2.67× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,500.0 | 2,800.0 | 2.68× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,900.0 | 2,200.0 | 2.68× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,100.0 | 410.0 | 2.68× faster |
| integer operator.negative | 3 elements, int64 | 244.8 | 91.1 | 2.69× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,150.0 | 800.0 | 2.69× faster |
| Output reuse: right shift | 512 × 3, int64 | 780.0 | 290.0 | 2.69× faster |
| Arguments: unique equal nan | 512 elements | 6,945.0 | 2,580.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,750.0 | 650.0 | 2.69× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,110.0 | 410.0 | 2.71× faster |
| Arguments: index range | 512 × 3, float64 | 17,120.0 | 6,310.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| array equiv | 3 elements | 1,021.0 | 376.0 | 2.72× faster |
| sin out | 512 elements | 2,364.9 | 870.0 | 2.72× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,150.0 | 4,100.0 | 2.72× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,250.0 | 2.72× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,580.0 | 580.0 | 2.72× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 308.0 | 113.0 | 2.73× faster |
| Output reuse: sin | 512 × 3, float64 | 6,160.0 | 2,255.0 | 2.73× faster |
| 2D vector absolute value | pre-existing rows | 240.8 | 87.8 | 2.74× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,760.0 | 1,370.0 | 2.74× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,210.0 | 440.0 | 2.75× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,130.0 | 410.0 | 2.76× faster |
| 3D vector negation | pre-existing rows | 250.0 | 90.7 | 2.76× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| Output reuse: sum | 512 × 3, float64 | 4,710.0 | 1,700.0 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,200.0 | 4,400.0 | 2.77× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 660.0 | 2.77× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,910.0 | 1,410.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| transpose | 16 × 64 | 314.0 | 113.0 | 2.78× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,170.0 | 780.0 | 2.78× faster |
| arctan2 | 1,024 elements | 8,379.4 | 3,007.8 | 2.79× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 2,150.0 | 2.79× faster |
| Output reuse: left shift | 512 × 3, int64 | 810.0 | 290.0 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,300.0 | 4,400.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| outer | 1,024 elements | 6,445.5 | 2,300.5 | 2.80× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,900.0 | 2,100.0 | 2.81× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 650.0 | 2.82× faster |
| Array method: any | 3 elements | 757.5 | 269.0 | 2.82× faster |
| full like | 1,024 elements | 859.5 | 305.0 | 2.82× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,240.0 | 440.0 | 2.82× faster |
| Arguments: reshape copy | 8 × 3, float64 | 790.0 | 280.0 | 2.82× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,260.0 | 800.0 | 2.83× faster |
| eye | 2 × 2 | 768.5 | 272.0 | 2.83× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,275.0 | 805.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,900.0 | 4,200.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,900.0 | 4,200.0 | 2.83× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,550.0 | 900.0 | 2.83× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| transpose | 1 × 3 | 325.0 | 113.5 | 2.86× faster |
| Output reuse: positive | 512 × 3, float64 | 860.0 | 300.0 | 2.87× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,450.0 | 1,200.0 | 2.88× faster |
| sort | 3 elements, non-monotonic | 571.0 | 198.5 | 2.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| count nonzero | 3 elements | 226.0 | 78.0 | 2.90× faster |
| nanmin | 1,024 elements, finite/NaN | 1,775.5 | 612.0 | 2.90× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,550.0 | 5,700.0 | 2.90× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,100.0 | 5,200.0 | 2.90× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 755.0 | 260.0 | 2.90× faster |
| Output reuse: sinh | 512 × 3, float64 | 10,930.0 | 3,760.0 | 2.91× faster |
| nanmax | 1,024 elements, finite/NaN | 1,780.5 | 612.5 | 2.91× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,700.0 | 5,050.0 | 2.91× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,200.0 | 5,200.0 | 2.92× faster |
| ones | 1,024 elements | 825.8 | 282.1 | 2.93× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| Output reuse: left shift | 8 × 3, int64 | 530.0 | 180.0 | 2.94× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,800.0 | 5,000.0 | 2.96× faster |
| Array method: sum | 1,024 elements | 498.4 | 167.3 | 2.98× faster |
| isneginf | 1,024 elements | 1,073.0 | 360.0 | 2.98× faster |
| all | 1,024 elements | 1,390.9 | 464.9 | 2.99× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,200.0 | 3.00× faster |
| Output reuse: clip | 8 × 3, float64 | 1,410.0 | 470.0 | 3.00× faster |
| Output reuse: right shift | 8 × 3, int64 | 540.0 | 180.0 | 3.00× faster |
| reshape | 3 elements | 526.5 | 175.5 | 3.00× faster |
| intp | scalar 1,024 | 213.0 | 70.5 | 3.02× faster |
| intp | scalar 3 | 211.5 | 70.0 | 3.02× faster |
| trace | 32 × 32 | 766.0 | 252.5 | 3.03× faster |
| int64 | scalar 3 | 212.5 | 70.0 | 3.04× faster |
| int64 | scalar 1,024 | 213.0 | 70.0 | 3.04× faster |
| stack | 1,024 elements | 1,779.0 | 584.5 | 3.04× faster |
| divmod | 3 elements | 563.8 | 184.3 | 3.06× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,150.0 | 700.0 | 3.07× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 730.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| fliplr | 1,024 elements | 274.0 | 88.5 | 3.10× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| Output reuse: stack | 8 × 3, float64 | 1,740.0 | 560.0 | 3.11× faster |
| fliplr | 3 elements | 275.0 | 88.5 | 3.11× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| trace | 1 × 3 | 755.0 | 242.5 | 3.11× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 800.0 | 3.12× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 610.0 | 195.0 | 3.13× faster |
| array equal | 3 elements | 852.5 | 272.5 | 3.13× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 389.1 | 124.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,100.0 | 4,800.0 | 3.15× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,800.0 | 4,699.5 | 3.15× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,810.0 | 570.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,950.0 | 4,650.0 | 3.22× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,750.0 | 5,199.5 | 3.22× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,900.0 | 900.0 | 3.22× faster |
| Arguments: interp period | 512 elements | 10,035.0 | 3,110.0 | 3.23× faster |
| Array protocol: repr | 1,024 int64 elements | 17,633.5 | 5,450.3 | 3.24× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,830.0 | 565.0 | 3.24× faster |
| random.rand | 3 elements | 459.5 | 141.5 | 3.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,600.0 | 800.0 | 3.25× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| frombuffer.offset | 1,024 elements | 438.0 | 134.5 | 3.26× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,850.0 | 2,100.0 | 3.26× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,200.0 | 3.27× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,200.0 | 2,200.0 | 3.27× faster |
| frombuffer.offset | 3 elements | 439.5 | 134.0 | 3.28× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 1,950.0 | 3.28× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,100.0 | 3.29× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,140.0 | 650.0 | 3.29× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 515.3 | 156.0 | 3.30× faster |
| flatnonzero | 3 elements | 751.5 | 227.5 | 3.30× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,260.0 | 380.0 | 3.32× faster |
| linspace: dtype=float64 | 512 samples | 3,250.0 | 980.0 | 3.32× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,000.0 | 900.0 | 3.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 507.0 | 151.5 | 3.35× faster |
| Array method: sum | 3 elements | 348.9 | 104.2 | 3.35× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,350.0 | 1,000.0 | 3.35× faster |
| Array method: any | 1,024 elements | 903.5 | 269.5 | 3.35× faster |
| diff | 1,024 elements | 1,598.0 | 476.5 | 3.35× faster |
| matmul | 3 elements | 445.8 | 132.5 | 3.36× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 950.0 | 3.37× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 950.0 | 3.37× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| positive | 1,024 elements | 636.1 | 188.4 | 3.38× faster |
| moveaxis | 1 × 3 | 1,998.5 | 591.5 | 3.38× faster |
| Array protocol: iter | 3 int64 elements | 453.6 | 134.2 | 3.38× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 516.7 | 152.6 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D vector addition | indexed row, tuple as left operand | 519.7 | 153.3 | 3.39× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 1,150.0 | 3.39× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,980.0 | 2,350.0 | 3.40× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,000.0 | 3.40× faster |
| broadcast arrays | 1,024 elements | 930.0 | 273.0 | 3.41× faster |
| moveaxis | 16 × 64 | 2,009.0 | 589.5 | 3.41× faster |
| Arguments: index range | 8 × 3, float64 | 1,435.0 | 420.0 | 3.42× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,100.0 | 3.43× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,750.0 | 800.0 | 3.44× faster |
| argmax | 1,024 elements | 1,056.0 | 307.0 | 3.44× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,030.0 | 590.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,200.0 | 1,800.0 | 3.44× faster |
| 2D vector addition | indexed row, tuple as right operand | 519.2 | 150.7 | 3.45× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,550.0 | 1,900.0 | 3.45× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 532.8 | 154.1 | 3.46× faster |
| identity | 32 × 32 | 1,380.0 | 399.0 | 3.46× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,850.0 | 3.46× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,250.0 | 650.0 | 3.46× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,130.0 | 615.0 | 3.46× faster |
| Output reuse: mean | 512 × 3, float64 | 5,895.0 | 1,700.0 | 3.47× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 1,900.0 | 3.47× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,100.0 | 3.48× faster |
| diff | 3 elements | 1,359.5 | 391.0 | 3.48× faster |
| broadcast arrays | 3 elements | 951.0 | 273.5 | 3.48× faster |
| random.randint | 1,024 elements | 9,644.5 | 2,763.5 | 3.49× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,060.0 | 590.0 | 3.49× faster |
| log10 | 1,024 elements | 5,261.5 | 1,506.0 | 3.49× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,445.0 | 2,130.0 | 3.50× faster |
| 3D vector addition | indexed row, tuple as left operand | 538.0 | 153.9 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,000.0 | 3.50× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 535.9 | 153.0 | 3.50× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,930.0 | 550.0 | 3.51× faster |
| stack | 3 elements | 1,305.6 | 370.2 | 3.53× faster |
| nonzero | 1,024 elements | 2,284.5 | 647.0 | 3.53× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,030.0 | 290.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 4,500.0 | 3.58× faster |
| meshgrid | two 32-element vectors | 7,775.0 | 2,172.0 | 3.58× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,790.0 | 500.0 | 3.58× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,200.0 | 3.58× faster |
| linspace: dtype=int64 | 512 samples | 3,910.0 | 1,090.0 | 3.59× faster |
| Output reuse: argmin | 8 × 3, float64 | 790.0 | 220.0 | 3.59× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,800.0 | 500.0 | 3.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 522.8 | 145.0 | 3.61× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,800.0 | 3.61× faster |
| ravel multi index | 3 elements | 613.5 | 169.5 | 3.62× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,050.0 | 290.0 | 3.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 1,900.0 | 3.63× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 1,900.0 | 3.63× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 1,900.0 | 3.63× faster |
| cumprod | 1,024 elements | 4,743.3 | 1,305.6 | 3.63× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 550.0 | 3.64× faster |
| 3D vector addition | indexed row, tuple as right operand | 535.3 | 146.6 | 3.65× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,120.0 | 580.0 | 3.66× faster |
| Arguments: full like shape | 8 × 3, float64 | 860.0 | 235.0 | 3.66× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 524.8 | 143.4 | 3.66× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,200.0 | 3.67× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,200.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,200.0 | 600.0 | 3.67× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 990.0 | 270.0 | 3.67× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 516.4 | 140.8 | 3.67× faster |
| Arguments: searchsorted right | 512 elements | 810.0 | 220.0 | 3.68× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 850.0 | 230.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| ones like | 1,024 elements | 1,057.0 | 285.5 | 3.70× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 526.1 | 142.0 | 3.70× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 1,400.0 | 3.71× faster |
| Output reuse: argmax | 8 × 3, float64 | 780.0 | 210.0 | 3.71× faster |
| identity | 2 × 2 | 1,109.5 | 298.5 | 3.72× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,350.0 | 900.0 | 3.72× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 540.2 | 145.1 | 3.72× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 540.8 | 144.9 | 3.73× faster |
| isposinf | 1,024 elements | 1,349.0 | 360.5 | 3.74× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| Arguments: fromiter count | 512 Python integers | 7,310.0 | 1,940.0 | 3.77× faster |
| fromiter | 1,024 elements | 14,170.0 | 3,757.0 | 3.77× faster |
| ix  | 1,024 elements | 1,665.1 | 440.9 | 3.78× faster |
| linspace: dtype=bool | 512 samples | 3,565.0 | 940.0 | 3.79× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,860.0 | 490.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| rollaxis | 16 × 64 | 525.5 | 138.0 | 3.81× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,600.0 | 3.81× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,600.0 | 3.81× faster |
| rollaxis | 1 × 3 | 500.0 | 131.0 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,100.0 | 3.82× faster |
| vecdot | 3 elements | 422.0 | 110.5 | 3.82× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,025.0 | 1,315.0 | 3.82× faster |
| linspace: retstep=True | 512 samples | 3,060.0 | 800.0 | 3.82× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,020.0 | 1,310.0 | 3.83× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,715.0 | 1,230.0 | 3.83× faster |
| Arguments: searchsorted right | 8 elements | 730.0 | 190.0 | 3.84× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,730.0 | 450.0 | 3.84× faster |
| Output reuse: radians | 512 × 3, float64 | 1,770.0 | 460.0 | 3.85× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 810.0 | 210.0 | 3.86× faster |
| 2D vector subtraction | existing row, tuple as left operand | 430.7 | 111.5 | 3.86× faster |
| flatnonzero | 1,024 elements | 2,692.0 | 696.5 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 800.0 | 3.88× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,280.0 | 330.0 | 3.88× faster |
| where | 1,024 elements | 1,054.4 | 271.3 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,050.0 | 270.0 | 3.89× faster |
| hstack | 1,024 elements | 1,340.9 | 344.4 | 3.89× faster |
| broadcast shapes | 1,024 elements | 910.0 | 233.5 | 3.90× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,105.0 | 540.0 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| take | 3 elements | 669.0 | 171.5 | 3.90× faster |
| ix  | 3 elements | 1,639.8 | 420.2 | 3.90× faster |
| broadcast shapes | 3 elements | 918.5 | 235.0 | 3.91× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,100.0 | 3.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,500.0 | 1,150.0 | 3.91× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,500.0 | 1,400.0 | 3.93× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 564.5 | 143.6 | 3.93× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,340.0 | 340.0 | 3.94× faster |
| integer operator.matmul | 3 elements, int64 | 470.1 | 118.8 | 3.96× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,220.0 | 560.0 | 3.96× faster |
| squared distance | 1,024 elements | 1,263.4 | 318.5 | 3.97× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,895.0 | 1,485.0 | 3.97× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,750.0 | 440.0 | 3.98× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 750.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 900.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 900.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 700.0 | 4.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 1,300.0 | 4.00× faster |
| where | 3 elements | 491.4 | 122.6 | 4.01× faster |
| deg2rad | 1,024 elements | 1,182.8 | 293.7 | 4.03× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,850.0 | 1,700.0 | 4.03× faster |
| Arguments: ones like shape | 8 × 3, float64 | 930.0 | 230.0 | 4.04× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,650.0 | 900.0 | 4.06× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,950.0 | 1,220.0 | 4.06× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,380.0 | 340.0 | 4.06× faster |
| matmul | 1,024 elements | 881.5 | 216.9 | 4.06× faster |
| radians | 1,024 elements | 1,184.7 | 291.1 | 4.07× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| expand dims | 3 elements | 1,175.5 | 288.0 | 4.08× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,445.0 | 2,310.0 | 4.09× faster |
| integer true divide | 3 elements, int64 | 528.3 | 129.2 | 4.09× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 1,000.0 | 4.10× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,350.0 | 1,300.0 | 4.12× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,525.0 | 370.0 | 4.12× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,240.0 | 300.0 | 4.13× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,900.0 | 700.0 | 4.14× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,980.0 | 6,990.0 | 4.15× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 429.1 | 103.2 | 4.16× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 2,800.0 | 4.18× faster |
| broadcast to | 1,024 elements | 1,592.0 | 380.5 | 4.18× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,229.9 | 6,945.0 | 4.21× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 449.6 | 106.8 | 4.21× faster |
| full like | 3 elements | 601.0 | 142.5 | 4.22× faster |
| ptp | 1,024 elements | 1,574.5 | 373.0 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| full | 3 elements | 481.5 | 114.0 | 4.22× faster |
| Output reuse: amax | 512 × 3, float64 | 8,479.9 | 2,000.0 | 4.24× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,900.0 | 2,800.0 | 4.25× faster |
| 3D vector subtraction | existing row, tuple as left operand | 448.5 | 105.5 | 4.25× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,150.0 | 2,850.0 | 4.26× faster |
| array split | 1,024 elements | 4,384.5 | 1,026.5 | 4.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,850.0 | 900.0 | 4.28× faster |
| around | 1,024 elements | 944.5 | 220.5 | 4.28× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D vector addition | existing row, tuple as left operand | 449.2 | 104.7 | 4.29× faster |
| integer divide | 3 elements, int64 | 553.6 | 128.8 | 4.30× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 449.6 | 104.2 | 4.31× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,350.0 | 2,850.0 | 4.33× faster |
| unique: return index | 512 elements | 8,545.1 | 1,970.0 | 4.34× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,752.0 | 5,010.9 | 4.34× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,995.0 | 1,610.0 | 4.34× faster |
| Array method: all | 3 elements | 614.8 | 141.5 | 4.34× faster |
| bincount | 1,024 elements | 1,245.5 | 286.5 | 4.35× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,350.0 | 1,000.0 | 4.35× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 457.8 | 105.2 | 4.35× faster |
| broadcast to | 3 elements | 1,669.0 | 383.5 | 4.35× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,700.0 | 390.0 | 4.36× faster |
| operator.matmul | 3 elements | 434.0 | 99.5 | 4.36× faster |
| cumsum | 1,024 elements | 4,452.0 | 1,018.0 | 4.37× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 455.7 | 104.2 | 4.37× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,850.0 | 1,100.0 | 4.41× faster |
| 3D vector subtraction | existing row, tuple as right operand | 484.9 | 109.8 | 4.42× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,975.0 | 900.0 | 4.42× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,364.9 | 5,965.0 | 4.42× faster |
| Array protocol: iter | 1,024 int64 elements | 22,017.0 | 4,956.5 | 4.44× faster |
| array split | 3 elements | 3,839.5 | 863.0 | 4.45× faster |
| 2D vector subtraction | existing row, tuple as right operand | 467.4 | 104.9 | 4.46× faster |
| 3D vector addition | existing row, tuple as left operand | 473.9 | 106.0 | 4.47× faster |
| split | 1,024 elements | 4,925.0 | 1,097.5 | 4.49× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| Output reuse: prod | 512 × 3, float64 | 4,290.0 | 950.0 | 4.52× faster |
| linspace: endpoint=False | 512 samples | 2,825.0 | 625.0 | 4.52× faster |
| clip | 1,024 elements | 1,605.6 | 354.4 | 4.53× faster |
| round | 1,024 elements | 843.4 | 186.0 | 4.53× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,950.0 | 430.0 | 4.53× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,540.0 | 560.0 | 4.54× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 456.0 | 100.5 | 4.54× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 1,300.0 | 4.54× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 1,100.0 | 4.55× faster |
| interp.unordered | 3 elements | 580.0 | 127.5 | 4.55× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,079.9 | 5,940.0 | 4.56× faster |
| 2D vector addition | existing row, tuple as right operand | 472.5 | 103.6 | 4.56× faster |
| repeat | 3 elements | 640.5 | 140.0 | 4.58× faster |
| interp | 3 elements | 547.0 | 119.5 | 4.58× faster |
| integer operator.true divide | 3 elements, int64 | 540.0 | 117.8 | 4.58× faster |
| 3D vector addition | existing row, tuple as right operand | 478.9 | 104.4 | 4.59× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,850.0 | 620.0 | 4.60× faster |
| 3D vector dot product | pre-existing rows | 346.8 | 75.4 | 4.60× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,300.0 | 500.0 | 4.60× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,440.0 | 530.0 | 4.60× faster |
| split | 3 elements | 4,343.0 | 941.5 | 4.61× faster |
| zeros like: dtype=bool | 512 elements | 855.0 | 185.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,100.0 | 4.64× faster |
| zeros like: dtype=int | 8 elements | 790.0 | 170.0 | 4.65× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,185.0 | 900.0 | 4.65× faster |
| meshgrid | two 3-element vectors | 7,432.5 | 1,596.5 | 4.66× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 488.1 | 104.7 | 4.66× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 360.0 | 4.67× faster |
| zeros like: dtype=bool | 8 elements | 845.0 | 180.0 | 4.69× faster |
| zeros like: dtype=float | 8 elements | 800.0 | 170.0 | 4.71× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 486.6 | 103.1 | 4.72× faster |
| Output reuse: stack | 512 × 3, float64 | 4,735.0 | 1,000.0 | 4.74× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,800.0 | 380.0 | 4.74× faster |
| interp | 1,024 elements | 3,338.0 | 704.5 | 4.74× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,695.0 | 990.0 | 4.74× faster |
| dot | 3 elements | 347.9 | 73.2 | 4.75× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,550.0 | 325.0 | 4.77× faster |
| 2D vector dot product | pre-existing rows | 348.3 | 73.0 | 4.77× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,480.0 | 310.0 | 4.77× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,770.0 | 370.0 | 4.78× faster |
| argwhere | 1,024 elements | 3,516.9 | 733.3 | 4.80× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,650.0 | 750.0 | 4.87× faster |
| Array method: mean | 1,024 elements | 1,645.0 | 337.5 | 4.87× faster |
| 2D vector cross product | pre-existing rows | 351.1 | 71.8 | 4.89× faster |
| Output reuse: take | 512 × 3, float64 | 2,060.0 | 420.0 | 4.90× faster |
| Output reuse: logical and | 8 × 3, float64 | 990.0 | 200.0 | 4.95× faster |
| Output reuse: logical xor | 8 × 3, float64 | 990.0 | 200.0 | 4.95× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,460.0 | 1,100.0 | 4.96× faster |
| Output reuse: logical or | 8 × 3, float64 | 945.0 | 190.0 | 4.97× faster |
| dot | 1,024 elements | 783.9 | 157.3 | 4.98× faster |
| inner | 3 elements | 458.5 | 92.0 | 4.98× faster |
| array | 1,024 elements | 18,415.0 | 3,686.5 | 5.00× faster |
| distance | 1,024 elements | 1,757.5 | 351.4 | 5.00× faster |
| operator.matmul | 1,024 elements | 870.5 | 174.0 | 5.00× faster |
| inner | 1,024 elements | 887.5 | 176.5 | 5.03× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,600.0 | 2,300.0 | 5.04× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,600.0 | 2,300.0 | 5.04× faster |
| Output reuse: isneginf | 8 × 3, float64 | 860.0 | 170.0 | 5.06× faster |
| expand dims | 1,024 elements | 1,468.0 | 287.5 | 5.11× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,300.0 | 450.0 | 5.11× faster |
| degrees | 1,024 elements | 1,248.7 | 244.0 | 5.12× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,030.0 | 200.0 | 5.15× faster |
| zeros like: dtype=float | 512 elements | 980.0 | 190.0 | 5.16× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,580.0 | 500.0 | 5.16× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,955.0 | 960.0 | 5.16× faster |
| linalg.det | 32 × 32 | 6,211.0 | 1,198.6 | 5.18× faster |
| determinant | 32 × 32 | 6,235.5 | 1,199.4 | 5.20× faster |
| zeros like: dtype=int | 512 elements | 990.0 | 190.0 | 5.21× faster |
| squared length | 3 elements | 384.1 | 73.4 | 5.23× faster |
| std | 1,024 elements | 5,895.5 | 1,122.0 | 5.25× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,475.0 | 470.0 | 5.27× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,900.0 | 360.0 | 5.28× faster |
| squared length | 1,024 elements | 820.4 | 154.4 | 5.31× faster |
| rad2deg | 1,024 elements | 1,262.2 | 236.1 | 5.35× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,750.0 | 700.0 | 5.36× faster |
| Array method: mean | 3 elements | 1,451.5 | 269.5 | 5.39× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,974.9 | 550.0 | 5.41× faster |
| amin | 1,024 elements | 1,029.8 | 188.9 | 5.45× faster |
| diagflat | 32 elements | 2,533.5 | 463.5 | 5.47× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,235.0 | 590.0 | 5.48× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,730.0 | 315.0 | 5.49× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,870.0 | 1,250.0 | 5.50× faster |
| 3D vector squared length | pre-existing rows | 392.9 | 70.9 | 5.54× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,455.0 | 1,700.0 | 5.56× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| Output reuse: amax | 8 × 3, float64 | 1,395.0 | 250.0 | 5.58× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,680.0 | 480.0 | 5.58× faster |
| Output reuse: sum | 8 × 3, float64 | 1,340.0 | 240.0 | 5.58× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 5,160.0 | 920.0 | 5.61× faster |
| amax | 1,024 elements | 1,060.4 | 188.4 | 5.63× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,745.0 | 310.0 | 5.63× faster |
| isclose | 1,024 elements | 10,250.0 | 1,808.5 | 5.67× faster |
| argmin | 1,024 elements | 1,061.0 | 186.5 | 5.69× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,260.0 | 220.0 | 5.73× faster |
| Array protocol: contains | 1,024 int64 elements | 1,179.7 | 205.7 | 5.74× faster |
| Output reuse: prod | 8 × 3, float64 | 1,270.0 | 220.0 | 5.77× faster |
| ravel multi index | 1,024 elements | 3,740.0 | 644.0 | 5.81× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,425.0 | 1,270.0 | 5.85× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,060.0 | 180.0 | 5.89× faster |
| 2D vector squared length | pre-existing rows | 413.3 | 70.0 | 5.90× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,980.1 | 2,870.0 | 5.92× faster |
| Output reuse: all | 8 × 3, float64 | 1,305.0 | 220.0 | 5.93× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,075.0 | 1,675.0 | 6.01× faster |
| Output reuse: amin | 512 × 3, float64 | 8,490.0 | 1,410.0 | 6.02× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,560.0 | 425.0 | 6.02× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,365.1 | 1,720.1 | 6.03× faster |
| Arguments: unique options | 512 elements | 17,345.0 | 2,870.0 | 6.04× faster |
| where(condition): 2d | 512 × 2 | 9,510.0 | 1,570.0 | 6.06× faster |
| hstack | 3 elements | 894.1 | 147.6 | 6.06× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,135.0 | 1,670.0 | 6.07× faster |
| Output reuse: amin | 8 × 3, float64 | 1,410.0 | 230.0 | 6.13× faster |
| around | 3 elements | 765.5 | 123.5 | 6.20× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,059.9 | 170.0 | 6.23× faster |
| argmax | 3 elements | 764.0 | 122.5 | 6.24× faster |
| zeros like | 1,024 elements | 909.5 | 145.2 | 6.26× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,330.0 | 2,120.0 | 6.29× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,855.0 | 450.0 | 6.34× faster |
| argmin | 3 elements | 780.5 | 121.5 | 6.42× faster |
| Output reuse: any | 8 × 3, float64 | 1,350.0 | 210.0 | 6.43× faster |
| ones | 3 elements | 545.6 | 84.7 | 6.44× faster |
| Output reuse: take | 8 × 3, float64 | 1,160.0 | 180.0 | 6.44× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,710.0 | 420.0 | 6.45× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,950.0 | 300.0 | 6.50× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,670.0 | 410.0 | 6.51× faster |
| random.uniform | 3 elements | 1,155.5 | 177.0 | 6.53× faster |
| sum | 1,024 elements | 1,112.6 | 169.8 | 6.55× faster |
| outer | 3 elements | 1,108.0 | 169.0 | 6.56× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,050.0 | 160.0 | 6.56× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,315.0 | 200.0 | 6.58× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,715.0 | 260.0 | 6.60× faster |
| ones like | 3 elements | 782.0 | 118.0 | 6.63× faster |
| linspace | 1,024 elements | 3,105.3 | 467.3 | 6.65× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,070.0 | 460.0 | 6.67× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,700.0 | 1,000.0 | 6.70× faster |
| diagflat | 3 elements | 2,370.5 | 351.0 | 6.75× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,000.0 | 6.80× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 1,000.0 | 6.80× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,360.0 | 200.0 | 6.80× faster |
| unique: return index | 8 elements | 2,825.0 | 410.0 | 6.89× faster |
| allclose | 1,024 elements | 11,410.0 | 1,650.5 | 6.91× faster |
| argsort | 3 elements, non-monotonic | 923.0 | 133.5 | 6.91× faster |
| ptp | 3 elements | 1,367.0 | 197.5 | 6.92× faster |
| isneginf | 3 elements | 844.5 | 122.0 | 6.92× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,735.0 | 250.0 | 6.94× faster |
| linspace: dtype=int64 | 8 samples | 3,270.0 | 470.0 | 6.96× faster |
| searchsorted | 3 elements | 668.5 | 96.0 | 6.96× faster |
| tile | 1,024 elements | 2,275.5 | 323.0 | 7.04× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,280.1 | 4,000.0 | 7.07× faster |
| linspace: dtype=float64 | 8 samples | 2,830.0 | 400.0 | 7.08× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 1,000.0 | 7.10× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,280.0 | 180.0 | 7.11× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,480.0 | 3,710.0 | 7.14× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| round | 3 elements | 658.6 | 91.3 | 7.21× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,190.0 | 1,680.0 | 7.26× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,299.5 | 1,000.0 | 7.30× faster |
| any | 3 elements | 1,196.5 | 163.5 | 7.32× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,765.0 | 240.0 | 7.35× faster |
| unique with inverse indices | 512 elements, float64, reversed | 13,300.0 | 1,800.0 | 7.39× faster |
| linspace: dtype=bool | 8 samples | 3,055.0 | 410.0 | 7.45× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,640.0 | 3,435.0 | 7.46× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,664.9 | 3,420.0 | 7.50× faster |
| linspace: retstep=True | 8 samples | 2,635.0 | 350.0 | 7.53× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 900.0 | 7.56× faster |
| cumsum | 3 elements | 1,034.5 | 136.5 | 7.58× faster |
| linspace: endpoint=False | 8 samples | 2,440.0 | 320.0 | 7.62× faster |
| nansum | 1,024 elements, finite/NaN | 4,296.0 | 561.0 | 7.66× faster |
| zeros like | 3 elements | 677.3 | 87.7 | 7.72× faster |
| prod | 3 elements | 959.5 | 124.0 | 7.74× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,505.0 | 3,390.0 | 7.82× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,600.0 | 1,600.0 | 7.88× faster |
| interp.unordered | 1,024 elements | 42,546.5 | 5,402.0 | 7.88× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,785.0 | 3,620.0 | 7.95× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,270.0 | 410.0 | 7.98× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,490.0 | 3,440.0 | 7.99× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 800.0 | 8.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,400.0 | 800.0 | 8.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 800.0 | 8.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,450.0 | 800.0 | 8.06× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,380.0 | 170.0 | 8.12× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,605.0 | 3,400.0 | 8.12× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,500.0 | 800.0 | 8.12× faster |
| cumprod | 3 elements | 933.0 | 114.5 | 8.15× faster |
| indices | 2 × 2 | 1,705.5 | 207.0 | 8.24× faster |
| Arguments: interp period | 8 elements | 5,790.0 | 700.0 | 8.27× faster |
| mean | 1,024 elements | 1,835.0 | 218.5 | 8.40× faster |
| interp.periodic | 3 elements | 5,583.5 | 662.5 | 8.43× faster |
| any | 1,024 elements | 1,398.5 | 165.0 | 8.48× faster |
| isposinf | 3 elements | 1,024.0 | 120.5 | 8.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 800.0 | 8.50× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,800.0 | 210.0 | 8.57× faster |
| squared distance | 3 elements | 624.5 | 72.7 | 8.59× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,910.0 | 220.0 | 8.68× faster |
| Output reuse: vecdot | 512 × 3, float64 | 9,510.0 | 1,080.0 | 8.81× faster |
| amin | 3 elements | 915.0 | 103.9 | 8.81× faster |
| 3D vector squared distance | pre-existing rows | 643.7 | 72.6 | 8.87× faster |
| sum | 3 elements | 950.4 | 106.3 | 8.94× faster |
| cross | 1,024 × 3 | 16,232.0 | 1,800.4 | 9.02× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,810.0 | 200.0 | 9.05× faster |
| 2D vector squared distance | pre-existing rows | 665.4 | 73.1 | 9.10× faster |
| amax | 3 elements | 970.7 | 106.1 | 9.15× faster |
| fabs | 1,024 elements | 2,125.5 | 230.5 | 9.22× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,350.0 | 250.0 | 9.40× faster |
| roll | 1,024 elements | 4,531.5 | 481.0 | 9.42× faster |
| clip | 3 elements | 1,309.3 | 138.5 | 9.45× faster |
| 2D vector length (norm) | pre-existing rows | 757.8 | 79.0 | 9.59× faster |
| linalg.norm | 3 elements | 751.2 | 78.1 | 9.62× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,640.0 | 170.0 | 9.65× faster |
| 3D vector length (norm) | pre-existing rows | 762.2 | 78.9 | 9.66× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,300.0 | 650.0 | 9.69× faster |
| 3D vector distance | pre-existing rows | 1,046.2 | 107.2 | 9.76× faster |
| Output reuse: mean | 8 × 3, float64 | 2,350.0 | 240.0 | 9.79× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 600.0 | 10.00× faster |
| Output reuse: any | 512 × 3, float64 | 5,170.0 | 515.0 | 10.04× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 600.0 | 10.17× faster |
| 2D vector distance | pre-existing rows | 1,060.0 | 102.2 | 10.37× faster |
| distance | 3 elements | 1,057.0 | 101.8 | 10.38× faster |
| all | 3 elements | 1,132.6 | 108.0 | 10.49× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,350.0 | 600.0 | 10.58× faster |
| nansum | 3 elements, finite/NaN | 2,308.0 | 216.5 | 10.66× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,400.0 | 600.0 | 10.67× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,430.1 | 790.0 | 10.67× faster |
| mean | 3 elements | 1,644.0 | 154.0 | 10.68× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 10,800.0 | 1,000.0 | 10.80× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,500.0 | 600.0 | 10.83× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,385.0 | 1,863.5 | 10.94× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,290.0 | 300.0 | 10.97× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,000.0 | 180.0 | 11.11× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,703.5 | 1,672.5 | 11.18× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,800.0 | 250.0 | 11.20× faster |
| Output reuse: var | 8 × 3, float64 | 5,250.0 | 450.0 | 11.67× faster |
| Output reuse: std | 8 × 3, float64 | 5,510.0 | 470.0 | 11.72× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,100.0 | 600.0 | 11.83× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,750.0 | 230.0 | 11.96× faster |
| random.randint | 3 elements | 2,748.5 | 227.5 | 12.08× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,450.0 | 600.0 | 12.42× faster |
| determinant | 3 × 3 | 1,505.8 | 115.6 | 13.03× faster |
| linalg.det | 3 × 3 | 1,508.1 | 115.3 | 13.08× faster |
| Output reuse: all | 512 × 3, float64 | 6,180.0 | 470.0 | 13.15× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,175.0 | 2,130.0 | 13.23× faster |
| normalize | 3 elements | 1,174.1 | 88.2 | 13.31× faster |
| linspace | 3 elements | 2,423.1 | 180.3 | 13.44× faster |
| roll | 3 elements | 4,275.5 | 317.0 | 13.49× faster |
| tile | 3 elements | 1,935.0 | 141.0 | 13.72× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,095.0 | 2,110.0 | 13.79× faster |
| 3D vector normalization | pre-existing rows | 1,249.9 | 89.8 | 13.92× faster |
| unique: return counts | 8 elements | 5,070.0 | 360.0 | 14.08× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,739.9 | 2,030.0 | 14.16× faster |
| Arguments: unique equal nan | 8 elements | 4,975.0 | 350.0 | 14.21× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,875.0 | 2,030.0 | 14.22× faster |
| 2D vector normalization | pre-existing rows | 1,259.2 | 87.9 | 14.33× faster |
| argwhere | 3 elements | 1,526.1 | 106.3 | 14.36× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 32,330.1 | 2,240.0 | 14.43× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,830.0 | 540.0 | 14.50× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,675.0 | 390.0 | 14.55× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,590.0 | 380.0 | 14.71× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,929.9 | 1,890.0 | 14.78× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,939.9 | 1,890.0 | 14.78× faster |
| nanmax | 3 elements, finite/NaN | 1,652.0 | 109.5 | 15.09× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,835.0 | 2,110.0 | 15.09× faster |
| Array protocol: contains | 3 int64 elements | 1,004.7 | 66.3 | 15.15× faster |
| Arguments: std correction | 8 × 3, float64 | 5,610.0 | 370.0 | 15.16× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,400.0 | 350.0 | 15.43× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,725.0 | 560.0 | 15.58× faster |
| nanmin | 3 elements, finite/NaN | 1,732.5 | 108.0 | 16.04× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,310.0 | 330.0 | 16.09× faster |
| Arguments: var correction | 8 × 3, float64 | 5,340.0 | 330.0 | 16.18× faster |
| Arguments: unique options | 8 elements | 8,790.0 | 530.0 | 16.58× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,560.0 | 1,440.0 | 17.75× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,780.0 | 1,420.0 | 18.15× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,410.0 | 1,380.0 | 19.14× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,980.0 | 1,410.0 | 19.84× faster |
| Output reuse: ptp | 512 × 3, float64 | 17,050.0 | 800.0 | 21.31× faster |
| unique | 3 elements | 4,700.0 | 209.0 | 22.49× faster |
| std | 3 elements | 5,195.5 | 220.0 | 23.62× faster |
| unique: axis=0, return counts | 512 × 2 | 133,820.2 | 4,280.0 | 31.27× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,535.0 | 620.0 | 31.51× faster |
| isclose | 3 elements | 8,397.0 | 265.0 | 31.69× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 146,930.2 | 4,530.0 | 32.43× faster |
| unique: axis=0, return index | 8 × 2 | 15,980.0 | 470.0 | 34.00× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,030.1 | 630.0 | 34.97× faster |
| unique: axis=0, return index | 512 × 2 | 139,125.2 | 3,860.0 | 36.04× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 186,969.9 | 5,085.0 | 36.77× faster |
| unique: axis=0, return counts | 8 × 2 | 18,060.0 | 480.0 | 37.62× faster |
| allclose | 3 elements | 9,565.0 | 150.5 | 63.55× faster |
| 3D vector cross product | pre-existing rows | 11,479.5 | 90.4 | 126.99× faster |
| cross | 3 elements | 11,702.5 | 90.9 | 128.74× faster |
| Array protocol: repr | 3 int64 elements | 13,596.0 | 103.4 | 131.49× faster |
| coplanar | 4 points | 13,588.0 | 51.0 | 266.43× faster |
| coplanar | 1,024 points | 713,287.0 | 978.5 | 728.96× faster |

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

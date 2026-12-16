# nvarray full benchmark (aarch64, linux)

**2026-12-16 01:52 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **2.42× faster** · Average nvarray vs NumPy: **4.02× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| subtract **NumPy wins** | 1,024 elements | 469.9 | 504.5 | 1.07× slower |
| asarray **NumPy wins** | 1,024 elements | 66.0 | 69.0 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 66.5 | 68.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 67.5 | 69.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 67.5 | 68.5 | 1.01× slower |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 140.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 53.8 | 53.6 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 53.7 | 53.5 | 1.00× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 87,129.0 | 84,100.5 | 1.04× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 135.0 | 1.04× faster |
| Array method: tolist | 3 elements | 137.4 | 131.8 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 219.8 | 210.5 | 1.04× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 76,518.5 | 70,350.5 | 1.09× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 72,078.5 | 64,532.0 | 1.12× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Array method: tolist.rows | 3 × 3 float64 | 238.5 | 210.5 | 1.13× faster |
| Array method: transpose | 3 elements | 187.5 | 164.5 | 1.14× faster |
| Array method: tobytes | 3 elements | 104.5 | 91.4 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,354.5 | 51,023.0 | 1.14× faster |
| Array method: transpose | 1,024 elements | 193.0 | 166.0 | 1.16× faster |
| Array protocol: reversed | 3 int64 elements | 285.4 | 244.2 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,255.5 | 1,071.1 | 1.17× faster |
| Array method: tolist | 1,024 elements | 19,064.0 | 16,215.5 | 1.18× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,503.3 | 1,273.5 | 1.18× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 149.0 | 124.5 | 1.20× faster |
| fromiter | 1,024 elements | 13,503.0 | 11,112.0 | 1.22× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 650.0 | 1.23× faster |
| Array method: ravel | 1,024 elements | 115.2 | 93.4 | 1.23× faster |
| Output reuse: sqrt | 512 × 3, float64 | 815.0 | 660.0 | 1.23× faster |
| Array method: prod | 1,024 elements | 1,795.0 | 1,452.0 | 1.24× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 400.0 | 1.25× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,200.0 | 8,100.0 | 1.26× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,845.0 | 10,960.0 | 1.26× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,330.0 | 10,505.0 | 1.27× faster |
| Array method: reshape | 1,024 elements | 182.4 | 143.1 | 1.27× faster |
| zeros | 1,024 elements | 221.4 | 173.1 | 1.28× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Array method: ravel | 3 elements | 114.8 | 88.8 | 1.29× faster |
| concatenate | 3 elements | 388.5 | 300.0 | 1.29× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,330.0 | 1,020.0 | 1.30× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 7,600.0 | 1.32× faster |
| squeeze | 1 × 3 | 230.5 | 175.0 | 1.32× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,200.0 | 1.32× faster |
| Arguments: fromiter count | 512 Python integers | 7,530.0 | 5,680.0 | 1.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,975.0 | 10,380.0 | 1.35× faster |
| Output reuse: logical not | 8 × 3, float64 | 310.0 | 230.0 | 1.35× faster |
| in-place mod | 1,024 elements | 2,300.0 | 1,700.0 | 1.35× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,650.0 | 1.36× faster |
| flip | 3 elements | 344.0 | 252.5 | 1.36× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,700.0 | 2,700.0 | 1.37× faster |
| Output reuse: isnan | 512 × 3, float64 | 470.0 | 340.0 | 1.38× faster |
| Output reuse: isfinite | 512 × 3, float64 | 470.0 | 340.0 | 1.38× faster |
| maximum | 1,024 elements | 459.5 | 330.5 | 1.39× faster |
| Output reuse: radians | 8 × 3, float64 | 320.0 | 230.0 | 1.39× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,422.5 | 1,019.9 | 1.39× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| Output reuse: divmod | 8 × 3, float64 | 840.0 | 600.0 | 1.40× faster |
| concatenate | 1,024 elements | 692.5 | 494.5 | 1.40× faster |
| count nonzero | 1,024 elements | 510.5 | 362.5 | 1.41× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 2,200.0 | 1.41× faster |
| Output reuse: isinf | 512 × 3, float64 | 465.0 | 330.0 | 1.41× faster |
| nvarray | 3 elements | 143.8 | 101.8 | 1.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 850.0 | 600.0 | 1.42× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| atleast 1d | 3 elements | 205.5 | 145.0 | 1.42× faster |
| multiply | 1,024 elements | 475.4 | 335.2 | 1.42× faster |
| flip | 1,024 elements | 350.0 | 246.5 | 1.42× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,800.0 | 6,900.0 | 1.42× faster |
| isinf | 1,024 elements | 359.5 | 253.0 | 1.42× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,400.0 | 6,600.0 | 1.42× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,470.0 | 5,240.0 | 1.43× faster |
| atleast 1d | 1,024 elements | 206.0 | 144.5 | 1.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| in-place power | 1,024 elements | 1,000.0 | 700.0 | 1.43× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 730.0 | 510.0 | 1.43× faster |
| unique | 1,024 elements | 8,884.4 | 6,195.6 | 1.43× faster |
| Output reuse: degrees | 8 × 3, float64 | 330.0 | 230.0 | 1.43× faster |
| arange | 1,024 elements | 663.9 | 461.4 | 1.44× faster |
| var | 1,024 elements | 5,520.0 | 3,828.0 | 1.44× faster |
| minimum | 1,024 elements | 471.7 | 327.1 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,300.0 | 900.0 | 1.44× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| divide | 1,024 elements | 527.2 | 362.1 | 1.46× faster |
| add | 1,024 elements | 469.4 | 319.2 | 1.47× faster |
| random.seed | seed value | 1,400.0 | 952.0 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,900.0 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,900.0 | 1.47× faster |
| integer floor divide | 1,024 elements, int64 | 1,227.1 | 830.5 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,300.0 | 1.48× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,700.0 | 2,500.0 | 1.48× faster |
| integer remainder | 1,024 elements, int64 | 1,656.3 | 1,115.7 | 1.48× faster |
| logical xor | 1,024 elements | 891.6 | 599.5 | 1.49× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,890.0 | 1,940.0 | 1.49× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,655.0 | 2,450.0 | 1.49× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,912.7 | 1,943.9 | 1.50× faster |
| empty | 1,024 elements | 169.0 | 112.7 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,800.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,050.0 | 700.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Output reuse: square | 512 × 3, float64 | 480.0 | 320.0 | 1.50× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 710.0 | 470.0 | 1.51× faster |
| true divide | 1,024 elements | 515.0 | 340.2 | 1.51× faster |
| isnan | 1,024 elements | 383.0 | 253.0 | 1.51× faster |
| operator.floordiv | 1,024 elements | 1,260.2 | 830.3 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 2,300.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| float64 | scalar 3 | 123.5 | 81.0 | 1.52× faster |
| Output reuse: signbit | 512 × 3, float64 | 420.0 | 275.0 | 1.53× faster |
| Arguments: take clip | 512 × 3, float64 | 1,900.0 | 1,240.0 | 1.53× faster |
| float64 | scalar 1,024 | 123.5 | 80.5 | 1.53× faster |
| bincount | 3 elements | 242.5 | 158.0 | 1.53× faster |
| integer divmod | 1,024 elements, int64 | 1,930.0 | 1,256.5 | 1.54× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,275.0 | 830.0 | 1.54× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 940.0 | 610.0 | 1.54× faster |
| nvarray | 1,024 elements | 232.8 | 151.0 | 1.54× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,980.0 | 3,230.0 | 1.54× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,761.8 | 1,138.9 | 1.55× faster |
| Arguments: transpose axes | 512 × 3, float64 | 450.0 | 290.0 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,020.0 | 3,860.0 | 1.56× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 390.0 | 250.0 | 1.56× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 1,600.0 | 1.56× faster |
| frombuffer.writable | 3 elements | 184.5 | 118.0 | 1.56× faster |
| frombuffer.writable | 1,024 elements | 184.5 | 118.0 | 1.56× faster |
| integer mod | 1,024 elements, int64 | 1,657.7 | 1,059.9 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| operator.divmod | 1,024 elements | 2,100.4 | 1,340.9 | 1.57× faster |
| fromiter | 3 elements | 414.5 | 264.5 | 1.57× faster |
| Arguments: astype dtype | 512 × 3, float64 | 580.0 | 370.0 | 1.57× faster |
| Array method: copy | 3 elements | 178.1 | 113.6 | 1.57× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,025.0 | 3,840.0 | 1.57× faster |
| sqrt | 1,024 elements | 629.8 | 401.1 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| random.rand | 1,024 elements | 3,858.5 | 2,449.0 | 1.58× faster |
| Output reuse: square | 8 × 3, float64 | 300.0 | 190.0 | 1.58× faster |
| var | 3 elements | 5,119.5 | 3,239.0 | 1.58× faster |
| Output reuse: abs | 512 × 3, float64 | 490.0 | 310.0 | 1.58× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,340.0 | 1,480.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 2,150.0 | 1.58× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 600.0 | 1.58× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 600.0 | 1.58× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 600.0 | 1.58× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,350.0 | 5,900.0 | 1.58× faster |
| power | 3 elements | 275.8 | 174.0 | 1.59× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,420.0 | 4,680.0 | 1.59× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,700.0 | 8,000.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| Array method: reshape | 3 elements | 183.3 | 115.3 | 1.59× faster |
| iterable | 1,024 elements | 110.5 | 69.5 | 1.59× faster |
| where(condition): 1d | 8 elements | 350.0 | 220.0 | 1.59× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,320.0 | 3,340.0 | 1.59× faster |
| vecdot | 1,024 elements | 839.0 | 524.5 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| Output reuse: log1p | 8 × 3, float64 | 400.0 | 250.0 | 1.60× faster |
| Output reuse: floor | 512 × 3, float64 | 480.0 | 300.0 | 1.60× faster |
| Output reuse: ceil | 512 × 3, float64 | 480.0 | 300.0 | 1.60× faster |
| Output reuse: rint | 512 × 3, float64 | 480.0 | 300.0 | 1.60× faster |
| fmin | 1,024 elements | 449.0 | 280.5 | 1.60× faster |
| pow | 1,024 elements | 6,846.6 | 4,275.8 | 1.60× faster |
| iterable | 3 elements | 112.5 | 70.0 | 1.61× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 9,200.0 | 1.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,300.0 | 1.61× faster |
| Output reuse: concatenate | 8 × 3, float64 | 580.0 | 360.0 | 1.61× faster |
| indices | 32 × 32 | 2,366.0 | 1,466.0 | 1.61× faster |
| power | 1,024 elements | 6,909.9 | 4,277.8 | 1.62× faster |
| array | 3 elements | 239.7 | 148.3 | 1.62× faster |
| Output reuse: round | 512 × 3, float64 | 970.0 | 600.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 2,100.0 | 1.62× faster |
| empty | 3 elements | 140.9 | 86.9 | 1.62× faster |
| rad2deg | 3 elements | 234.0 | 143.9 | 1.63× faster |
| fmax | 1,024 elements | 452.0 | 277.5 | 1.63× faster |
| Arguments: bincount weights | 8 elements | 440.0 | 270.0 | 1.63× faster |
| Array method: astype | 1,024 elements | 479.1 | 293.9 | 1.63× faster |
| Output reuse: sign | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,290.0 | 3,240.0 | 1.63× faster |
| take | 1,024 elements | 1,342.5 | 822.0 | 1.63× faster |
| sqrt out | 512 elements | 490.0 | 300.0 | 1.63× faster |
| Array protocol: unpickle | 3 int64 elements | 2,611.9 | 1,598.3 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 550.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 550.0 | 1.64× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 550.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,200.0 | 1.64× faster |
| Arguments: empty like shape | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| zeros | 3 elements | 144.3 | 88.0 | 1.64× faster |
| Output reuse: log | 512 × 3, float64 | 5,300.0 | 3,230.0 | 1.64× faster |
| isfinite | 1,024 elements | 354.5 | 216.0 | 1.64× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| Arguments: bincount weights | 512 elements | 970.0 | 590.0 | 1.64× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,200.0 | 6,200.0 | 1.65× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,950.0 | 2,400.0 | 1.65× faster |
| around.decimals | 1,024 elements | 2,156.5 | 1,310.0 | 1.65× faster |
| integer equal | 1,024 elements, int64 | 425.4 | 258.3 | 1.65× faster |
| integer greater equal | 1,024 elements, int64 | 429.6 | 260.6 | 1.65× faster |
| Output reuse: multiply | 512 × 3, float64 | 710.0 | 430.0 | 1.65× faster |
| Output reuse: arcsin | 8 × 3, float64 | 380.0 | 230.0 | 1.65× faster |
| Output reuse: arctan | 8 × 3, float64 | 380.0 | 230.0 | 1.65× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,750.0 | 5,900.0 | 1.65× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 7,500.0 | 1.65× faster |
| arctan | 1,024 elements | 3,438.5 | 2,078.5 | 1.65× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 465.0 | 280.0 | 1.66× faster |
| Output reuse: negative | 512 × 3, float64 | 515.0 | 310.0 | 1.66× faster |
| round.decimals | 1,024 elements | 2,174.0 | 1,308.5 | 1.66× faster |
| mod | 1,024 elements | 4,999.9 | 3,006.7 | 1.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| Arguments: fromiter count | 8 Python integers | 650.0 | 390.0 | 1.67× faster |
| Output reuse: ceil | 8 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,250.0 | 3,750.0 | 1.67× faster |
| integer less equal | 1,024 elements, int64 | 429.8 | 257.8 | 1.67× faster |
| deg2rad | 3 elements | 244.8 | 146.8 | 1.67× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,350.0 | 5,600.0 | 1.67× faster |
| remainder | 1,024 elements | 4,957.3 | 2,969.0 | 1.67× faster |
| Array method: all | 1,024 elements | 826.5 | 494.3 | 1.67× faster |
| arcsin | 1,024 elements | 4,098.5 | 2,450.5 | 1.67× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,540.0 | 6,300.0 | 1.67× faster |
| fmin.different | 1,024 elements | 415.5 | 248.0 | 1.68× faster |
| equal | 1,024 elements | 459.8 | 274.3 | 1.68× faster |
| Arguments: transpose axes | 8 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| degrees | 3 elements | 244.7 | 145.7 | 1.68× faster |
| sin out | 8 elements | 320.0 | 190.0 | 1.68× faster |
| trunc | 3 elements | 247.0 | 146.5 | 1.69× faster |
| Output reuse: add | 512 × 3, float64 | 725.0 | 430.0 | 1.69× faster |
| greater | 1,024 elements | 451.7 | 267.9 | 1.69× faster |
| add | 3 elements | 261.9 | 155.3 | 1.69× faster |
| Output reuse: take | 8 × 3, float64 | 1,130.0 | 670.0 | 1.69× faster |
| less equal | 1,024 elements | 441.6 | 261.8 | 1.69× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,350.0 | 800.0 | 1.69× faster |
| pow | 3 elements | 279.2 | 165.4 | 1.69× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,800.0 | 5,800.0 | 1.69× faster |
| Output reuse: trunc | 512 × 3, float64 | 490.0 | 290.0 | 1.69× faster |
| radians | 3 elements | 237.0 | 140.2 | 1.69× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,990.0 | 4,135.0 | 1.69× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 6,200.0 | 1.69× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 6,200.0 | 1.69× faster |
| Output reuse: subtract | 512 × 3, float64 | 720.0 | 425.0 | 1.69× faster |
| multiply | 3 elements | 266.2 | 157.1 | 1.69× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 890.0 | 525.0 | 1.70× faster |
| Array method: flatten | 3 elements | 193.8 | 114.3 | 1.70× faster |
| arcsinh | 1,024 elements | 6,868.0 | 4,050.5 | 1.70× faster |
| Output reuse: log2 | 8 × 3, float64 | 390.0 | 230.0 | 1.70× faster |
| greater equal | 1,024 elements | 443.4 | 261.4 | 1.70× faster |
| integer greater | 1,024 elements, int64 | 446.6 | 263.2 | 1.70× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 900.0 | 530.0 | 1.70× faster |
| less | 1,024 elements | 441.0 | 259.6 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,100.0 | 3,000.0 | 1.70× faster |
| trunc | 1,024 elements | 385.0 | 226.0 | 1.70× faster |
| integer multiply | 1,024 elements, int64 | 648.2 | 380.1 | 1.71× faster |
| signbit | 1,024 elements | 361.5 | 211.5 | 1.71× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 519.8 | 303.7 | 1.71× faster |
| fabs | 3 elements | 238.0 | 139.0 | 1.71× faster |
| subtract | 3 elements | 263.8 | 153.9 | 1.71× faster |
| prod | 1,024 elements | 2,234.5 | 1,303.5 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,760.0 | 9,190.0 | 1.71× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,390.0 | 810.0 | 1.72× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 5,300.0 | 1.72× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 550.0 | 320.0 | 1.72× faster |
| floor divide | 1,024 elements | 5,096.9 | 2,963.5 | 1.72× faster |
| atleast 2d | 3 elements | 381.0 | 221.5 | 1.72× faster |
| bitwise and | 1,024 elements | 522.9 | 303.6 | 1.72× faster |
| atleast 2d | 1,024 elements | 377.5 | 219.0 | 1.72× faster |
| integer operator.equal | 1,024 elements, int64 | 453.4 | 262.9 | 1.72× faster |
| square | 3 elements | 239.0 | 138.5 | 1.73× faster |
| where(condition): 2d | 8 × 2 | 535.0 | 310.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 2,200.0 | 1.73× faster |
| Output reuse: log | 8 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| rint | 1,024 elements | 379.5 | 219.5 | 1.73× faster |
| square | 1,024 elements | 392.0 | 226.5 | 1.73× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 900.0 | 520.0 | 1.73× faster |
| fmax | 3 elements | 273.5 | 158.0 | 1.73× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 750.0 | 1.73× faster |
| copysign | 3 elements | 258.0 | 148.5 | 1.74× faster |
| log | 1,024 elements | 3,652.5 | 2,099.5 | 1.74× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,550.0 | 1.74× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 540.0 | 310.0 | 1.74× faster |
| integer less | 1,024 elements, int64 | 449.6 | 257.7 | 1.74× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 2,800.0 | 1.75× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 5,600.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,450.0 | 1,400.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 630.0 | 360.0 | 1.75× faster |
| mod | 3 elements | 271.5 | 154.8 | 1.75× faster |
| remainder | 3 elements | 273.1 | 155.5 | 1.76× faster |
| integer operator.less equal | 1,024 elements, int64 | 461.7 | 262.7 | 1.76× faster |
| integer subtract | 1,024 elements, int64 | 503.4 | 286.4 | 1.76× faster |
| integer operator.not equal | 1,024 elements, int64 | 491.7 | 279.1 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 2,100.0 | 1.76× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,630.0 | 925.0 | 1.76× faster |
| ndim | 1,024 elements | 159.5 | 90.5 | 1.76× faster |
| integer operator.greater | 1,024 elements, int64 | 457.0 | 259.0 | 1.76× faster |
| sqrt out | 8 elements | 300.0 | 170.0 | 1.76× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 850.0 | 1.76× faster |
| Output reuse: floor | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: signbit | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 3,000.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 3,000.0 | 1.77× faster |
| Output reuse: tan | 512 × 3, float64 | 5,830.0 | 3,300.0 | 1.77× faster |
| ndim | 3 elements | 159.0 | 90.0 | 1.77× faster |
| log2 | 1,024 elements | 3,653.0 | 2,066.5 | 1.77× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,200.0 | 1.77× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 650.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| Output reuse: minimum | 512 × 3, float64 | 920.0 | 520.0 | 1.77× faster |
| Output reuse: clip | 512 × 3, float64 | 1,860.0 | 1,050.0 | 1.77× faster |
| bitwise or | 1,024 elements | 543.0 | 306.5 | 1.77× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 2,200.0 | 1.77× faster |
| Arguments: empty like shape | 512 × 3, float64 | 390.0 | 220.0 | 1.77× faster |
| Output reuse: expm1 | 8 × 3, float64 | 390.0 | 220.0 | 1.77× faster |
| Arguments: take clip | 8 × 3, float64 | 870.0 | 490.0 | 1.78× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,900.0 | 6,700.0 | 1.78× faster |
| operator.xor | 1,024 elements | 523.2 | 294.1 | 1.78× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,750.0 | 6,600.0 | 1.78× faster |
| fmin | 3 elements | 267.5 | 150.0 | 1.78× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,340.0 | 750.0 | 1.79× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,010.0 | 565.0 | 1.79× faster |
| integer operator.less | 1,024 elements, int64 | 464.2 | 259.6 | 1.79× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 555.0 | 310.0 | 1.79× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,389.2 | 2,449.9 | 1.79× faster |
| log1p | 1,024 elements | 4,968.5 | 2,773.0 | 1.79× faster |
| Output reuse: rint | 8 × 3, float64 | 305.0 | 170.0 | 1.79× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,400.0 | 1.80× faster |
| bitwise xor | 1,024 elements | 531.8 | 295.7 | 1.80× faster |
| right shift | 1,024 elements | 575.0 | 319.6 | 1.80× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 549.3 | 305.2 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| in-place floor divide | 3 elements | 900.0 | 500.0 | 1.80× faster |
| in-place mod | 3 elements | 900.0 | 500.0 | 1.80× faster |
| Output reuse: maximum | 512 × 3, float64 | 920.0 | 510.0 | 1.80× faster |
| 3D vector addition | pre-existing rows | 289.6 | 160.4 | 1.81× faster |
| Array method: flatten | 1,024 elements | 361.1 | 200.0 | 1.81× faster |
| integer not equal | 1,024 elements, int64 | 467.1 | 258.5 | 1.81× faster |
| left shift | 1,024 elements | 546.2 | 302.2 | 1.81× faster |
| Array method: copy | 1,024 elements | 391.8 | 216.5 | 1.81× faster |
| 2D vector component-wise multiplication | pre-existing rows | 294.5 | 162.6 | 1.81× faster |
| Output reuse: exp | 512 × 3, float64 | 4,620.0 | 2,550.0 | 1.81× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,700.0 | 1.82× faster |
| Output reuse: sqrt | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: trunc | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: isnan | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: isinf | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: invert | 8 × 3, int64 | 310.0 | 170.0 | 1.82× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 244.9 | 134.2 | 1.82× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,150.0 | 1.83× faster |
| Output reuse: log10 | 8 × 3, float64 | 420.0 | 230.0 | 1.83× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,500.0 | 5,200.0 | 1.83× faster |
| diagonal | 1 × 3 | 514.0 | 281.0 | 1.83× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 915.0 | 500.0 | 1.83× faster |
| copy | 1,024 elements | 447.5 | 244.5 | 1.83× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,050.0 | 1,120.0 | 1.83× faster |
| diagonal | 32 × 32 | 512.0 | 279.5 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| rint | 3 elements | 235.5 | 128.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,900.0 | 1.84× faster |
| empty like | 3 elements | 206.5 | 112.0 | 1.84× faster |
| not equal | 1,024 elements | 480.3 | 260.2 | 1.85× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 650.0 | 1.85× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12,000.0 | 6,500.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 650.0 | 1.85× faster |
| integer operator.greater equal | 1,024 elements, int64 | 481.0 | 260.5 | 1.85× faster |
| arcsinh | 3 elements | 262.5 | 142.0 | 1.85× faster |
| sinh | 3 elements | 254.5 | 137.5 | 1.85× faster |
| 3D vector component-wise multiplication | pre-existing rows | 292.2 | 157.8 | 1.85× faster |
| Output reuse: sinh | 8 × 3, float64 | 445.0 | 240.0 | 1.85× faster |
| logical or | 1,024 elements | 783.3 | 422.0 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 700.0 | 1.86× faster |
| Output reuse: tan | 8 × 3, float64 | 390.0 | 210.0 | 1.86× faster |
| Output reuse: divide | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| logical and | 1,024 elements | 789.5 | 424.9 | 1.86× faster |
| operator.left shift | 1,024 elements | 561.8 | 302.2 | 1.86× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,900.0 | 6,400.0 | 1.86× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,350.0 | 6,100.0 | 1.86× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 750.0 | 1.87× faster |
| arctan | 3 elements | 235.5 | 126.0 | 1.87× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 430.0 | 230.0 | 1.87× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 750.0 | 400.0 | 1.88× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| 2D vector addition | pre-existing rows | 289.0 | 154.0 | 1.88× faster |
| operator.right shift | 1,024 elements | 599.3 | 319.2 | 1.88× faster |
| integer operator.multiply | 1,024 elements, int64 | 678.1 | 361.0 | 1.88× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,100.0 | 1.88× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,700.0 | 1.88× faster |
| Output reuse: isfinite | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| Output reuse: fabs | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,450.0 | 1,300.0 | 1.88× faster |
| Output reuse: sign | 512 × 3, float64 | 980.0 | 520.0 | 1.88× faster |
| integer operator.subtract | 1,024 elements, int64 | 538.4 | 285.6 | 1.89× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 6,100.0 | 1.89× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,350.0 | 3,890.0 | 1.89× faster |
| arcsin | 3 elements | 246.5 | 130.0 | 1.90× faster |
| Output reuse: floor divide | 8 × 3, float64 | 550.0 | 290.0 | 1.90× faster |
| arctan2 | 3 elements | 275.3 | 144.9 | 1.90× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| floor | 1,024 elements | 399.4 | 210.2 | 1.90× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,600.0 | 6,100.0 | 1.90× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,100.0 | 1.90× faster |
| Output reuse: cos | 8 × 3, float64 | 390.0 | 205.0 | 1.90× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 2,100.0 | 1.90× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,055.0 | 4,220.0 | 1.91× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,200.0 | 2,200.0 | 1.91× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| Output reuse: greater equal | 512 × 3, float64 | 630.0 | 330.0 | 1.91× faster |
| integer minimum | 1,024 elements, int64 | 489.9 | 256.6 | 1.91× faster |
| 2D vector subtraction | pre-existing rows | 293.4 | 153.6 | 1.91× faster |
| fmin.different | 3 elements | 237.0 | 124.0 | 1.91× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 440.0 | 230.0 | 1.91× faster |
| frombuffer | 1,024 elements | 222.0 | 116.0 | 1.91× faster |
| Arguments: take wrap | 8 × 3, float64 | 900.0 | 470.0 | 1.91× faster |
| log1p | 3 elements | 248.0 | 129.5 | 1.92× faster |
| log10 | 3 elements | 249.0 | 130.0 | 1.92× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 600.0 | 1.92× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 600.0 | 1.92× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,150.0 | 600.0 | 1.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,150.0 | 600.0 | 1.92× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,700.0 | 6,100.0 | 1.92× faster |
| random.uniform | 1,024 elements | 4,828.5 | 2,516.5 | 1.92× faster |
| frombuffer | 3 elements | 222.0 | 115.5 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: equal | 512 × 3, float64 | 635.0 | 330.0 | 1.92× faster |
| ceil | 1,024 elements | 421.2 | 218.8 | 1.93× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,600.0 | 1,350.0 | 1.93× faster |
| Output reuse: arccos | 8 × 3, float64 | 405.0 | 210.0 | 1.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| Arguments: tobytes order | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: abs | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: positive | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: greater | 512 × 3, float64 | 640.0 | 330.0 | 1.94× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 660.0 | 340.0 | 1.94× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,800.0 | 1.94× faster |
| 3D vector subtraction | pre-existing rows | 306.7 | 157.7 | 1.94× faster |
| signbit | 3 elements | 249.0 | 128.0 | 1.95× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,850.0 | 1.95× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,700.0 | 6,000.0 | 1.95× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,100.0 | 2,100.0 | 1.95× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,700.0 | 6,500.0 | 1.95× faster |
| divide | 3 elements | 257.1 | 131.5 | 1.96× faster |
| empty like | 1,024 elements | 229.0 | 117.0 | 1.96× faster |
| logical not | 1,024 elements | 737.5 | 376.4 | 1.96× faster |
| column stack | 1,024 elements | 1,659.5 | 846.5 | 1.96× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,400.0 | 5,800.0 | 1.97× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,150.0 | 1,600.0 | 1.97× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 630.0 | 320.0 | 1.97× faster |
| Output reuse: less | 512 × 3, float64 | 650.0 | 330.0 | 1.97× faster |
| Output reuse: less equal | 512 × 3, float64 | 650.0 | 330.0 | 1.97× faster |
| squeeze | 1 × 16 × 64 | 234.5 | 119.0 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,950.0 | 2,000.0 | 1.97× faster |
| copy | 3 elements | 296.5 | 150.0 | 1.98× faster |
| isnan | 3 elements | 242.5 | 122.5 | 1.98× faster |
| unique: return counts | 512 elements | 8,000.0 | 4,040.0 | 1.98× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,250.0 | 7,700.0 | 1.98× faster |
| integer maximum | 1,024 elements, int64 | 498.3 | 251.5 | 1.98× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,700.0 | 5,900.0 | 1.98× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 5,900.0 | 1.98× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,260.0 | 635.0 | 1.98× faster |
| integer power | 1,024 elements, int64 | 1,526.8 | 768.8 | 1.99× faster |
| integer pow | 1,024 elements, int64 | 1,529.0 | 769.1 | 1.99× faster |
| logical xor | 3 elements | 264.4 | 132.9 | 1.99× faster |
| log | 3 elements | 246.0 | 123.5 | 1.99× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,050.0 | 6,550.0 | 1.99× faster |
| isfinite | 3 elements | 244.5 | 122.5 | 2.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,600.0 | 2,800.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 550.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,400.0 | 2,700.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 1,024 elements | 1,200.0 | 600.0 | 2.00× faster |
| in-place bitwise or | 1,024 elements | 1,200.0 | 600.0 | 2.00× faster |
| Arguments: astype dtype | 8 × 3, float64 | 280.0 | 140.0 | 2.00× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 880.0 | 440.0 | 2.00× faster |
| Output reuse: remainder | 8 × 3, float64 | 540.0 | 270.0 | 2.00× faster |
| Output reuse: right shift | 8 × 3, int64 | 550.0 | 275.0 | 2.00× faster |
| Output reuse: fmax | 512 × 3, float64 | 880.0 | 440.0 | 2.00× faster |
| Output reuse: fmin | 512 × 3, float64 | 880.0 | 440.0 | 2.00× faster |
| abs | 1,024 elements | 395.0 | 197.2 | 2.00× faster |
| expm1 | 3 elements | 269.5 | 134.5 | 2.00× faster |
| ceil | 3 elements | 247.7 | 123.5 | 2.01× faster |
| isinf | 3 elements | 247.0 | 123.0 | 2.01× faster |
| linalg.norm | 1,024 elements | 1,225.8 | 609.4 | 2.01× faster |
| integer true divide | 1,024 elements, int64 | 1,275.9 | 634.2 | 2.01× faster |
| log2 | 3 elements | 246.5 | 122.5 | 2.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,800.0 | 10,800.0 | 2.02× faster |
| Output reuse: left shift | 8 × 3, int64 | 545.0 | 270.0 | 2.02× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,325.0 | 1,150.0 | 2.02× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 890.0 | 440.0 | 2.02× faster |
| exp | 1,024 elements | 3,386.5 | 1,673.0 | 2.02× faster |
| floor divide | 3 elements | 283.3 | 139.9 | 2.03× faster |
| Array method: astype | 3 elements | 247.6 | 122.2 | 2.03× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,650.0 | 1,800.0 | 2.03× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,400.0 | 6,100.0 | 2.03× faster |
| operator.divmod | 3 elements | 617.8 | 303.6 | 2.03× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 398.0 | 195.5 | 2.04× faster |
| sign | 1,024 elements | 736.5 | 360.5 | 2.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,700.0 | 2,300.0 | 2.04× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,880.0 | 920.0 | 2.04× faster |
| integer operator.power | 1,024 elements, int64 | 1,666.8 | 815.4 | 2.04× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,500.0 | 6,100.0 | 2.05× faster |
| absolute | 1,024 elements | 405.4 | 197.6 | 2.05× faster |
| true divide | 3 elements | 269.8 | 131.5 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,900.0 | 2.05× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,850.0 | 2,850.0 | 2.05× faster |
| Array protocol: pickle | 3 int64 elements | 4,053.5 | 1,974.3 | 2.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 1,700.0 | 2.06× faster |
| Output reuse: take | 512 × 3, float64 | 2,080.0 | 1,010.0 | 2.06× faster |
| Array method: min | 1,024 elements | 492.5 | 239.0 | 2.06× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,100.0 | 1,500.0 | 2.07× faster |
| integer divide | 1,024 elements, int64 | 1,312.4 | 634.5 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,311.4 | 631.4 | 2.08× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,250.0 | 600.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,250.0 | 600.0 | 2.08× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| where(condition): 1d | 512 elements | 1,230.0 | 590.0 | 2.08× faster |
| tan | 1,024 elements | 4,411.4 | 2,115.2 | 2.09× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,100.0 | 5,800.0 | 2.09× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,100.0 | 5,800.0 | 2.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,800.0 | 2,300.0 | 2.09× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,900.0 | 5,700.0 | 2.09× faster |
| integer add | 1,024 elements, int64 | 528.2 | 252.8 | 2.09× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,750.0 | 6,100.0 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,100.0 | 2.09× faster |
| Output reuse: not equal | 512 × 3, float64 | 690.0 | 330.0 | 2.09× faster |
| floor | 3 elements | 237.2 | 113.4 | 2.09× faster |
| size | 1,024 elements | 199.0 | 95.0 | 2.09× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 420.0 | 200.0 | 2.10× faster |
| integer floor divide | 3 elements, int64 | 259.8 | 123.7 | 2.10× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,300.0 | 6,800.0 | 2.10× faster |
| logical or | 3 elements | 270.5 | 128.3 | 2.11× faster |
| size | 3 elements | 200.5 | 95.0 | 2.11× faster |
| in-place floor divide | 1,024 elements | 1,900.0 | 900.0 | 2.11× faster |
| integer divmod | 3 elements, int64 | 614.9 | 291.0 | 2.11× faster |
| isscalar | 1,024 elements | 531.5 | 251.5 | 2.11× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| integer operator.add | 1,024 elements, int64 | 520.3 | 245.4 | 2.12× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 5,500.0 | 2.13× faster |
| integer negative | 1,024 elements, int64 | 426.3 | 200.3 | 2.13× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,800.0 | 6,000.0 | 2.13× faster |
| exp | 3 elements | 278.5 | 130.5 | 2.13× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,090.0 | 510.0 | 2.14× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,450.0 | 2.14× faster |
| Output reuse: invert | 512 × 3, int64 | 620.0 | 290.0 | 2.14× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,000.0 | 2.14× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 2,100.0 | 2.14× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 2,100.0 | 2.14× faster |
| Output reuse: divide | 8 × 3, float64 | 450.0 | 210.0 | 2.14× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| Output reuse: vecdot | 8 × 3, float64 | 690.0 | 320.0 | 2.16× faster |
| 3D vector component-wise division | pre-existing rows | 288.7 | 133.8 | 2.16× faster |
| hypot | 3 elements | 266.0 | 123.1 | 2.16× faster |
| minimum | 3 elements | 268.3 | 123.9 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| maximum | 3 elements | 268.0 | 123.6 | 2.17× faster |
| invert | 3 elements | 230.2 | 106.0 | 2.17× faster |
| bitwise xor | 3 elements | 273.9 | 126.0 | 2.17× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| Output reuse: cos | 512 × 3, float64 | 5,530.0 | 2,540.0 | 2.18× faster |
| Output reuse: power | 8 × 3, float64 | 610.0 | 280.0 | 2.18× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 550.0 | 2.18× faster |
| logical and | 3 elements | 278.8 | 127.7 | 2.18× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.0 | 2,100.0 | 2.19× faster |
| integer greater equal | 3 elements, int64 | 264.0 | 120.5 | 2.19× faster |
| isscalar | 3 elements | 532.5 | 243.0 | 2.19× faster |
| right shift | 3 elements | 261.6 | 119.2 | 2.19× faster |
| bitwise and | 3 elements | 276.1 | 125.8 | 2.19× faster |
| integer pow | 3 elements, int64 | 260.8 | 118.8 | 2.20× faster |
| integer multiply | 3 elements, int64 | 259.5 | 118.2 | 2.20× faster |
| integer power | 3 elements, int64 | 261.1 | 118.8 | 2.20× faster |
| negative | 1,024 elements | 417.2 | 189.8 | 2.20× faster |
| copysign | 1,024 elements | 698.0 | 317.5 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| bitwise not | 3 elements | 233.3 | 105.9 | 2.20× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,610.0 | 730.0 | 2.21× faster |
| left shift | 3 elements | 265.8 | 120.4 | 2.21× faster |
| Output reuse: hypot | 8 × 3, float64 | 530.0 | 240.0 | 2.21× faster |
| vstack | 1,024 elements | 1,600.5 | 723.5 | 2.21× faster |
| less | 3 elements | 269.7 | 121.9 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,400.0 | 4,700.0 | 2.21× faster |
| integer less equal | 3 elements, int64 | 257.8 | 116.4 | 2.21× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,530.0 | 690.0 | 2.22× faster |
| Output reuse: power | 512 × 3, float64 | 10,710.0 | 4,825.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 450.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 450.0 | 2.22× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,590.0 | 3,410.0 | 2.23× faster |
| interp.periodic | 1,024 elements | 24,810.5 | 11,142.5 | 2.23× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,700.0 | 5,700.0 | 2.23× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| integer greater | 3 elements, int64 | 259.2 | 116.1 | 2.23× faster |
| less equal | 3 elements | 265.7 | 119.0 | 2.23× faster |
| expm1 | 1,024 elements | 4,076.5 | 1,825.0 | 2.23× faster |
| normalize | 1,024 elements | 2,076.9 | 929.3 | 2.23× faster |
| greater equal | 3 elements | 280.7 | 125.5 | 2.24× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,700.0 | 2,100.0 | 2.24× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| integer less | 3 elements, int64 | 267.3 | 119.1 | 2.24× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,800.0 | 5,700.0 | 2.25× faster |
| bitwise or | 3 elements | 272.4 | 121.3 | 2.25× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,450.0 | 2,870.0 | 2.25× faster |
| arange | 3 elements | 342.1 | 152.2 | 2.25× faster |
| Output reuse: stack | 512 × 3, float64 | 4,790.0 | 2,130.0 | 2.25× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,050.0 | 5,800.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| in-place bitwise and | 3 elements | 900.0 | 400.0 | 2.25× faster |
| in-place bitwise or | 3 elements | 900.0 | 400.0 | 2.25× faster |
| in-place bitwise xor | 3 elements | 900.0 | 400.0 | 2.25× faster |
| in-place left shift | 3 elements | 900.0 | 400.0 | 2.25× faster |
| in-place right shift | 3 elements | 900.0 | 400.0 | 2.25× faster |
| integer not equal | 3 elements, int64 | 263.5 | 117.0 | 2.25× faster |
| sin | 3 elements | 237.9 | 105.5 | 2.25× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,015.0 | 450.0 | 2.26× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 6,250.0 | 2.26× faster |
| cos | 3 elements | 248.0 | 109.9 | 2.26× faster |
| greater | 3 elements | 267.9 | 118.5 | 2.26× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,200.0 | 9,800.0 | 2.27× faster |
| not equal | 3 elements | 278.4 | 122.8 | 2.27× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,950.0 | 1,300.0 | 2.27× faster |
| Output reuse: right shift | 512 × 3, int64 | 885.0 | 390.0 | 2.27× faster |
| diff | 1,024 elements | 1,621.5 | 714.0 | 2.27× faster |
| tan | 3 elements | 238.2 | 104.8 | 2.27× faster |
| integer mod | 3 elements, int64 | 262.2 | 115.1 | 2.28× faster |
| integer remainder | 3 elements, int64 | 262.8 | 115.3 | 2.28× faster |
| integer equal | 3 elements, int64 | 265.5 | 116.4 | 2.28× faster |
| integer minimum | 3 elements, int64 | 259.9 | 113.9 | 2.28× faster |
| integer operator.negative | 1,024 elements, int64 | 461.7 | 201.9 | 2.29× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,200.0 | 4,450.0 | 2.29× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| Output reuse: left shift | 512 × 3, int64 | 895.0 | 390.0 | 2.29× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| in-place right shift | 1,024 elements | 1,150.0 | 500.0 | 2.30× faster |
| Output reuse: subtract | 8 × 3, float64 | 460.0 | 200.0 | 2.30× faster |
| Output reuse: maximum | 8 × 3, float64 | 460.0 | 200.0 | 2.30× faster |
| Output reuse: minimum | 8 × 3, float64 | 460.0 | 200.0 | 2.30× faster |
| Output reuse: fmax | 8 × 3, float64 | 460.0 | 200.0 | 2.30× faster |
| sqrt | 3 elements | 228.4 | 99.1 | 2.30× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,600.0 | 2.31× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,800.0 | 1,210.0 | 2.31× faster |
| logical not | 3 elements | 250.2 | 108.1 | 2.31× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| integer add | 3 elements, int64 | 264.4 | 114.1 | 2.32× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,900.0 | 4,700.0 | 2.32× faster |
| equal | 3 elements | 289.2 | 124.7 | 2.32× faster |
| sign | 3 elements | 236.4 | 101.8 | 2.32× faster |
| Output reuse: multiply | 8 × 3, float64 | 465.0 | 200.0 | 2.33× faster |
| integer subtract | 3 elements, int64 | 265.5 | 114.1 | 2.33× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,950.0 | 4,700.0 | 2.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,200.0 | 2.33× faster |
| Output reuse: round | 8 × 3, float64 | 770.0 | 330.0 | 2.33× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,090.0 | 4,750.0 | 2.33× faster |
| 2D vector component-wise division | pre-existing rows | 296.0 | 126.7 | 2.34× faster |
| column stack | 3 elements | 1,170.0 | 499.5 | 2.34× faster |
| operator.floordiv | 3 elements | 285.5 | 121.8 | 2.34× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,400.0 | 8,700.0 | 2.34× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,150.0 | 5,600.0 | 2.35× faster |
| Output reuse: add | 8 × 3, float64 | 470.0 | 200.0 | 2.35× faster |
| Output reuse: fmin | 8 × 3, float64 | 470.0 | 200.0 | 2.35× faster |
| arccos | 3 elements | 259.8 | 110.4 | 2.35× faster |
| integer abs | 3 elements, int64 | 236.4 | 100.4 | 2.35× faster |
| integer maximum | 3 elements, int64 | 261.5 | 111.0 | 2.36× faster |
| integer operator.power | 3 elements, int64 | 295.6 | 125.3 | 2.36× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,400.0 | 4,400.0 | 2.36× faster |
| integer negative | 3 elements, int64 | 236.9 | 99.9 | 2.37× faster |
| integer positive | 3 elements, int64 | 235.5 | 99.2 | 2.37× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,850.0 | 1,200.0 | 2.38× faster |
| positive | 3 elements | 234.4 | 98.6 | 2.38× faster |
| log10 | 1,024 elements | 5,245.0 | 2,204.5 | 2.38× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 4,200.0 | 2.38× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,200.0 | 4,700.0 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,300.0 | 2.38× faster |
| array equiv | 1,024 elements | 1,236.0 | 517.5 | 2.39× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,150.0 | 900.0 | 2.39× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,150.0 | 900.0 | 2.39× faster |
| integer operator.bitwise and | 3 elements, int64 | 308.1 | 128.7 | 2.39× faster |
| result type | 1,024 elements | 171.4 | 71.5 | 2.40× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,250.0 | 2.40× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| in-place left shift | 1,024 elements | 1,200.0 | 500.0 | 2.40× faster |
| Arguments: tobytes order | 512 × 3, float64 | 820.0 | 340.0 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,350.0 | 4,700.0 | 2.41× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| divmod | 1,024 elements | 5,543.4 | 2,292.6 | 2.42× faster |
| operator.right shift | 3 elements | 290.0 | 119.9 | 2.42× faster |
| squared distance | 1,024 elements | 1,345.1 | 555.8 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,800.0 | 4,450.0 | 2.43× faster |
| integer operator.bitwise or | 3 elements, int64 | 294.4 | 121.1 | 2.43× faster |
| operator.xor | 3 elements | 290.6 | 119.5 | 2.43× faster |
| operator.left shift | 3 elements | 290.2 | 119.3 | 2.43× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,150.0 | 2.43× faster |
| searchsorted | 1,024 elements | 9,145.0 | 3,755.0 | 2.44× faster |
| integer absolute | 3 elements, int64 | 239.1 | 98.1 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 8,200.0 | 2.44× faster |
| hypot | 1,024 elements | 4,474.2 | 1,834.2 | 2.44× faster |
| unravel index | 3 elements | 512.5 | 210.0 | 2.44× faster |
| vstack | 3 elements | 1,241.0 | 508.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,100.0 | 450.0 | 2.44× faster |
| repeat | 1,024 elements | 1,857.5 | 759.0 | 2.45× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,900.0 | 6,900.0 | 2.45× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,550.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,080.0 | 440.0 | 2.45× faster |
| integer operator.subtract | 3 elements, int64 | 292.4 | 119.1 | 2.46× faster |
| integer operator.equal | 3 elements, int64 | 289.6 | 117.9 | 2.46× faster |
| nonzero | 3 elements | 408.0 | 166.0 | 2.46× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,300.0 | 2.46× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,980.0 | 3,240.0 | 2.46× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 450.0 | 2.47× faster |
| diag | 32 elements | 967.5 | 392.0 | 2.47× faster |
| integer operator.less equal | 3 elements, int64 | 290.8 | 117.8 | 2.47× faster |
| integer operator.remainder | 3 elements, int64 | 283.8 | 114.9 | 2.47× faster |
| integer absolute | 1,024 elements, int64 | 467.2 | 189.1 | 2.47× faster |
| integer positive | 1,024 elements, int64 | 480.8 | 194.5 | 2.47× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| Output reuse: copysign | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| Output reuse: not equal | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| result type | 3 elements | 171.7 | 69.3 | 2.48× faster |
| unravel index | 1,024 elements | 1,784.5 | 719.0 | 2.48× faster |
| integer operator.positive | 1,024 elements, int64 | 480.1 | 193.0 | 2.49× faster |
| integer operator.less | 3 elements, int64 | 294.2 | 118.2 | 2.49× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,210.0 | 485.0 | 2.49× faster |
| Array method: prod | 3 elements | 464.5 | 186.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,750.0 | 1,100.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,250.0 | 1,300.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,250.0 | 1,300.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,400.0 | 4,150.0 | 2.51× faster |
| negative | 3 elements | 249.9 | 99.6 | 2.51× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,550.0 | 2.52× faster |
| bitwise not | 1,024 elements | 495.2 | 196.5 | 2.52× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 4,200.0 | 2.52× faster |
| Array method: min | 3 elements | 396.1 | 156.6 | 2.53× faster |
| abs | 3 elements | 239.6 | 94.6 | 2.53× faster |
| integer operator.not equal | 3 elements, int64 | 301.0 | 118.8 | 2.53× faster |
| 2D vector absolute value | pre-existing rows | 237.2 | 93.6 | 2.53× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| integer operator.greater | 3 elements, int64 | 295.4 | 116.2 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,800.0 | 1,100.0 | 2.55× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 8,150.0 | 3,200.0 | 2.55× faster |
| integer abs | 1,024 elements, int64 | 485.5 | 190.3 | 2.55× faster |
| 3D vector absolute value | pre-existing rows | 240.6 | 94.3 | 2.55× faster |
| full | 1,024 elements | 723.5 | 283.5 | 2.55× faster |
| integer operator.multiply | 3 elements, int64 | 292.5 | 114.6 | 2.55× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,120.0 | 830.0 | 2.55× faster |
| integer operator.invert | 3 elements, int64 | 252.7 | 98.9 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| array equal | 1,024 elements | 1,091.5 | 427.0 | 2.56× faster |
| Output reuse: sin | 512 × 3, float64 | 5,880.0 | 2,300.0 | 2.56× faster |
| around.decimals | 3 elements | 1,601.0 | 625.5 | 2.56× faster |
| bitwise invert | 3 elements | 276.9 | 108.1 | 2.56× faster |
| bool | scalar 3 | 185.0 | 72.0 | 2.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,200.0 | 2.58× faster |
| bool | scalar 1,024 | 186.0 | 72.0 | 2.58× faster |
| 2D vector unary plus | pre-existing rows | 264.1 | 102.2 | 2.58× faster |
| absolute | 3 elements | 247.2 | 95.6 | 2.59× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,655.0 | 640.0 | 2.59× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,700.0 | 4,900.0 | 2.59× faster |
| diag | 3 elements | 762.0 | 294.0 | 2.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,350.0 | 2.59× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,400.0 | 4,000.5 | 2.60× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,620.0 | 1,390.0 | 2.60× faster |
| integer operator.positive | 3 elements, int64 | 264.6 | 101.4 | 2.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,700.0 | 1,800.0 | 2.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,700.0 | 1,800.0 | 2.61× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,350.0 | 900.0 | 2.61× faster |
| Output reuse: less equal | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| Output reuse: greater | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| Output reuse: greater equal | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| invert | 1,024 elements | 495.0 | 189.5 | 2.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| shape | 1,024 elements | 180.5 | 69.0 | 2.62× faster |
| shape | 3 elements | 182.0 | 69.5 | 2.62× faster |
| bitwise invert | 1,024 elements | 510.6 | 194.9 | 2.62× faster |
| integer operator.negative | 3 elements, int64 | 257.8 | 98.4 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| Array method: any | 3 elements | 708.5 | 269.0 | 2.63× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,770.0 | 1,430.0 | 2.64× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,300.0 | 3,900.0 | 2.64× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,300.0 | 3,900.0 | 2.64× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,950.0 | 4,900.0 | 2.64× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,270.0 | 480.0 | 2.65× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 4,000.0 | 2.65× faster |
| sinh | 1,024 elements | 6,421.5 | 2,422.5 | 2.65× faster |
| integer operator.add | 3 elements, int64 | 304.7 | 114.9 | 2.65× faster |
| cos | 1,024 elements | 4,576.7 | 1,725.8 | 2.65× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 2,300.0 | 2.65× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,450.0 | 1,300.0 | 2.65× faster |
| round.decimals | 3 elements | 1,665.5 | 627.5 | 2.65× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,750.0 | 4,800.0 | 2.66× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,675.0 | 630.0 | 2.66× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,580.0 | 970.0 | 2.66× faster |
| array equiv | 3 elements | 1,013.5 | 381.0 | 2.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,500.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| Output reuse: equal | 8 × 3, float64 | 480.0 | 180.0 | 2.67× faster |
| Output reuse: less | 8 × 3, float64 | 480.0 | 180.0 | 2.67× faster |
| Arguments: index range | 512 × 3, float64 | 17,150.0 | 6,420.0 | 2.67× faster |
| integer operator.absolute | 1,024 elements, int64 | 500.9 | 187.5 | 2.67× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,700.0 | 4,000.0 | 2.68× faster |
| 3D vector unary plus | pre-existing rows | 264.7 | 98.9 | 2.68× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,100.0 | 410.0 | 2.68× faster |
| Arguments: unique equal nan | 512 elements | 7,205.0 | 2,680.0 | 2.69× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,200.0 | 2,300.0 | 2.70× faster |
| integer operator.invert | 1,024 elements, int64 | 512.8 | 190.2 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,250.0 | 4,900.0 | 2.70× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,700.0 | 5,800.0 | 2.71× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,200.0 | 2.71× faster |
| arccos | 1,024 elements | 5,222.5 | 1,924.3 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| transpose | 16 × 64 | 308.5 | 113.5 | 2.72× faster |
| sin out | 512 elements | 2,270.0 | 835.0 | 2.72× faster |
| 3D vector negation | pre-existing rows | 267.6 | 98.4 | 2.72× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 790.0 | 290.0 | 2.72× faster |
| Output reuse: positive | 512 × 3, float64 | 845.0 | 310.0 | 2.73× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| Output reuse: stack | 8 × 3, float64 | 1,705.0 | 625.0 | 2.73× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,770.0 | 3,580.0 | 2.73× faster |
| Array method: max | 3 elements | 410.7 | 150.2 | 2.73× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.0 | 950.0 | 2.74× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,890.0 | 690.0 | 2.74× faster |
| reshape | 1,024 elements | 532.0 | 194.0 | 2.74× faster |
| integer operator.absolute | 3 elements, int64 | 266.7 | 97.2 | 2.74× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,280.0 | 830.0 | 2.75× faster |
| transpose | 1 × 3 | 310.5 | 113.0 | 2.75× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,985.0 | 1,450.0 | 2.75× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| where(condition): 2d | 512 × 2 | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 296.0 | 107.5 | 2.75× faster |
| full like | 1,024 elements | 855.5 | 310.0 | 2.76× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,450.0 | 1,250.0 | 2.76× faster |
| Arguments: reshape copy | 8 × 3, float64 | 830.0 | 300.0 | 2.77× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,910.0 | 690.0 | 2.77× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| integer operator.greater equal | 3 elements, int64 | 345.4 | 124.7 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,600.0 | 5,600.0 | 2.79× faster |
| arctan2 | 1,024 elements | 8,849.6 | 3,176.3 | 2.79× faster |
| sin | 1,024 elements | 4,002.1 | 1,434.3 | 2.79× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,650.0 | 1,300.0 | 2.81× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,390.0 | 850.0 | 2.81× faster |
| eye | 32 × 32 | 1,039.5 | 369.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,295.0 | 810.0 | 2.83× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,190.0 | 420.0 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D vector negation | pre-existing rows | 267.4 | 93.8 | 2.85× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| Output reuse: clip | 8 × 3, float64 | 1,460.0 | 510.0 | 2.86× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,900.0 | 4,500.0 | 2.87× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,900.0 | 4,500.0 | 2.87× faster |
| eye | 2 × 2 | 771.0 | 268.5 | 2.87× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,800.0 | 4,100.0 | 2.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,250.0 | 2.88× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,210.0 | 420.0 | 2.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 8,400.0 | 2,900.0 | 2.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,400.0 | 6,000.0 | 2.90× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,900.0 | 1,000.0 | 2.90× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,220.0 | 420.0 | 2.90× faster |
| outer | 1,024 elements | 6,645.5 | 2,285.5 | 2.91× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 1,100.0 | 2.91× faster |
| sort | 3 elements, non-monotonic | 567.5 | 195.0 | 2.91× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,100.0 | 4,500.0 | 2.91× faster |
| count nonzero | 3 elements | 224.5 | 77.0 | 2.92× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,750.0 | 600.0 | 2.92× faster |
| nanmin | 1,024 elements, finite/NaN | 1,789.5 | 613.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| stack | 1,024 elements | 1,922.7 | 655.5 | 2.93× faster |
| nanmax | 1,024 elements, finite/NaN | 1,802.5 | 613.5 | 2.94× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,300.0 | 4,500.0 | 2.96× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 404.2 | 136.6 | 2.96× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,300.0 | 5,150.0 | 2.97× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,550.0 | 4,200.0 | 2.99× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| intp | scalar 3 | 214.0 | 71.0 | 3.01× faster |
| ones | 1,024 elements | 859.9 | 284.8 | 3.02× faster |
| distance | 1,024 elements | 1,787.2 | 591.7 | 3.02× faster |
| isneginf | 1,024 elements | 1,096.5 | 361.5 | 3.03× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,000.0 | 2,300.0 | 3.04× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,700.0 | 2,200.0 | 3.05× faster |
| reshape | 3 elements | 532.0 | 174.5 | 3.05× faster |
| trace | 32 × 32 | 776.5 | 254.5 | 3.05× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,750.0 | 900.0 | 3.06× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,750.0 | 900.0 | 3.06× faster |
| int64 | scalar 1,024 | 215.5 | 70.5 | 3.06× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,355.0 | 770.0 | 3.06× faster |
| int64 | scalar 3 | 216.0 | 70.5 | 3.06× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,250.0 | 5,300.0 | 3.07× faster |
| all | 1,024 elements | 1,374.6 | 447.4 | 3.07× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 8,300.0 | 2,700.0 | 3.07× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| intp | scalar 1,024 | 219.0 | 71.0 | 3.08× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,100.0 | 2,300.0 | 3.09× faster |
| trace | 1 × 3 | 755.5 | 244.5 | 3.09× faster |
| stack | 3 elements | 1,334.4 | 431.4 | 3.09× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,500.0 | 2,100.0 | 3.10× faster |
| divmod | 3 elements | 615.7 | 198.7 | 3.10× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,000.0 | 3.10× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,170.0 | 700.0 | 3.10× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 620.0 | 200.0 | 3.10× faster |
| array equal | 3 elements | 866.0 | 277.5 | 3.12× faster |
| random.randint | 1,024 elements | 8,763.5 | 2,806.5 | 3.12× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,100.0 | 3.14× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,895.0 | 600.0 | 3.16× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,800.0 | 5,000.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,750.0 | 1,500.0 | 3.17× faster |
| fliplr | 3 elements | 280.5 | 88.5 | 3.17× faster |
| Arguments: interp period | 512 elements | 10,060.0 | 3,170.0 | 3.17× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,000.0 | 2,200.0 | 3.18× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,700.0 | 2,100.0 | 3.19× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,700.0 | 2,100.0 | 3.19× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,700.0 | 2,100.0 | 3.19× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,800.0 | 1,500.0 | 3.20× faster |
| frombuffer.offset | 3 elements | 408.5 | 127.5 | 3.20× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,250.0 | 5,050.0 | 3.22× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,800.0 | 4,900.0 | 3.22× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,100.0 | 2,200.0 | 3.23× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,100.0 | 2,200.0 | 3.23× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,100.0 | 2,200.0 | 3.23× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.0 | 650.0 | 3.23× faster |
| fliplr | 1,024 elements | 286.0 | 88.5 | 3.23× faster |
| frombuffer.offset | 1,024 elements | 414.5 | 128.0 | 3.24× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,270.0 | 700.0 | 3.24× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,500.0 | 2,300.0 | 3.26× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| Array protocol: repr | 1,024 int64 elements | 17,924.0 | 5,463.2 | 3.28× faster |
| positive | 1,024 elements | 641.0 | 195.1 | 3.29× faster |
| Array protocol: iter | 3 int64 elements | 492.0 | 149.3 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| Array protocol: reversed | 1,024 int64 elements | 25,140.0 | 7,610.1 | 3.30× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,600.0 | 2,300.0 | 3.30× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,600.0 | 2,300.0 | 3.30× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,300.0 | 1,300.0 | 3.31× faster |
| identity | 32 × 32 | 1,415.0 | 426.5 | 3.32× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,095.0 | 330.0 | 3.32× faster |
| Array method: sum | 1,024 elements | 582.0 | 175.2 | 3.32× faster |
| flatnonzero | 3 elements | 757.5 | 228.0 | 3.32× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,650.0 | 2,000.0 | 3.33× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,650.0 | 2,000.0 | 3.33× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,965.0 | 590.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 900.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| broadcast arrays | 3 elements | 913.5 | 274.0 | 3.33× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,200.0 | 2,150.0 | 3.35× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,350.0 | 1,000.0 | 3.35× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,350.0 | 1,000.0 | 3.35× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,700.0 | 2,000.0 | 3.35× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,700.0 | 2,000.0 | 3.35× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,150.0 | 640.0 | 3.36× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,800.0 | 4,700.0 | 3.36× faster |
| matmul | 3 elements | 485.9 | 144.1 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| Array protocol: iter | 1,024 int64 elements | 25,215.0 | 7,468.1 | 3.38× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,230.0 | 660.0 | 3.38× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,100.0 | 2,100.0 | 3.38× faster |
| cumprod | 1,024 elements | 4,466.5 | 1,320.3 | 3.38× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,500.0 | 2,200.0 | 3.41× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,500.0 | 2,200.0 | 3.41× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| argmax | 1,024 elements | 1,053.0 | 307.5 | 3.42× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,200.0 | 2,100.0 | 3.43× faster |
| linspace: dtype=float64 | 512 samples | 3,670.0 | 1,070.0 | 3.43× faster |
| Array method: any | 1,024 elements | 895.5 | 261.0 | 3.43× faster |
| moveaxis | 16 × 64 | 2,029.5 | 591.5 | 3.43× faster |
| diff | 3 elements | 1,374.0 | 400.0 | 3.44× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,860.0 | 540.0 | 3.44× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,100.0 | 900.0 | 3.44× faster |
| broadcast arrays | 1,024 elements | 948.5 | 275.0 | 3.45× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,140.0 | 1,490.0 | 3.45× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,040.0 | 300.0 | 3.47× faster |
| Arguments: index range | 8 × 3, float64 | 1,595.0 | 460.0 | 3.47× faster |
| nonzero | 1,024 elements | 2,286.5 | 658.0 | 3.47× faster |
| Output reuse: argmax | 8 × 3, float64 | 800.0 | 230.0 | 3.48× faster |
| Output reuse: sum | 512 × 3, float64 | 5,950.0 | 1,710.0 | 3.48× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,090.0 | 2,610.0 | 3.48× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,500.0 | 2,150.0 | 3.49× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,330.0 | 380.0 | 3.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| random.rand | 3 elements | 450.0 | 128.5 | 3.50× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,505.0 | 2,140.0 | 3.51× faster |
| moveaxis | 1 × 3 | 2,082.0 | 591.5 | 3.52× faster |
| Output reuse: argmin | 8 × 3, float64 | 810.0 | 230.0 | 3.52× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,220.0 | 630.0 | 3.52× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,150.0 | 610.0 | 3.52× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,870.0 | 530.0 | 3.53× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,600.0 | 2,150.0 | 3.53× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,150.0 | 325.0 | 3.54× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,880.0 | 530.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| ravel multi index | 3 elements | 608.0 | 171.0 | 3.56× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 561.1 | 157.3 | 3.57× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,800.0 | 1,900.0 | 3.58× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,150.0 | 600.0 | 3.58× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,300.0 | 1,200.0 | 3.58× faster |
| ones like | 1,024 elements | 1,027.0 | 286.0 | 3.59× faster |
| meshgrid | two 32-element vectors | 7,879.0 | 2,193.5 | 3.59× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| vecdot | 3 elements | 408.0 | 113.0 | 3.61× faster |
| Output reuse: std | 512 × 3, float64 | 17,650.0 | 4,880.0 | 3.62× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 562.0 | 155.1 | 3.62× faster |
| Array method: sum | 3 elements | 415.0 | 114.5 | 3.62× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 910.0 | 250.0 | 3.64× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 850.0 | 3.65× faster |
| ix  | 1,024 elements | 1,837.9 | 502.4 | 3.66× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,760.0 | 480.0 | 3.67× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 546.9 | 148.2 | 3.69× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,650.0 | 1,530.0 | 3.69× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,850.0 | 500.0 | 3.70× faster |
| 2D vector addition | indexed row, tuple as right operand | 576.2 | 155.1 | 3.72× faster |
| Arguments: full like shape | 8 × 3, float64 | 930.0 | 250.0 | 3.72× faster |
| rollaxis | 1 × 3 | 501.0 | 134.5 | 3.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| Output reuse: radians | 512 × 3, float64 | 1,700.0 | 455.0 | 3.74× faster |
| rollaxis | 16 × 64 | 503.0 | 134.5 | 3.74× faster |
| Arguments: ones like shape | 8 × 3, float64 | 935.0 | 250.0 | 3.74× faster |
| linspace: dtype=int64 | 512 samples | 4,415.0 | 1,180.0 | 3.74× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,750.0 | 1,800.0 | 3.75× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 825.0 | 220.0 | 3.75× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 583.9 | 155.4 | 3.76× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,090.0 | 290.0 | 3.76× faster |
| Arguments: std dtype | 512 × 3, float64 | 17,755.0 | 4,720.0 | 3.76× faster |
| 3D vector addition | indexed row, tuple as right operand | 589.1 | 156.6 | 3.76× faster |
| flatnonzero | 1,024 elements | 2,679.0 | 711.5 | 3.77× faster |
| Arguments: std correction | 512 × 3, float64 | 17,680.0 | 4,695.0 | 3.77× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,150.0 | 570.0 | 3.77× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 900.0 | 3.78× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 560.1 | 148.0 | 3.78× faster |
| broadcast shapes | 3 elements | 890.5 | 235.0 | 3.79× faster |
| Arguments: std ddof | 512 × 3, float64 | 17,880.0 | 4,710.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 565.1 | 148.4 | 3.81× faster |
| Arguments: searchsorted right | 512 elements | 800.0 | 210.0 | 3.81× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,800.0 | 1,260.0 | 3.81× faster |
| 2D vector addition | indexed row, tuple as left operand | 564.7 | 148.0 | 3.82× faster |
| broadcast shapes | 1,024 elements | 895.0 | 234.5 | 3.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,415.0 | 370.0 | 3.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,400.0 | 1,150.0 | 3.83× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,220.0 | 580.0 | 3.83× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,420.0 | 370.0 | 3.84× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,805.0 | 1,250.0 | 3.84× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,850.0 | 1,000.0 | 3.85× faster |
| ix  | 3 elements | 1,765.6 | 457.8 | 3.86× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,170.0 | 1,340.0 | 3.86× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,600.0 | 1,450.0 | 3.86× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 574.7 | 148.7 | 3.86× faster |
| 3D vector addition | indexed row, tuple as left operand | 579.2 | 149.8 | 3.87× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 571.0 | 147.4 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| identity | 2 × 2 | 1,143.0 | 294.5 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 581.8 | 149.5 | 3.89× faster |
| hstack | 1,024 elements | 1,429.0 | 366.7 | 3.90× faster |
| linspace: dtype=bool | 512 samples | 4,015.0 | 1,030.0 | 3.90× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 560.7 | 143.8 | 3.90× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,100.0 | 3.91× faster |
| deg2rad | 1,024 elements | 1,285.0 | 328.1 | 3.92× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,805.0 | 460.0 | 3.92× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 580.3 | 147.7 | 3.93× faster |
| take | 3 elements | 671.0 | 170.0 | 3.95× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 570.3 | 144.0 | 3.96× faster |
| linspace: retstep=True | 512 samples | 3,450.0 | 870.0 | 3.97× faster |
| isposinf | 1,024 elements | 1,439.0 | 361.5 | 3.98× faster |
| radians | 1,024 elements | 1,227.3 | 307.3 | 3.99× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 950.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,000.0 | 3,000.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,600.0 | 1,400.0 | 4.00× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,320.0 | 330.0 | 4.00× faster |
| integer operator.matmul | 3 elements, int64 | 511.0 | 127.6 | 4.00× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,120.0 | 1,025.0 | 4.02× faster |
| broadcast to | 3 elements | 1,614.0 | 401.5 | 4.02× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,690.0 | 420.0 | 4.02× faster |
| where | 3 elements | 539.3 | 134.0 | 4.02× faster |
| where | 1,024 elements | 1,134.5 | 281.5 | 4.03× faster |
| clip | 1,024 elements | 1,778.8 | 438.7 | 4.05× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,340.0 | 330.0 | 4.06× faster |
| matmul | 1,024 elements | 959.0 | 235.7 | 4.07× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,900.0 | 1,200.0 | 4.08× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,135.0 | 1,010.0 | 4.09× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,000.0 | 4.10× faster |
| Arguments: searchsorted right | 8 elements | 820.0 | 200.0 | 4.10× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| expand dims | 3 elements | 1,189.0 | 289.0 | 4.11× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,400.0 | 1,300.0 | 4.15× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| expand dims | 1,024 elements | 1,201.5 | 288.0 | 4.17× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 2,800.0 | 4.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,550.0 | 370.0 | 4.19× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,430.0 | 580.0 | 4.19× faster |
| broadcast to | 1,024 elements | 1,604.0 | 382.5 | 4.19× faster |
| full | 3 elements | 488.5 | 116.0 | 4.21× faster |
| Array method: all | 3 elements | 655.1 | 155.3 | 4.22× faster |
| Output reuse: amax | 512 × 3, float64 | 8,520.0 | 2,010.0 | 4.24× faster |
| full like | 3 elements | 607.0 | 142.5 | 4.26× faster |
| 2D vector subtraction | existing row, tuple as left operand | 510.7 | 119.7 | 4.27× faster |
| Array method: max | 1,024 elements | 1,062.5 | 248.3 | 4.28× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,000.0 | 2,800.0 | 4.29× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| Output reuse: mean | 512 × 3, float64 | 7,395.0 | 1,720.0 | 4.30× faster |
| integer divide | 3 elements, int64 | 586.0 | 136.2 | 4.30× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,050.0 | 2,800.0 | 4.30× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 486.6 | 112.9 | 4.31× faster |
| integer true divide | 3 elements, int64 | 572.4 | 132.8 | 4.31× faster |
| unique: return index | 512 elements | 9,275.0 | 2,145.0 | 4.32× faster |
| 2D vector addition | existing row, tuple as right operand | 485.7 | 112.2 | 4.33× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,460.0 | 1,030.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D vector addition | existing row, tuple as left operand | 492.6 | 113.5 | 4.34× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,375.0 | 6,765.0 | 4.34× faster |
| array split | 1,024 elements | 4,395.5 | 1,012.0 | 4.34× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,125.0 | 1,640.0 | 4.34× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 497.3 | 114.1 | 4.36× faster |
| cumsum | 1,024 elements | 4,420.0 | 1,013.5 | 4.36× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,810.0 | 415.0 | 4.36× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 497.4 | 114.0 | 4.36× faster |
| 3D vector subtraction | existing row, tuple as left operand | 523.0 | 119.8 | 4.37× faster |
| operator.matmul | 3 elements | 435.0 | 99.5 | 4.37× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| split | 1,024 elements | 5,071.0 | 1,156.0 | 4.39× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,945.1 | 670.0 | 4.40× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,980.0 | 450.0 | 4.40× faster |
| around | 1,024 elements | 911.5 | 206.5 | 4.41× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 29,890.0 | 6,760.0 | 4.42× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| integer operator.true divide | 3 elements, int64 | 573.0 | 129.2 | 4.43× faster |
| bincount | 1,024 elements | 1,252.5 | 282.0 | 4.44× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 502.2 | 112.9 | 4.45× faster |
| zeros like: dtype=bool | 8 elements | 890.0 | 200.0 | 4.45× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 506.1 | 113.6 | 4.46× faster |
| 3D vector addition | existing row, tuple as right operand | 500.9 | 112.4 | 4.46× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 510.8 | 113.9 | 4.48× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 491.1 | 109.2 | 4.50× faster |
| Output reuse: prod | 512 × 3, float64 | 4,340.0 | 965.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D vector subtraction | existing row, tuple as right operand | 512.1 | 112.8 | 4.54× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,430.0 | 535.0 | 4.54× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 497.4 | 109.5 | 4.54× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,100.0 | 4.55× faster |
| array split | 3 elements | 3,875.0 | 852.5 | 4.55× faster |
| 3D vector addition | existing row, tuple as left operand | 517.7 | 113.8 | 4.55× faster |
| ptp | 1,024 elements | 1,695.0 | 372.5 | 4.55× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,250.0 | 5,765.0 | 4.55× faster |
| 3D vector subtraction | existing row, tuple as right operand | 510.6 | 112.1 | 4.55× faster |
| meshgrid | two 3-element vectors | 7,188.0 | 1,572.5 | 4.57× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,125.0 | 5,930.0 | 4.57× faster |
| repeat | 3 elements | 636.5 | 139.0 | 4.58× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,200.0 | 4.58× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,300.0 | 500.0 | 4.60× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,520.0 | 330.0 | 4.61× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,705.0 | 370.0 | 4.61× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,550.0 | 1,200.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| zeros like: dtype=float | 8 elements | 880.0 | 190.0 | 4.63× faster |
| Output reuse: var | 512 × 3, float64 | 16,975.0 | 3,640.0 | 4.66× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,760.0 | 1,020.0 | 4.67× faster |
| interp | 1,024 elements | 3,277.5 | 701.5 | 4.67× faster |
| split | 3 elements | 4,410.0 | 937.5 | 4.70× faster |
| linspace: endpoint=False | 512 samples | 3,200.0 | 680.0 | 4.71× faster |
| round | 1,024 elements | 885.5 | 188.0 | 4.71× faster |
| interp.unordered | 3 elements | 563.0 | 119.5 | 4.71× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,280.0 | 1,120.0 | 4.71× faster |
| Array method: mean | 1,024 elements | 1,583.0 | 334.5 | 4.73× faster |
| zeros like: dtype=int | 8 elements | 900.0 | 190.0 | 4.74× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| interp | 3 elements | 562.5 | 117.5 | 4.79× faster |
| zeros like: dtype=bool | 512 elements | 960.0 | 200.0 | 4.80× faster |
| argwhere | 1,024 elements | 3,549.6 | 738.7 | 4.81× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,785.0 | 370.0 | 4.82× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,020.0 | 210.0 | 4.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| operator.matmul | 1,024 elements | 873.5 | 179.0 | 4.88× faster |
| Arguments: var correction | 512 × 3, float64 | 17,215.0 | 3,520.0 | 4.89× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,250.0 | 2,300.0 | 4.89× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,770.0 | 975.0 | 4.89× faster |
| Arguments: var ddof | 512 × 3, float64 | 17,295.0 | 3,530.0 | 4.90× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,405.0 | 490.0 | 4.91× faster |
| array | 1,024 elements | 18,578.0 | 3,782.1 | 4.91× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 1,200.0 | 4.92× faster |
| 2D vector cross product | pre-existing rows | 386.5 | 78.6 | 4.92× faster |
| rad2deg | 1,024 elements | 1,273.9 | 258.9 | 4.92× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,630.0 | 330.0 | 4.94× faster |
| degrees | 1,024 elements | 1,222.1 | 247.2 | 4.94× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,040.0 | 210.0 | 4.95× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,400.0 | 2,300.0 | 4.96× faster |
| Arguments: var dtype | 512 × 3, float64 | 17,370.0 | 3,490.0 | 4.98× faster |
| inner | 3 elements | 458.5 | 91.5 | 5.01× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,580.0 | 510.0 | 5.06× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,380.0 | 470.0 | 5.06× faster |
| zeros like: dtype=int | 512 elements | 1,100.0 | 215.0 | 5.12× faster |
| zeros like: dtype=float | 512 elements | 1,080.0 | 210.0 | 5.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,030.0 | 200.0 | 5.15× faster |
| std | 1,024 elements | 5,916.5 | 1,148.5 | 5.15× faster |
| inner | 1,024 elements | 884.0 | 170.5 | 5.18× faster |
| dot | 1,024 elements | 819.0 | 157.6 | 5.20× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,940.0 | 370.0 | 5.24× faster |
| 3D vector dot product | pre-existing rows | 388.3 | 74.0 | 5.25× faster |
| linalg.det | 32 × 32 | 6,585.4 | 1,252.5 | 5.26× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| Output reuse: isneginf | 8 × 3, float64 | 900.0 | 170.0 | 5.29× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,810.0 | 340.0 | 5.32× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,810.0 | 340.0 | 5.32× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,130.0 | 1,715.0 | 5.32× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,355.0 | 630.0 | 5.33× faster |
| dot | 3 elements | 394.0 | 73.8 | 5.34× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,100.0 | 580.0 | 5.34× faster |
| amin | 1,024 elements | 1,055.0 | 197.3 | 5.35× faster |
| Output reuse: sum | 8 × 3, float64 | 1,360.0 | 250.0 | 5.44× faster |
| amax | 1,024 elements | 1,067.8 | 196.0 | 5.45× faster |
| determinant | 32 × 32 | 6,489.9 | 1,190.8 | 5.45× faster |
| squared length | 1,024 elements | 846.8 | 155.3 | 5.45× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,095.0 | 200.0 | 5.48× faster |
| Array method: mean | 3 elements | 1,442.0 | 263.0 | 5.48× faster |
| 2D vector dot product | pre-existing rows | 402.5 | 73.2 | 5.50× faster |
| hstack | 3 elements | 933.5 | 169.7 | 5.50× faster |
| Output reuse: vecdot | 512 × 3, float64 | 9,560.0 | 1,730.0 | 5.53× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,355.0 | 1,330.0 | 5.53× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,795.0 | 500.0 | 5.59× faster |
| argmin | 1,024 elements | 1,051.5 | 187.5 | 5.61× faster |
| Output reuse: prod | 8 × 3, float64 | 1,290.0 | 230.0 | 5.61× faster |
| Output reuse: amax | 8 × 3, float64 | 1,420.0 | 250.0 | 5.68× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,150.0 | 550.0 | 5.73× faster |
| diagflat | 32 elements | 2,618.5 | 457.0 | 5.73× faster |
| ravel multi index | 1,024 elements | 3,730.5 | 646.0 | 5.77× faster |
| Output reuse: all | 8 × 3, float64 | 1,330.0 | 230.0 | 5.78× faster |
| isclose | 1,024 elements | 10,227.0 | 1,764.0 | 5.80× faster |
| Output reuse: any | 8 × 3, float64 | 1,350.0 | 230.0 | 5.87× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,415.0 | 1,770.0 | 5.88× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,835.0 | 480.0 | 5.91× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,430.0 | 240.0 | 5.96× faster |
| Output reuse: amin | 8 × 3, float64 | 1,430.0 | 240.0 | 5.96× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,800.0 | 1,810.0 | 5.97× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,805.0 | 1,810.0 | 5.97× faster |
| squared length | 3 elements | 417.9 | 70.0 | 5.97× faster |
| Output reuse: amin | 512 × 3, float64 | 8,520.0 | 1,420.0 | 6.00× faster |
| 3D vector squared length | pre-existing rows | 422.0 | 69.9 | 6.04× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,960.0 | 490.0 | 6.04× faster |
| 2D vector squared length | pre-existing rows | 421.5 | 69.4 | 6.07× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,570.0 | 2,890.0 | 6.08× faster |
| Arguments: unique options | 512 elements | 17,095.0 | 2,810.0 | 6.08× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,780.0 | 450.0 | 6.18× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| argmax | 3 elements | 773.0 | 124.5 | 6.21× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,120.0 | 180.0 | 6.22× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,805.0 | 450.0 | 6.23× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,000.0 | 480.0 | 6.25× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,000.0 | 320.0 | 6.25× faster |
| around | 3 elements | 738.5 | 118.0 | 6.26× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,395.0 | 2,300.0 | 6.26× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 5,865.0 | 930.0 | 6.31× faster |
| argmin | 3 elements | 789.5 | 124.0 | 6.37× faster |
| outer | 3 elements | 1,084.5 | 170.0 | 6.38× faster |
| Array protocol: contains | 1,024 int64 elements | 1,321.6 | 205.2 | 6.44× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,110.0 | 170.0 | 6.53× faster |
| searchsorted | 3 elements | 647.5 | 99.0 | 6.54× faster |
| diagflat | 3 elements | 2,305.5 | 351.5 | 6.56× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,120.0 | 170.0 | 6.59× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,780.0 | 270.0 | 6.59× faster |
| ones | 3 elements | 604.6 | 91.7 | 6.59× faster |
| ones like | 3 elements | 781.5 | 118.0 | 6.62× faster |
| argsort | 3 elements, non-monotonic | 901.5 | 135.5 | 6.65× faster |
| sum | 1,024 elements | 1,160.8 | 173.9 | 6.68× faster |
| zeros like | 1,024 elements | 1,015.4 | 152.0 | 6.68× faster |
| linspace: dtype=int64 | 8 samples | 3,675.0 | 550.0 | 6.68× faster |
| tile | 1,024 elements | 2,231.5 | 333.5 | 6.69× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,340.0 | 200.0 | 6.70× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 27,015.0 | 4,010.0 | 6.74× faster |
| Output reuse: nansum | 512 × 3, float64 | 8,495.0 | 1,260.0 | 6.74× faster |
| random.uniform | 3 elements | 1,177.0 | 173.5 | 6.78× faster |
| linspace | 1,024 elements | 3,452.4 | 499.8 | 6.91× faster |
| ptp | 3 elements | 1,373.5 | 198.5 | 6.92× faster |
| unique: return index | 8 elements | 3,190.0 | 460.0 | 6.93× faster |
| linspace: dtype=float64 | 8 samples | 3,210.0 | 460.0 | 6.98× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,000.0 | 1,000.0 | 7.00× faster |
| allclose | 1,024 elements | 11,647.5 | 1,662.5 | 7.01× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,830.0 | 260.0 | 7.04× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,050.0 | 1,000.0 | 7.05× faster |
| any | 3 elements | 1,195.5 | 169.0 | 7.07× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,100.0 | 1,000.0 | 7.10× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,425.0 | 200.0 | 7.12× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,165.0 | 1,810.0 | 7.27× faster |
| cumsum | 3 elements | 1,011.5 | 138.0 | 7.33× faster |
| round | 3 elements | 707.4 | 96.5 | 7.33× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,500.0 | 1,700.0 | 7.35× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,400.0 | 1,000.0 | 7.40× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,850.0 | 250.0 | 7.40× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,340.0 | 180.0 | 7.44× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,500.0 | 1,000.0 | 7.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,500.0 | 1,000.0 | 7.50× faster |
| linspace: dtype=bool | 8 samples | 3,450.0 | 460.0 | 7.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,550.0 | 1,000.0 | 7.55× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,550.0 | 1,000.0 | 7.55× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,215.0 | 3,470.0 | 7.55× faster |
| linspace: retstep=True | 8 samples | 3,000.0 | 395.0 | 7.59× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,420.0 | 450.0 | 7.60× faster |
| zeros like | 3 elements | 752.4 | 98.4 | 7.65× faster |
| linspace: endpoint=False | 8 samples | 2,755.0 | 360.0 | 7.65× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 26,410.0 | 3,450.0 | 7.66× faster |
| isneginf | 3 elements | 993.0 | 128.0 | 7.76× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,500.0 | 1,600.0 | 7.81× faster |
| nansum | 1,024 elements, finite/NaN | 4,423.0 | 565.0 | 7.83× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,935.0 | 3,435.0 | 7.84× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 29,315.0 | 3,685.0 | 7.96× faster |
| Arguments: interp period | 8 elements | 6,300.0 | 790.0 | 7.97× faster |
| indices | 2 × 2 | 1,659.0 | 207.5 | 8.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,200.0 | 900.0 | 8.00× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,440.0 | 180.0 | 8.00× faster |
| any | 1,024 elements | 1,365.5 | 168.5 | 8.10× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,250.0 | 3,470.0 | 8.14× faster |
| prod | 3 elements | 1,049.0 | 128.5 | 8.16× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,880.0 | 230.0 | 8.17× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 28,535.0 | 3,450.0 | 8.27× faster |
| mean | 1,024 elements | 1,855.0 | 222.5 | 8.34× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 29,390.0 | 3,480.0 | 8.45× faster |
| cumprod | 3 elements | 1,001.9 | 118.5 | 8.45× faster |
| isposinf | 3 elements | 1,036.5 | 122.0 | 8.50× faster |
| amax | 3 elements | 936.2 | 109.9 | 8.52× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,970.0 | 230.0 | 8.57× faster |
| amin | 3 elements | 949.7 | 108.1 | 8.79× faster |
| sum | 3 elements | 974.3 | 110.8 | 8.79× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,050.0 | 800.0 | 8.81× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,100.0 | 800.0 | 8.88× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,880.0 | 210.0 | 8.95× faster |
| interp.unordered | 1,024 elements | 48,281.5 | 5,386.5 | 8.96× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,200.0 | 800.0 | 9.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,650.0 | 850.0 | 9.00× faster |
| 3D vector squared distance | pre-existing rows | 664.1 | 73.7 | 9.01× faster |
| 2D vector squared distance | pre-existing rows | 668.5 | 73.7 | 9.07× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| roll | 1,024 elements | 4,615.0 | 499.0 | 9.25× faster |
| cross | 1,024 × 3 | 16,720.5 | 1,807.0 | 9.25× faster |
| squared distance | 3 elements | 712.7 | 76.8 | 9.28× faster |
| interp.periodic | 3 elements | 6,089.5 | 651.5 | 9.35× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,500.0 | 800.0 | 9.38× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,600.0 | 700.0 | 9.43× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,550.0 | 800.0 | 9.44× faster |
| 3D vector length (norm) | pre-existing rows | 780.0 | 82.6 | 9.44× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,650.0 | 700.0 | 9.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,600.0 | 800.0 | 9.50× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,470.0 | 260.0 | 9.50× faster |
| clip | 3 elements | 1,383.9 | 144.8 | 9.56× faster |
| 2D vector length (norm) | pre-existing rows | 788.2 | 82.3 | 9.58× faster |
| Output reuse: any | 512 × 3, float64 | 4,940.0 | 515.0 | 9.59× faster |
| fabs | 1,024 elements | 2,225.0 | 231.0 | 9.63× faster |
| Output reuse: mean | 8 × 3, float64 | 2,440.0 | 250.0 | 9.76× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,900.0 | 700.0 | 9.86× faster |
| linalg.norm | 3 elements | 788.3 | 79.5 | 9.92× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,490.0 | 250.0 | 9.96× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,331.5 | 1,936.5 | 9.98× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 9,135.0 | 910.0 | 10.04× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 7,550.0 | 750.0 | 10.07× faster |
| all | 3 elements | 1,175.1 | 115.5 | 10.17× faster |
| mean | 3 elements | 1,635.5 | 160.0 | 10.22× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,750.0 | 170.0 | 10.29× faster |
| Output reuse: all | 512 × 3, float64 | 5,065.0 | 480.0 | 10.55× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,350.0 | 600.0 | 10.58× faster |
| 2D vector distance | pre-existing rows | 1,107.2 | 103.8 | 10.67× faster |
| distance | 3 elements | 1,110.3 | 103.6 | 10.72× faster |
| nansum | 3 elements, finite/NaN | 2,355.5 | 219.0 | 10.76× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,500.0 | 600.0 | 10.83× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,785.0 | 1,731.0 | 10.85× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,600.0 | 600.0 | 11.00× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,250.0 | 295.0 | 11.02× faster |
| 3D vector distance | pre-existing rows | 1,152.2 | 103.8 | 11.10× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,105.0 | 185.0 | 11.38× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,100.0 | 600.0 | 11.83× faster |
| Output reuse: std | 8 × 3, float64 | 5,800.0 | 490.0 | 11.84× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,890.0 | 240.0 | 12.04× faster |
| random.randint | 3 elements | 2,735.5 | 225.0 | 12.16× faster |
| Output reuse: var | 8 × 3, float64 | 5,485.0 | 450.0 | 12.19× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,115.0 | 2,170.0 | 12.96× faster |
| determinant | 3 × 3 | 1,527.3 | 116.7 | 13.09× faster |
| linspace | 3 elements | 2,677.7 | 203.2 | 13.18× faster |
| mean method: out | 512 × 4 × 3, float64 | 25,860.0 | 1,960.0 | 13.19× faster |
| linalg.det | 3 × 3 | 1,540.4 | 116.4 | 13.23× faster |
| unique: return counts | 8 elements | 5,625.0 | 425.0 | 13.24× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 25,880.0 | 1,945.0 | 13.31× faster |
| Arguments: unique equal nan | 8 elements | 5,220.0 | 390.0 | 13.38× faster |
| normalize | 3 elements | 1,329.6 | 98.7 | 13.47× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,835.0 | 2,140.0 | 13.47× faster |
| 3D vector normalization | pre-existing rows | 1,262.4 | 93.6 | 13.49× faster |
| roll | 3 elements | 4,346.0 | 317.0 | 13.71× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 26,430.0 | 1,920.0 | 13.77× faster |
| mean function: out | 512 × 4 × 3, float64 | 26,435.0 | 1,920.0 | 13.77× faster |
| 2D vector normalization | pre-existing rows | 1,285.7 | 93.1 | 13.81× faster |
| argwhere | 3 elements | 1,646.8 | 118.3 | 13.92× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,400.0 | 2,170.0 | 14.01× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,550.0 | 610.0 | 14.02× faster |
| tile | 3 elements | 2,028.5 | 141.5 | 14.34× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,105.0 | 2,130.0 | 14.60× faster |
| nanmax | 3 elements, finite/NaN | 1,658.0 | 111.0 | 14.94× faster |
| nanmin | 3 elements, finite/NaN | 1,710.5 | 110.0 | 15.55× faster |
| Arguments: unique options | 8 elements | 9,340.0 | 590.0 | 15.83× faster |
| Arguments: var ddof | 8 × 3, float64 | 6,010.0 | 370.0 | 16.24× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,975.0 | 610.0 | 16.35× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,280.0 | 380.0 | 16.53× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,120.0 | 1,455.0 | 16.58× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 24,270.0 | 1,450.0 | 16.74× faster |
| Arguments: var correction | 8 × 3, float64 | 5,910.0 | 340.0 | 17.38× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,920.0 | 340.0 | 17.41× faster |
| Array protocol: contains | 3 int64 elements | 1,128.4 | 64.7 | 17.44× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,005.0 | 1,430.0 | 17.49× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,620.0 | 320.0 | 17.56× faster |
| Arguments: std correction | 8 × 3, float64 | 6,280.0 | 350.0 | 17.94× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,155.0 | 1,420.0 | 18.42× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,280.0 | 810.0 | 20.10× faster |
| unique | 3 elements | 5,000.0 | 235.4 | 21.24× faster |
| std | 3 elements | 5,456.0 | 215.5 | 25.32× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,980.0 | 670.0 | 29.82× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 148,085.0 | 4,840.0 | 30.60× faster |
| unique: axis=0, return counts | 512 × 2 | 134,015.0 | 4,300.0 | 31.17× faster |
| isclose | 3 elements | 8,375.0 | 264.5 | 31.66× faster |
| unique: axis=0, return index | 8 × 2 | 16,625.0 | 520.0 | 31.97× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,755.0 | 690.0 | 32.98× faster |
| unique: axis=0, return counts | 8 × 2 | 18,645.0 | 520.0 | 35.86× faster |
| unique: axis=0, return index | 512 × 2 | 140,675.0 | 3,880.0 | 36.26× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 196,690.0 | 5,020.0 | 39.18× faster |
| allclose | 3 elements | 9,573.0 | 150.0 | 63.82× faster |
| 3D vector cross product | pre-existing rows | 11,295.0 | 96.6 | 116.93× faster |
| cross | 3 elements | 11,932.0 | 101.4 | 117.67× faster |
| Array protocol: repr | 3 int64 elements | 13,121.5 | 108.4 | 121.05× faster |
| coplanar | 4 points | 13,620.0 | 50.5 | 269.70× faster |
| coplanar | 1,024 points | 688,819.0 | 977.5 | 704.67× faster |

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

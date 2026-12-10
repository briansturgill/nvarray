# nvarray full benchmark (arm64, windows)

**2026-12-10 10:16 Mountain Standard Time** · **4018 benchmark measurements** · **2009 NumPy comparisons**

nvarray faster than NumPy: **2003/2009**
Median nvarray vs NumPy: **2.36× faster** · Average nvarray vs NumPy: **4.03× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 78.0 | 83.5 | 1.07× slower |
| asarray **NumPy wins** | 1,024 elements | 79.0 | 84.0 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 78.5 | 82.5 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 78.5 | 82.5 | 1.05× slower |
| Array method: tobytes **NumPy wins** | 1,024 elements | 200.8 | 201.5 | 1.00× slower |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 2,100.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 51.4 | 51.3 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 51.4 | 50.6 | 1.02× faster |
| Output reuse: invert | 512 × 3, int64 | 480.0 | 470.0 | 1.02× faster |
| Array method: tobytes | 3 elements | 81.8 | 78.7 | 1.04× faster |
| Array method: tolist | 3 elements | 107.4 | 100.6 | 1.07× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 56,998.0 | 53,221.0 | 1.07× faster |
| Arguments: empty like shape | 8 × 3, float64 | 300.0 | 280.0 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Arguments: array copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Arguments: asarray copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Output reuse: isinf | 512 × 3, float64 | 440.0 | 400.0 | 1.10× faster |
| Array protocol: reversed | 3 int64 elements | 215.3 | 195.2 | 1.10× faster |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| zeros | 1,024 elements | 246.1 | 219.7 | 1.12× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 53,191.5 | 47,397.0 | 1.12× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 400.0 | 1.12× faster |
| integer mod | 1,024 elements, int64 | 1,435.0 | 1,272.2 | 1.13× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 1,150.0 | 1.13× faster |
| hypot | 1,024 elements | 3,070.3 | 2,689.5 | 1.14× faster |
| Array method: transpose | 1,024 elements | 172.0 | 148.5 | 1.16× faster |
| Array method: transpose | 3 elements | 173.5 | 149.0 | 1.16× faster |
| integer maximum | 1,024 elements, int64 | 549.4 | 471.4 | 1.17× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,190.0 | 2,730.0 | 1.17× faster |
| integer remainder | 1,024 elements, int64 | 1,424.9 | 1,212.8 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,359.4 | 1,154.1 | 1.18× faster |
| integer negative | 1,024 elements, int64 | 445.4 | 373.1 | 1.19× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,457.9 | 1,214.4 | 1.20× faster |
| ceil | 1,024 elements | 480.1 | 399.4 | 1.20× faster |
| Array method: tolist.rows | 3 × 3 float64 | 166.0 | 137.5 | 1.21× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 127.5 | 105.5 | 1.21× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,540.0 | 3,740.0 | 1.21× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 340.0 | 280.0 | 1.21× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,150.0 | 1.22× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,405.0 | 2,795.0 | 1.22× faster |
| empty | 1,024 elements | 158.3 | 129.9 | 1.22× faster |
| Output reuse: left shift | 512 × 3, int64 | 720.0 | 590.0 | 1.22× faster |
| Output reuse: right shift | 512 × 3, int64 | 720.0 | 590.0 | 1.22× faster |
| Array method: tolist | 1,024 elements | 12,184.0 | 9,982.2 | 1.22× faster |
| bitwise invert | 1,024 elements | 456.7 | 372.3 | 1.23× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,700.0 | 2,200.0 | 1.23× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,700.0 | 2,200.0 | 1.23× faster |
| nvarray | 1,024 elements | 265.1 | 215.9 | 1.23× faster |
| integer absolute | 1,024 elements, int64 | 449.3 | 365.7 | 1.23× faster |
| right shift | 1,024 elements | 565.8 | 458.3 | 1.23× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 1,700.0 | 1.24× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 380.0 | 1.24× faster |
| true divide | 1,024 elements | 515.3 | 413.9 | 1.24× faster |
| integer minimum | 1,024 elements, int64 | 576.0 | 462.0 | 1.25× faster |
| bitwise not | 1,024 elements | 454.7 | 364.5 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,500.0 | 2,000.0 | 1.25× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 2,000.0 | 1.25× faster |
| integer add | 1,024 elements, int64 | 511.7 | 408.3 | 1.25× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 4,200.0 | 3,350.0 | 1.25× faster |
| invert | 1,024 elements | 455.1 | 362.5 | 1.26× faster |
| integer abs | 1,024 elements, int64 | 459.5 | 363.5 | 1.26× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,650.0 | 10,000.0 | 1.27× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 950.0 | 750.0 | 1.27× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 4,200.0 | 3,300.0 | 1.27× faster |
| divide | 1,024 elements | 549.3 | 431.4 | 1.27× faster |
| integer divmod | 1,024 elements, int64 | 2,010.9 | 1,575.3 | 1.28× faster |
| left shift | 1,024 elements | 540.0 | 422.8 | 1.28× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 2,100.0 | 1.29× faster |
| Array method: prod | 1,024 elements | 1,737.0 | 1,350.0 | 1.29× faster |
| bincount | 1,024 elements | 1,576.0 | 1,218.0 | 1.29× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,700.0 | 1.29× faster |
| Arguments: astype copy | 512 × 3, float64 | 130.0 | 100.0 | 1.30× faster |
| pow | 3 elements | 302.8 | 232.8 | 1.30× faster |
| fromiter | 1,024 elements | 14,468.0 | 11,085.5 | 1.31× faster |
| Arguments: fromiter count | 512 Python integers | 7,100.0 | 5,440.0 | 1.31× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 56,743.0 | 43,324.0 | 1.31× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,200.0 | 9,300.0 | 1.31× faster |
| Array method: ravel | 1,024 elements | 98.4 | 74.6 | 1.32× faster |
| Array method: ravel | 3 elements | 103.6 | 78.5 | 1.32× faster |
| power | 3 elements | 291.9 | 220.8 | 1.32× faster |
| subtract | 3 elements | 267.1 | 201.9 | 1.32× faster |
| isinf | 1,024 elements | 456.0 | 344.5 | 1.32× faster |
| integer operator.negative | 1,024 elements, int64 | 478.8 | 361.3 | 1.33× faster |
| operator.right shift | 1,024 elements | 567.8 | 428.3 | 1.33× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 49,737.5 | 37,511.0 | 1.33× faster |
| add | 3 elements | 266.5 | 200.9 | 1.33× faster |
| zeros | 3 elements | 135.2 | 101.8 | 1.33× faster |
| isnan | 1,024 elements | 459.0 | 345.0 | 1.33× faster |
| operator.left shift | 1,024 elements | 545.5 | 409.5 | 1.33× faster |
| multiply | 3 elements | 266.6 | 200.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 300.0 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 120.0 | 90.0 | 1.33× faster |
| operator.divmod | 1,024 elements | 2,017.7 | 1,512.8 | 1.33× faster |
| operator.floordiv | 1,024 elements | 1,453.9 | 1,086.7 | 1.34× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 350.0 | 1.34× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 1,700.0 | 1.35× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,300.0 | 1,700.0 | 1.35× faster |
| mod | 3 elements | 285.6 | 211.0 | 1.35× faster |
| Output reuse: round | 512 × 3, float64 | 880.0 | 650.0 | 1.35× faster |
| integer operator.invert | 1,024 elements, int64 | 492.1 | 363.3 | 1.35× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,130.0 | 4,520.0 | 1.36× faster |
| remainder | 3 elements | 286.6 | 211.2 | 1.36× faster |
| empty | 3 elements | 134.2 | 98.8 | 1.36× faster |
| Output reuse: sign | 512 × 3, float64 | 1,020.0 | 750.0 | 1.36× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,379.3 | 1,012.5 | 1.36× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,160.0 | 4,520.0 | 1.36× faster |
| minimum | 1,024 elements | 522.8 | 383.1 | 1.36× faster |
| maximum | 1,024 elements | 518.0 | 378.6 | 1.37× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,600.0 | 1,900.0 | 1.37× faster |
| integer operator.absolute | 1,024 elements, int64 | 486.3 | 354.9 | 1.37× faster |
| Output reuse: logical not | 512 × 3, float64 | 850.0 | 620.0 | 1.37× faster |
| integer floor divide | 1,024 elements, int64 | 1,439.7 | 1,049.3 | 1.37× faster |
| integer not equal | 1,024 elements, int64 | 499.6 | 363.4 | 1.37× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 550.0 | 400.0 | 1.38× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 16,055.0 | 11,670.0 | 1.38× faster |
| Arguments: bincount weights | 512 elements | 1,110.0 | 800.0 | 1.39× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,800.0 | 1.39× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 2,300.0 | 1.39× faster |
| Arguments: empty like shape | 512 × 3, float64 | 320.0 | 230.0 | 1.39× faster |
| fmax | 1,024 elements | 558.0 | 401.0 | 1.39× faster |
| fmin | 1,024 elements | 552.5 | 397.0 | 1.39× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,900.0 | 2,800.0 | 1.39× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 500.0 | 1.40× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 350.0 | 250.0 | 1.40× faster |
| Output reuse: degrees | 8 × 3, float64 | 280.0 | 200.0 | 1.40× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 2,200.0 | 1.41× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 2,200.0 | 1.41× faster |
| float64 | scalar 1,024 | 111.5 | 79.0 | 1.41× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,700.0 | 1.41× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,760.0 | 11,160.0 | 1.41× faster |
| float64 | scalar 3 | 112.0 | 79.0 | 1.42× faster |
| Output reuse: sqrt | 512 × 3, float64 | 840.0 | 590.0 | 1.42× faster |
| integer operator.add | 1,024 elements, int64 | 549.3 | 385.1 | 1.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| integer greater | 1,024 elements, int64 | 464.9 | 325.2 | 1.43× faster |
| concatenate | 3 elements | 454.0 | 317.0 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 2,300.0 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 2,300.0 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,300.0 | 1.43× faster |
| Arguments: fromiter count | 8 Python integers | 560.0 | 390.0 | 1.44× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,726.3 | 1,201.3 | 1.44× faster |
| fmin.different | 1,024 elements | 527.0 | 366.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| nvarray | 3 elements | 151.8 | 105.1 | 1.44× faster |
| unique: return counts | 512 elements | 7,465.0 | 5,165.0 | 1.45× faster |
| frombuffer | 3 elements | 168.5 | 116.5 | 1.45× faster |
| Array method: reshape | 1,024 elements | 155.1 | 107.2 | 1.45× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,319.8 | 1,601.4 | 1.45× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 900.0 | 620.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| frombuffer | 1,024 elements | 169.5 | 116.5 | 1.45× faster |
| Output reuse: stack | 512 × 3, float64 | 4,550.0 | 3,120.0 | 1.46× faster |
| integer operator.not equal | 1,024 elements, int64 | 508.2 | 348.3 | 1.46× faster |
| frombuffer.writable | 1,024 elements | 173.0 | 118.5 | 1.46× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,650.0 | 2,500.0 | 1.46× faster |
| abs | 1,024 elements | 445.9 | 305.2 | 1.46× faster |
| Arguments: take clip | 8 × 3, float64 | 760.0 | 520.0 | 1.46× faster |
| floor | 1,024 elements | 468.6 | 320.0 | 1.46× faster |
| integer greater equal | 1,024 elements, int64 | 477.9 | 326.1 | 1.47× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,500.0 | 1.47× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 320.0 | 1.47× faster |
| frombuffer.writable | 3 elements | 173.5 | 118.0 | 1.47× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 1,700.0 | 1.47× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,700.0 | 1.47× faster |
| Arguments: astype dtype | 8 × 3, float64 | 250.0 | 170.0 | 1.47× faster |
| Output reuse: square | 8 × 3, float64 | 250.0 | 170.0 | 1.47× faster |
| negative | 1,024 elements | 448.4 | 304.9 | 1.47× faster |
| where(condition): 1d | 8 elements | 310.0 | 210.0 | 1.48× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,000.0 | 8,800.0 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 2,300.0 | 1.48× faster |
| integer operator.less | 1,024 elements, int64 | 479.4 | 324.2 | 1.48× faster |
| concatenate | 1,024 elements | 929.0 | 628.0 | 1.48× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 2,700.0 | 1.48× faster |
| Output reuse: isfinite | 512 × 3, float64 | 430.0 | 290.0 | 1.48× faster |
| add | 1,024 elements | 517.1 | 348.5 | 1.48× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,810.0 | 2,560.0 | 1.49× faster |
| interp.periodic | 1,024 elements | 27,856.0 | 18,702.5 | 1.49× faster |
| iterable | 3 elements | 117.0 | 78.5 | 1.49× faster |
| vecdot | 1,024 elements | 906.5 | 608.0 | 1.49× faster |
| divide | 3 elements | 289.0 | 193.5 | 1.49× faster |
| sqrt | 1,024 elements | 653.4 | 437.0 | 1.50× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,800.0 | 7,200.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 600.0 | 400.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,150.0 | 2,100.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 1,200.0 | 1.50× faster |
| Output reuse: logical not | 8 × 3, float64 | 270.0 | 180.0 | 1.50× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,325.0 | 880.0 | 1.51× faster |
| subtract | 1,024 elements | 514.0 | 341.1 | 1.51× faster |
| iterable | 1,024 elements | 117.0 | 77.5 | 1.51× faster |
| absolute | 1,024 elements | 456.3 | 301.4 | 1.51× faster |
| floor divide | 3 elements | 288.0 | 190.1 | 1.51× faster |
| where(condition): 2d | 8 × 2 | 470.0 | 310.0 | 1.52× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 895.0 | 590.0 | 1.52× faster |
| interp | 1,024 elements | 4,837.0 | 3,188.0 | 1.52× faster |
| around.decimals | 1,024 elements | 2,189.0 | 1,442.5 | 1.52× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,800.0 | 8,400.0 | 1.52× faster |
| trunc | 3 elements | 275.0 | 180.0 | 1.53× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,070.0 | 700.0 | 1.53× faster |
| integer less | 1,024 elements, int64 | 491.6 | 321.6 | 1.53× faster |
| integer equal | 1,024 elements, int64 | 488.4 | 319.3 | 1.53× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,345.0 | 1,530.0 | 1.53× faster |
| square | 3 elements | 269.0 | 175.5 | 1.53× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,500.0 | 1.53× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,500.0 | 1.53× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,500.0 | 1.53× faster |
| Output reuse: square | 512 × 3, float64 | 460.0 | 300.0 | 1.53× faster |
| integer less equal | 1,024 elements, int64 | 489.4 | 319.1 | 1.53× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 14,200.0 | 9,250.0 | 1.54× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 16,710.0 | 10,880.0 | 1.54× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 650.0 | 1.54× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,000.0 | 2,600.0 | 1.54× faster |
| Output reuse: divmod | 8 × 3, float64 | 970.0 | 630.0 | 1.54× faster |
| Arguments: transpose axes | 8 × 3, float64 | 370.0 | 240.0 | 1.54× faster |
| imag | 1,024 elements | 377.0 | 244.5 | 1.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,750.0 | 1.54× faster |
| ones | 1,024 elements | 790.6 | 512.1 | 1.54× faster |
| trunc | 1,024 elements | 489.5 | 317.0 | 1.54× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,050.0 | 7,150.0 | 1.55× faster |
| round.decimals | 1,024 elements | 2,252.5 | 1,456.5 | 1.55× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,000.0 | 8,400.0 | 1.55× faster |
| 3D vector component-wise multiplication | pre-existing rows | 284.5 | 183.8 | 1.55× faster |
| 2D vector subtraction | pre-existing rows | 299.2 | 193.2 | 1.55× faster |
| 3D vector subtraction | pre-existing rows | 303.4 | 195.9 | 1.55× faster |
| multiply | 1,024 elements | 521.9 | 336.7 | 1.55× faster |
| fromiter | 3 elements | 423.5 | 272.5 | 1.55× faster |
| true divide | 3 elements | 272.9 | 175.2 | 1.56× faster |
| power | 1,024 elements | 6,872.9 | 4,408.9 | 1.56× faster |
| integer operator.greater | 1,024 elements, int64 | 484.0 | 310.4 | 1.56× faster |
| Arguments: bincount weights | 8 elements | 390.0 | 250.0 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 14,200.0 | 9,100.0 | 1.56× faster |
| integer operator.greater equal | 1,024 elements, int64 | 486.3 | 311.4 | 1.56× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,360.0 | 1,510.0 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,600.0 | 8,700.0 | 1.56× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 2,750.0 | 1.56× faster |
| array | 3 elements | 236.2 | 151.0 | 1.56× faster |
| pow | 1,024 elements | 6,862.3 | 4,382.4 | 1.57× faster |
| 3D vector addition | pre-existing rows | 288.5 | 184.0 | 1.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: exp | 8 × 3, float64 | 300.0 | 190.0 | 1.58× faster |
| 2D vector component-wise multiplication | pre-existing rows | 286.8 | 181.6 | 1.58× faster |
| empty like | 1,024 elements | 252.0 | 159.5 | 1.58× faster |
| fabs | 3 elements | 273.0 | 172.5 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| Output reuse: clip | 512 × 3, float64 | 2,330.0 | 1,470.0 | 1.59× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,650.0 | 8,600.0 | 1.59× faster |
| copysign | 3 elements | 290.5 | 183.0 | 1.59× faster |
| Array method: copy | 3 elements | 170.5 | 107.4 | 1.59× faster |
| arange | 1,024 elements | 505.3 | 318.2 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,200.0 | 8,300.0 | 1.59× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,700.0 | 8,600.0 | 1.59× faster |
| logical not | 1,024 elements | 698.2 | 437.5 | 1.60× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,250.0 | 8,300.0 | 1.60× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,950.0 | 8,100.0 | 1.60× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,400.0 | 1,500.0 | 1.60× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,500.0 | 1.60× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,500.0 | 1.60× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 750.0 | 1.60× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,300.0 | 8,300.0 | 1.60× faster |
| integer operator.equal | 1,024 elements, int64 | 528.7 | 329.9 | 1.60× faster |
| Arguments: take wrap | 8 × 3, float64 | 770.0 | 480.0 | 1.60× faster |
| square | 1,024 elements | 477.0 | 296.5 | 1.61× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 14,100.0 | 8,750.0 | 1.61× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| Array method: flatten | 3 elements | 173.0 | 106.9 | 1.62× faster |
| fmax | 3 elements | 304.5 | 187.5 | 1.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 650.0 | 400.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,600.0 | 1.62× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,400.0 | 6,400.0 | 1.62× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 400.0 | 1.62× faster |
| Output reuse: trunc | 8 × 3, float64 | 260.0 | 160.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,350.0 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,900.0 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,900.0 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,900.0 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,900.0 | 1.63× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 620.0 | 380.0 | 1.63× faster |
| Output reuse: log | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| Output reuse: log2 | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| Output reuse: take | 8 × 3, float64 | 1,110.0 | 680.0 | 1.63× faster |
| ndim | 3 elements | 159.5 | 97.5 | 1.64× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,600.0 | 2,200.0 | 1.64× faster |
| fmin | 3 elements | 302.5 | 184.5 | 1.64× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 250.0 | 1.64× faster |
| 2D vector addition | pre-existing rows | 297.5 | 181.1 | 1.64× faster |
| Output reuse: rint | 512 × 3, float64 | 460.0 | 280.0 | 1.64× faster |
| degrees | 3 elements | 241.7 | 147.1 | 1.64× faster |
| integer operator.less equal | 1,024 elements, int64 | 501.4 | 304.7 | 1.65× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,710.0 | 18,050.0 | 1.65× faster |
| empty like | 3 elements | 225.5 | 137.0 | 1.65× faster |
| Output reuse: radians | 8 × 3, float64 | 280.0 | 170.0 | 1.65× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 14,250.0 | 8,650.0 | 1.65× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,100.0 | 7,950.0 | 1.65× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,100.0 | 7,950.0 | 1.65× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,877.8 | 2,350.8 | 1.65× faster |
| Output reuse: expm1 | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 710.0 | 430.0 | 1.65× faster |
| Array method: reshape | 3 elements | 153.5 | 92.8 | 1.65× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,150.0 | 1,900.0 | 1.66× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 730.0 | 440.0 | 1.66× faster |
| sinh | 3 elements | 279.0 | 168.0 | 1.66× faster |
| bitwise xor | 1,024 elements | 502.6 | 302.1 | 1.66× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| sin out | 8 elements | 300.0 | 180.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| prod | 1,024 elements | 2,187.5 | 1,310.0 | 1.67× faster |
| ndim | 1,024 elements | 159.5 | 95.5 | 1.67× faster |
| Array method: copy | 1,024 elements | 366.5 | 219.2 | 1.67× faster |
| squeeze | 1 × 3 | 256.0 | 153.0 | 1.67× faster |
| isfinite | 1,024 elements | 454.0 | 271.0 | 1.68× faster |
| arcsinh | 3 elements | 282.5 | 168.5 | 1.68× faster |
| var | 3 elements | 4,896.5 | 2,920.5 | 1.68× faster |
| rint | 3 elements | 269.0 | 160.0 | 1.68× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,550.0 | 3,300.0 | 1.68× faster |
| bitwise and | 1,024 elements | 500.6 | 297.3 | 1.68× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 1,900.0 | 1.68× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,900.0 | 1.68× faster |
| integer equal | 3 elements, int64 | 269.4 | 159.8 | 1.69× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,600.0 | 1.69× faster |
| Array method: flatten | 1,024 elements | 373.5 | 221.2 | 1.69× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,300.0 | 6,100.0 | 1.69× faster |
| Output reuse: sinh | 8 × 3, float64 | 355.0 | 210.0 | 1.69× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 940.0 | 555.0 | 1.69× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 251.0 | 147.9 | 1.70× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 730.0 | 430.0 | 1.70× faster |
| integer floor divide | 3 elements, int64 | 271.0 | 159.6 | 1.70× faster |
| integer subtract | 1,024 elements, int64 | 496.0 | 292.0 | 1.70× faster |
| log1p | 3 elements | 282.0 | 166.0 | 1.70× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 850.0 | 500.0 | 1.70× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,400.0 | 6,700.0 | 1.70× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,350.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 2,050.0 | 1.71× faster |
| rint | 1,024 elements | 469.0 | 274.5 | 1.71× faster |
| Output reuse: maximum | 512 × 3, float64 | 940.0 | 550.0 | 1.71× faster |
| Output reuse: minimum | 512 × 3, float64 | 940.0 | 550.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,250.0 | 1,900.0 | 1.71× faster |
| arctan | 3 elements | 275.5 | 161.0 | 1.71× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,800.0 | 6,300.0 | 1.71× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 350.0 | 1.71× faster |
| Output reuse: arcsin | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| repeat | 1,024 elements | 1,674.0 | 975.5 | 1.72× faster |
| bitwise or | 1,024 elements | 509.2 | 296.2 | 1.72× faster |
| signbit | 1,024 elements | 429.0 | 249.5 | 1.72× faster |
| rad2deg | 3 elements | 240.2 | 139.4 | 1.72× faster |
| Output reuse: arctan | 8 × 3, float64 | 345.0 | 200.0 | 1.72× faster |
| Arguments: transpose axes | 512 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| integer remainder | 3 elements, int64 | 273.2 | 158.0 | 1.73× faster |
| Output reuse: divide | 512 × 3, float64 | 710.0 | 410.0 | 1.73× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 520.0 | 300.0 | 1.73× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 520.0 | 300.0 | 1.73× faster |
| Output reuse: amax | 512 × 3, float64 | 9,360.0 | 5,400.0 | 1.73× faster |
| Output reuse: log1p | 8 × 3, float64 | 365.0 | 210.0 | 1.74× faster |
| not equal | 1,024 elements | 618.4 | 355.7 | 1.74× faster |
| sqrt out | 512 elements | 470.0 | 270.0 | 1.74× faster |
| exp | 3 elements | 270.0 | 155.0 | 1.74× faster |
| flip | 3 elements | 348.0 | 199.5 | 1.74× faster |
| arcsin | 3 elements | 283.5 | 162.5 | 1.74× faster |
| expm1 | 3 elements | 275.0 | 157.5 | 1.75× faster |
| copysign | 1,024 elements | 747.0 | 427.5 | 1.75× faster |
| integer less | 3 elements, int64 | 292.9 | 167.5 | 1.75× faster |
| less equal | 3 elements | 274.9 | 157.1 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,170.0 | 1,240.0 | 1.75× faster |
| radians | 3 elements | 240.4 | 137.3 | 1.75× faster |
| integer pow | 3 elements, int64 | 263.3 | 150.3 | 1.75× faster |
| fmin.different | 3 elements | 273.5 | 156.0 | 1.75× faster |
| integer not equal | 3 elements, int64 | 266.9 | 152.1 | 1.75× faster |
| Arguments: searchsorted right | 512 elements | 685.0 | 390.0 | 1.76× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,400.0 | 1.76× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,975.0 | 18,160.0 | 1.76× faster |
| integer less equal | 3 elements, int64 | 282.3 | 160.3 | 1.76× faster |
| integer greater equal | 3 elements, int64 | 268.3 | 152.2 | 1.76× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 600.0 | 340.0 | 1.76× faster |
| var | 1,024 elements | 6,251.0 | 3,541.0 | 1.77× faster |
| left shift | 3 elements | 262.9 | 148.7 | 1.77× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 2,200.0 | 1.77× faster |
| logical xor | 3 elements | 265.8 | 149.9 | 1.77× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,400.0 | 5,300.0 | 1.77× faster |
| conjugate | 3 elements | 269.0 | 151.5 | 1.78× faster |
| integer mod | 3 elements, int64 | 267.3 | 150.5 | 1.78× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,960.0 | 8,980.0 | 1.78× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 800.0 | 450.0 | 1.78× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 800.0 | 450.0 | 1.78× faster |
| deg2rad | 3 elements | 244.7 | 137.6 | 1.78× faster |
| flip | 1,024 elements | 355.0 | 199.5 | 1.78× faster |
| sign | 1,024 elements | 973.8 | 547.0 | 1.78× faster |
| diagonal | 32 × 32 | 490.5 | 275.5 | 1.78× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,550.0 | 870.0 | 1.78× faster |
| Output reuse: tan | 512 × 3, float64 | 4,830.0 | 2,710.0 | 1.78× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| Output reuse: negative | 8 × 3, float64 | 250.0 | 140.0 | 1.79× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,910.0 | 7,210.0 | 1.79× faster |
| equal | 3 elements | 273.8 | 152.8 | 1.79× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 520.0 | 290.0 | 1.79× faster |
| not equal | 3 elements | 274.0 | 152.7 | 1.79× faster |
| log | 3 elements | 276.0 | 153.5 | 1.80× faster |
| atleast 1d | 1,024 elements | 241.0 | 134.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 500.0 | 1.80× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| integer greater | 3 elements, int64 | 274.5 | 152.5 | 1.80× faster |
| diagonal | 1 × 3 | 492.5 | 273.5 | 1.80× faster |
| atleast 1d | 3 elements | 240.5 | 133.5 | 1.80× faster |
| operator.xor | 1,024 elements | 512.0 | 283.8 | 1.80× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 516.8 | 286.4 | 1.80× faster |
| integer power | 3 elements, int64 | 270.4 | 149.8 | 1.81× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,390.0 | 770.0 | 1.81× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,550.0 | 1.81× faster |
| bitwise and | 3 elements | 267.7 | 148.1 | 1.81× faster |
| greater | 3 elements | 277.2 | 153.2 | 1.81× faster |
| full | 1,024 elements | 728.5 | 402.5 | 1.81× faster |
| bitwise xor | 3 elements | 267.0 | 147.4 | 1.81× faster |
| integer operator.subtract | 1,024 elements, int64 | 523.9 | 289.1 | 1.81× faster |
| less | 3 elements | 277.1 | 152.5 | 1.82× faster |
| log10 | 3 elements | 298.0 | 164.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,100.0 | 1,700.0 | 1.82× faster |
| imag | 3 elements | 238.0 | 130.5 | 1.82× faster |
| log2 | 3 elements | 275.5 | 151.0 | 1.82× faster |
| arctan2 | 3 elements | 286.3 | 156.9 | 1.82× faster |
| greater equal | 3 elements | 278.6 | 152.6 | 1.83× faster |
| Output reuse: floor divide | 8 × 3, float64 | 630.0 | 345.0 | 1.83× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,700.0 | 5,300.0 | 1.83× faster |
| integer multiply | 3 elements, int64 | 264.2 | 144.3 | 1.83× faster |
| logical or | 3 elements | 273.9 | 149.5 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 550.0 | 300.0 | 1.83× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 550.0 | 300.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 3,000.0 | 1.83× faster |
| operator.divmod | 3 elements | 612.9 | 334.3 | 1.83× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 890.0 | 485.0 | 1.84× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 12,300.0 | 6,700.0 | 1.84× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,270.0 | 17,020.0 | 1.84× faster |
| Array method: astype | 3 elements | 222.5 | 121.1 | 1.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,250.0 | 1.84× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,895.0 | 7,540.0 | 1.84× faster |
| integer subtract | 3 elements, int64 | 266.7 | 144.5 | 1.85× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,800.0 | 5,300.0 | 1.85× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 2,000.0 | 1.85× faster |
| ceil | 3 elements | 253.0 | 136.7 | 1.85× faster |
| size | 3 elements | 188.0 | 101.5 | 1.85× faster |
| 3D vector component-wise division | pre-existing rows | 288.9 | 155.6 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,400.0 | 1.86× faster |
| integer add | 3 elements, int64 | 270.6 | 145.7 | 1.86× faster |
| Array protocol: unpickle | 3 int64 elements | 2,050.3 | 1,103.5 | 1.86× faster |
| bitwise or | 3 elements | 278.5 | 149.7 | 1.86× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,350.0 | 6,100.0 | 1.86× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,640.0 | 880.0 | 1.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,100.0 | 2,200.0 | 1.86× faster |
| Output reuse: greater | 512 × 3, float64 | 820.0 | 440.0 | 1.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,500.0 | 2,950.0 | 1.86× faster |
| bincount | 3 elements | 297.5 | 159.5 | 1.87× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,600.0 | 3,000.0 | 1.87× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 533.7 | 285.7 | 1.87× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,400.0 | 6,100.0 | 1.87× faster |
| size | 1,024 elements | 189.0 | 101.0 | 1.87× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,800.0 | 6,300.0 | 1.87× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 750.0 | 400.0 | 1.88× faster |
| full like | 1,024 elements | 871.5 | 464.5 | 1.88× faster |
| unique: return index | 512 elements | 13,350.0 | 7,115.0 | 1.88× faster |
| copy | 1,024 elements | 550.0 | 293.0 | 1.88× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,700.0 | 1.88× faster |
| Output reuse: less equal | 512 × 3, float64 | 810.0 | 430.0 | 1.88× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,450.0 | 1,300.0 | 1.88× faster |
| right shift | 3 elements | 281.2 | 149.0 | 1.89× faster |
| 2D vector component-wise division | pre-existing rows | 290.0 | 153.5 | 1.89× faster |
| isfinite | 3 elements | 273.0 | 144.5 | 1.89× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,650.0 | 1,400.0 | 1.89× faster |
| Output reuse: log10 | 8 × 3, float64 | 360.0 | 190.0 | 1.89× faster |
| isnan | 3 elements | 273.0 | 144.0 | 1.90× faster |
| signbit | 3 elements | 274.0 | 144.5 | 1.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,500.0 | 2,900.0 | 1.90× faster |
| less | 1,024 elements | 617.4 | 324.5 | 1.90× faster |
| divmod | 1,024 elements | 7,962.7 | 4,179.0 | 1.91× faster |
| integer multiply | 1,024 elements, int64 | 800.3 | 420.0 | 1.91× faster |
| Output reuse: equal | 512 × 3, float64 | 810.0 | 425.0 | 1.91× faster |
| greater equal | 1,024 elements | 619.1 | 323.3 | 1.91× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,490.0 | 4,430.0 | 1.92× faster |
| integer divmod | 3 elements, int64 | 627.8 | 326.7 | 1.92× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| sqrt out | 8 elements | 250.0 | 130.0 | 1.92× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: ceil | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,350.0 | 1.93× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,560.0 | 810.0 | 1.93× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,600.0 | 5,500.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,800.0 | 5,600.0 | 1.93× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| Output reuse: sign | 8 × 3, float64 | 270.0 | 140.0 | 1.93× faster |
| Output reuse: greater equal | 512 × 3, float64 | 810.0 | 420.0 | 1.93× faster |
| integer operator.power | 1,024 elements, int64 | 1,342.1 | 695.6 | 1.93× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,500.0 | 1.93× faster |
| Output reuse: power | 512 × 3, float64 | 10,170.0 | 5,260.0 | 1.93× faster |
| isinf | 3 elements | 277.5 | 143.5 | 1.93× faster |
| split | 1,024 elements | 4,506.5 | 2,329.5 | 1.93× faster |
| integer operator.equal | 3 elements, int64 | 292.7 | 151.2 | 1.94× faster |
| Output reuse: amin | 512 × 3, float64 | 9,355.0 | 4,830.0 | 1.94× faster |
| Output reuse: cos | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,650.0 | 1.94× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 330.0 | 170.0 | 1.94× faster |
| greater | 1,024 elements | 622.9 | 320.6 | 1.94× faster |
| integer positive | 1,024 elements, int64 | 450.4 | 231.7 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 2,000.0 | 1.95× faster |
| isscalar | 1,024 elements | 441.0 | 226.0 | 1.95× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 410.0 | 210.0 | 1.95× faster |
| Output reuse: not equal | 512 × 3, float64 | 820.0 | 420.0 | 1.95× faster |
| Output reuse: less | 512 × 3, float64 | 820.0 | 420.0 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,200.0 | 2,150.0 | 1.95× faster |
| floor | 3 elements | 247.7 | 126.7 | 1.96× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,350.0 | 690.0 | 1.96× faster |
| Output reuse: negative | 512 × 3, float64 | 490.0 | 250.0 | 1.96× faster |
| Output reuse: right shift | 8 × 3, int64 | 510.0 | 260.0 | 1.96× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,350.0 | 1.96× faster |
| integer pow | 1,024 elements, int64 | 1,334.3 | 679.4 | 1.96× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,750.0 | 1,400.0 | 1.96× faster |
| integer power | 1,024 elements, int64 | 1,330.8 | 676.8 | 1.97× faster |
| logical and | 3 elements | 277.2 | 140.8 | 1.97× faster |
| hypot | 3 elements | 270.0 | 137.1 | 1.97× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,645.0 | 16,060.0 | 1.97× faster |
| less equal | 1,024 elements | 628.2 | 318.2 | 1.97× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 35,575.0 | 17,995.0 | 1.98× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,300.0 | 5,200.0 | 1.98× faster |
| iscomplexobj | 1,024 elements | 203.5 | 102.5 | 1.99× faster |
| nanmax | 1,024 elements, finite/NaN | 1,891.0 | 951.5 | 1.99× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,550.0 | 2,780.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 400.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 700.0 | 350.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 4,200.0 | 2.00× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,120.0 | 560.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 900.0 | 450.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 450.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 400.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 400.0 | 200.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 400.0 | 200.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 400.0 | 200.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 400.0 | 200.0 | 2.00× faster |
| in-place floor divide | 3 elements | 600.0 | 300.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 800.0 | 400.0 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: sqrt | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: tan | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 170.0 | 2.00× faster |
| Output reuse: floor | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: isnan | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: isinf | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: isfinite | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: conjugate | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: abs | 512 × 3, float64 | 500.0 | 250.0 | 2.00× faster |
| operator.floordiv | 3 elements | 287.4 | 143.4 | 2.00× faster |
| floor divide | 1,024 elements | 7,540.6 | 3,760.0 | 2.01× faster |
| logical and | 1,024 elements | 1,098.3 | 546.7 | 2.01× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,640.0 | 1,810.0 | 2.01× faster |
| isscalar | 3 elements | 442.5 | 219.5 | 2.02× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,650.0 | 2,800.0 | 2.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 4,100.0 | 2.02× faster |
| sin | 3 elements | 259.1 | 127.9 | 2.03× faster |
| equal | 1,024 elements | 666.5 | 328.8 | 2.03× faster |
| tan | 3 elements | 245.6 | 121.0 | 2.03× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,900.0 | 2,900.0 | 2.03× faster |
| operator.right shift | 3 elements | 283.1 | 138.9 | 2.04× faster |
| Output reuse: abs | 8 × 3, float64 | 265.0 | 130.0 | 2.04× faster |
| ones like | 1,024 elements | 1,016.5 | 498.5 | 2.04× faster |
| Output reuse: left shift | 8 × 3, int64 | 510.0 | 250.0 | 2.04× faster |
| bitwise not | 3 elements | 244.6 | 119.8 | 2.04× faster |
| Output reuse: exp | 512 × 3, float64 | 3,250.0 | 1,590.0 | 2.04× faster |
| nanmin | 1,024 elements, finite/NaN | 2,000.0 | 977.5 | 2.05× faster |
| copy | 3 elements | 349.0 | 170.5 | 2.05× faster |
| Array method: min | 1,024 elements | 543.9 | 265.7 | 2.05× faster |
| Array protocol: pickle | 3 int64 elements | 3,149.4 | 1,538.2 | 2.05× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,050.0 | 1,000.0 | 2.05× faster |
| arccos | 3 elements | 253.4 | 123.6 | 2.05× faster |
| cos | 3 elements | 244.8 | 119.3 | 2.05× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,830.0 | 6,250.0 | 2.05× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 35,175.0 | 17,130.0 | 2.05× faster |
| logical not | 3 elements | 256.7 | 125.0 | 2.05× faster |
| real | 1,024 elements | 171.5 | 83.5 | 2.05× faster |
| iscomplexobj | 3 elements | 209.5 | 102.0 | 2.05× faster |
| real | 3 elements | 170.5 | 83.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,600.0 | 2.06× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 330.0 | 160.0 | 2.06× faster |
| Output reuse: copysign | 512 × 3, float64 | 990.0 | 480.0 | 2.06× faster |
| integer operator.less equal | 3 elements, int64 | 293.1 | 142.1 | 2.06× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,200.0 | 3,000.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,900.0 | 1,400.0 | 2.07× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 850.0 | 410.0 | 2.07× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,600.0 | 2,700.0 | 2.07× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 2,700.0 | 2.07× faster |
| around.decimals | 3 elements | 1,502.0 | 724.0 | 2.07× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| Output reuse: invert | 8 × 3, int64 | 270.0 | 130.0 | 2.08× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,270.0 | 3,980.0 | 2.08× faster |
| operator.xor | 3 elements | 283.9 | 136.6 | 2.08× faster |
| integer absolute | 3 elements, int64 | 246.6 | 118.5 | 2.08× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 4,800.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| unique | 1,024 elements | 13,199.0 | 6,326.5 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,400.0 | 2.09× faster |
| integer operator.bitwise and | 3 elements, int64 | 289.6 | 138.3 | 2.09× faster |
| integer operator.power | 3 elements, int64 | 281.3 | 134.3 | 2.09× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 3,100.0 | 2.10× faster |
| Output reuse: fmin | 512 × 3, float64 | 850.0 | 405.0 | 2.10× faster |
| integer operator.greater | 3 elements, int64 | 291.2 | 138.6 | 2.10× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,410.0 | 1,620.0 | 2.10× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,600.0 | 5,500.0 | 2.11× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,800.0 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,350.0 | 4,900.0 | 2.11× faster |
| atleast 2d | 3 elements | 409.0 | 193.5 | 2.11× faster |
| indices | 32 × 32 | 2,469.5 | 1,167.0 | 2.12× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,445.0 | 2,100.0 | 2.12× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,770.0 | 10,285.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,700.0 | 2.12× faster |
| invert | 3 elements | 242.1 | 114.2 | 2.12× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 700.0 | 330.0 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 800.0 | 2.12× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 850.0 | 400.0 | 2.12× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,800.0 | 3,200.0 | 2.12× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 850.0 | 400.0 | 2.12× faster |
| integer negative | 3 elements, int64 | 242.1 | 113.9 | 2.13× faster |
| unravel index | 3 elements | 551.0 | 259.0 | 2.13× faster |
| operator.left shift | 3 elements | 294.2 | 138.2 | 2.13× faster |
| where(condition): 1d | 512 elements | 1,215.0 | 570.0 | 2.13× faster |
| arange | 3 elements | 313.1 | 146.8 | 2.13× faster |
| integer operator.bitwise or | 3 elements, int64 | 297.8 | 139.4 | 2.14× faster |
| Output reuse: concatenate | 8 × 3, float64 | 620.0 | 290.0 | 2.14× faster |
| bitwise invert | 3 elements | 243.4 | 113.8 | 2.14× faster |
| atleast 2d | 1,024 elements | 414.0 | 193.5 | 2.14× faster |
| minimum | 3 elements | 277.1 | 129.4 | 2.14× faster |
| integer operator.remainder | 3 elements, int64 | 289.6 | 135.2 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,210.0 | 2,430.0 | 2.14× faster |
| integer operator.less | 3 elements, int64 | 295.1 | 137.6 | 2.14× faster |
| exp | 1,024 elements | 2,338.5 | 1,090.0 | 2.15× faster |
| integer positive | 3 elements, int64 | 246.8 | 114.9 | 2.15× faster |
| maximum | 3 elements | 277.1 | 129.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| Output reuse: fabs | 8 × 3, float64 | 280.0 | 130.0 | 2.15× faster |
| integer abs | 3 elements, int64 | 242.9 | 112.7 | 2.16× faster |
| tan | 1,024 elements | 3,787.0 | 1,756.6 | 2.16× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 11,000.0 | 5,100.0 | 2.16× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,100.0 | 510.0 | 2.16× faster |
| integer operator.greater equal | 3 elements, int64 | 297.5 | 137.9 | 2.16× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 3,800.0 | 2.16× faster |
| eye | 32 × 32 | 1,052.5 | 487.5 | 2.16× faster |
| squeeze | 1 × 16 × 64 | 258.0 | 119.5 | 2.16× faster |
| positive | 3 elements | 248.5 | 114.8 | 2.16× faster |
| expm1 | 1,024 elements | 3,050.0 | 1,408.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 650.0 | 300.0 | 2.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,950.0 | 900.0 | 2.17× faster |
| integer operator.subtract | 3 elements, int64 | 280.4 | 129.4 | 2.17× faster |
| sign | 3 elements | 247.8 | 114.3 | 2.17× faster |
| integer operator.multiply | 1,024 elements, int64 | 858.9 | 395.6 | 2.17× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,500.0 | 3,900.0 | 2.18× faster |
| Output reuse: fmax | 512 × 3, float64 | 850.0 | 390.0 | 2.18× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,200.0 | 550.0 | 2.18× faster |
| integer operator.not equal | 3 elements, int64 | 299.6 | 137.2 | 2.18× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 800.0 | 2.19× faster |
| integer minimum | 3 elements, int64 | 264.4 | 120.8 | 2.19× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 2,100.0 | 2.19× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,550.0 | 5,720.0 | 2.19× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,010.0 | 460.0 | 2.20× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,120.0 | 510.0 | 2.20× faster |
| linspace: dtype=float64 | 512 samples | 3,780.0 | 1,720.0 | 2.20× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,400.0 | 2,000.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| Output reuse: sin | 8 × 3, float64 | 330.0 | 150.0 | 2.20× faster |
| Output reuse: add | 512 × 3, float64 | 660.0 | 300.0 | 2.20× faster |
| integer operator.add | 3 elements, int64 | 285.6 | 129.8 | 2.20× faster |
| Arguments: index range | 512 × 3, float64 | 17,300.0 | 7,860.0 | 2.20× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 860.0 | 390.0 | 2.21× faster |
| normalize | 1,024 elements | 2,072.4 | 939.7 | 2.21× faster |
| integer maximum | 3 elements, int64 | 265.9 | 120.5 | 2.21× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,450.0 | 2.21× faster |
| integer operator.positive | 1,024 elements, int64 | 489.7 | 221.8 | 2.21× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,270.0 | 1,480.0 | 2.21× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,590.0 | 1,170.0 | 2.21× faster |
| Arguments: unique options | 512 elements | 22,205.0 | 10,030.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,000.0 | 450.0 | 2.22× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,000.0 | 450.0 | 2.22× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,000.0 | 450.0 | 2.22× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 2,200.0 | 2.23× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| arctan | 1,024 elements | 3,628.5 | 1,626.5 | 2.23× faster |
| Output reuse: round | 8 × 3, float64 | 670.0 | 300.0 | 2.23× faster |
| Arguments: interp period | 512 elements | 11,220.0 | 5,020.0 | 2.24× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,140.0 | 510.0 | 2.24× faster |
| unravel index | 1,024 elements | 1,952.5 | 872.5 | 2.24× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,395.0 | 1,070.0 | 2.24× faster |
| integer operator.multiply | 3 elements, int64 | 287.0 | 128.2 | 2.24× faster |
| column stack | 1,024 elements | 2,429.0 | 1,082.5 | 2.24× faster |
| shape | 3 elements | 177.5 | 79.0 | 2.25× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,300.0 | 6,800.0 | 2.25× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| sqrt | 3 elements | 237.6 | 105.5 | 2.25× faster |
| Array method: max | 1,024 elements | 540.5 | 239.5 | 2.26× faster |
| shape | 1,024 elements | 178.5 | 79.0 | 2.26× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 750.0 | 2.27× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,500.0 | 2.27× faster |
| cos | 1,024 elements | 2,868.6 | 1,265.4 | 2.27× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,900.0 | 2,600.0 | 2.27× faster |
| abs | 3 elements | 247.5 | 108.8 | 2.27× faster |
| Output reuse: multiply | 512 × 3, float64 | 660.0 | 290.0 | 2.28× faster |
| Output reuse: add | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 2,150.0 | 2.28× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.0 | 6,700.0 | 2.28× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 700.0 | 2.29× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 350.0 | 2.29× faster |
| linalg.norm | 1,024 elements | 1,266.5 | 553.6 | 2.29× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,040.0 | 890.0 | 2.29× faster |
| array split | 1,024 elements | 4,415.5 | 1,925.0 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 5,400.0 | 2.30× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,850.0 | 6,900.0 | 2.30× faster |
| where | 1,024 elements | 1,159.5 | 502.5 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| Output reuse: power | 8 × 3, float64 | 600.0 | 260.0 | 2.31× faster |
| Output reuse: subtract | 512 × 3, float64 | 670.0 | 290.0 | 2.31× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,850.0 | 800.0 | 2.31× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,800.0 | 2.31× faster |
| Output reuse: fmax | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| absolute | 3 elements | 252.4 | 108.9 | 2.32× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,500.0 | 2,800.0 | 2.32× faster |
| negative | 3 elements | 246.8 | 106.1 | 2.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,050.0 | 450.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,190.0 | 2,650.0 | 2.34× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,050.0 | 1,300.0 | 2.35× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,050.0 | 1,300.0 | 2.35× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 4,900.0 | 2.35× faster |
| result type | 3 elements | 160.6 | 68.4 | 2.35× faster |
| Output reuse: divide | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,650.0 | 700.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| where(condition): 2d | 512 × 2 | 4,300.0 | 1,820.0 | 2.36× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,600.0 | 6,600.0 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,600.0 | 1,100.0 | 2.36× faster |
| Arguments: tobytes order | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 16,550.0 | 7,000.0 | 2.36× faster |
| vstack | 1,024 elements | 1,915.5 | 810.0 | 2.36× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,550.0 | 1,500.0 | 2.37× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 321.0 | 135.5 | 2.37× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,350.0 | 2.37× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,350.0 | 2.37× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,600.0 | 7,000.0 | 2.37× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,550.0 | 5,270.0 | 2.38× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,300.0 | 6,400.0 | 2.39× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 5,100.0 | 2.39× faster |
| iscomplex | 1,024 elements | 530.5 | 221.5 | 2.40× faster |
| round.decimals | 3 elements | 1,885.0 | 786.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| nonzero | 3 elements | 402.5 | 167.5 | 2.40× faster |
| result type | 1,024 elements | 160.1 | 66.6 | 2.40× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 16,600.0 | 6,900.0 | 2.41× faster |
| Output reuse: cos | 512 × 3, float64 | 4,410.0 | 1,830.0 | 2.41× faster |
| transpose | 1 × 3 | 290.5 | 120.5 | 2.41× faster |
| Output reuse: subtract | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| arcsin | 1,024 elements | 4,261.0 | 1,763.5 | 2.42× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 16,700.0 | 6,900.0 | 2.42× faster |
| arccos | 1,024 elements | 4,373.8 | 1,803.6 | 2.43× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 850.0 | 350.0 | 2.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 850.0 | 350.0 | 2.43× faster |
| integer operator.positive | 3 elements, int64 | 263.4 | 108.2 | 2.43× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,800.0 | 6,900.0 | 2.43× faster |
| 2D vector absolute value | pre-existing rows | 262.8 | 107.9 | 2.44× faster |
| linspace: retstep=True | 512 samples | 3,510.0 | 1,440.0 | 2.44× faster |
| transpose | 16 × 64 | 295.5 | 121.0 | 2.44× faster |
| mod | 1,024 elements | 7,559.4 | 3,095.0 | 2.44× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: fmin | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| logical xor | 1,024 elements | 947.5 | 387.6 | 2.44× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,900.0 | 6,500.0 | 2.45× faster |
| logical or | 1,024 elements | 1,041.5 | 425.4 | 2.45× faster |
| diag | 32 elements | 1,061.5 | 433.5 | 2.45× faster |
| Array method: all | 1,024 elements | 1,194.9 | 486.9 | 2.45× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| eye | 2 × 2 | 748.0 | 304.5 | 2.46× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,500.0 | 6,300.0 | 2.46× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| array equiv | 1,024 elements | 1,583.5 | 642.0 | 2.47× faster |
| integer operator.negative | 3 elements, int64 | 263.1 | 106.6 | 2.47× faster |
| count nonzero | 3 elements | 234.5 | 95.0 | 2.47× faster |
| Output reuse: multiply | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| 3D vector absolute value | pre-existing rows | 268.8 | 108.7 | 2.47× faster |
| bool | scalar 3 | 193.0 | 78.0 | 2.47× faster |
| Output reuse: sum | 512 × 3, float64 | 4,160.0 | 1,680.0 | 2.48× faster |
| array split | 3 elements | 3,790.0 | 1,527.5 | 2.48× faster |
| linspace: dtype=bool | 512 samples | 4,295.0 | 1,720.0 | 2.50× faster |
| take | 1,024 elements | 2,507.5 | 1,003.5 | 2.50× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,250.0 | 900.0 | 2.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 700.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,300.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,300.0 | 2.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,400.0 | 960.0 | 2.50× faster |
| Output reuse: hypot | 8 × 3, float64 | 500.0 | 200.0 | 2.50× faster |
| integer operator.invert | 3 elements, int64 | 266.2 | 106.0 | 2.51× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,600.0 | 6,200.0 | 2.52× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,600.0 | 6,200.0 | 2.52× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,600.0 | 6,200.0 | 2.52× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,550.0 | 2,600.0 | 2.52× faster |
| Output reuse: remainder | 8 × 3, float64 | 630.0 | 250.0 | 2.52× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 960.0 | 380.0 | 2.53× faster |
| frombuffer.offset | 1,024 elements | 332.0 | 131.0 | 2.53× faster |
| bool | scalar 1,024 | 194.0 | 76.5 | 2.54× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,400.0 | 3,700.0 | 2.54× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,120.0 | 440.0 | 2.55× faster |
| isclose | 1,024 elements | 11,103.0 | 4,348.5 | 2.55× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,610.0 | 2,980.0 | 2.55× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,180.0 | 2,810.0 | 2.56× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 3,600.0 | 2.56× faster |
| 2D vector unary plus | pre-existing rows | 276.0 | 107.8 | 2.56× faster |
| split | 3 elements | 4,120.5 | 1,606.5 | 2.56× faster |
| linspace: dtype=int64 | 512 samples | 4,640.0 | 1,805.0 | 2.57× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 350.0 | 2.57× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,440.0 | 560.0 | 2.57× faster |
| divmod | 3 elements | 603.5 | 233.8 | 2.58× faster |
| Array method: astype | 1,024 elements | 655.0 | 253.2 | 2.59× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,600.0 | 6,400.0 | 2.59× faster |
| iscomplex | 3 elements | 483.0 | 186.0 | 2.60× faster |
| stack | 1,024 elements | 2,115.5 | 812.2 | 2.60× faster |
| integer operator.absolute | 3 elements, int64 | 270.7 | 103.8 | 2.61× faster |
| Array protocol: reversed | 1,024 int64 elements | 20,103.5 | 7,708.2 | 2.61× faster |
| conjugate | 1,024 elements | 705.5 | 269.5 | 2.62× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,050.0 | 400.0 | 2.62× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,300.0 | 495.0 | 2.63× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 950.0 | 2.63× faster |
| identity | 32 × 32 | 1,379.0 | 522.5 | 2.64× faster |
| integer true divide | 1,024 elements, int64 | 1,782.5 | 672.6 | 2.65× faster |
| diag | 3 elements | 822.5 | 310.0 | 2.65× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,450.0 | 1,300.0 | 2.65× faster |
| frombuffer.offset | 3 elements | 349.5 | 131.5 | 2.66× faster |
| random.rand | 3 elements | 444.0 | 167.0 | 2.66× faster |
| Output reuse: vecdot | 8 × 3, float64 | 745.0 | 280.0 | 2.66× faster |
| sinh | 1,024 elements | 4,960.5 | 1,863.0 | 2.66× faster |
| variable-count repeat | 8 elements, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 750.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 750.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 900.0 | 2.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 900.0 | 2.67× faster |
| in-place bitwise and | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| in-place bitwise or | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| 3D vector negation | pre-existing rows | 265.8 | 99.6 | 2.67× faster |
| Array protocol: iter | 1,024 int64 elements | 20,409.5 | 7,639.0 | 2.67× faster |
| remainder | 1,024 elements | 8,477.8 | 3,165.8 | 2.68× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 5,600.0 | 2.68× faster |
| integer divide | 1,024 elements, int64 | 1,890.4 | 705.2 | 2.68× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,100.0 | 410.0 | 2.68× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 5,500.0 | 2.69× faster |
| log | 1,024 elements | 3,167.5 | 1,174.5 | 2.70× faster |
| array equiv | 3 elements | 1,114.5 | 412.5 | 2.70× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,500.0 | 2.72× faster |
| array equal | 1,024 elements | 1,408.5 | 517.5 | 2.72× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,900.0 | 1,800.0 | 2.72× faster |
| Arguments: tobytes order | 512 × 3, float64 | 980.0 | 360.0 | 2.72× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 562.3 | 206.5 | 2.72× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,805.0 | 1,030.0 | 2.72× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,000.0 | 3,300.0 | 2.73× faster |
| 2D vector negation | pre-existing rows | 269.8 | 98.9 | 2.73× faster |
| Output reuse: var | 512 × 3, float64 | 13,510.0 | 4,940.0 | 2.73× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 561.1 | 204.7 | 2.74× faster |
| 3D vector unary plus | pre-existing rows | 295.0 | 107.4 | 2.75× faster |
| Array method: max | 3 elements | 415.5 | 151.1 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| fliplr | 3 elements | 282.0 | 102.5 | 2.75× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,802.5 | 653.2 | 2.76× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,500.0 | 1,630.0 | 2.76× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,630.0 | 590.0 | 2.76× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 466.8 | 168.9 | 2.76× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,400.0 | 3,400.0 | 2.76× faster |
| squared distance | 1,024 elements | 1,446.6 | 522.7 | 2.77× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,800.0 | 650.0 | 2.77× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,300.0 | 2.77× faster |
| reshape | 1,024 elements | 464.0 | 167.5 | 2.77× faster |
| Output reuse: sin | 512 × 3, float64 | 4,800.0 | 1,730.0 | 2.77× faster |
| Array method: prod | 3 elements | 492.5 | 177.5 | 2.77× faster |
| Output reuse: log | 512 × 3, float64 | 4,530.0 | 1,630.0 | 2.78× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,850.0 | 2.78× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 640.0 | 230.0 | 2.78× faster |
| rollaxis | 16 × 64 | 541.5 | 194.5 | 2.78× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,390.0 | 4,090.0 | 2.78× faster |
| isneginf | 1,024 elements | 1,401.0 | 503.0 | 2.79× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,150.0 | 4,000.0 | 2.79× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,300.0 | 2.79× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,300.0 | 2.79× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,700.0 | 2,400.0 | 2.79× faster |
| sort | 3 elements, non-monotonic | 624.5 | 223.5 | 2.79× faster |
| positive | 1,024 elements | 669.7 | 239.5 | 2.80× faster |
| 3D vector addition | indexed row, tuple as right operand | 578.0 | 206.7 | 2.80× faster |
| Array method: min | 3 elements | 419.3 | 149.9 | 2.80× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 500.0 | 2.80× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 3,950.0 | 2.81× faster |
| fliplr | 1,024 elements | 287.5 | 102.0 | 2.82× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,700.0 | 2.82× faster |
| array equal | 3 elements | 970.0 | 343.5 | 2.82× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,090.0 | 2,510.0 | 2.82× faster |
| log2 | 1,024 elements | 3,150.5 | 1,115.0 | 2.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 850.0 | 300.0 | 2.83× faster |
| Arguments: index range | 8 × 3, float64 | 1,390.0 | 490.0 | 2.84× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 880.0 | 310.0 | 2.84× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,200.0 | 5,000.0 | 2.84× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 3,800.0 | 2.84× faster |
| allclose | 1,024 elements | 12,301.0 | 4,316.0 | 2.85× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,850.0 | 2,400.0 | 2.85× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,300.0 | 5,000.0 | 2.86× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,030.0 | 360.0 | 2.86× faster |
| 2D vector addition | indexed row, tuple as right operand | 556.4 | 194.4 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,200.0 | 2.86× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 556.1 | 194.1 | 2.87× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,150.0 | 400.0 | 2.88× faster |
| vstack | 3 elements | 1,389.5 | 483.0 | 2.88× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 1,250.0 | 2.88× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,200.0 | 2,500.0 | 2.88× faster |
| column stack | 3 elements | 1,354.0 | 470.0 | 2.88× faster |
| Arguments: reshape copy | 8 × 3, float64 | 750.0 | 260.0 | 2.88× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,680.0 | 1,620.0 | 2.89× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 563.2 | 194.6 | 2.89× faster |
| log1p | 1,024 elements | 4,896.0 | 1,689.0 | 2.90× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,598.5 | 3,993.0 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,200.0 | 2.91× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 278.0 | 95.5 | 2.91× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,660.0 | 570.0 | 2.91× faster |
| int64 | scalar 1,024 | 217.0 | 74.5 | 2.91× faster |
| Output reuse: clip | 8 × 3, float64 | 1,370.0 | 470.0 | 2.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,200.0 | 2.92× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 612.5 | 209.6 | 2.92× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 750.0 | 2.93× faster |
| Output reuse: copysign | 8 × 3, float64 | 440.0 | 150.0 | 2.93× faster |
| Output reuse: less | 8 × 3, float64 | 440.0 | 150.0 | 2.93× faster |
| Arguments: ones like shape | 8 × 3, float64 | 910.0 | 310.0 | 2.94× faster |
| Arguments: full like shape | 8 × 3, float64 | 910.0 | 310.0 | 2.94× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 1,600.0 | 2.94× faster |
| intp | scalar 3 | 220.5 | 75.0 | 2.94× faster |
| intp | scalar 1,024 | 221.0 | 75.0 | 2.95× faster |
| linspace: endpoint=False | 512 samples | 3,260.0 | 1,105.0 | 2.95× faster |
| outer | 1,024 elements | 7,352.5 | 2,491.5 | 2.95× faster |
| clip | 1,024 elements | 2,024.7 | 686.0 | 2.95× faster |
| hstack | 1,024 elements | 1,635.2 | 552.9 | 2.96× faster |
| Array method: sum | 1,024 elements | 624.7 | 210.9 | 2.96× faster |
| diff | 1,024 elements | 1,717.5 | 579.0 | 2.97× faster |
| Arguments: astype dtype | 512 × 3, float64 | 920.0 | 310.0 | 2.97× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 585.1 | 196.9 | 2.97× faster |
| 3D vector addition | indexed row, tuple as left operand | 584.5 | 196.6 | 2.97× faster |
| Output reuse: std | 512 × 3, float64 | 14,130.0 | 4,750.0 | 2.97× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,850.0 | 2,300.0 | 2.98× faster |
| arctan2 | 1,024 elements | 9,154.1 | 3,063.1 | 2.99× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 567.9 | 189.9 | 2.99× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,380.0 | 795.0 | 2.99× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 585.7 | 195.5 | 3.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 500.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 500.0 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,200.0 | 400.0 | 3.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place mod | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place power | 3 elements | 300.0 | 100.0 | 3.00× faster |
| in-place power | 1,024 elements | 900.0 | 300.0 | 3.00× faster |
| in-place bitwise and | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place bitwise or | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place left shift | 3 elements | 600.0 | 200.0 | 3.00× faster |
| Arguments: searchsorted right | 8 elements | 690.0 | 230.0 | 3.00× faster |
| Output reuse: minimum | 8 × 3, float64 | 450.0 | 150.0 | 3.00× faster |
| matmul | 1,024 elements | 980.8 | 326.8 | 3.00× faster |
| random.rand | 1,024 elements | 4,066.5 | 1,352.0 | 3.01× faster |
| reshape | 3 elements | 461.5 | 153.0 | 3.02× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,415.0 | 800.0 | 3.02× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 559.7 | 185.4 | 3.02× faster |
| Arguments: take clip | 512 × 3, float64 | 3,730.0 | 1,230.0 | 3.03× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,095.0 | 1,350.0 | 3.03× faster |
| Array method: any | 3 elements | 779.0 | 256.5 | 3.04× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,700.0 | 2,200.0 | 3.05× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 577.5 | 189.6 | 3.05× faster |
| 2D vector subtraction | existing row, tuple as left operand | 474.8 | 155.8 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,650.0 | 2,500.0 | 3.06× faster |
| 2D vector addition | indexed row, tuple as left operand | 588.4 | 192.2 | 3.06× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 579.0 | 189.1 | 3.06× faster |
| Output reuse: maximum | 8 × 3, float64 | 460.0 | 150.0 | 3.07× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,900.0 | 4,530.0 | 3.07× faster |
| Arguments: var correction | 512 × 3, float64 | 13,825.0 | 4,505.0 | 3.07× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,450.0 | 2,100.0 | 3.07× faster |
| 2D vector addition | existing row, tuple as right operand | 477.7 | 155.5 | 3.07× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,370.0 | 770.0 | 3.08× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,080.0 | 350.0 | 3.09× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 489.4 | 158.5 | 3.09× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,400.0 | 1,100.0 | 3.09× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,700.0 | 550.0 | 3.09× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,100.0 | 3.10× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 450.0 | 3.11× faster |
| Output reuse: conjugate | 512 × 3, float64 | 810.0 | 260.0 | 3.12× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 780.0 | 250.0 | 3.12× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 1,950.0 | 3.13× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 623.3 | 199.0 | 3.13× faster |
| int64 | scalar 3 | 234.0 | 74.5 | 3.14× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,600.0 | 2,100.0 | 3.14× faster |
| Output reuse: equal | 8 × 3, float64 | 440.0 | 140.0 | 3.14× faster |
| Output reuse: greater | 8 × 3, float64 | 440.0 | 140.0 | 3.14× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,920.0 | 610.0 | 3.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,300.0 | 3.15× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,940.0 | 615.0 | 3.15× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,925.0 | 610.0 | 3.16× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 471.9 | 149.2 | 3.16× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,650.0 | 2,100.0 | 3.17× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,780.0 | 560.0 | 3.18× faster |
| Output reuse: not equal | 8 × 3, float64 | 445.0 | 140.0 | 3.18× faster |
| operator.matmul | 1,024 elements | 922.5 | 290.0 | 3.18× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,100.0 | 3.18× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,010.0 | 1,260.0 | 3.18× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,050.0 | 1,900.0 | 3.18× faster |
| trace | 32 × 32 | 747.5 | 234.5 | 3.19× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,350.0 | 2,300.0 | 3.20× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 500.0 | 3.20× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 500.0 | 3.20× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 500.0 | 3.20× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 500.0 | 3.20× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 500.0 | 3.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D vector subtraction | existing row, tuple as right operand | 486.8 | 152.0 | 3.20× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,440.0 | 4,500.0 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| Output reuse: less equal | 8 × 3, float64 | 450.0 | 140.0 | 3.21× faster |
| Output reuse: greater equal | 8 × 3, float64 | 450.0 | 140.0 | 3.21× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,400.0 | 2,300.0 | 3.22× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,400.0 | 2,300.0 | 3.22× faster |
| matmul | 3 elements | 507.2 | 157.0 | 3.23× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,200.0 | 1,300.0 | 3.23× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,685.0 | 1,450.0 | 3.23× faster |
| 2D vector addition | existing row, tuple as left operand | 478.5 | 147.6 | 3.24× faster |
| determinant | 32 × 32 | 6,429.6 | 1,978.3 | 3.25× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 465.1 | 142.5 | 3.26× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 480.9 | 147.2 | 3.27× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,830.0 | 560.0 | 3.27× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,250.0 | 1,300.0 | 3.27× faster |
| ravel multi index | 3 elements | 685.5 | 209.5 | 3.27× faster |
| identity | 2 × 2 | 1,207.5 | 369.0 | 3.27× faster |
| diff | 3 elements | 1,319.0 | 402.5 | 3.28× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,950.0 | 900.0 | 3.28× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| linalg.det | 32 × 32 | 6,439.1 | 1,956.8 | 3.29× faster |
| Array protocol: iter | 3 int64 elements | 423.5 | 128.2 | 3.30× faster |
| cumprod | 1,024 elements | 4,312.1 | 1,304.4 | 3.31× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,950.0 | 2,100.0 | 3.31× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,450.0 | 740.0 | 3.31× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 462.9 | 139.5 | 3.32× faster |
| 3D vector subtraction | existing row, tuple as left operand | 496.0 | 149.4 | 3.32× faster |
| Arguments: std correction | 512 × 3, float64 | 14,485.0 | 4,360.0 | 3.32× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 6,100.0 | 3.33× faster |
| random.uniform | 1,024 elements | 4,980.0 | 1,495.5 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 450.0 | 3.33× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 6,000.0 | 3.33× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,740.0 | 520.0 | 3.35× faster |
| 3D vector addition | existing row, tuple as right operand | 500.1 | 149.4 | 3.35× faster |
| 3D vector addition | existing row, tuple as left operand | 500.6 | 149.5 | 3.35× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 487.8 | 145.6 | 3.35× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,710.0 | 510.0 | 3.35× faster |
| integer true divide | 3 elements, int64 | 578.3 | 172.3 | 3.36× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 470.0 | 140.0 | 3.36× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,050.0 | 3.37× faster |
| integer divide | 3 elements, int64 | 579.0 | 172.0 | 3.37× faster |
| take | 3 elements | 629.0 | 186.5 | 3.37× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,700.0 | 800.0 | 3.38× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,760.0 | 1,410.0 | 3.38× faster |
| distance | 1,024 elements | 1,899.3 | 561.7 | 3.38× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| repeat | 3 elements | 615.5 | 181.0 | 3.40× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 2,700.0 | 3.41× faster |
| 3D vector subtraction | existing row, tuple as right operand | 521.1 | 152.8 | 3.41× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 850.0 | 3.41× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 2,050.0 | 3.41× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,100.0 | 1,200.0 | 3.42× faster |
| Output reuse: take | 512 × 3, float64 | 3,490.0 | 1,020.0 | 3.42× faster |
| broadcast arrays | 1,024 elements | 855.0 | 249.0 | 3.43× faster |
| Output reuse: positive | 512 × 3, float64 | 860.0 | 250.0 | 3.44× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,300.0 | 2,700.0 | 3.44× faster |
| full like | 3 elements | 686.0 | 199.0 | 3.45× faster |
| around | 1,024 elements | 890.5 | 258.0 | 3.45× faster |
| trace | 1 × 3 | 758.0 | 219.0 | 3.46× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,110.0 | 4,360.0 | 3.47× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 490.1 | 141.1 | 3.47× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,215.0 | 4,380.0 | 3.47× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 522.0 | 149.2 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,840.0 | 2,810.0 | 3.50× faster |
| flatnonzero | 3 elements | 778.0 | 222.0 | 3.50× faster |
| interp.unordered | 1,024 elements | 38,943.0 | 11,053.0 | 3.52× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 850.0 | 3.53× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,200.0 | 340.0 | 3.53× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,200.0 | 340.0 | 3.53× faster |
| cross | 1,024 × 3 | 17,640.0 | 4,990.5 | 3.53× faster |
| inner | 1,024 elements | 983.5 | 277.5 | 3.54× faster |
| Output reuse: mean | 512 × 3, float64 | 5,425.0 | 1,530.0 | 3.55× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,880.0 | 530.0 | 3.55× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,425.0 | 2,090.0 | 3.55× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 450.0 | 3.56× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 450.0 | 3.56× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 450.0 | 3.56× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,250.0 | 910.0 | 3.57× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,430.0 | 1,240.0 | 3.57× faster |
| round | 1,024 elements | 847.8 | 237.3 | 3.57× faster |
| dot | 1,024 elements | 855.3 | 239.2 | 3.58× faster |
| moveaxis | 1 × 3 | 1,730.0 | 482.0 | 3.59× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 2,700.0 | 3.59× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,000.0 | 3.60× faster |
| in-place mod | 1,024 elements | 1,800.0 | 500.0 | 3.60× faster |
| stack | 3 elements | 1,411.7 | 391.4 | 3.61× faster |
| arcsinh | 1,024 elements | 6,751.0 | 1,871.0 | 3.61× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,250.0 | 900.0 | 3.61× faster |
| moveaxis | 16 × 64 | 1,747.5 | 483.5 | 3.61× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,410.0 | 390.0 | 3.62× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,450.0 | 400.0 | 3.62× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,450.0 | 400.0 | 3.62× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,450.0 | 400.0 | 3.62× faster |
| sin | 1,024 elements | 4,364.3 | 1,199.7 | 3.64× faster |
| rollaxis | 1 × 3 | 540.5 | 148.5 | 3.64× faster |
| Arguments: unique equal nan | 512 elements | 8,390.0 | 2,300.0 | 3.65× faster |
| all | 1,024 elements | 1,615.1 | 441.6 | 3.66× faster |
| count nonzero | 1,024 elements | 644.5 | 176.0 | 3.66× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 2,700.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,950.0 | 800.0 | 3.69× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,850.0 | 500.0 | 3.70× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,150.0 | 850.0 | 3.71× faster |
| Output reuse: argmax | 8 × 3, float64 | 705.0 | 190.0 | 3.71× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,695.0 | 1,260.0 | 3.73× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 750.0 | 200.0 | 3.75× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 750.0 | 200.0 | 3.75× faster |
| Output reuse: stack | 8 × 3, float64 | 1,765.0 | 470.0 | 3.76× faster |
| integer operator.matmul | 3 elements, int64 | 506.5 | 134.5 | 3.77× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 450.0 | 3.78× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 450.0 | 3.78× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| broadcast arrays | 3 elements | 945.0 | 250.0 | 3.78× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,640.0 | 1,490.0 | 3.79× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,920.0 | 505.0 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,450.0 | 900.0 | 3.83× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| vecdot | 3 elements | 477.5 | 124.5 | 3.84× faster |
| integer operator.true divide | 3 elements, int64 | 589.2 | 153.0 | 3.85× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 700.0 | 3.86× faster |
| where | 3 elements | 540.9 | 140.1 | 3.86× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,700.0 | 440.0 | 3.86× faster |
| squared length | 1,024 elements | 890.4 | 229.8 | 3.87× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,550.0 | 400.0 | 3.88× faster |
| full | 3 elements | 531.5 | 136.5 | 3.89× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,950.0 | 500.0 | 3.90× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,250.0 | 320.0 | 3.91× faster |
| meshgrid | two 32-element vectors | 7,490.0 | 1,914.5 | 3.91× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,460.0 | 1,395.0 | 3.91× faster |
| Output reuse: argmin | 8 × 3, float64 | 705.0 | 180.0 | 3.92× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,750.0 | 700.0 | 3.93× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,690.0 | 430.0 | 3.93× faster |
| Output reuse: prod | 512 × 3, float64 | 4,245.0 | 1,080.0 | 3.93× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,150.0 | 800.0 | 3.94× faster |
| searchsorted | 3 elements | 636.0 | 161.5 | 3.94× faster |
| argmax | 1,024 elements | 1,236.0 | 312.5 | 3.96× faster |
| Array protocol: repr | 1,024 int64 elements | 15,928.0 | 4,026.6 | 3.96× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,630.0 | 1,670.0 | 3.97× faster |
| isposinf | 1,024 elements | 1,799.0 | 451.5 | 3.98× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,550.0 | 1,390.0 | 3.99× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| in-place bitwise xor | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place right shift | 3 elements | 600.0 | 150.0 | 4.00× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,365.0 | 340.0 | 4.01× faster |
| zeros like: dtype=bool | 512 elements | 890.0 | 220.0 | 4.05× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,910.0 | 470.0 | 4.06× faster |
| broadcast shapes | 1,024 elements | 854.5 | 210.0 | 4.07× faster |
| interp.unordered | 3 elements | 698.5 | 171.5 | 4.07× faster |
| operator.matmul | 3 elements | 490.0 | 120.0 | 4.08× faster |
| zeros like | 1,024 elements | 940.0 | 230.1 | 4.09× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,620.0 | 885.0 | 4.09× faster |
| broadcast shapes | 3 elements | 858.5 | 209.5 | 4.10× faster |
| sin out | 512 elements | 2,750.0 | 670.0 | 4.10× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,205.0 | 780.0 | 4.11× faster |
| cumsum | 1,024 elements | 4,275.0 | 1,039.5 | 4.11× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 750.0 | 4.13× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,320.0 | 560.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 650.0 | 4.15× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 650.0 | 4.15× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 3,250.0 | 4.15× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 650.0 | 4.15× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,010.0 | 1,200.0 | 4.17× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,505.0 | 360.0 | 4.18× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,800.0 | 3,300.0 | 4.18× faster |
| zeros like: dtype=bool | 8 elements | 795.0 | 190.0 | 4.18× faster |
| broadcast to | 3 elements | 1,540.0 | 367.0 | 4.20× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 800.0 | 190.0 | 4.21× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,850.0 | 1,625.0 | 4.22× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,780.0 | 420.0 | 4.24× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,700.0 | 400.0 | 4.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 850.0 | 200.0 | 4.25× faster |
| log10 | 1,024 elements | 4,747.0 | 1,115.5 | 4.26× faster |
| interp | 3 elements | 700.5 | 164.0 | 4.27× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,270.0 | 530.0 | 4.28× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| fabs | 1,024 elements | 1,582.0 | 369.0 | 4.29× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,895.0 | 440.0 | 4.31× faster |
| broadcast to | 1,024 elements | 1,575.0 | 365.0 | 4.32× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,080.0 | 250.0 | 4.32× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 600.0 | 4.33× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,520.0 | 580.0 | 4.34× faster |
| zeros like: dtype=float | 512 elements | 960.0 | 220.0 | 4.36× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,245.0 | 510.0 | 4.40× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,025.0 | 685.0 | 4.42× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,550.0 | 350.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,860.0 | 420.0 | 4.43× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 620.0 | 140.0 | 4.43× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,550.0 | 800.0 | 4.44× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,550.0 | 800.0 | 4.44× faster |
| zeros like: dtype=int | 8 elements | 800.0 | 180.0 | 4.44× faster |
| Array method: mean | 1,024 elements | 1,665.5 | 373.5 | 4.46× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,800.0 | 1,300.0 | 4.46× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,800.0 | 1,300.0 | 4.46× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,600.0 | 580.0 | 4.48× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,615.0 | 360.0 | 4.49× faster |
| nansum | 1,024 elements, finite/NaN | 4,520.0 | 1,005.5 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,610.0 | 580.0 | 4.50× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,540.0 | 785.0 | 4.51× faster |
| zeros like: dtype=int | 512 elements | 970.0 | 215.0 | 4.51× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,390.0 | 750.0 | 4.52× faster |
| ix  | 1,024 elements | 1,560.9 | 343.9 | 4.54× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,650.0 | 6,280.0 | 4.56× faster |
| rad2deg | 1,024 elements | 1,235.1 | 270.4 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 700.0 | 4.57× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,300.0 | 500.0 | 4.60× faster |
| tile | 1,024 elements | 2,196.0 | 475.0 | 4.62× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,405.0 | 6,360.0 | 4.62× faster |
| around | 3 elements | 689.5 | 149.0 | 4.63× faster |
| Array method: all | 3 elements | 694.7 | 149.8 | 4.64× faster |
| expand dims | 1,024 elements | 1,083.0 | 233.5 | 4.64× faster |
| Output reuse: nanmax | 512 × 3, float64 | 10,060.0 | 2,160.0 | 4.66× faster |
| ix  | 3 elements | 1,542.2 | 331.1 | 4.66× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| Output reuse: nanmin | 512 × 3, float64 | 10,070.0 | 2,150.0 | 4.68× faster |
| degrees | 1,024 elements | 1,268.1 | 269.7 | 4.70× faster |
| zeros like: dtype=float | 8 elements | 800.0 | 170.0 | 4.71× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,530.0 | 750.0 | 4.71× faster |
| ravel multi index | 1,024 elements | 3,930.5 | 833.5 | 4.72× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,605.0 | 340.0 | 4.72× faster |
| Array method: sum | 3 elements | 418.7 | 88.6 | 4.73× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,400.0 | 500.0 | 4.80× faster |
| argsort | 3 elements, non-monotonic | 796.0 | 165.5 | 4.81× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 350.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 350.0 | 4.86× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| std | 1,024 elements | 6,286.0 | 1,292.0 | 4.87× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,340.0 | 480.0 | 4.88× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,610.0 | 330.0 | 4.88× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,745.0 | 560.0 | 4.90× faster |
| Array protocol: contains | 1,024 int64 elements | 1,285.6 | 260.7 | 4.93× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,680.0 | 340.0 | 4.94× faster |
| ptp | 1,024 elements | 1,910.0 | 386.0 | 4.95× faster |
| radians | 1,024 elements | 1,235.6 | 249.3 | 4.96× faster |
| Arguments: interp period | 8 elements | 6,345.0 | 1,280.0 | 4.96× faster |
| argmax | 3 elements | 694.0 | 140.0 | 4.96× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,800.0 | 4.96× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,800.0 | 4.96× faster |
| sum | 1,024 elements | 1,143.4 | 229.6 | 4.98× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 2,800.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| inner | 3 elements | 540.0 | 108.0 | 5.00× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,235.0 | 5,030.0 | 5.02× faster |
| nonzero | 1,024 elements | 2,983.5 | 594.0 | 5.02× faster |
| meshgrid | two 3-element vectors | 6,695.5 | 1,331.5 | 5.03× faster |
| Array method: any | 1,024 elements | 1,321.0 | 261.5 | 5.05× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,300.0 | 450.0 | 5.11× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,700.0 | 5.15× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,700.0 | 5.15× faster |
| flatnonzero | 1,024 elements | 3,358.0 | 651.0 | 5.16× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,680.0 | 1,100.0 | 5.16× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,800.0 | 5.18× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,800.0 | 5.18× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,800.0 | 5.18× faster |
| deg2rad | 1,024 elements | 1,299.4 | 250.6 | 5.19× faster |
| outer | 3 elements | 1,211.5 | 233.5 | 5.19× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,390.0 | 5,270.0 | 5.20× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 26,610.0 | 5,110.0 | 5.21× faster |
| 2D vector cross product | pre-existing rows | 362.0 | 69.5 | 5.21× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,910.0 | 5,140.0 | 5.24× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 28,095.0 | 5,355.0 | 5.25× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,200.0 | 2,700.0 | 5.26× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,865.0 | 5,295.0 | 5.26× faster |
| amax | 1,024 elements | 1,025.8 | 194.7 | 5.27× faster |
| Output reuse: amin | 8 × 3, float64 | 1,370.0 | 260.0 | 5.27× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,720.0 | 5,060.0 | 5.28× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,000.0 | 5.30× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,495.0 | 470.0 | 5.31× faster |
| array | 1,024 elements | 21,242.0 | 3,998.1 | 5.31× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,350.0 | 2,700.0 | 5.31× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| round | 3 elements | 624.0 | 117.0 | 5.33× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,260.0 | 5,095.0 | 5.35× faster |
| Output reuse: radians | 512 × 3, float64 | 1,660.0 | 310.0 | 5.35× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,550.0 | 2,700.0 | 5.39× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 1,000.0 | 5.40× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,250.0 | 600.0 | 5.42× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,250.0 | 600.0 | 5.42× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,700.0 | 2,700.0 | 5.44× faster |
| argwhere | 1,024 elements | 4,097.0 | 747.9 | 5.48× faster |
| Output reuse: amax | 8 × 3, float64 | 1,400.0 | 255.0 | 5.49× faster |
| amin | 1,024 elements | 1,087.0 | 197.8 | 5.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| unique: return index | 8 elements | 2,860.0 | 520.0 | 5.50× faster |
| Array method: mean | 3 elements | 1,428.0 | 259.0 | 5.51× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 950.0 | 5.58× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 550.0 | 5.64× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,650.0 | 1,000.0 | 5.65× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,650.0 | 1,000.0 | 5.65× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,855.0 | 505.0 | 5.65× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,300.0 | 1,100.0 | 5.73× faster |
| ones like | 3 elements | 823.0 | 143.5 | 5.74× faster |
| expand dims | 3 elements | 1,347.5 | 234.5 | 5.75× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,300.0 | 400.0 | 5.75× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,300.0 | 400.0 | 5.75× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 950.0 | 5.79× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,800.0 | 1,000.0 | 5.80× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 600.0 | 5.83× faster |
| ones | 3 elements | 600.5 | 102.6 | 5.85× faster |
| 3D vector dot product | pre-existing rows | 419.6 | 71.6 | 5.86× faster |
| searchsorted | 1,024 elements | 9,576.0 | 1,622.5 | 5.90× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,900.0 | 320.0 | 5.94× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,070.0 | 180.0 | 5.94× faster |
| argmin | 1,024 elements | 1,239.0 | 208.0 | 5.96× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,510.0 | 420.0 | 5.98× faster |
| cumsum | 3 elements | 890.5 | 149.0 | 5.98× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,555.0 | 260.0 | 5.98× faster |
| in-place bitwise xor | 3 elements | 600.0 | 100.0 | 6.00× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,715.0 | 450.0 | 6.03× faster |
| hstack | 3 elements | 1,032.3 | 170.3 | 6.06× faster |
| 2D vector dot product | pre-existing rows | 427.9 | 69.9 | 6.12× faster |
| random.randint | 1,024 elements | 8,704.5 | 1,414.5 | 6.15× faster |
| linspace: dtype=int64 | 8 samples | 3,670.0 | 595.0 | 6.17× faster |
| diagflat | 32 elements | 2,923.0 | 472.0 | 6.19× faster |
| random.uniform | 3 elements | 1,254.0 | 200.0 | 6.27× faster |
| interp.periodic | 3 elements | 5,984.5 | 950.0 | 6.30× faster |
| indices | 2 × 2 | 1,646.0 | 260.5 | 6.32× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 600.0 | 6.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,090.0 | 170.0 | 6.41× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,030.0 | 160.0 | 6.44× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,035.0 | 160.0 | 6.47× faster |
| dot | 3 elements | 465.9 | 71.5 | 6.52× faster |
| Output reuse: prod | 8 × 3, float64 | 1,240.0 | 190.0 | 6.53× faster |
| Output reuse: sum | 8 × 3, float64 | 1,280.0 | 195.0 | 6.56× faster |
| clip | 3 elements | 1,250.0 | 188.9 | 6.62× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 800.0 | 6.62× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,060.0 | 160.0 | 6.62× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,000.0 | 300.0 | 6.67× faster |
| isneginf | 3 elements | 914.0 | 137.0 | 6.67× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 800.0 | 6.75× faster |
| zeros like | 3 elements | 737.7 | 109.0 | 6.77× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,933.5 | 2,053.5 | 6.79× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,715.0 | 400.0 | 6.79× faster |
| argmin | 3 elements | 1,002.5 | 147.5 | 6.80× faster |
| ptp | 3 elements | 1,446.0 | 211.0 | 6.85× faster |
| diagflat | 3 elements | 2,550.0 | 371.5 | 6.86× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,380.0 | 200.0 | 6.90× faster |
| prod | 3 elements | 924.0 | 133.5 | 6.92× faster |
| mean | 1,024 elements | 1,917.5 | 273.5 | 7.01× faster |
| any | 3 elements | 1,204.0 | 169.0 | 7.12× faster |
| cumprod | 3 elements | 831.9 | 115.4 | 7.21× faster |
| linspace: dtype=float64 | 8 samples | 3,275.0 | 450.0 | 7.28× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,820.0 | 1,750.0 | 7.33× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,720.0 | 370.0 | 7.35× faster |
| squared length | 3 elements | 458.6 | 61.5 | 7.46× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,805.0 | 1,710.0 | 7.49× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,050.0 | 140.0 | 7.50× faster |
| Output reuse: any | 8 × 3, float64 | 1,350.0 | 180.0 | 7.50× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,200.0 | 160.0 | 7.50× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,475.0 | 1,660.0 | 7.52× faster |
| linspace: dtype=bool | 8 samples | 3,475.0 | 460.0 | 7.55× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,800.0 | 500.0 | 7.60× faster |
| Output reuse: isneginf | 8 × 3, float64 | 990.0 | 130.0 | 7.62× faster |
| 3D vector squared length | pre-existing rows | 472.4 | 61.6 | 7.67× faster |
| 2D vector squared length | pre-existing rows | 463.1 | 60.0 | 7.72× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 500.0 | 7.80× faster |
| Output reuse: all | 8 × 3, float64 | 1,345.0 | 170.0 | 7.91× faster |
| linspace: endpoint=False | 8 samples | 2,770.0 | 350.0 | 7.91× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,200.0 | 900.0 | 8.00× faster |
| linspace: retstep=True | 8 samples | 3,000.0 | 370.0 | 8.11× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,130.0 | 260.0 | 8.19× faster |
| amax | 3 elements | 886.1 | 106.6 | 8.31× faster |
| amin | 3 elements | 881.5 | 105.9 | 8.32× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,750.0 | 800.0 | 8.44× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,270.0 | 150.0 | 8.47× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,200.0 | 850.0 | 8.47× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,360.0 | 160.0 | 8.50× faster |
| roll | 1,024 elements | 4,072.0 | 477.0 | 8.54× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,890.0 | 220.0 | 8.59× faster |
| sum | 3 elements | 921.8 | 106.6 | 8.65× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| Output reuse: any | 512 × 3, float64 | 4,400.0 | 500.0 | 8.80× faster |
| linspace | 1,024 elements | 3,516.0 | 396.2 | 8.87× faster |
| isposinf | 3 elements | 1,227.0 | 137.0 | 8.96× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,300.0 | 800.0 | 9.12× faster |
| squared distance | 3 elements | 724.2 | 78.3 | 9.25× faster |
| nansum | 3 elements, finite/NaN | 2,304.0 | 248.0 | 9.29× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,220.0 | 130.0 | 9.38× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,895.0 | 200.0 | 9.47× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,625.0 | 910.0 | 9.48× faster |
| tile | 3 elements | 1,745.5 | 184.0 | 9.49× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,910.0 | 200.0 | 9.55× faster |
| 3D vector squared distance | pre-existing rows | 721.2 | 75.5 | 9.55× faster |
| Output reuse: all | 512 × 3, float64 | 4,790.0 | 500.0 | 9.58× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 750.0 | 9.60× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,700.0 | 800.0 | 9.62× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,700.0 | 800.0 | 9.62× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,800.0 | 800.0 | 9.75× faster |
| any | 1,024 elements | 1,689.0 | 169.5 | 9.96× faster |
| random.randint | 3 elements | 2,648.5 | 265.0 | 9.99× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,440.0 | 1,340.0 | 10.03× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,410.0 | 240.0 | 10.04× faster |
| 2D vector distance | pre-existing rows | 1,155.6 | 113.7 | 10.16× faster |
| 2D vector squared distance | pre-existing rows | 733.3 | 71.9 | 10.20× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,350.0 | 230.0 | 10.22× faster |
| linalg.norm | 3 elements | 823.0 | 79.2 | 10.39× faster |
| distance | 3 elements | 1,205.5 | 115.9 | 10.40× faster |
| 3D vector length (norm) | pre-existing rows | 824.8 | 79.2 | 10.41× faster |
| 3D vector distance | pre-existing rows | 1,204.3 | 114.8 | 10.49× faster |
| 2D vector length (norm) | pre-existing rows | 827.3 | 77.9 | 10.62× faster |
| mean | 3 elements | 1,669.5 | 157.0 | 10.63× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,400.0 | 600.0 | 10.67× faster |
| all | 3 elements | 1,138.4 | 105.8 | 10.76× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 600.0 | 10.83× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 600.0 | 10.83× faster |
| determinant | 3 × 3 | 1,480.4 | 135.1 | 10.96× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,600.0 | 600.0 | 11.00× faster |
| Arguments: unique equal nan | 8 elements | 4,965.0 | 450.0 | 11.03× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,690.0 | 780.0 | 11.14× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,600.0 | 500.0 | 11.20× faster |
| unique: return counts | 8 elements | 5,050.0 | 450.0 | 11.22× faster |
| Output reuse: ptp | 8 × 3, float64 | 2,035.0 | 180.0 | 11.31× faster |
| linalg.det | 3 × 3 | 1,536.7 | 135.1 | 11.37× faster |
| Arguments: unique options | 8 elements | 8,610.0 | 750.0 | 11.48× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 600.0 | 11.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 600.0 | 11.50× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,900.0 | 500.0 | 11.80× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,170.0 | 2,280.0 | 11.92× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 500.0 | 12.00× faster |
| Output reuse: var | 8 × 3, float64 | 5,810.0 | 480.0 | 12.10× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,240.0 | 2,330.0 | 12.12× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,200.0 | 500.0 | 12.40× faster |
| Output reuse: mean | 8 × 3, float64 | 2,490.0 | 200.0 | 12.45× faster |
| normalize | 3 elements | 1,289.8 | 103.1 | 12.51× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,180.0 | 2,250.0 | 12.52× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 550.0 | 12.55× faster |
| argwhere | 3 elements | 1,490.0 | 117.7 | 12.66× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 550.0 | 12.73× faster |
| 2D vector normalization | pre-existing rows | 1,311.8 | 102.8 | 12.76× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,660.0 | 130.0 | 12.77× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,990.0 | 625.0 | 12.78× faster |
| 3D vector normalization | pre-existing rows | 1,320.9 | 103.2 | 12.80× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,090.0 | 2,090.0 | 12.96× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,550.0 | 500.0 | 13.10× faster |
| Output reuse: std | 8 × 3, float64 | 6,170.0 | 470.0 | 13.13× faster |
| nanmax | 3 elements, finite/NaN | 1,815.0 | 135.0 | 13.44× faster |
| linspace | 3 elements | 2,688.7 | 189.7 | 14.17× faster |
| roll | 3 elements | 4,024.0 | 282.0 | 14.27× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,900.0 | 200.0 | 14.50× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,040.0 | 140.0 | 14.57× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,875.0 | 400.0 | 14.69× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,095.0 | 1,690.0 | 14.85× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,560.0 | 170.0 | 15.06× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,850.0 | 450.0 | 15.22× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 400.0 | 15.25× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,200.0 | 1,700.0 | 15.41× faster |
| random.seed | seed value | 1,516.5 | 97.0 | 15.63× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,110.0 | 1,730.0 | 15.67× faster |
| sum function: out | 512 × 4 × 3, float64 | 27,035.0 | 1,665.0 | 16.24× faster |
| Arguments: var correction | 8 × 3, float64 | 5,710.0 | 350.0 | 16.31× faster |
| Array protocol: contains | 3 int64 elements | 991.4 | 59.4 | 16.69× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,180.0 | 370.0 | 16.70× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 400.0 | 16.75× faster |
| nanmin | 3 elements, finite/NaN | 2,148.5 | 128.0 | 16.79× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,710.0 | 340.0 | 16.79× faster |
| Arguments: std dtype | 8 × 3, float64 | 6,050.0 | 350.0 | 17.29× faster |
| Arguments: std correction | 8 × 3, float64 | 6,015.0 | 330.0 | 18.23× faster |
| Output reuse: ptp | 512 × 3, float64 | 19,210.0 | 875.0 | 21.95× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 189,090.0 | 8,240.0 | 22.95× faster |
| unique | 3 elements | 5,000.0 | 216.4 | 23.11× faster |
| std | 3 elements | 5,237.5 | 223.5 | 23.43× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 18,895.0 | 800.0 | 23.62× faster |
| unique: axis=0, return index | 8 × 2 | 14,465.0 | 580.0 | 24.94× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 20,125.0 | 800.0 | 25.16× faster |
| unique: axis=0, return counts | 8 × 2 | 17,330.0 | 615.0 | 28.18× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 163,195.0 | 5,700.0 | 28.63× faster |
| isclose | 3 elements | 8,343.5 | 277.0 | 30.12× faster |
| unique: axis=0, return counts | 512 × 2 | 145,220.0 | 3,815.0 | 38.07× faster |
| unique: axis=0, return index | 512 × 2 | 154,310.0 | 3,920.0 | 39.36× faster |
| allclose | 3 elements | 9,382.5 | 182.0 | 51.55× faster |
| 3D vector cross product | pre-existing rows | 10,398.0 | 108.1 | 96.19× faster |
| cross | 3 elements | 10,675.0 | 108.2 | 98.66× faster |
| Array protocol: repr | 3 int64 elements | 11,186.0 | 85.9 | 130.22× faster |
| coplanar | 4 points | 13,587.0 | 71.0 | 191.37× faster |
| coplanar | 1,024 points | 847,294.0 | 990.0 | 855.85× faster |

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

# nvarray full benchmark (arm64, windows)

**2026-12-15 19:20 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1989/1997**
Median nvarray vs NumPy: **2.46× faster** · Average nvarray vs NumPy: **4.16× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 76.5 | 82.0 | 1.07× slower |
| asarray **NumPy wins** | 3 elements | 77.0 | 82.5 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 77.0 | 79.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 77.0 | 79.5 | 1.03× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 51.4 | 51.5 | 1.00× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.4 | 51.5 | 1.00× slower |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 2,100.0 | same speed |
| Output reuse: invert | 512 × 3, int64 | 470.0 | 470.0 | same speed |
| Array method: tobytes | 1,024 elements | 196.8 | 193.4 | 1.02× faster |
| Array method: tolist | 3 elements | 100.3 | 98.4 | 1.02× faster |
| Array method: tobytes | 3 elements | 81.2 | 77.7 | 1.05× faster |
| Output reuse: isinf | 512 × 3, float64 | 430.0 | 400.0 | 1.07× faster |
| Array protocol: reversed | 3 int64 elements | 207.3 | 192.4 | 1.08× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 55,774.0 | 51,147.0 | 1.09× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,100.0 | 1.09× faster |
| Arguments: array copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Arguments: asarray copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 112.0 | 100.0 | 1.12× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,335.0 | 44,841.0 | 1.12× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 400.0 | 1.12× faster |
| Array method: tolist.rows | 3 × 3 float64 | 157.5 | 137.5 | 1.15× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 2,000.0 | 1.15× faster |
| Output reuse: left shift | 512 × 3, int64 | 680.0 | 590.0 | 1.15× faster |
| Output reuse: right shift | 512 × 3, int64 | 680.0 | 590.0 | 1.15× faster |
| Array method: transpose | 3 elements | 179.5 | 155.5 | 1.15× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 1,800.0 | 1.17× faster |
| Array method: tolist | 1,024 elements | 11,494.0 | 9,798.1 | 1.17× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 3,300.0 | 1.18× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,090.0 | 2,600.0 | 1.19× faster |
| Array method: transpose | 1,024 elements | 177.5 | 148.0 | 1.20× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,000.0 | 1.20× faster |
| Arguments: array copy | 8 × 3, float64 | 120.0 | 100.0 | 1.20× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,510.0 | 3,750.0 | 1.20× faster |
| integer mod | 1,024 elements, int64 | 1,409.7 | 1,171.0 | 1.20× faster |
| integer remainder | 1,024 elements, int64 | 1,408.9 | 1,170.2 | 1.20× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,300.0 | 2,740.0 | 1.20× faster |
| hypot | 1,024 elements | 3,041.1 | 2,518.2 | 1.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 4,000.0 | 3,300.0 | 1.21× faster |
| Arguments: asarray copy | 8 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| ceil | 1,024 elements | 426.2 | 346.3 | 1.23× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,425.5 | 1,157.0 | 1.23× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,700.0 | 1.24× faster |
| Output reuse: degrees | 8 × 3, float64 | 260.0 | 210.0 | 1.24× faster |
| Array method: ravel | 1,024 elements | 97.8 | 78.9 | 1.24× faster |
| Array method: ravel | 3 elements | 97.8 | 78.3 | 1.25× faster |
| Output reuse: floor | 512 × 3, float64 | 450.0 | 360.0 | 1.25× faster |
| Array method: reshape | 1,024 elements | 137.4 | 109.9 | 1.25× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,469.0 | 1,170.2 | 1.26× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,900.0 | 1.26× faster |
| integer negative | 1,024 elements, int64 | 416.9 | 327.9 | 1.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,900.0 | 1.28× faster |
| Array method: prod | 1,024 elements | 1,712.5 | 1,340.0 | 1.28× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,600.0 | 2,800.0 | 1.29× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,123.5 | 39,701.5 | 1.29× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,850.0 | 4,520.0 | 1.29× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,860.0 | 4,510.0 | 1.30× faster |
| subtract | 3 elements | 249.9 | 190.9 | 1.31× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,750.0 | 2,100.0 | 1.31× faster |
| fromiter | 1,024 elements | 13,628.0 | 10,392.0 | 1.31× faster |
| invert | 1,024 elements | 430.2 | 328.0 | 1.31× faster |
| operator.divmod | 1,024 elements | 1,913.0 | 1,458.0 | 1.31× faster |
| float64 | scalar 3 | 103.0 | 78.5 | 1.31× faster |
| add | 3 elements | 251.5 | 191.4 | 1.31× faster |
| power | 3 elements | 281.4 | 214.0 | 1.31× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 46,753.5 | 35,554.0 | 1.31× faster |
| float64 | scalar 1,024 | 103.5 | 78.5 | 1.32× faster |
| mod | 3 elements | 270.6 | 205.2 | 1.32× faster |
| multiply | 3 elements | 250.1 | 189.4 | 1.32× faster |
| Arguments: fromiter count | 512 Python integers | 7,020.0 | 5,315.0 | 1.32× faster |
| Output reuse: sqrt | 512 × 3, float64 | 780.0 | 590.0 | 1.32× faster |
| bitwise invert | 1,024 elements | 431.1 | 325.2 | 1.33× faster |
| right shift | 1,024 elements | 527.5 | 397.8 | 1.33× faster |
| integer abs | 1,024 elements, int64 | 432.8 | 325.9 | 1.33× faster |
| bitwise not | 1,024 elements | 431.3 | 324.5 | 1.33× faster |
| integer divmod | 1,024 elements, int64 | 1,918.7 | 1,442.8 | 1.33× faster |
| integer absolute | 1,024 elements, int64 | 432.0 | 324.2 | 1.33× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,350.1 | 1,013.1 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 600.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 300.0 | 1.33× faster |
| Output reuse: sign | 512 × 3, float64 | 1,000.0 | 750.0 | 1.33× faster |
| frombuffer.writable | 1,024 elements | 157.5 | 118.0 | 1.33× faster |
| pow | 3 elements | 284.4 | 213.0 | 1.34× faster |
| zeros | 1,024 elements | 229.4 | 171.7 | 1.34× faster |
| bincount | 1,024 elements | 1,548.5 | 1,157.5 | 1.34× faster |
| integer add | 1,024 elements, int64 | 478.1 | 357.2 | 1.34× faster |
| true divide | 1,024 elements | 496.7 | 370.5 | 1.34× faster |
| left shift | 1,024 elements | 509.9 | 379.9 | 1.34× faster |
| remainder | 3 elements | 272.1 | 202.6 | 1.34× faster |
| divide | 1,024 elements | 495.1 | 368.1 | 1.35× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 310.0 | 230.0 | 1.35× faster |
| integer operator.negative | 1,024 elements, int64 | 429.7 | 318.5 | 1.35× faster |
| Output reuse: logical not | 512 × 3, float64 | 840.0 | 620.0 | 1.35× faster |
| Output reuse: trunc | 512 × 3, float64 | 450.0 | 330.0 | 1.36× faster |
| Output reuse: logical not | 8 × 3, float64 | 260.0 | 190.0 | 1.37× faster |
| integer operator.invert | 1,024 elements, int64 | 439.7 | 320.1 | 1.37× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 1,600.0 | 1.38× faster |
| Arguments: bincount weights | 512 elements | 1,055.0 | 760.0 | 1.39× faster |
| nvarray | 3 elements | 120.1 | 86.5 | 1.39× faster |
| Output reuse: square | 8 × 3, float64 | 250.0 | 180.0 | 1.39× faster |
| frombuffer.writable | 3 elements | 166.0 | 119.5 | 1.39× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,845.0 | 11,380.0 | 1.39× faster |
| integer floor divide | 1,024 elements, int64 | 1,410.4 | 1,009.3 | 1.40× faster |
| 3D vector component-wise multiplication | pre-existing rows | 263.8 | 188.2 | 1.40× faster |
| iterable | 3 elements | 109.5 | 78.0 | 1.40× faster |
| zeros | 3 elements | 120.2 | 85.5 | 1.41× faster |
| integer maximum | 1,024 elements, int64 | 517.3 | 367.6 | 1.41× faster |
| integer operator.absolute | 1,024 elements, int64 | 444.7 | 315.8 | 1.41× faster |
| iterable | 1,024 elements | 110.0 | 78.0 | 1.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,700.0 | 1.41× faster |
| integer minimum | 1,024 elements, int64 | 520.9 | 368.6 | 1.41× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 1,200.0 | 1.42× faster |
| frombuffer | 3 elements | 165.0 | 116.0 | 1.42× faster |
| Array method: reshape | 3 elements | 136.9 | 96.2 | 1.42× faster |
| Output reuse: stack | 512 × 3, float64 | 4,470.0 | 3,140.0 | 1.42× faster |
| isinf | 1,024 elements | 437.0 | 306.5 | 1.43× faster |
| Output reuse: log2 | 8 × 3, float64 | 300.0 | 210.0 | 1.43× faster |
| Output reuse: divmod | 8 × 3, float64 | 900.0 | 630.0 | 1.43× faster |
| frombuffer | 1,024 elements | 165.0 | 115.5 | 1.43× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,671.7 | 1,169.0 | 1.43× faster |
| isnan | 1,024 elements | 437.5 | 305.5 | 1.43× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,300.0 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,300.0 | 1.43× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 1,600.0 | 1.44× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,875.0 | 11,030.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| Arguments: fromiter count | 8 Python integers | 490.0 | 340.0 | 1.44× faster |
| nvarray | 1,024 elements | 229.8 | 159.3 | 1.44× faster |
| empty | 3 elements | 120.1 | 83.0 | 1.45× faster |
| integer operator.add | 1,024 elements, int64 | 493.0 | 340.2 | 1.45× faster |
| operator.right shift | 1,024 elements | 569.2 | 391.4 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,650.0 | 1.45× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 990.0 | 680.0 | 1.46× faster |
| minimum | 1,024 elements | 500.2 | 343.4 | 1.46× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 860.0 | 590.0 | 1.46× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 16,110.0 | 11,040.0 | 1.46× faster |
| maximum | 1,024 elements | 503.2 | 344.5 | 1.46× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 870.0 | 595.0 | 1.46× faster |
| operator.floordiv | 1,024 elements | 1,450.8 | 991.3 | 1.46× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,500.0 | 1.47× faster |
| integer not equal | 1,024 elements, int64 | 468.4 | 319.2 | 1.47× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,700.0 | 1.47× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,500.0 | 1.48× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 1,550.0 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 2,000.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,150.0 | 2,100.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 270.0 | 180.0 | 1.50× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 450.0 | 300.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 399.9 | 1.50× faster |
| operator.left shift | 1,024 elements | 553.4 | 368.0 | 1.50× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,500.0 | 8,300.0 | 1.51× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,500.0 | 8,300.0 | 1.51× faster |
| fmin | 1,024 elements | 538.0 | 357.0 | 1.51× faster |
| divide | 3 elements | 244.5 | 162.2 | 1.51× faster |
| Output reuse: ceil | 512 × 3, float64 | 460.0 | 305.0 | 1.51× faster |
| true divide | 3 elements | 245.7 | 162.3 | 1.51× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,290.0 | 1,510.0 | 1.52× faster |
| Output reuse: isfinite | 512 × 3, float64 | 425.0 | 280.0 | 1.52× faster |
| floor divide | 3 elements | 271.6 | 178.4 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| Output reuse: exp | 8 × 3, float64 | 290.0 | 190.0 | 1.53× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,400.0 | 8,100.0 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,500.0 | 1.53× faster |
| trunc | 3 elements | 253.0 | 165.0 | 1.53× faster |
| integer less | 1,024 elements, int64 | 448.2 | 292.1 | 1.53× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 2,600.0 | 1.54× faster |
| fmin.different | 1,024 elements | 513.5 | 333.0 | 1.54× faster |
| fmax | 1,024 elements | 550.0 | 356.5 | 1.54× faster |
| integer equal | 1,024 elements, int64 | 446.1 | 289.1 | 1.54× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,500.0 | 8,100.0 | 1.54× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,300.0 | 8,600.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 2,000.0 | 1.55× faster |
| Output reuse: rint | 512 × 3, float64 | 450.0 | 290.0 | 1.55× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,740.0 | 2,410.0 | 1.55× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,300.0 | 8,550.0 | 1.56× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,350.0 | 1.56× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,225.0 | 1,430.0 | 1.56× faster |
| 2D vector component-wise multiplication | pre-existing rows | 261.4 | 167.9 | 1.56× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,850.0 | 8,250.0 | 1.56× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 670.0 | 430.0 | 1.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,650.0 | 1,700.0 | 1.56× faster |
| 2D vector addition | pre-existing rows | 262.1 | 168.1 | 1.56× faster |
| integer less equal | 1,024 elements, int64 | 440.5 | 282.4 | 1.56× faster |
| ndim | 1,024 elements | 151.5 | 97.0 | 1.56× faster |
| Output reuse: trunc | 8 × 3, float64 | 250.0 | 160.0 | 1.56× faster |
| concatenate | 3 elements | 426.0 | 272.5 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,000.0 | 8,300.0 | 1.57× faster |
| integer greater equal | 1,024 elements, int64 | 442.8 | 282.7 | 1.57× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,850.0 | 1,180.0 | 1.57× faster |
| empty | 1,024 elements | 141.6 | 90.3 | 1.57× faster |
| var | 1,024 elements | 5,534.5 | 3,524.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,200.0 | 8,400.0 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| Output reuse: arctan | 8 × 3, float64 | 330.0 | 210.0 | 1.57× faster |
| floor | 1,024 elements | 423.3 | 268.4 | 1.58× faster |
| square | 3 elements | 258.0 | 163.5 | 1.58× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,100.0 | 8,300.0 | 1.58× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 680.0 | 430.0 | 1.58× faster |
| where(condition): 2d | 8 × 2 | 435.0 | 275.0 | 1.58× faster |
| integer greater | 1,024 elements, int64 | 449.1 | 283.9 | 1.58× faster |
| around.decimals | 1,024 elements | 2,135.5 | 1,346.5 | 1.59× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,450.0 | 1.59× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 460.0 | 290.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,700.0 | 1.59× faster |
| Output reuse: radians | 8 × 3, float64 | 270.0 | 170.0 | 1.59× faster |
| power | 1,024 elements | 6,848.3 | 4,309.4 | 1.59× faster |
| pow | 1,024 elements | 6,849.7 | 4,309.9 | 1.59× faster |
| fromiter | 3 elements | 387.0 | 243.5 | 1.59× faster |
| var | 3 elements | 4,621.5 | 2,906.0 | 1.59× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,200.0 | 8,299.9 | 1.59× faster |
| Arguments: take clip | 8 × 3, float64 | 700.0 | 440.0 | 1.59× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 220.0 | 1.59× faster |
| absolute | 1,024 elements | 424.9 | 266.8 | 1.59× faster |
| 3D vector addition | pre-existing rows | 270.6 | 169.8 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,600.0 | 7,900.0 | 1.59× faster |
| interp.periodic | 1,024 elements | 25,734.5 | 16,129.0 | 1.60× faster |
| array | 3 elements | 219.0 | 137.2 | 1.60× faster |
| negative | 1,024 elements | 425.8 | 266.3 | 1.60× faster |
| ndim | 3 elements | 153.5 | 96.0 | 1.60× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,800.0 | 8,000.0 | 1.60× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 465.0 | 290.0 | 1.60× faster |
| Output reuse: square | 512 × 3, float64 | 465.0 | 290.0 | 1.60× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,274.6 | 1,415.2 | 1.61× faster |
| copysign | 3 elements | 275.0 | 171.0 | 1.61× faster |
| sqrt | 1,024 elements | 624.9 | 388.5 | 1.61× faster |
| sin out | 8 elements | 290.0 | 180.0 | 1.61× faster |
| abs | 1,024 elements | 424.4 | 263.1 | 1.61× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,100.0 | 8,100.0 | 1.62× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,600.0 | 8,400.0 | 1.62× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 680.0 | 420.0 | 1.62× faster |
| Output reuse: round | 512 × 3, float64 | 860.0 | 530.0 | 1.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 400.0 | 1.62× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 400.0 | 1.62× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 399.9 | 1.63× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,350.0 | 1.63× faster |
| round.decimals | 1,024 elements | 2,159.5 | 1,325.0 | 1.63× faster |
| Output reuse: log | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| prod | 1,024 elements | 2,145.0 | 1,313.5 | 1.63× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,773.0 | 2,308.4 | 1.63× faster |
| Arguments: transpose axes | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 250.0 | 1.64× faster |
| fmax | 3 elements | 285.5 | 174.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,400.0 | 1.64× faster |
| sqrt out | 512 elements | 460.0 | 280.0 | 1.64× faster |
| interp | 1,024 elements | 5,175.0 | 3,148.0 | 1.64× faster |
| vecdot | 1,024 elements | 892.0 | 542.0 | 1.65× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,800.0 | 1,700.0 | 1.65× faster |
| where(condition): 1d | 8 elements | 280.0 | 170.0 | 1.65× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,800.0 | 1,700.0 | 1.65× faster |
| Output reuse: expm1 | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| squeeze | 1 × 3 | 248.5 | 150.5 | 1.65× faster |
| Output reuse: minimum | 512 × 3, float64 | 910.0 | 550.0 | 1.65× faster |
| Output reuse: take | 8 × 3, float64 | 995.0 | 600.0 | 1.66× faster |
| Output reuse: divide | 512 × 3, float64 | 680.0 | 410.0 | 1.66× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,150.0 | 3,100.0 | 1.66× faster |
| fmin | 3 elements | 283.0 | 170.0 | 1.66× faster |
| subtract | 1,024 elements | 490.1 | 294.4 | 1.66× faster |
| add | 1,024 elements | 491.0 | 294.7 | 1.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,500.0 | 8,100.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 450.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| Arguments: empty like shape | 512 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| Output reuse: maximum | 512 × 3, float64 | 920.0 | 550.0 | 1.67× faster |
| 3D vector subtraction | pre-existing rows | 289.4 | 172.9 | 1.67× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 335.0 | 200.0 | 1.68× faster |
| fabs | 3 elements | 257.5 | 153.5 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,250.0 | 1.68× faster |
| integer operator.not equal | 1,024 elements, int64 | 511.3 | 304.3 | 1.68× faster |
| trunc | 1,024 elements | 464.5 | 276.0 | 1.68× faster |
| empty like | 3 elements | 207.5 | 123.0 | 1.69× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,250.0 | 740.0 | 1.69× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| Arguments: searchsorted right | 512 elements | 660.0 | 390.0 | 1.69× faster |
| Output reuse: clip | 512 × 3, float64 | 2,270.0 | 1,340.0 | 1.69× faster |
| Array method: copy | 3 elements | 163.7 | 96.6 | 1.69× faster |
| 2D vector subtraction | pre-existing rows | 288.6 | 170.3 | 1.69× faster |
| atleast 1d | 3 elements | 227.5 | 134.0 | 1.70× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,325.0 | 780.0 | 1.70× faster |
| rint | 3 elements | 243.0 | 143.0 | 1.70× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 2,000.0 | 1.70× faster |
| multiply | 1,024 elements | 497.9 | 292.7 | 1.70× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,355.0 | 795.0 | 1.70× faster |
| atleast 1d | 1,024 elements | 228.5 | 134.0 | 1.71× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,900.0 | 1,700.0 | 1.71× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,700.0 | 1.71× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,600.0 | 6,200.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,750.0 | 1.71× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| Output reuse: log1p | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| Output reuse: sinh | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| arange | 1,024 elements | 451.5 | 263.3 | 1.71× faster |
| logical not | 1,024 elements | 676.9 | 394.7 | 1.71× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,700.0 | 6,200.0 | 1.73× faster |
| Array method: flatten | 3 elements | 166.1 | 96.0 | 1.73× faster |
| rad2deg | 3 elements | 228.8 | 132.2 | 1.73× faster |
| Output reuse: left shift | 8 × 3, int64 | 450.0 | 260.0 | 1.73× faster |
| Output reuse: negative | 512 × 3, float64 | 450.0 | 260.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,500.0 | 1.73× faster |
| deg2rad | 3 elements | 228.3 | 131.7 | 1.73× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,635.0 | 17,050.0 | 1.74× faster |
| ones | 1,024 elements | 721.7 | 414.7 | 1.74× faster |
| degrees | 3 elements | 230.1 | 132.2 | 1.74× faster |
| radians | 3 elements | 229.4 | 131.4 | 1.75× faster |
| sinh | 3 elements | 262.0 | 150.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,540.0 | 880.0 | 1.75× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 700.0 | 400.0 | 1.75× faster |
| in-place left shift | 1,024 elements | 700.0 | 400.0 | 1.75× faster |
| in-place right shift | 1,024 elements | 700.0 | 400.0 | 1.75× faster |
| integer floor divide | 3 elements, int64 | 253.3 | 144.1 | 1.76× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,200.0 | 5,800.0 | 1.76× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,100.0 | 2,900.0 | 1.76× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,400.0 | 1.76× faster |
| Output reuse: amax | 512 × 3, float64 | 9,290.0 | 5,270.0 | 1.76× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,250.0 | 5,800.0 | 1.77× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| Output reuse: right shift | 8 × 3, int64 | 460.0 | 260.0 | 1.77× faster |
| Output reuse: abs | 512 × 3, float64 | 460.0 | 260.0 | 1.77× faster |
| arcsinh | 3 elements | 269.5 | 152.0 | 1.77× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,400.0 | 5,300.0 | 1.77× faster |
| Output reuse: tan | 512 × 3, float64 | 4,580.0 | 2,580.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 450.0 | 1.78× faster |
| fmin.different | 3 elements | 257.0 | 144.5 | 1.78× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,325.0 | 17,050.0 | 1.78× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 910.0 | 510.0 | 1.78× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| flip | 3 elements | 355.5 | 199.0 | 1.79× faster |
| integer equal | 3 elements, int64 | 250.3 | 140.1 | 1.79× faster |
| Array protocol: unpickle | 3 int64 elements | 1,913.1 | 1,069.8 | 1.79× faster |
| integer less equal | 3 elements, int64 | 250.3 | 139.9 | 1.79× faster |
| logical xor | 3 elements | 251.9 | 140.7 | 1.79× faster |
| Output reuse: floor divide | 8 × 3, float64 | 610.0 | 340.0 | 1.79× faster |
| arctan | 3 elements | 261.5 | 145.5 | 1.80× faster |
| log2 | 3 elements | 249.0 | 138.5 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| flip | 1,024 elements | 355.5 | 197.5 | 1.80× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 899.9 | 499.9 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 499.9 | 1.80× faster |
| integer less | 3 elements, int64 | 252.5 | 140.1 | 1.80× faster |
| size | 1,024 elements | 179.5 | 99.5 | 1.80× faster |
| integer operator.greater | 1,024 elements, int64 | 483.1 | 267.4 | 1.81× faster |
| integer pow | 3 elements, int64 | 252.8 | 139.9 | 1.81× faster |
| integer operator.less | 1,024 elements, int64 | 487.9 | 270.0 | 1.81× faster |
| arcsin | 3 elements | 264.0 | 146.0 | 1.81× faster |
| logical or | 3 elements | 255.2 | 141.1 | 1.81× faster |
| size | 3 elements | 181.0 | 100.0 | 1.81× faster |
| exp | 3 elements | 251.0 | 138.5 | 1.81× faster |
| bitwise and | 3 elements | 249.1 | 137.4 | 1.81× faster |
| Output reuse: less equal | 512 × 3, float64 | 780.0 | 430.0 | 1.81× faster |
| Output reuse: greater | 512 × 3, float64 | 780.0 | 430.0 | 1.81× faster |
| integer greater | 3 elements, int64 | 255.8 | 141.0 | 1.81× faster |
| integer operator.equal | 1,024 elements, int64 | 488.3 | 269.0 | 1.82× faster |
| full | 1,024 elements | 656.0 | 361.0 | 1.82× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 550.0 | 1.82× faster |
| integer not equal | 3 elements, int64 | 254.1 | 139.7 | 1.82× faster |
| integer greater equal | 3 elements, int64 | 254.8 | 140.0 | 1.82× faster |
| integer operator.greater equal | 1,024 elements, int64 | 486.9 | 267.5 | 1.82× faster |
| not equal | 3 elements | 257.2 | 141.2 | 1.82× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,860.0 | 8,705.0 | 1.82× faster |
| expm1 | 3 elements | 259.0 | 142.0 | 1.82× faster |
| integer operator.less equal | 1,024 elements, int64 | 487.0 | 266.9 | 1.82× faster |
| integer power | 3 elements, int64 | 251.8 | 137.8 | 1.83× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,520.0 | 830.0 | 1.83× faster |
| right shift | 3 elements | 247.7 | 135.2 | 1.83× faster |
| greater | 3 elements | 259.7 | 141.7 | 1.83× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 550.0 | 300.0 | 1.83× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 550.0 | 300.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 550.0 | 300.0 | 1.83× faster |
| left shift | 3 elements | 250.4 | 136.5 | 1.83× faster |
| log10 | 3 elements | 262.5 | 143.0 | 1.84× faster |
| equal | 3 elements | 258.2 | 140.6 | 1.84× faster |
| Output reuse: power | 512 × 3, float64 | 10,140.0 | 5,510.0 | 1.84× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,900.0 | 1.84× faster |
| Array method: copy | 1,024 elements | 335.1 | 181.9 | 1.84× faster |
| integer remainder | 3 elements, int64 | 253.1 | 137.1 | 1.85× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,200.0 | 650.0 | 1.85× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,200.0 | 650.0 | 1.85× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| Arguments: astype dtype | 8 × 3, float64 | 240.0 | 130.0 | 1.85× faster |
| bitwise or | 3 elements | 250.9 | 135.9 | 1.85× faster |
| less | 3 elements | 260.0 | 140.8 | 1.85× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,250.0 | 2,300.0 | 1.85× faster |
| Output reuse: less | 512 × 3, float64 | 795.0 | 430.0 | 1.85× faster |
| Arguments: bincount weights | 8 elements | 370.0 | 200.0 | 1.85× faster |
| not equal | 1,024 elements | 591.0 | 319.2 | 1.85× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,350.0 | 1.85× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,350.0 | 1.85× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 135.0 | 1.85× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,150.0 | 1,700.0 | 1.85× faster |
| bitwise xor | 3 elements | 250.2 | 135.0 | 1.85× faster |
| Array method: flatten | 1,024 elements | 337.3 | 181.8 | 1.86× faster |
| integer mod | 3 elements, int64 | 253.1 | 136.4 | 1.86× faster |
| bitwise or | 1,024 elements | 474.4 | 255.5 | 1.86× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,400.0 | 1.86× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 390.0 | 210.0 | 1.86× faster |
| Output reuse: sign | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: equal | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| diagonal | 1 × 3 | 464.5 | 250.0 | 1.86× faster |
| less equal | 3 elements | 260.5 | 140.2 | 1.86× faster |
| greater equal | 3 elements | 260.2 | 139.8 | 1.86× faster |
| sign | 1,024 elements | 955.5 | 513.3 | 1.86× faster |
| bitwise xor | 1,024 elements | 474.8 | 254.6 | 1.86× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,550.0 | 1,900.0 | 1.87× faster |
| Output reuse: amin | 512 × 3, float64 | 9,290.0 | 4,970.0 | 1.87× faster |
| unique: return counts | 512 elements | 7,235.0 | 3,870.0 | 1.87× faster |
| copysign | 1,024 elements | 732.0 | 391.5 | 1.87× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 580.0 | 310.0 | 1.87× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 400.0 | 1.88× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 400.0 | 1.88× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 400.0 | 1.88× faster |
| Output reuse: cos | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| bitwise and | 1,024 elements | 481.2 | 256.6 | 1.88× faster |
| isscalar | 3 elements | 445.0 | 237.0 | 1.88× faster |
| concatenate | 1,024 elements | 864.0 | 459.5 | 1.88× faster |
| Output reuse: not equal | 512 × 3, float64 | 790.0 | 420.0 | 1.88× faster |
| Output reuse: greater equal | 512 × 3, float64 | 790.0 | 420.0 | 1.88× faster |
| square | 1,024 elements | 467.5 | 248.5 | 1.88× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 320.0 | 170.0 | 1.88× faster |
| nanmin | 1,024 elements, finite/NaN | 1,740.0 | 923.5 | 1.88× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,295.0 | 4,400.0 | 1.89× faster |
| isscalar | 1,024 elements | 437.5 | 232.0 | 1.89× faster |
| arctan2 | 3 elements | 270.1 | 143.1 | 1.89× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 1,850.0 | 1.89× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,650.0 | 1,400.0 | 1.89× faster |
| Output reuse: log10 | 8 × 3, float64 | 360.0 | 190.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,500.0 | 2,900.0 | 1.90× faster |
| Array method: astype | 3 elements | 205.4 | 108.3 | 1.90× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 950.0 | 500.0 | 1.90× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,700.0 | 6,150.0 | 1.90× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 5,250.0 | 1.90× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| Arguments: take wrap | 8 × 3, float64 | 745.0 | 390.0 | 1.91× faster |
| integer subtract | 1,024 elements, int64 | 480.1 | 251.3 | 1.91× faster |
| diagonal | 32 × 32 | 478.0 | 250.0 | 1.91× faster |
| nanmax | 1,024 elements, finite/NaN | 1,768.0 | 924.0 | 1.91× faster |
| bincount | 3 elements | 270.0 | 140.5 | 1.92× faster |
| integer add | 3 elements, int64 | 254.9 | 132.6 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 5,200.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| sqrt out | 8 elements | 250.0 | 130.0 | 1.92× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: floor | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: ceil | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 130.0 | 1.92× faster |
| divmod | 1,024 elements | 7,857.0 | 4,074.2 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,400.0 | 2,800.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,400.0 | 2,800.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| integer subtract | 3 elements, int64 | 252.5 | 130.8 | 1.93× faster |
| integer multiply | 3 elements, int64 | 251.8 | 130.4 | 1.93× faster |
| logical and | 3 elements | 253.9 | 131.4 | 1.93× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,600.0 | 6,000.0 | 1.93× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,250.0 | 5,800.0 | 1.94× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 170.0 | 1.94× faster |
| signbit | 3 elements | 256.5 | 132.0 | 1.94× faster |
| operator.divmod | 3 elements | 594.2 | 304.0 | 1.95× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,480.0 | 1,780.0 | 1.96× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,460.0 | 17,060.0 | 1.96× faster |
| Output reuse: isnan | 8 × 3, float64 | 255.0 | 130.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,200.0 | 5,700.0 | 1.96× faster |
| logical and | 1,024 elements | 1,009.5 | 512.2 | 1.97× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,800.0 | 3,450.0 | 1.97× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,550.0 | 1,800.0 | 1.97× faster |
| floor | 3 elements | 234.7 | 118.8 | 1.98× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,630.0 | 17,010.0 | 1.98× faster |
| isfinite | 3 elements | 259.0 | 131.0 | 1.98× faster |
| ceil | 3 elements | 232.8 | 117.6 | 1.98× faster |
| unique | 1,024 elements | 12,361.5 | 6,242.2 | 1.98× faster |
| arange | 3 elements | 262.2 | 131.4 | 2.00× faster |
| isnan | 3 elements | 256.5 | 128.5 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 2,750.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,750.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 350.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 4,200.0 | 2.00× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,360.0 | 1,180.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 250.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 250.0 | 2.00× faster |
| in-place floor divide | 3 elements | 600.0 | 300.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: sin | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 170.0 | 2.00× faster |
| Output reuse: isinf | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: isfinite | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 280.0 | 2.00× faster |
| Output reuse: copysign | 512 × 3, float64 | 960.0 | 480.0 | 2.00× faster |
| hypot | 3 elements | 252.7 | 126.3 | 2.00× faster |
| round.decimals | 3 elements | 1,459.5 | 728.5 | 2.00× faster |
| isfinite | 1,024 elements | 466.5 | 232.5 | 2.01× faster |
| log | 3 elements | 271.0 | 135.0 | 2.01× faster |
| isinf | 3 elements | 260.0 | 129.5 | 2.01× faster |
| floor divide | 1,024 elements | 7,514.9 | 3,740.3 | 2.01× faster |
| integer pow | 1,024 elements, int64 | 1,306.7 | 649.1 | 2.01× faster |
| integer power | 1,024 elements, int64 | 1,307.2 | 649.0 | 2.01× faster |
| integer divmod | 3 elements, int64 | 580.3 | 288.1 | 2.01× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,900.0 | 1,435.0 | 2.02× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,500.0 | 4,700.0 | 2.02× faster |
| signbit | 1,024 elements | 421.0 | 208.0 | 2.02× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,100.0 | 3,000.0 | 2.03× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 2,700.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,500.0 | 2,700.0 | 2.04× faster |
| Array protocol: pickle | 3 int64 elements | 3,105.5 | 1,523.8 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,200.0 | 5,000.0 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,250.0 | 1,100.0 | 2.05× faster |
| squeeze | 1 × 16 × 64 | 243.5 | 119.0 | 2.05× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 880.0 | 430.0 | 2.05× faster |
| atleast 2d | 3 elements | 396.0 | 193.5 | 2.05× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,795.0 | 6,250.0 | 2.05× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,250.0 | 610.0 | 2.05× faster |
| atleast 2d | 1,024 elements | 395.5 | 193.0 | 2.05× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 820.0 | 400.0 | 2.05× faster |
| 3D vector component-wise division | pre-existing rows | 291.0 | 141.9 | 2.05× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,650.0 | 4,700.0 | 2.05× faster |
| 2D vector component-wise division | pre-existing rows | 286.1 | 139.3 | 2.05× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,600.0 | 2.06× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 330.0 | 160.0 | 2.06× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,550.0 | 2.06× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| around.decimals | 3 elements | 1,472.0 | 711.0 | 2.07× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,355.0 | 1,620.0 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,350.0 | 2.07× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 4,000.0 | 2.08× faster |
| Output reuse: power | 8 × 3, float64 | 550.0 | 265.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,300.0 | 2.08× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,190.0 | 3,940.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,500.0 | 2,640.0 | 2.08× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 239.0 | 114.7 | 2.08× faster |
| rint | 1,024 elements | 460.5 | 221.0 | 2.08× faster |
| result type | 1,024 elements | 143.5 | 68.8 | 2.09× faster |
| result type | 3 elements | 143.4 | 68.7 | 2.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,550.0 | 1,700.0 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,500.0 | 5,500.0 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,400.0 | 2.09× faster |
| Array method: max | 1,024 elements | 501.0 | 239.0 | 2.10× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 3,100.0 | 2.10× faster |
| less equal | 1,024 elements | 593.2 | 282.9 | 2.10× faster |
| integer multiply | 1,024 elements, int64 | 772.8 | 368.4 | 2.10× faster |
| greater | 1,024 elements | 596.7 | 284.3 | 2.10× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| integer operator.power | 1,024 elements, int64 | 1,332.1 | 634.3 | 2.10× faster |
| normalize | 1,024 elements | 1,899.8 | 904.1 | 2.10× faster |
| equal | 1,024 elements | 592.7 | 282.0 | 2.10× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 820.0 | 390.0 | 2.10× faster |
| Output reuse: fmax | 512 × 3, float64 | 820.0 | 390.0 | 2.10× faster |
| Output reuse: fmin | 512 × 3, float64 | 820.0 | 390.0 | 2.10× faster |
| full like | 1,024 elements | 839.0 | 399.0 | 2.10× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 516.5 | 245.5 | 2.10× faster |
| less | 1,024 elements | 593.5 | 281.8 | 2.11× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,950.0 | 1,400.0 | 2.11× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 980.0 | 465.0 | 2.11× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,240.0 | 1,060.0 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,970.0 | 930.0 | 2.12× faster |
| greater equal | 1,024 elements | 598.3 | 282.4 | 2.12× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 517.2 | 243.9 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 800.0 | 2.12× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,200.0 | 4,800.0 | 2.12× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 850.0 | 400.0 | 2.12× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 850.0 | 400.0 | 2.12× faster |
| operator.xor | 1,024 elements | 519.5 | 244.3 | 2.13× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 4,700.0 | 2.13× faster |
| shape | 3 elements | 165.0 | 77.5 | 2.13× faster |
| integer operator.power | 3 elements, int64 | 263.0 | 123.4 | 2.13× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| Output reuse: add | 512 × 3, float64 | 640.0 | 300.0 | 2.13× faster |
| Output reuse: subtract | 512 × 3, float64 | 640.0 | 300.0 | 2.13× faster |
| shape | 1,024 elements | 166.5 | 78.0 | 2.13× faster |
| Output reuse: exp | 512 × 3, float64 | 3,230.0 | 1,510.0 | 2.14× faster |
| linspace: dtype=float64 | 512 samples | 3,340.0 | 1,560.0 | 2.14× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| Output reuse: hypot | 8 × 3, float64 | 450.0 | 210.0 | 2.14× faster |
| repeat | 1,024 elements | 1,762.5 | 821.5 | 2.15× faster |
| copy | 1,024 elements | 512.0 | 238.5 | 2.15× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,350.0 | 2.15× faster |
| arccos | 3 elements | 239.2 | 111.3 | 2.15× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,900.0 | 4,600.0 | 2.15× faster |
| Output reuse: fabs | 8 × 3, float64 | 280.0 | 130.0 | 2.15× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 3,800.0 | 2.16× faster |
| tan | 1,024 elements | 3,715.6 | 1,721.7 | 2.16× faster |
| integer operator.remainder | 3 elements, int64 | 264.5 | 122.5 | 2.16× faster |
| sin | 3 elements | 237.5 | 109.9 | 2.16× faster |
| expm1 | 1,024 elements | 2,965.5 | 1,372.0 | 2.16× faster |
| Array method: min | 1,024 elements | 510.8 | 236.2 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 650.0 | 300.0 | 2.17× faster |
| Output reuse: add | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| Output reuse: divide | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| linalg.norm | 1,024 elements | 1,210.0 | 556.1 | 2.18× faster |
| cos | 3 elements | 233.2 | 107.1 | 2.18× faster |
| copy | 3 elements | 329.0 | 151.0 | 2.18× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,500.0 | 3,900.0 | 2.18× faster |
| maximum | 3 elements | 258.6 | 118.6 | 2.18× faster |
| integer absolute | 3 elements, int64 | 232.7 | 106.7 | 2.18× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,100.0 | 2.18× faster |
| where(condition): 1d | 512 elements | 1,180.0 | 540.0 | 2.19× faster |
| integer operator.subtract | 1,024 elements, int64 | 517.5 | 236.8 | 2.19× faster |
| integer abs | 3 elements, int64 | 233.0 | 106.6 | 2.19× faster |
| minimum | 3 elements | 259.3 | 118.6 | 2.19× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,050.0 | 2.19× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,360.0 | 1,990.0 | 2.19× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,550.0 | 5,720.0 | 2.19× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,010.0 | 460.0 | 2.20× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| exp | 1,024 elements | 2,311.5 | 1,050.0 | 2.20× faster |
| tan | 3 elements | 239.3 | 108.5 | 2.21× faster |
| Output reuse: multiply | 512 × 3, float64 | 640.0 | 290.0 | 2.21× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 302.5 | 137.0 | 2.21× faster |
| count nonzero | 3 elements | 217.5 | 98.5 | 2.21× faster |
| ones like | 1,024 elements | 980.0 | 443.0 | 2.21× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 450.0 | 2.22× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 450.0 | 2.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 899.9 | 2.22× faster |
| integer negative | 3 elements, int64 | 231.0 | 103.9 | 2.22× faster |
| Output reuse: sum | 512 × 3, float64 | 4,050.0 | 1,820.0 | 2.23× faster |
| Output reuse: subtract | 8 × 3, float64 | 390.0 | 175.0 | 2.23× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,250.0 | 1,900.0 | 2.24× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,010.0 | 450.0 | 2.24× faster |
| integer operator.add | 3 elements, int64 | 259.6 | 115.6 | 2.25× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,190.0 | 2,310.0 | 2.25× faster |
| operator.floordiv | 3 elements | 290.6 | 129.3 | 2.25× faster |
| integer positive | 3 elements, int64 | 228.9 | 101.8 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 899.9 | 400.0 | 2.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 450.0 | 200.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| sign | 3 elements | 237.3 | 105.3 | 2.25× faster |
| bitwise invert | 3 elements | 232.8 | 103.3 | 2.25× faster |
| invert | 3 elements | 233.8 | 103.4 | 2.26× faster |
| integer operator.multiply | 1,024 elements, int64 | 794.6 | 351.4 | 2.26× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,300.0 | 1,900.0 | 2.26× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,000.0 | 5,300.0 | 2.26× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 750.0 | 2.27× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,020.0 | 450.0 | 2.27× faster |
| logical not | 3 elements | 236.1 | 104.1 | 2.27× faster |
| Output reuse: cos | 512 × 3, float64 | 4,175.0 | 1,840.0 | 2.27× faster |
| arctan | 1,024 elements | 3,595.5 | 1,582.5 | 2.27× faster |
| transpose | 1 × 3 | 277.5 | 122.0 | 2.27× faster |
| positive | 3 elements | 232.9 | 102.3 | 2.28× faster |
| indices | 32 × 32 | 2,269.0 | 996.5 | 2.28× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 570.0 | 250.0 | 2.28× faster |
| bitwise not | 3 elements | 236.6 | 103.7 | 2.28× faster |
| integer operator.multiply | 3 elements, int64 | 261.7 | 114.5 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 350.0 | 2.29× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 350.0 | 2.29× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 350.0 | 2.29× faster |
| Output reuse: vecdot | 8 × 3, float64 | 640.0 | 280.0 | 2.29× faster |
| Output reuse: multiply | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| integer operator.less | 3 elements, int64 | 291.1 | 126.8 | 2.30× faster |
| integer positive | 1,024 elements, int64 | 427.2 | 185.9 | 2.30× faster |
| operator.left shift | 3 elements | 286.4 | 124.6 | 2.30× faster |
| Arguments: interp period | 512 elements | 10,855.0 | 4,720.0 | 2.30× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| operator.xor | 3 elements | 290.1 | 126.1 | 2.30× faster |
| integer operator.equal | 3 elements, int64 | 291.2 | 126.4 | 2.30× faster |
| operator.right shift | 3 elements | 285.3 | 123.8 | 2.30× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| cos | 1,024 elements | 2,845.2 | 1,230.4 | 2.31× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,850.0 | 800.0 | 2.31× faster |
| integer minimum | 3 elements, int64 | 247.9 | 107.2 | 2.31× faster |
| linspace: retstep=True | 512 samples | 3,055.0 | 1,320.0 | 2.31× faster |
| integer operator.not equal | 3 elements, int64 | 293.0 | 126.5 | 2.32× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,020.0 | 440.0 | 2.32× faster |
| integer operator.greater equal | 3 elements, int64 | 293.5 | 126.6 | 2.32× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 5,300.0 | 2.32× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,500.0 | 2,800.0 | 2.32× faster |
| integer operator.less equal | 3 elements, int64 | 292.1 | 125.5 | 2.33× faster |
| integer operator.bitwise or | 3 elements, int64 | 289.2 | 124.2 | 2.33× faster |
| transpose | 16 × 64 | 284.5 | 122.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 2,100.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 300.0 | 2.33× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 2,100.0 | 2.33× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 630.0 | 270.0 | 2.33× faster |
| Output reuse: round | 8 × 3, float64 | 630.0 | 270.0 | 2.33× faster |
| integer operator.greater | 3 elements, int64 | 292.4 | 125.2 | 2.34× faster |
| integer operator.bitwise and | 3 elements, int64 | 292.2 | 125.1 | 2.34× faster |
| bool | scalar 3 | 180.0 | 77.0 | 2.34× faster |
| integer maximum | 3 elements, int64 | 250.6 | 107.1 | 2.34× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,350.0 | 6,550.0 | 2.34× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,150.0 | 2.35× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,350.0 | 1,000.0 | 2.35× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,350.0 | 1,000.0 | 2.35× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| bool | scalar 1,024 | 182.0 | 77.0 | 2.36× faster |
| unravel index | 3 elements | 500.0 | 211.5 | 2.36× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,600.0 | 4,900.0 | 2.37× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,350.0 | 2.37× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.0 | 6,450.0 | 2.37× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,150.0 | 4,700.0 | 2.37× faster |
| Array method: all | 1,024 elements | 1,138.9 | 479.9 | 2.37× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,515.0 | 5,270.0 | 2.37× faster |
| variable-count repeat | 8 elements, float64, reversed | 950.0 | 400.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,450.0 | 6,500.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,500.0 | 6,500.0 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,500.0 | 6,500.0 | 2.38× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,300.0 | 6,400.0 | 2.39× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,300.0 | 6,400.0 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 250.0 | 2.40× faster |
| Output reuse: remainder | 8 × 3, float64 | 600.0 | 250.0 | 2.40× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,345.0 | 560.0 | 2.40× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,400.0 | 6,400.0 | 2.41× faster |
| column stack | 1,024 elements | 2,205.5 | 916.5 | 2.41× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,700.0 | 2.41× faster |
| Arguments: tobytes order | 8 × 3, float64 | 265.0 | 110.0 | 2.41× faster |
| absolute | 3 elements | 236.9 | 98.2 | 2.41× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 1,200.0 | 2.42× faster |
| abs | 3 elements | 236.9 | 97.9 | 2.42× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,300.0 | 2.42× faster |
| 3D vector absolute value | pre-existing rows | 238.4 | 98.2 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 850.0 | 350.0 | 2.43× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| sqrt | 3 elements | 228.4 | 93.6 | 2.44× faster |
| frombuffer.offset | 1,024 elements | 326.0 | 133.5 | 2.44× faster |
| Arguments: index range | 512 × 3, float64 | 17,100.0 | 7,000.0 | 2.44× faster |
| 2D vector absolute value | pre-existing rows | 239.5 | 98.0 | 2.44× faster |
| integer operator.positive | 1,024 elements, int64 | 440.1 | 179.9 | 2.45× faster |
| arcsin | 1,024 elements | 4,232.0 | 1,729.0 | 2.45× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,170.0 | 2,520.0 | 2.45× faster |
| Array method: max | 3 elements | 378.3 | 154.5 | 2.45× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,450.0 | 1,000.0 | 2.45× faster |
| linspace: dtype=bool | 512 samples | 3,755.0 | 1,530.0 | 2.45× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,500.0 | 6,300.0 | 2.46× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,500.0 | 6,300.0 | 2.46× faster |
| integer operator.subtract | 3 elements, int64 | 287.9 | 117.0 | 2.46× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,450.0 | 1,400.0 | 2.46× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,500.0 | 2.47× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 370.0 | 150.0 | 2.47× faster |
| where | 1,024 elements | 1,101.8 | 446.5 | 2.47× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,800.0 | 6,400.0 | 2.47× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,300.0 | 930.0 | 2.47× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,400.0 | 3,800.0 | 2.47× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,600.0 | 6,300.0 | 2.48× faster |
| isclose | 1,024 elements | 10,668.5 | 4,299.0 | 2.48× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,900.0 | 6,400.0 | 2.48× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,900.0 | 6,400.0 | 2.48× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 410.0 | 165.0 | 2.48× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,800.0 | 6,350.0 | 2.49× faster |
| negative | 3 elements | 236.0 | 94.6 | 2.49× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,600.0 | 6,250.0 | 2.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,500.0 | 2,600.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| in-place bitwise or | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Output reuse: minimum | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Output reuse: fmax | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Output reuse: fmin | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| log1p | 3 elements | 374.5 | 149.0 | 2.51× faster |
| frombuffer.offset | 3 elements | 335.5 | 133.0 | 2.52× faster |
| fliplr | 1,024 elements | 265.0 | 105.0 | 2.52× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 3,600.0 | 2.53× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,500.0 | 2.53× faster |
| Array method: min | 3 elements | 383.8 | 151.4 | 2.54× faster |
| take | 1,024 elements | 2,449.5 | 963.5 | 2.54× faster |
| linspace: dtype=int64 | 512 samples | 4,120.0 | 1,620.0 | 2.54× faster |
| remainder | 1,024 elements | 7,525.7 | 2,958.0 | 2.54× faster |
| integer operator.positive | 3 elements, int64 | 243.6 | 95.6 | 2.55× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,550.0 | 1,000.0 | 2.55× faster |
| fliplr | 3 elements | 268.0 | 105.0 | 2.55× faster |
| mod | 1,024 elements | 7,526.3 | 2,941.1 | 2.56× faster |
| 3D vector unary plus | pre-existing rows | 244.7 | 95.6 | 2.56× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,500.0 | 2.56× faster |
| nonzero | 3 elements | 395.5 | 154.0 | 2.57× faster |
| 2D vector unary plus | pre-existing rows | 245.1 | 95.4 | 2.57× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 350.0 | 2.57× faster |
| arccos | 1,024 elements | 4,557.7 | 1,767.9 | 2.58× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,450.0 | 2,500.0 | 2.58× faster |
| integer operator.invert | 3 elements, int64 | 243.1 | 94.0 | 2.59× faster |
| logical xor | 1,024 elements | 921.0 | 355.3 | 2.59× faster |
| integer operator.negative | 3 elements, int64 | 245.4 | 94.6 | 2.59× faster |
| logical or | 1,024 elements | 1,017.0 | 391.7 | 2.60× faster |
| integer operator.absolute | 3 elements, int64 | 241.5 | 92.9 | 2.60× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 2,300.0 | 2.61× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,830.0 | 700.0 | 2.61× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,850.0 | 4,530.0 | 2.62× faster |
| Output reuse: sin | 512 × 3, float64 | 4,530.0 | 1,730.0 | 2.62× faster |
| Array protocol: iter | 1,024 int64 elements | 19,292.0 | 7,349.3 | 2.63× faster |
| Output reuse: maximum | 8 × 3, float64 | 395.0 | 150.0 | 2.63× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,480.0 | 2,840.0 | 2.63× faster |
| int64 | scalar 3 | 196.5 | 74.5 | 2.64× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,600.0 | 2,500.0 | 2.64× faster |
| int64 | scalar 1,024 | 198.0 | 75.0 | 2.64× faster |
| sum method: out | 8 × 4 × 3, float64 | 980.0 | 370.0 | 2.65× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,662.5 | 7,417.6 | 2.65× faster |
| intp | scalar 1,024 | 197.5 | 74.5 | 2.65× faster |
| variable-count repeat | 8 elements, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 750.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 900.0 | 2.67× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 5,500.0 | 2.67× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,150.0 | 2,300.0 | 2.67× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,150.0 | 2,300.0 | 2.67× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 5,600.0 | 2.68× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,160.0 | 2,670.0 | 2.68× faster |
| Array method: prod | 3 elements | 441.5 | 164.5 | 2.68× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,200.0 | 2,300.0 | 2.70× faster |
| divmod | 3 elements | 568.1 | 210.7 | 2.70× faster |
| integer true divide | 1,024 elements, int64 | 1,696.3 | 628.5 | 2.70× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 503.1 | 186.4 | 2.70× faster |
| sinh | 1,024 elements | 4,933.0 | 1,824.5 | 2.70× faster |
| reshape | 1,024 elements | 454.5 | 168.0 | 2.71× faster |
| Arguments: tobytes order | 512 × 3, float64 | 975.0 | 360.0 | 2.71× faster |
| integer divide | 1,024 elements, int64 | 1,704.3 | 628.1 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,150.0 | 4,100.0 | 2.72× faster |
| Arguments: index range | 8 × 3, float64 | 1,225.0 | 450.0 | 2.72× faster |
| Arguments: reshape copy | 512 × 3, float64 | 980.0 | 360.0 | 2.72× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,000.0 | 2,200.0 | 2.73× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,000.0 | 2,200.0 | 2.73× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,200.0 | 2.73× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,050.0 | 4,050.0 | 2.73× faster |
| 2D vector addition | indexed row, tuple as right operand | 509.3 | 186.2 | 2.74× faster |
| intp | scalar 3 | 205.5 | 75.0 | 2.74× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 515.6 | 187.8 | 2.75× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 520.0 | 189.3 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,500.0 | 2.76× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,800.0 | 2,100.0 | 2.76× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 1,700.0 | 2.76× faster |
| diag | 32 elements | 985.0 | 356.0 | 2.77× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,300.0 | 2.77× faster |
| matmul | 1,024 elements | 901.0 | 324.7 | 2.77× faster |
| where(condition): 2d | 512 × 2 | 4,530.0 | 1,630.0 | 2.78× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,350.0 | 4,080.0 | 2.78× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,300.0 | 2.78× faster |
| array equal | 3 elements | 889.5 | 319.5 | 2.78× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 516.5 | 185.3 | 2.79× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,300.0 | 2.79× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,300.0 | 2.79× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,600.0 | 3,800.0 | 2.79× faster |
| Array method: sum | 1,024 elements | 583.7 | 208.6 | 2.80× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,250.0 | 2.80× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,500.0 | 2.80× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 560.0 | 200.0 | 2.80× faster |
| 2D vector addition | indexed row, tuple as left operand | 518.9 | 184.9 | 2.81× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 507.2 | 180.1 | 2.82× faster |
| array equiv | 3 elements | 1,093.5 | 388.0 | 2.82× faster |
| unravel index | 1,024 elements | 1,945.0 | 690.0 | 2.82× faster |
| squared distance | 1,024 elements | 1,356.3 | 480.8 | 2.82× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,325.0 | 4,715.0 | 2.83× faster |
| Array method: any | 3 elements | 750.5 | 265.5 | 2.83× faster |
| Output reuse: less equal | 8 × 3, float64 | 410.0 | 145.0 | 2.83× faster |
| linspace: endpoint=False | 512 samples | 2,860.0 | 1,010.0 | 2.83× faster |
| variable-count repeat | 8 elements, float64, contiguous | 850.0 | 300.0 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,250.0 | 1,500.0 | 2.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 850.0 | 300.0 | 2.83× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 850.0 | 300.0 | 2.83× faster |
| allclose | 1,024 elements | 11,957.5 | 4,219.5 | 2.83× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,100.0 | 2,500.0 | 2.84× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 505.9 | 178.0 | 2.84× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 535.5 | 188.4 | 2.84× faster |
| 3D vector addition | indexed row, tuple as right operand | 535.4 | 188.3 | 2.84× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 740.0 | 260.0 | 2.85× faster |
| Output reuse: var | 512 × 3, float64 | 13,220.0 | 4,640.0 | 2.85× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,700.0 | 2,000.0 | 2.85× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,250.0 | 5,000.0 | 2.85× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 4,900.0 | 2.86× faster |
| Output reuse: copysign | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Output reuse: equal | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 699.9 | 2.86× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,743.0 | 609.1 | 2.86× faster |
| 3D vector negation | pre-existing rows | 251.7 | 87.9 | 2.86× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,600.1 | 2,300.0 | 2.87× faster |
| 2D vector negation | pre-existing rows | 250.0 | 87.1 | 2.87× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,100.0 | 2.87× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,100.0 | 2.87× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,750.0 | 2,000.0 | 2.88× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,750.0 | 2,000.0 | 2.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,400.0 | 2.88× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 544.0 | 189.2 | 2.88× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 1,250.0 | 2.88× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 259.5 | 90.0 | 2.88× faster |
| Output reuse: clip | 8 × 3, float64 | 1,240.0 | 430.0 | 2.88× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 540.2 | 187.3 | 2.88× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 3,700.0 | 2.89× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,490.0 | 1,550.0 | 2.90× faster |
| log2 | 1,024 elements | 3,138.5 | 1,081.0 | 2.90× faster |
| diag | 3 elements | 743.5 | 256.0 | 2.90× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,487.0 | 3,943.5 | 2.91× faster |
| Output reuse: log | 512 × 3, float64 | 4,530.0 | 1,550.0 | 2.92× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 560.0 | 191.6 | 2.92× faster |
| 3D vector addition | indexed row, tuple as left operand | 545.4 | 186.5 | 2.92× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 532.5 | 182.0 | 2.93× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| Output reuse: not equal | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| Output reuse: less | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| Output reuse: greater | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| Output reuse: greater equal | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| eye | 32 × 32 | 1,024.0 | 349.5 | 2.93× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 440.0 | 150.0 | 2.93× faster |
| array equiv | 1,024 elements | 1,546.5 | 527.0 | 2.93× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 531.0 | 180.9 | 2.94× faster |
| Arguments: reshape copy | 8 × 3, float64 | 690.0 | 235.0 | 2.94× faster |
| vstack | 1,024 elements | 1,841.0 | 626.0 | 2.94× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,060.0 | 2,390.0 | 2.95× faster |
| array equal | 1,024 elements | 1,362.0 | 461.0 | 2.95× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,500.0 | 2,200.0 | 2.95× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,500.0 | 2,200.0 | 2.95× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 760.0 | 2.96× faster |
| Array method: astype | 1,024 elements | 631.5 | 212.9 | 2.97× faster |
| Arguments: index tuple | 8 × 3, float64 | 920.0 | 310.0 | 2.97× faster |
| Arguments: index tuple | 512 × 3, float64 | 920.0 | 310.0 | 2.97× faster |
| clip | 1,024 elements | 1,924.1 | 648.3 | 2.97× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,315.0 | 780.0 | 2.97× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 950.0 | 320.0 | 2.97× faster |
| log1p | 1,024 elements | 4,870.5 | 1,638.5 | 2.97× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,100.0 | 370.0 | 2.97× faster |
| Arguments: var correction | 512 × 3, float64 | 13,375.0 | 4,490.0 | 2.98× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,320.0 | 4,470.0 | 2.98× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,390.0 | 4,490.0 | 2.98× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,675.0 | 560.0 | 2.99× faster |
| eye | 2 × 2 | 728.5 | 243.0 | 3.00× faster |
| log | 1,024 elements | 3,230.5 | 1,077.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,200.0 | 400.0 | 3.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,845.0 | 615.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place power | 3 elements | 300.0 | 100.0 | 3.00× faster |
| in-place left shift | 3 elements | 600.0 | 200.0 | 3.00× faster |
| column stack | 3 elements | 1,275.0 | 424.5 | 3.00× faster |
| random.rand | 1,024 elements | 3,805.5 | 1,266.5 | 3.00× faster |
| outer | 1,024 elements | 7,266.0 | 2,410.0 | 3.01× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,650.0 | 2,200.0 | 3.02× faster |
| arctan2 | 1,024 elements | 8,659.9 | 2,864.1 | 3.02× faster |
| sort | 3 elements, non-monotonic | 591.5 | 195.5 | 3.03× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,270.0 | 750.0 | 3.03× faster |
| random.rand | 3 elements | 386.5 | 127.5 | 3.03× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,855.0 | 610.0 | 3.04× faster |
| Arguments: searchsorted right | 8 elements | 640.0 | 210.0 | 3.05× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,060.0 | 1,330.0 | 3.05× faster |
| Output reuse: std | 512 × 3, float64 | 13,765.0 | 4,480.0 | 3.07× faster |
| Output reuse: positive | 512 × 3, float64 | 800.0 | 260.0 | 3.08× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,540.0 | 500.0 | 3.08× faster |
| reshape | 3 elements | 472.5 | 153.0 | 3.09× faster |
| matmul | 3 elements | 482.2 | 156.1 | 3.09× faster |
| 2D vector addition | existing row, tuple as right operand | 424.7 | 137.1 | 3.10× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,550.0 | 500.0 | 3.10× faster |
| trace | 32 × 32 | 710.5 | 229.0 | 3.10× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 421.7 | 135.5 | 3.11× faster |
| 2D vector addition | existing row, tuple as left operand | 421.8 | 135.0 | 3.12× faster |
| Output reuse: mean | 512 × 3, float64 | 5,250.0 | 1,680.0 | 3.12× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,660.0 | 1,490.0 | 3.13× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,950.0 | 1,900.0 | 3.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 1,500.0 | 3.13× faster |
| operator.matmul | 1,024 elements | 918.0 | 291.0 | 3.15× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,335.0 | 740.0 | 3.16× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 429.0 | 135.8 | 3.16× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 950.0 | 300.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 950.0 | 300.0 | 3.17× faster |
| diff | 1,024 elements | 1,564.0 | 493.5 | 3.17× faster |
| isneginf | 1,024 elements | 1,309.0 | 412.5 | 3.17× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,240.0 | 390.0 | 3.18× faster |
| vstack | 3 elements | 1,345.5 | 423.0 | 3.18× faster |
| Arguments: take clip | 512 × 3, float64 | 3,690.0 | 1,160.0 | 3.18× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,050.0 | 1,900.0 | 3.18× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 250.0 | 3.20× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 800.0 | 250.0 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 250.0 | 3.20× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,570.0 | 490.0 | 3.20× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,910.0 | 4,320.0 | 3.22× faster |
| Arguments: std correction | 512 × 3, float64 | 13,910.0 | 4,315.0 | 3.22× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,940.0 | 4,320.0 | 3.23× faster |
| random.uniform | 1,024 elements | 4,581.5 | 1,417.5 | 3.23× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,720.0 | 530.0 | 3.25× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 447.7 | 137.7 | 3.25× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,390.0 | 1,350.0 | 3.25× faster |
| count nonzero | 1,024 elements | 583.5 | 179.0 | 3.26× faster |
| trace | 1 × 3 | 698.0 | 214.0 | 3.26× faster |
| 3D vector addition | existing row, tuple as left operand | 445.2 | 136.4 | 3.26× faster |
| 3D vector addition | existing row, tuple as right operand | 452.9 | 138.4 | 3.27× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 6,200.0 | 3.27× faster |
| determinant | 32 × 32 | 6,320.4 | 1,923.0 | 3.29× faster |
| diff | 3 elements | 1,279.5 | 389.0 | 3.29× faster |
| 2D vector subtraction | existing row, tuple as right operand | 455.4 | 138.4 | 3.29× faster |
| linalg.det | 32 × 32 | 6,406.7 | 1,945.7 | 3.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,600.0 | 1,700.0 | 3.29× faster |
| Array protocol: iter | 3 int64 elements | 391.6 | 118.8 | 3.30× faster |
| Output reuse: stack | 8 × 3, float64 | 1,620.0 | 490.0 | 3.31× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 450.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 6,000.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 899.9 | 3.33× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,735.0 | 520.0 | 3.34× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,700.0 | 1,700.0 | 3.35× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,880.0 | 560.0 | 3.36× faster |
| cumprod | 1,024 elements | 4,276.2 | 1,272.3 | 3.36× faster |
| integer divide | 3 elements, int64 | 533.9 | 158.7 | 3.36× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 432.1 | 127.6 | 3.39× faster |
| Arguments: unique equal nan | 512 elements | 7,730.0 | 2,280.0 | 3.39× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 449.5 | 132.3 | 3.40× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,735.0 | 510.0 | 3.40× faster |
| integer true divide | 3 elements, int64 | 538.9 | 158.3 | 3.40× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 467.5 | 137.3 | 3.40× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 2,700.0 | 3.41× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 2,700.0 | 3.41× faster |
| 2D vector subtraction | existing row, tuple as left operand | 467.5 | 137.1 | 3.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| dot | 1,024 elements | 822.9 | 240.2 | 3.43× faster |
| ravel multi index | 3 elements | 610.0 | 178.0 | 3.43× faster |
| meshgrid | two 32-element vectors | 6,999.5 | 2,035.5 | 3.44× faster |
| 3D vector subtraction | existing row, tuple as right operand | 483.2 | 140.5 | 3.44× faster |
| inner | 1,024 elements | 950.0 | 276.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,630.0 | 1,340.0 | 3.46× faster |
| positive | 1,024 elements | 645.1 | 185.9 | 3.47× faster |
| empty like | 1,024 elements | 416.5 | 120.0 | 3.47× faster |
| integer operator.matmul | 3 elements, int64 | 469.7 | 135.1 | 3.48× faster |
| 3D vector subtraction | existing row, tuple as left operand | 479.7 | 137.9 | 3.48× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,650.0 | 3,050.0 | 3.49× faster |
| rollaxis | 1 × 3 | 515.5 | 147.5 | 3.49× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise xor | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 799.9 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 599.9 | 3.50× faster |
| distance | 1,024 elements | 1,799.8 | 513.7 | 3.50× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,400.0 | 2,950.0 | 3.53× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,695.0 | 480.0 | 3.53× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,240.0 | 1,200.0 | 3.53× faster |
| rollaxis | 16 × 64 | 519.5 | 147.0 | 3.53× faster |
| sin | 1,024 elements | 4,111.5 | 1,162.9 | 3.54× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,960.0 | 1,120.0 | 3.54× faster |
| broadcast arrays | 3 elements | 820.5 | 231.5 | 3.54× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,090.0 | 2,000.0 | 3.54× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 450.0 | 126.8 | 3.55× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 471.4 | 132.8 | 3.55× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,550.0 | 1,000.0 | 3.55× faster |
| moveaxis | 16 × 64 | 1,672.5 | 470.5 | 3.55× faster |
| broadcast arrays | 1,024 elements | 823.0 | 231.5 | 3.56× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| all | 1,024 elements | 1,565.4 | 438.4 | 3.57× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,110.0 | 310.0 | 3.58× faster |
| take | 3 elements | 618.0 | 172.5 | 3.58× faster |
| Output reuse: prod | 512 × 3, float64 | 3,840.0 | 1,070.0 | 3.59× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 2,700.0 | 3.59× faster |
| moveaxis | 1 × 3 | 1,688.5 | 469.5 | 3.60× faster |
| identity | 32 × 32 | 1,351.5 | 375.5 | 3.60× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,120.0 | 310.0 | 3.61× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,450.0 | 400.0 | 3.62× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 580.0 | 160.0 | 3.62× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 466.5 | 128.5 | 3.63× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,000.0 | 1,100.0 | 3.64× faster |
| vecdot | 3 elements | 444.0 | 122.0 | 3.64× faster |
| Arguments: astype dtype | 512 × 3, float64 | 910.0 | 250.0 | 3.64× faster |
| stack | 1,024 elements | 1,928.0 | 529.1 | 3.64× faster |
| where | 3 elements | 488.9 | 133.5 | 3.66× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 2,700.0 | 3.67× faster |
| arcsinh | 1,024 elements | 6,732.0 | 1,832.5 | 3.67× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,820.0 | 2,670.0 | 3.68× faster |
| flatnonzero | 3 elements | 761.5 | 206.5 | 3.69× faster |
| Output reuse: take | 512 × 3, float64 | 3,470.0 | 940.0 | 3.69× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,535.0 | 1,495.0 | 3.70× faster |
| squared length | 1,024 elements | 856.5 | 230.7 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,300.0 | 350.0 | 3.71× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,600.0 | 700.0 | 3.71× faster |
| Arguments: full like shape | 8 × 3, float64 | 820.0 | 220.0 | 3.73× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 750.0 | 200.0 | 3.75× faster |
| in-place bitwise and | 1,024 elements | 750.0 | 200.0 | 3.75× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,650.0 | 440.0 | 3.75× faster |
| Output reuse: argmin | 8 × 3, float64 | 640.0 | 170.0 | 3.76× faster |
| Output reuse: argmax | 8 × 3, float64 | 640.0 | 170.0 | 3.76× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 810.0 | 215.0 | 3.77× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,550.0 | 410.0 | 3.78× faster |
| argmax | 1,024 elements | 1,198.5 | 315.5 | 3.80× faster |
| cross | 1,024 × 3 | 16,934.5 | 4,454.1 | 3.80× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,635.0 | 430.0 | 3.80× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,680.0 | 1,230.0 | 3.80× faster |
| degrees | 1,024 elements | 1,214.8 | 318.3 | 3.82× faster |
| rad2deg | 1,024 elements | 1,211.4 | 316.4 | 3.83× faster |
| full | 3 elements | 482.0 | 125.5 | 3.84× faster |
| identity | 2 × 2 | 1,036.0 | 269.0 | 3.85× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 700.0 | 3.86× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| Array protocol: repr | 1,024 int64 elements | 15,791.0 | 4,070.6 | 3.88× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,910.0 | 750.0 | 3.88× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,540.0 | 1,680.0 | 3.89× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,870.0 | 480.0 | 3.90× faster |
| Arguments: ones like shape | 8 × 3, float64 | 840.0 | 215.0 | 3.91× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,810.0 | 460.0 | 3.93× faster |
| stack | 3 elements | 1,356.9 | 344.7 | 3.94× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,320.0 | 335.0 | 3.94× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 790.0 | 200.0 | 3.95× faster |
| unique: return index | 512 elements | 13,190.0 | 3,325.0 | 3.97× faster |
| broadcast shapes | 1,024 elements | 811.0 | 204.0 | 3.98× faster |
| operator.matmul | 3 elements | 479.5 | 120.5 | 3.98× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,110.0 | 530.0 | 3.98× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,190.0 | 550.0 | 3.98× faster |
| full like | 3 elements | 647.5 | 162.5 | 3.98× faster |
| isposinf | 1,024 elements | 1,649.5 | 412.5 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 650.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 399.9 | 4.00× faster |
| interp.unordered | 3 elements | 644.5 | 161.0 | 4.00× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,610.0 | 400.0 | 4.03× faster |
| broadcast shapes | 3 elements | 825.5 | 204.0 | 4.05× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,405.0 | 1,330.0 | 4.06× faster |
| sin out | 512 elements | 2,730.0 | 670.0 | 4.07× faster |
| searchsorted | 3 elements | 595.0 | 145.5 | 4.09× faster |
| integer operator.true divide | 3 elements, int64 | 573.1 | 139.7 | 4.10× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,395.0 | 340.0 | 4.10× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,450.0 | 350.0 | 4.14× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,515.0 | 1,330.0 | 4.15× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,750.0 | 420.0 | 4.17× faster |
| ptp | 1,024 elements | 1,621.0 | 389.0 | 4.17× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,800.0 | 3,300.0 | 4.18× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,735.0 | 1,130.0 | 4.19× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.0 | 510.0 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| Array method: sum | 3 elements | 379.0 | 89.9 | 4.22× faster |
| cumsum | 1,024 elements | 4,253.0 | 1,008.5 | 4.22× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,775.0 | 420.0 | 4.23× faster |
| interp | 3 elements | 643.0 | 151.5 | 4.24× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,550.0 | 600.0 | 4.25× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 850.0 | 200.0 | 4.25× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,550.0 | 600.0 | 4.25× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,150.0 | 270.0 | 4.26× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| ix  | 1,024 elements | 1,479.1 | 342.6 | 4.32× faster |
| Array method: all | 3 elements | 648.3 | 149.9 | 4.32× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,600.0 | 600.0 | 4.33× faster |
| Array method: mean | 1,024 elements | 1,595.5 | 366.5 | 4.35× faster |
| repeat | 3 elements | 617.0 | 141.5 | 4.36× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 400.0 | 4.38× faster |
| around | 1,024 elements | 938.0 | 214.0 | 4.38× faster |
| log10 | 1,024 elements | 4,726.5 | 1,077.5 | 4.39× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,200.0 | 500.0 | 4.40× faster |
| round | 1,024 elements | 813.1 | 184.0 | 4.42× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,830.0 | 1,545.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| Array protocol: contains | 1,024 int64 elements | 1,150.5 | 259.7 | 4.43× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,980.0 | 6,950.0 | 4.46× faster |
| 2D vector cross product | pre-existing rows | 316.3 | 70.8 | 4.47× faster |
| expand dims | 1,024 elements | 1,029.0 | 230.0 | 4.47× faster |
| ix  | 3 elements | 1,468.9 | 328.1 | 4.48× faster |
| broadcast to | 3 elements | 1,478.0 | 329.5 | 4.49× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,410.0 | 760.0 | 4.49× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,410.0 | 760.0 | 4.49× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 3,000.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 400.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 900.0 | 200.0 | 4.50× faster |
| interp.unordered | 1,024 elements | 48,238.5 | 10,712.5 | 4.50× faster |
| broadcast to | 1,024 elements | 1,493.0 | 330.0 | 4.52× faster |
| expand dims | 3 elements | 1,034.5 | 228.5 | 4.53× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 700.0 | 4.57× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,510.0 | 6,865.0 | 4.59× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 500.0 | 4.60× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,210.0 | 480.0 | 4.60× faster |
| nansum | 1,024 elements, finite/NaN | 4,421.0 | 959.0 | 4.61× faster |
| Array method: any | 1,024 elements | 1,213.0 | 262.5 | 4.62× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,850.0 | 400.0 | 4.62× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,560.0 | 550.0 | 4.65× faster |
| argmax | 3 elements | 671.0 | 144.0 | 4.66× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 750.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,570.0 | 550.0 | 4.67× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,880.0 | 5,920.0 | 4.71× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,460.0 | 310.0 | 4.71× faster |
| argmin | 3 elements | 670.5 | 142.0 | 4.72× faster |
| ravel multi index | 1,024 elements | 3,667.5 | 776.5 | 4.72× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,330.0 | 705.0 | 4.72× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 550.0 | 4.73× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,905.0 | 610.0 | 4.76× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,550.0 | 325.0 | 4.77× faster |
| std | 1,024 elements | 5,911.0 | 1,237.5 | 4.78× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,580.0 | 330.0 | 4.79× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,930.0 | 2,070.0 | 4.80× faster |
| hstack | 1,024 elements | 1,569.3 | 324.9 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,500.0 | 310.0 | 4.84× faster |
| split | 3 elements | 3,639.0 | 751.5 | 4.84× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,940.0 | 2,050.0 | 4.85× faster |
| split | 1,024 elements | 4,229.0 | 870.5 | 4.86× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,615.0 | 5,890.0 | 4.86× faster |
| inner | 3 elements | 513.0 | 105.5 | 4.86× faster |
| array split | 1,024 elements | 3,827.0 | 786.0 | 4.87× faster |
| fabs | 1,024 elements | 1,553.0 | 318.5 | 4.88× faster |
| array split | 3 elements | 3,219.0 | 658.5 | 4.89× faster |
| around | 3 elements | 671.0 | 136.5 | 4.92× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,800.0 | 2,800.0 | 4.93× faster |
| zeros like | 1,024 elements | 855.7 | 173.4 | 4.93× faster |
| meshgrid | two 3-element vectors | 6,401.5 | 1,290.0 | 4.96× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,800.0 | 4.96× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 999.9 | 200.0 | 5.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 2,800.0 | 5.00× faster |
| zeros like: dtype=bool | 8 elements | 750.0 | 150.0 | 5.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,500.0 | 500.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 100.0 | 5.00× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,190.0 | 5,030.0 | 5.01× faster |
| amin | 1,024 elements | 978.9 | 195.2 | 5.01× faster |
| amax | 1,024 elements | 979.7 | 195.2 | 5.02× faster |
| sum | 1,024 elements | 1,105.8 | 219.9 | 5.03× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,505.0 | 5,030.0 | 5.07× faster |
| argsort | 3 elements, non-monotonic | 784.5 | 154.5 | 5.08× faster |
| Output reuse: amin | 8 × 3, float64 | 1,280.0 | 250.0 | 5.12× faster |
| Output reuse: amax | 8 × 3, float64 | 1,280.0 | 250.0 | 5.12× faster |
| Output reuse: logical and | 8 × 3, float64 | 925.0 | 180.0 | 5.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 350.0 | 5.14× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 2,800.0 | 5.14× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,700.0 | 5.15× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,700.0 | 5.15× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,375.0 | 460.0 | 5.16× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,475.0 | 1,060.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,790.0 | 4,990.0 | 5.17× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,885.0 | 4,980.0 | 5.20× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,000.0 | 5.20× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,650.0 | 2,800.0 | 5.23× faster |
| zeros like: dtype=float | 512 elements | 890.0 | 170.0 | 5.24× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,150.0 | 2,700.0 | 5.24× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,910.0 | 555.0 | 5.24× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,150.0 | 600.0 | 5.25× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,525.0 | 5,050.0 | 5.25× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,680.0 | 5,050.0 | 5.28× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,300.0 | 2,700.0 | 5.30× faster |
| Array method: mean | 3 elements | 1,333.0 | 251.5 | 5.30× faster |
| array | 1,024 elements | 20,993.5 | 3,942.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 2,700.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 599.9 | 5.33× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,710.0 | 320.0 | 5.34× faster |
| nonzero | 1,024 elements | 2,962.5 | 554.0 | 5.35× faster |
| zeros like: dtype=int | 512 elements | 910.0 | 170.0 | 5.35× faster |
| zeros like: dtype=float | 8 elements | 750.0 | 140.0 | 5.36× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,700.0 | 5.37× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,150.0 | 400.0 | 5.38× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,975.0 | 5,010.0 | 5.38× faster |
| dot | 3 elements | 389.2 | 71.9 | 5.41× faster |
| zeros like: dtype=int | 8 elements | 760.0 | 140.0 | 5.43× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,225.0 | 5,000.0 | 5.45× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,090.0 | 200.0 | 5.45× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,325.0 | 610.0 | 5.45× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,750.0 | 2,700.0 | 5.46× faster |
| zeros like: dtype=bool | 512 elements | 820.0 | 150.0 | 5.47× faster |
| 3D vector dot product | pre-existing rows | 392.6 | 71.7 | 5.48× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,200.0 | 400.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| Output reuse: radians | 512 × 3, float64 | 1,655.0 | 300.0 | 5.52× faster |
| flatnonzero | 1,024 elements | 3,357.0 | 608.0 | 5.52× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,250.0 | 950.0 | 5.53× faster |
| radians | 1,024 elements | 1,208.3 | 218.1 | 5.54× faster |
| deg2rad | 1,024 elements | 1,212.6 | 218.2 | 5.56× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 950.0 | 5.58× faster |
| argwhere | 1,024 elements | 3,997.4 | 711.1 | 5.62× faster |
| 2D vector dot product | pre-existing rows | 395.8 | 70.4 | 5.62× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,250.0 | 400.0 | 5.62× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,650.0 | 1,000.0 | 5.65× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 900.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,700.0 | 300.0 | 5.67× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,530.0 | 440.0 | 5.75× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,300.0 | 400.0 | 5.75× faster |
| Output reuse: logical xor | 8 × 3, float64 | 920.0 | 160.0 | 5.75× faster |
| round | 3 elements | 610.2 | 105.9 | 5.76× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,940.0 | 3,620.0 | 5.78× faster |
| Output reuse: logical or | 8 × 3, float64 | 930.0 | 160.0 | 5.81× faster |
| argmin | 1,024 elements | 1,215.5 | 208.5 | 5.83× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,750.0 | 300.0 | 5.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,750.0 | 300.0 | 5.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,750.0 | 300.0 | 5.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 600.0 | 5.83× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,250.0 | 550.0 | 5.91× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 1,000.0 | 6.00× faster |
| in-place mod | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place right shift | 3 elements | 600.0 | 100.0 | 6.00× faster |
| Arguments: unique options | 512 elements | 20,805.0 | 3,455.0 | 6.02× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,030.0 | 170.0 | 6.06× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,670.0 | 440.0 | 6.07× faster |
| searchsorted | 1,024 elements | 9,606.0 | 1,580.5 | 6.08× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,050.0 | 500.0 | 6.10× faster |
| Output reuse: sum | 8 × 3, float64 | 1,190.0 | 195.0 | 6.10× faster |
| ones | 3 elements | 538.5 | 87.6 | 6.15× faster |
| ptp | 3 elements | 1,335.0 | 216.0 | 6.18× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,490.0 | 240.0 | 6.21× faster |
| random.randint | 1,024 elements | 8,121.0 | 1,301.5 | 6.24× faster |
| Output reuse: prod | 8 × 3, float64 | 1,130.0 | 180.0 | 6.28× faster |
| diagflat | 32 elements | 2,582.5 | 411.0 | 6.28× faster |
| ones like | 3 elements | 792.5 | 126.0 | 6.29× faster |
| unique: return index | 8 elements | 2,705.0 | 430.0 | 6.29× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,710.0 | 430.0 | 6.30× faster |
| Arguments: interp period | 8 elements | 5,870.0 | 930.0 | 6.31× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 800.0 | 6.38× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,550.0 | 400.0 | 6.38× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 250.0 | 6.40× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 250.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| outer | 3 elements | 1,195.0 | 185.0 | 6.46× faster |
| cumsum | 3 elements | 873.5 | 134.5 | 6.49× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,250.0 | 500.0 | 6.50× faster |
| prod | 3 elements | 896.0 | 137.5 | 6.52× faster |
| random.uniform | 3 elements | 1,103.5 | 169.0 | 6.53× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| Output reuse: isneginf | 8 × 3, float64 | 860.0 | 130.0 | 6.62× faster |
| tile | 1,024 elements | 2,247.5 | 336.0 | 6.69× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,810.0 | 270.0 | 6.70× faster |
| mean | 1,024 elements | 1,830.5 | 272.0 | 6.73× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| isneginf | 3 elements | 831.5 | 123.0 | 6.76× faster |
| squared length | 3 elements | 427.1 | 62.2 | 6.87× faster |
| linspace: dtype=int64 | 8 samples | 3,230.0 | 470.0 | 6.87× faster |
| 3D vector squared length | pre-existing rows | 433.0 | 62.6 | 6.92× faster |
| hstack | 3 elements | 973.1 | 140.2 | 6.94× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,580.0 | 370.0 | 6.97× faster |
| clip | 3 elements | 1,170.4 | 167.5 | 6.99× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,500.0 | 500.0 | 7.00× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,595.0 | 370.0 | 7.01× faster |
| Output reuse: all | 8 × 3, float64 | 1,200.0 | 170.0 | 7.06× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 14,211.0 | 2,007.5 | 7.08× faster |
| any | 3 elements | 1,183.5 | 166.5 | 7.11× faster |
| Output reuse: any | 8 × 3, float64 | 1,215.0 | 170.0 | 7.15× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 500.0 | 7.20× faster |
| interp.periodic | 3 elements | 5,782.0 | 799.5 | 7.23× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,450.0 | 200.0 | 7.25× faster |
| zeros like | 3 elements | 698.3 | 96.1 | 7.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 700.0 | 7.29× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,240.0 | 170.0 | 7.29× faster |
| 2D vector squared length | pre-existing rows | 443.2 | 60.6 | 7.31× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,030.0 | 140.0 | 7.36× faster |
| Arguments: index memoryview | 8 × 3, float64 | 960.0 | 130.0 | 7.38× faster |
| diagflat | 3 elements | 2,337.0 | 315.5 | 7.41× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 700.0 | 7.43× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,900.0 | 1,600.0 | 7.44× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,050.0 | 1,600.0 | 7.53× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,495.0 | 1,650.0 | 7.57× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,980.0 | 1,700.0 | 7.64× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,640.0 | 1,650.0 | 7.66× faster |
| linspace: dtype=float64 | 8 samples | 2,850.0 | 370.0 | 7.70× faster |
| amax | 3 elements | 841.1 | 109.1 | 7.71× faster |
| amin | 3 elements | 842.2 | 108.7 | 7.75× faster |
| cumprod | 3 elements | 815.3 | 103.8 | 7.85× faster |
| indices | 2 × 2 | 1,545.5 | 195.5 | 7.91× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,190.0 | 150.0 | 7.93× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,190.0 | 150.0 | 7.93× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,110.0 | 260.0 | 8.12× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,310.0 | 160.0 | 8.19× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,070.0 | 130.0 | 8.23× faster |
| linspace: dtype=bool | 8 samples | 2,990.0 | 360.0 | 8.31× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| sum | 3 elements | 869.2 | 101.9 | 8.53× faster |
| isposinf | 3 elements | 1,038.5 | 121.5 | 8.55× faster |
| linspace: endpoint=False | 8 samples | 2,405.0 | 280.0 | 8.59× faster |
| roll | 1,024 elements | 3,877.5 | 448.5 | 8.65× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,745.0 | 200.0 | 8.72× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,750.0 | 200.0 | 8.75× faster |
| squared distance | 3 elements | 668.6 | 75.4 | 8.87× faster |
| 3D vector squared distance | pre-existing rows | 672.2 | 75.3 | 8.93× faster |
| linspace | 1,024 elements | 3,155.0 | 352.9 | 8.94× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,800.0 | 200.0 | 9.00× faster |
| linspace: retstep=True | 8 samples | 2,610.0 | 290.0 | 9.00× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,180.0 | 240.0 | 9.08× faster |
| Output reuse: any | 512 × 3, float64 | 4,310.0 | 470.0 | 9.17× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 400.0 | 9.25× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,965.0 | 860.0 | 9.26× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 700.0 | 9.29× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 700.0 | 9.29× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 700.0 | 9.29× faster |
| 3D vector distance | pre-existing rows | 1,080.5 | 116.0 | 9.31× faster |
| 2D vector squared distance | pre-existing rows | 671.1 | 72.0 | 9.32× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,550.0 | 700.0 | 9.36× faster |
| distance | 3 elements | 1,086.5 | 115.5 | 9.41× faster |
| 2D vector distance | pre-existing rows | 1,083.8 | 113.8 | 9.52× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,200.0 | 230.0 | 9.57× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,750.0 | 180.0 | 9.72× faster |
| any | 1,024 elements | 1,627.5 | 166.5 | 9.77× faster |
| nansum | 3 elements, finite/NaN | 2,274.5 | 232.0 | 9.80× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| linalg.norm | 3 elements | 780.2 | 78.7 | 9.91× faster |
| Output reuse: all | 512 × 3, float64 | 4,660.0 | 470.0 | 9.91× faster |
| all | 3 elements | 1,067.7 | 107.6 | 9.92× faster |
| 3D vector length (norm) | pre-existing rows | 781.4 | 78.5 | 9.95× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,000.0 | 700.0 | 10.00× faster |
| 2D vector length (norm) | pre-existing rows | 780.0 | 77.2 | 10.10× faster |
| mean | 3 elements | 1,574.0 | 154.0 | 10.22× faster |
| determinant | 3 × 3 | 1,393.7 | 135.9 | 10.26× faster |
| random.randint | 3 elements | 2,351.0 | 229.0 | 10.27× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,395.0 | 1,290.0 | 10.38× faster |
| linalg.det | 3 × 3 | 1,425.5 | 136.3 | 10.46× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,950.0 | 650.0 | 10.69× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,860.0 | 170.0 | 10.94× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,540.0 | 140.0 | 11.00× faster |
| Output reuse: mean | 8 × 3, float64 | 2,210.0 | 200.0 | 11.05× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,800.0 | 600.0 | 11.33× faster |
| tile | 3 elements | 1,676.5 | 140.5 | 11.93× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,000.0 | 500.0 | 12.00× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,100.0 | 500.0 | 12.20× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,100.0 | 500.0 | 12.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,100.0 | 500.0 | 12.20× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,100.0 | 500.0 | 12.20× faster |
| Output reuse: var | 8 × 3, float64 | 5,210.0 | 425.0 | 12.26× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,150.0 | 500.0 | 12.30× faster |
| unique: return counts | 8 elements | 4,870.0 | 390.0 | 12.49× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,590.0 | 2,120.0 | 12.54× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,625.0 | 2,120.0 | 12.56× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,550.0 | 200.0 | 12.75× faster |
| argwhere | 3 elements | 1,346.1 | 104.6 | 12.87× faster |
| nanmax | 3 elements, finite/NaN | 1,582.0 | 122.0 | 12.97× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,500.0 | 500.0 | 13.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 500.0 | 13.00× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,230.0 | 2,090.0 | 13.03× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,185.0 | 2,085.0 | 13.04× faster |
| nanmin | 3 elements, finite/NaN | 1,586.5 | 121.5 | 13.06× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,550.0 | 500.0 | 13.10× faster |
| Output reuse: std | 8 × 3, float64 | 5,520.0 | 420.0 | 13.14× faster |
| normalize | 3 elements | 1,202.1 | 91.2 | 13.18× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.1 | 500.0 | 13.20× faster |
| roll | 3 elements | 3,512.0 | 262.0 | 13.40× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,355.0 | 620.0 | 13.48× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,710.0 | 200.0 | 13.55× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,905.0 | 140.0 | 13.61× faster |
| 3D vector normalization | pre-existing rows | 1,241.3 | 90.9 | 13.66× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,500.0 | 400.0 | 13.75× faster |
| 2D vector normalization | pre-existing rows | 1,238.6 | 89.1 | 13.90× faster |
| linspace | 3 elements | 2,446.4 | 172.9 | 14.15× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,465.0 | 525.0 | 14.22× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,700.0 | 400.0 | 14.25× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 400.0 | 14.25× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,500.0 | 170.0 | 14.71× faster |
| Array protocol: contains | 3 int64 elements | 894.0 | 59.8 | 14.95× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 400.0 | 15.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 400.0 | 15.00× faster |
| Arguments: unique equal nan | 8 elements | 4,655.0 | 305.0 | 15.26× faster |
| random.seed | seed value | 1,425.5 | 92.5 | 15.41× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,870.0 | 1,610.0 | 15.45× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,125.0 | 1,610.0 | 15.61× faster |
| Arguments: unique options | 8 elements | 8,340.0 | 530.0 | 15.74× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,530.0 | 1,580.0 | 16.16× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,720.0 | 1,565.0 | 16.43× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,435.0 | 325.0 | 16.72× faster |
| Arguments: var correction | 8 × 3, float64 | 5,305.0 | 310.0 | 17.11× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,250.0 | 300.0 | 17.50× faster |
| Arguments: std correction | 8 × 3, float64 | 5,600.0 | 300.0 | 18.67× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,685.0 | 300.0 | 18.95× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,560.0 | 290.0 | 19.17× faster |
| unique | 3 elements | 3,700.0 | 192.1 | 19.26× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,800.0 | 300.0 | 19.33× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,060.0 | 835.0 | 21.63× faster |
| std | 3 elements | 4,986.5 | 207.5 | 24.03× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,295.0 | 660.0 | 26.20× faster |
| isclose | 3 elements | 7,940.5 | 265.5 | 29.91× faster |
| unique: axis=0, return index | 8 × 2 | 13,960.0 | 410.0 | 34.05× faster |
| unique: axis=0, return counts | 8 × 2 | 16,075.0 | 455.0 | 35.33× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,550.0 | 550.0 | 35.55× faster |
| unique: axis=0, return counts | 512 × 2 | 135,985.0 | 3,825.0 | 35.55× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 186,880.0 | 5,250.0 | 35.60× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 154,085.0 | 3,780.0 | 40.76× faster |
| unique: axis=0, return index | 512 × 2 | 145,565.0 | 3,495.0 | 41.65× faster |
| allclose | 3 elements | 9,130.5 | 179.5 | 50.87× faster |
| 3D vector cross product | pre-existing rows | 9,791.0 | 97.4 | 100.52× faster |
| cross | 3 elements | 9,826.0 | 96.1 | 102.25× faster |
| Array protocol: repr | 3 int64 elements | 11,256.5 | 87.1 | 129.24× faster |
| coplanar | 4 points | 12,365.5 | 67.0 | 184.56× faster |
| coplanar | 1,024 points | 754,199.5 | 992.5 | 759.90× faster |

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

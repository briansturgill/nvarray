# nvarray full benchmark (arm64, windows)

**2026-12-15 18:19 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1988/1997**
Median nvarray vs NumPy: **2.52× faster** · Average nvarray vs NumPy: **4.32× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 76.5 | 81.5 | 1.07× slower |
| asarray **NumPy wins** | 1,024 elements | 77.5 | 81.5 | 1.05× slower |
| 2D logical xor with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 2,100.0 | 2,200.0 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 77.0 | 80.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 77.0 | 79.5 | 1.03× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 51.4 | 51.7 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.3 | 51.5 | 1.00× slower |
| Arguments: array copy | 8 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Output reuse: invert | 512 × 3, int64 | 480.0 | 470.0 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 200.1 | 194.5 | 1.03× faster |
| Arguments: array copy | 512 × 3, float64 | 105.0 | 100.0 | 1.05× faster |
| Array method: tolist | 3 elements | 104.6 | 99.3 | 1.05× faster |
| Array method: tobytes | 3 elements | 84.5 | 78.1 | 1.08× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Output reuse: isnan | 512 × 3, float64 | 440.0 | 400.0 | 1.10× faster |
| Output reuse: isinf | 512 × 3, float64 | 440.0 | 400.0 | 1.10× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,525.5 | 45,663.0 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 214.0 | 192.7 | 1.11× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 1,800.0 | 1.11× faster |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 55,763.0 | 50,050.5 | 1.11× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,379.7 | 1,237.3 | 1.12× faster |
| Array method: transpose | 1,024 elements | 176.0 | 152.0 | 1.16× faster |
| Array method: transpose | 3 elements | 175.0 | 149.5 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 162.0 | 138.0 | 1.17× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 1,100.0 | 1.18× faster |
| Array method: tolist | 1,024 elements | 11,653.0 | 9,859.8 | 1.18× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,090.0 | 2,590.0 | 1.19× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,000.0 | 1.20× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 121.5 | 101.0 | 1.20× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,530.0 | 3,750.0 | 1.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 4,000.0 | 3,300.0 | 1.21× faster |
| integer mod | 1,024 elements, int64 | 1,457.4 | 1,200.8 | 1.21× faster |
| hypot | 1,024 elements | 3,065.4 | 2,516.9 | 1.22× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,340.0 | 2,730.0 | 1.22× faster |
| Output reuse: right shift | 512 × 3, int64 | 710.0 | 580.0 | 1.22× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 4,050.0 | 3,300.0 | 1.23× faster |
| Output reuse: left shift | 512 × 3, int64 | 720.0 | 585.0 | 1.23× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,700.0 | 1.24× faster |
| integer remainder | 1,024 elements, int64 | 1,457.4 | 1,175.0 | 1.24× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,500.0 | 1,200.0 | 1.25× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 2,000.0 | 1.25× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,440.3 | 1,150.3 | 1.25× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,560.0 | 1,239.6 | 1.26× faster |
| Arguments: astype copy | 8 × 3, float64 | 115.0 | 90.0 | 1.28× faster |
| Output reuse: floor | 512 × 3, float64 | 460.0 | 360.0 | 1.28× faster |
| Array method: ravel | 1,024 elements | 100.2 | 78.3 | 1.28× faster |
| Array method: ravel | 3 elements | 100.4 | 78.3 | 1.28× faster |
| ceil | 1,024 elements | 440.8 | 342.9 | 1.29× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 2,100.0 | 1.29× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,418.5 | 39,642.5 | 1.30× faster |
| Array method: prod | 1,024 elements | 1,751.5 | 1,346.0 | 1.30× faster |
| Output reuse: sqrt | 512 × 3, float64 | 790.0 | 600.0 | 1.32× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 46,987.0 | 35,557.5 | 1.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 1,200.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 300.0 | 1.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,800.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| bincount | 1,024 elements | 1,551.0 | 1,161.5 | 1.34× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,030.0 | 4,515.0 | 1.34× faster |
| operator.divmod | 1,024 elements | 1,949.6 | 1,459.0 | 1.34× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,040.0 | 4,510.0 | 1.34× faster |
| integer negative | 1,024 elements, int64 | 437.7 | 326.3 | 1.34× faster |
| fromiter | 1,024 elements | 14,016.0 | 10,414.0 | 1.35× faster |
| Output reuse: sign | 512 × 3, float64 | 1,010.0 | 750.0 | 1.35× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.0 | 200.0 | 1.35× faster |
| pow | 3 elements | 285.2 | 210.7 | 1.35× faster |
| Arguments: fromiter count | 512 Python integers | 7,285.0 | 5,375.0 | 1.36× faster |
| integer absolute | 1,024 elements, int64 | 438.6 | 323.5 | 1.36× faster |
| bitwise not | 1,024 elements | 448.5 | 330.4 | 1.36× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,377.5 | 1,013.7 | 1.36× faster |
| integer divmod | 1,024 elements, int64 | 1,962.2 | 1,443.2 | 1.36× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 1,250.0 | 1.36× faster |
| invert | 1,024 elements | 445.0 | 327.1 | 1.36× faster |
| true divide | 1,024 elements | 508.2 | 371.9 | 1.37× faster |
| Output reuse: logical not | 512 × 3, float64 | 850.0 | 620.0 | 1.37× faster |
| bitwise invert | 1,024 elements | 448.4 | 326.6 | 1.37× faster |
| integer abs | 1,024 elements, int64 | 444.4 | 323.6 | 1.37× faster |
| Array method: reshape | 1,024 elements | 150.8 | 109.8 | 1.37× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,600.0 | 1.38× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 1,600.0 | 1.38× faster |
| frombuffer.writable | 1,024 elements | 165.5 | 119.5 | 1.38× faster |
| remainder | 3 elements | 288.9 | 208.5 | 1.39× faster |
| float64 | scalar 1,024 | 109.5 | 79.0 | 1.39× faster |
| float64 | scalar 3 | 109.0 | 78.5 | 1.39× faster |
| power | 3 elements | 292.7 | 210.6 | 1.39× faster |
| divide | 1,024 elements | 509.2 | 365.9 | 1.39× faster |
| frombuffer.writable | 3 elements | 167.0 | 120.0 | 1.39× faster |
| Output reuse: trunc | 512 × 3, float64 | 460.0 | 330.0 | 1.39× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 500.0 | 1.40× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| fmax | 1,024 elements | 552.5 | 394.5 | 1.40× faster |
| integer add | 1,024 elements, int64 | 499.4 | 356.0 | 1.40× faster |
| left shift | 1,024 elements | 532.9 | 379.6 | 1.40× faster |
| fmin | 1,024 elements | 555.5 | 395.5 | 1.40× faster |
| iterable | 3 elements | 110.0 | 78.0 | 1.41× faster |
| iterable | 1,024 elements | 110.0 | 78.0 | 1.41× faster |
| fmin.different | 1,024 elements | 520.0 | 368.5 | 1.41× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 850.0 | 600.0 | 1.42× faster |
| Output reuse: logical not | 8 × 3, float64 | 270.0 | 190.0 | 1.42× faster |
| integer operator.negative | 1,024 elements, int64 | 453.9 | 319.0 | 1.42× faster |
| subtract | 3 elements | 268.8 | 188.1 | 1.43× faster |
| right shift | 1,024 elements | 569.4 | 398.2 | 1.43× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,805.0 | 11,040.0 | 1.43× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 16,185.0 | 11,300.0 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,300.0 | 1.43× faster |
| multiply | 3 elements | 265.7 | 184.9 | 1.44× faster |
| isnan | 1,024 elements | 441.0 | 306.5 | 1.44× faster |
| integer maximum | 1,024 elements, int64 | 528.8 | 367.4 | 1.44× faster |
| Arguments: bincount weights | 512 elements | 1,080.0 | 750.0 | 1.44× faster |
| add | 3 elements | 267.5 | 185.3 | 1.44× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,800.0 | 1.44× faster |
| integer minimum | 1,024 elements, int64 | 530.7 | 367.4 | 1.44× faster |
| integer floor divide | 1,024 elements, int64 | 1,455.3 | 1,007.2 | 1.44× faster |
| isinf | 1,024 elements | 443.0 | 306.5 | 1.45× faster |
| Output reuse: divmod | 8 × 3, float64 | 920.0 | 635.0 | 1.45× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,910.0 | 10,970.0 | 1.45× faster |
| mod | 3 elements | 289.2 | 199.2 | 1.45× faster |
| operator.floordiv | 1,024 elements | 1,442.9 | 993.6 | 1.45× faster |
| integer operator.invert | 1,024 elements, int64 | 463.5 | 318.5 | 1.46× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,800.0 | 2,600.0 | 1.46× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,800.0 | 2,600.0 | 1.46× faster |
| Output reuse: stack | 512 × 3, float64 | 4,560.0 | 3,120.0 | 1.46× faster |
| frombuffer | 3 elements | 171.0 | 117.0 | 1.46× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,050.0 | 1,400.0 | 1.46× faster |
| integer operator.absolute | 1,024 elements, int64 | 470.6 | 321.3 | 1.46× faster |
| zeros | 1,024 elements | 245.2 | 167.4 | 1.46× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,700.0 | 1.47× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,700.0 | 1.47× faster |
| Output reuse: square | 8 × 3, float64 | 250.0 | 170.0 | 1.47× faster |
| frombuffer | 1,024 elements | 172.5 | 117.0 | 1.47× faster |
| operator.right shift | 1,024 elements | 572.3 | 387.2 | 1.48× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 340.0 | 230.0 | 1.48× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,500.0 | 1.48× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,500.0 | 1.48× faster |
| Output reuse: isfinite | 512 × 3, float64 | 430.0 | 290.0 | 1.48× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 890.0 | 600.0 | 1.48× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 1,550.0 | 1.48× faster |
| maximum | 1,024 elements | 510.9 | 343.0 | 1.49× faster |
| rad2deg | 3 elements | 249.1 | 167.0 | 1.49× faster |
| operator.left shift | 1,024 elements | 552.8 | 369.0 | 1.50× faster |
| minimum | 1,024 elements | 515.5 | 344.0 | 1.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 500.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| Arguments: fromiter count | 8 Python integers | 510.0 | 340.0 | 1.50× faster |
| integer operator.add | 1,024 elements, int64 | 511.0 | 339.0 | 1.51× faster |
| integer not equal | 1,024 elements, int64 | 483.9 | 318.0 | 1.52× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,020.0 | 670.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| interp | 1,024 elements | 4,812.0 | 3,147.5 | 1.53× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,287.2 | 1,495.6 | 1.53× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 1,500.0 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,500.0 | 1.53× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 2,600.0 | 1.54× faster |
| nvarray | 1,024 elements | 244.3 | 158.6 | 1.54× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 910.0 | 590.0 | 1.54× faster |
| Output reuse: radians | 8 × 3, float64 | 270.0 | 175.0 | 1.54× faster |
| pow | 1,024 elements | 6,856.5 | 4,441.4 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 2,000.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 2,000.0 | 1.55× faster |
| Array method: reshape | 3 elements | 151.2 | 97.3 | 1.55× faster |
| absolute | 1,024 elements | 444.6 | 286.0 | 1.55× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 450.0 | 1.56× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,350.0 | 1,510.0 | 1.56× faster |
| nvarray | 3 elements | 134.7 | 86.5 | 1.56× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 1,600.0 | 1.56× faster |
| interp.periodic | 1,024 elements | 25,718.0 | 16,449.0 | 1.56× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| integer operator.not equal | 1,024 elements, int64 | 504.2 | 322.1 | 1.57× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,050.0 | 8,300.0 | 1.57× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,750.0 | 2,380.0 | 1.58× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,400.0 | 8,500.0 | 1.58× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,100.0 | 8,300.0 | 1.58× faster |
| Arguments: empty like shape | 8 × 3, float64 | 300.0 | 190.0 | 1.58× faster |
| Output reuse: exp | 8 × 3, float64 | 300.0 | 190.0 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| zeros | 3 elements | 134.9 | 85.1 | 1.59× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,300.0 | 1,450.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,500.0 | 8,500.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| power | 1,024 elements | 6,859.2 | 4,317.1 | 1.59× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 250.0 | 1.60× faster |
| Output reuse: square | 512 × 3, float64 | 465.0 | 290.0 | 1.60× faster |
| concatenate | 3 elements | 442.0 | 275.5 | 1.60× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 255.0 | 1.61× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 2,050.0 | 1.61× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 310.0 | 1.61× faster |
| ndim | 1,024 elements | 156.5 | 97.0 | 1.61× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| integer less equal | 1,024 elements, int64 | 458.2 | 283.4 | 1.62× faster |
| integer less | 1,024 elements, int64 | 460.6 | 283.7 | 1.62× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 400.0 | 1.62× faster |
| Output reuse: trunc | 8 × 3, float64 | 260.0 | 160.0 | 1.62× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,350.0 | 1.63× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,700.0 | 8,400.0 | 1.63× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,908.2 | 2,395.7 | 1.63× faster |
| Output reuse: log | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| Output reuse: log2 | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,300.0 | 8,150.0 | 1.63× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,400.0 | 8,200.0 | 1.63× faster |
| negative | 1,024 elements | 442.1 | 270.5 | 1.63× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 2,200.0 | 1.64× faster |
| ndim | 3 elements | 156.5 | 95.5 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,400.0 | 1.64× faster |
| Output reuse: rint | 512 × 3, float64 | 460.0 | 280.0 | 1.64× faster |
| floor | 1,024 elements | 439.8 | 267.5 | 1.64× faster |
| Arguments: transpose axes | 8 × 3, float64 | 370.0 | 225.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,800.0 | 1,700.0 | 1.65× faster |
| empty | 3 elements | 138.9 | 84.3 | 1.65× faster |
| integer greater equal | 1,024 elements, int64 | 464.0 | 281.6 | 1.65× faster |
| true divide | 3 elements | 262.7 | 159.4 | 1.65× faster |
| integer greater | 1,024 elements, int64 | 466.9 | 283.2 | 1.65× faster |
| sqrt | 1,024 elements | 639.2 | 387.6 | 1.65× faster |
| Output reuse: expm1 | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| divide | 3 elements | 263.1 | 159.4 | 1.65× faster |
| abs | 1,024 elements | 450.7 | 272.7 | 1.65× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,150.0 | 1,300.0 | 1.65× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,900.0 | 8,400.0 | 1.65× faster |
| Arguments: empty like shape | 512 × 3, float64 | 315.0 | 190.0 | 1.66× faster |
| floor divide | 3 elements | 293.4 | 176.8 | 1.66× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,990.0 | 1,195.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 999.9 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 210.0 | 1.67× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 500.0 | 300.0 | 1.67× faster |
| 3D vector component-wise multiplication | pre-existing rows | 281.6 | 168.9 | 1.67× faster |
| prod | 1,024 elements | 2,188.0 | 1,309.5 | 1.67× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,200.0 | 7,900.0 | 1.67× faster |
| 2D vector subtraction | pre-existing rows | 284.2 | 169.7 | 1.67× faster |
| trunc | 3 elements | 282.5 | 168.5 | 1.68× faster |
| round.decimals | 1,024 elements | 2,203.5 | 1,314.0 | 1.68× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,350.0 | 1,400.0 | 1.68× faster |
| vecdot | 1,024 elements | 917.5 | 546.5 | 1.68× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,950.0 | 7,700.0 | 1.68× faster |
| Output reuse: sinh | 8 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| squeeze | 1 × 3 | 259.0 | 154.0 | 1.68× faster |
| integer equal | 1,024 elements, int64 | 473.5 | 281.4 | 1.68× faster |
| trunc | 1,024 elements | 472.0 | 280.5 | 1.68× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,000.0 | 7,700.0 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| 3D vector subtraction | pre-existing rows | 291.0 | 171.9 | 1.69× faster |
| 3D vector addition | pre-existing rows | 285.4 | 168.5 | 1.69× faster |
| 2D vector component-wise multiplication | pre-existing rows | 282.8 | 166.6 | 1.70× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 715.0 | 420.0 | 1.70× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,350.0 | 1.70× faster |
| around.decimals | 1,024 elements | 2,233.5 | 1,310.5 | 1.70× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,300.0 | 7,800.0 | 1.71× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,700.0 | 1.71× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 495.0 | 290.0 | 1.71× faster |
| fromiter | 3 elements | 416.0 | 243.5 | 1.71× faster |
| Output reuse: minimum | 512 × 3, float64 | 940.0 | 550.0 | 1.71× faster |
| square | 3 elements | 283.0 | 165.5 | 1.71× faster |
| copysign | 3 elements | 295.0 | 172.5 | 1.71× faster |
| diagonal | 1 × 3 | 470.0 | 274.5 | 1.71× faster |
| 2D vector addition | pre-existing rows | 284.7 | 166.1 | 1.71× faster |
| sqrt out | 512 elements | 480.0 | 280.0 | 1.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| var | 1,024 elements | 5,927.5 | 3,455.5 | 1.72× faster |
| Output reuse: round | 512 × 3, float64 | 910.0 | 530.0 | 1.72× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 2,500.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| Output reuse: maximum | 512 × 3, float64 | 930.0 | 540.0 | 1.72× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,700.0 | 6,200.0 | 1.73× faster |
| var | 3 elements | 5,016.5 | 2,906.0 | 1.73× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,500.0 | 1.73× faster |
| subtract | 1,024 elements | 512.9 | 296.3 | 1.73× faster |
| multiply | 1,024 elements | 506.4 | 292.5 | 1.73× faster |
| Output reuse: clip | 512 × 3, float64 | 2,330.0 | 1,345.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,500.0 | 1.73× faster |
| add | 1,024 elements | 508.6 | 293.2 | 1.73× faster |
| sin out | 8 elements | 295.0 | 170.0 | 1.74× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 5,300.0 | 1.74× faster |
| Arguments: take clip | 8 × 3, float64 | 730.0 | 420.0 | 1.74× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 730.0 | 420.0 | 1.74× faster |
| empty | 1,024 elements | 158.2 | 90.9 | 1.74× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,800.0 | 6,200.0 | 1.74× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,600.0 | 7,800.0 | 1.74× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,600.0 | 7,800.0 | 1.74× faster |
| logical not | 1,024 elements | 693.7 | 397.8 | 1.74× faster |
| atleast 1d | 1,024 elements | 233.0 | 133.5 | 1.75× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,850.0 | 17,060.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 699.9 | 400.0 | 1.75× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,300.0 | 7,600.0 | 1.75× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,500.0 | 6,000.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,250.0 | 3,000.0 | 1.75× faster |
| Output reuse: arctan | 8 × 3, float64 | 350.0 | 200.0 | 1.75× faster |
| atleast 1d | 3 elements | 233.5 | 133.0 | 1.76× faster |
| array | 3 elements | 242.0 | 137.8 | 1.76× faster |
| diagonal | 32 × 32 | 483.5 | 275.0 | 1.76× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,200.0 | 7,500.0 | 1.76× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,250.0 | 1.76× faster |
| fabs | 3 elements | 279.0 | 158.5 | 1.76× faster |
| Output reuse: amax | 512 × 3, float64 | 9,290.0 | 5,270.0 | 1.76× faster |
| Arguments: searchsorted right | 512 elements | 670.0 | 380.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| where(condition): 1d | 8 elements | 300.0 | 170.0 | 1.76× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,300.0 | 735.0 | 1.77× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 355.0 | 200.0 | 1.77× faster |
| Output reuse: divide | 512 × 3, float64 | 710.0 | 400.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| where(condition): 2d | 8 × 2 | 480.0 | 270.0 | 1.78× faster |
| Output reuse: tan | 512 × 3, float64 | 4,580.0 | 2,575.0 | 1.78× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,410.0 | 17,095.0 | 1.78× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 730.0 | 410.0 | 1.78× faster |
| integer operator.greater equal | 1,024 elements, int64 | 477.7 | 268.1 | 1.78× faster |
| integer operator.less | 1,024 elements, int64 | 479.3 | 268.8 | 1.78× faster |
| integer operator.less equal | 1,024 elements, int64 | 476.3 | 267.1 | 1.78× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,840.0 | 8,860.0 | 1.79× faster |
| fmin | 3 elements | 305.5 | 170.5 | 1.79× faster |
| Array method: copy | 3 elements | 173.1 | 96.6 | 1.79× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,200.0 | 2,900.0 | 1.79× faster |
| integer operator.equal | 1,024 elements, int64 | 477.7 | 266.4 | 1.79× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| Output reuse: log1p | 8 × 3, float64 | 370.0 | 205.0 | 1.80× faster |
| fmax | 3 elements | 306.0 | 169.5 | 1.81× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,350.0 | 1,300.0 | 1.81× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,600.0 | 1.81× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 925.0 | 510.0 | 1.81× faster |
| integer operator.greater | 1,024 elements, int64 | 488.7 | 269.1 | 1.82× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,400.0 | 770.0 | 1.82× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,650.0 | 1.82× faster |
| flip | 3 elements | 357.5 | 196.5 | 1.82× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,440.0 | 790.0 | 1.82× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,700.0 | 1.82× faster |
| flip | 1,024 elements | 358.5 | 196.5 | 1.82× faster |
| Output reuse: take | 8 × 3, float64 | 1,060.0 | 580.0 | 1.83× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,800.0 | 5,900.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| Array protocol: unpickle | 3 int64 elements | 1,982.0 | 1,080.7 | 1.83× faster |
| arange | 1,024 elements | 484.0 | 263.6 | 1.84× faster |
| ones | 1,024 elements | 771.4 | 419.5 | 1.84× faster |
| Output reuse: negative | 512 × 3, float64 | 460.0 | 250.0 | 1.84× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,620.0 | 880.0 | 1.84× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,900.0 | 1.84× faster |
| empty like | 3 elements | 227.5 | 123.5 | 1.84× faster |
| Array method: flatten | 3 elements | 176.6 | 95.8 | 1.84× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| size | 3 elements | 186.0 | 100.5 | 1.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,350.0 | 1.85× faster |
| degrees | 3 elements | 241.6 | 130.4 | 1.85× faster |
| Output reuse: floor divide | 8 × 3, float64 | 630.0 | 340.0 | 1.85× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 350.0 | 1.86× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 650.0 | 350.0 | 1.86× faster |
| Output reuse: sign | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: isinf | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| size | 1,024 elements | 186.0 | 100.0 | 1.86× faster |
| Output reuse: not equal | 512 × 3, float64 | 800.0 | 430.0 | 1.86× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,550.0 | 1.87× faster |
| Output reuse: amin | 512 × 3, float64 | 9,300.0 | 4,970.0 | 1.87× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 400.0 | 1.88× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 400.0 | 1.88× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 250.0 | 1.88× faster |
| arctan | 3 elements | 287.0 | 152.5 | 1.88× faster |
| Output reuse: equal | 512 × 3, float64 | 800.0 | 425.0 | 1.88× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,700.0 | 6,200.0 | 1.89× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,700.0 | 6,200.0 | 1.89× faster |
| logical xor | 3 elements | 268.1 | 141.8 | 1.89× faster |
| rint | 3 elements | 270.5 | 143.0 | 1.89× faster |
| sign | 1,024 elements | 969.7 | 512.4 | 1.89× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,400.0 | 1.89× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,400.0 | 1.89× faster |
| copysign | 1,024 elements | 743.5 | 392.5 | 1.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,900.0 | 1.89× faster |
| deg2rad | 3 elements | 241.3 | 127.3 | 1.90× faster |
| square | 1,024 elements | 466.5 | 246.0 | 1.90× faster |
| integer floor divide | 3 elements, int64 | 272.8 | 143.8 | 1.90× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 2,000.0 | 1.90× faster |
| isfinite | 1,024 elements | 444.0 | 233.5 | 1.90× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,560.0 | 820.0 | 1.90× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,360.0 | 4,390.0 | 1.90× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 400.0 | 210.0 | 1.90× faster |
| Output reuse: less | 512 × 3, float64 | 800.0 | 420.0 | 1.90× faster |
| Output reuse: less equal | 512 × 3, float64 | 800.0 | 420.0 | 1.90× faster |
| Output reuse: greater | 512 × 3, float64 | 800.0 | 420.0 | 1.90× faster |
| fmin.different | 3 elements | 275.5 | 144.5 | 1.91× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,450.0 | 6,000.0 | 1.91× faster |
| arcsin | 3 elements | 281.5 | 147.5 | 1.91× faster |
| not equal | 1,024 elements | 607.8 | 318.4 | 1.91× faster |
| integer greater | 3 elements, int64 | 267.7 | 140.2 | 1.91× faster |
| integer less equal | 3 elements, int64 | 268.1 | 140.4 | 1.91× faster |
| integer mod | 3 elements, int64 | 270.9 | 141.6 | 1.91× faster |
| arcsinh | 3 elements | 295.0 | 154.0 | 1.92× faster |
| integer less | 3 elements, int64 | 267.9 | 139.8 | 1.92× faster |
| integer not equal | 3 elements, int64 | 267.7 | 139.5 | 1.92× faster |
| integer power | 3 elements, int64 | 263.0 | 137.0 | 1.92× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| sqrt out | 8 elements | 250.0 | 130.0 | 1.92× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| bitwise and | 1,024 elements | 489.4 | 254.4 | 1.92× faster |
| Output reuse: power | 512 × 3, float64 | 10,160.0 | 5,280.0 | 1.92× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,450.0 | 5,950.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| Output reuse: greater equal | 512 × 3, float64 | 810.0 | 420.0 | 1.93× faster |
| radians | 3 elements | 244.5 | 126.7 | 1.93× faster |
| integer equal | 3 elements, int64 | 268.9 | 139.1 | 1.93× faster |
| concatenate | 1,024 elements | 907.0 | 468.5 | 1.94× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: cos | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| greater | 3 elements | 273.8 | 141.0 | 1.94× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,100.0 | 5,200.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 1,800.0 | 1.94× faster |
| operator.divmod | 3 elements | 592.2 | 304.5 | 1.94× faster |
| Arguments: bincount weights | 8 elements | 370.0 | 190.0 | 1.95× faster |
| Output reuse: log10 | 8 × 3, float64 | 370.0 | 190.0 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 1,950.0 | 1.95× faster |
| Arguments: take wrap | 8 × 3, float64 | 760.0 | 390.0 | 1.95× faster |
| unique: return counts | 512 elements | 7,545.0 | 3,870.0 | 1.95× faster |
| divmod | 1,024 elements | 7,956.0 | 4,079.4 | 1.95× faster |
| bincount | 3 elements | 275.0 | 141.0 | 1.95× faster |
| integer pow | 3 elements, int64 | 267.0 | 136.7 | 1.95× faster |
| isscalar | 3 elements | 444.5 | 227.5 | 1.95× faster |
| less equal | 3 elements | 273.9 | 140.1 | 1.96× faster |
| integer subtract | 1,024 elements, int64 | 489.0 | 250.1 | 1.96× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,390.0 | 17,060.0 | 1.96× faster |
| less | 3 elements | 274.6 | 140.2 | 1.96× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.0 | 5,000.0 | 1.96× faster |
| Output reuse: left shift | 8 × 3, int64 | 490.0 | 250.0 | 1.96× faster |
| Output reuse: right shift | 8 × 3, int64 | 490.0 | 250.0 | 1.96× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,100.0 | 5,150.0 | 1.96× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,550.0 | 1,300.0 | 1.96× faster |
| equal | 3 elements | 274.1 | 139.7 | 1.96× faster |
| sinh | 3 elements | 293.5 | 149.5 | 1.96× faster |
| not equal | 3 elements | 275.4 | 140.2 | 1.96× faster |
| integer greater equal | 3 elements, int64 | 276.5 | 140.6 | 1.97× faster |
| greater equal | 3 elements | 276.5 | 140.5 | 1.97× faster |
| full | 1,024 elements | 712.0 | 361.5 | 1.97× faster |
| bitwise and | 3 elements | 268.2 | 136.0 | 1.97× faster |
| bitwise xor | 1,024 elements | 502.3 | 254.0 | 1.98× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,800.0 | 4,950.0 | 1.98× faster |
| bitwise or | 1,024 elements | 504.9 | 254.1 | 1.99× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,810.0 | 17,010.0 | 1.99× faster |
| logical or | 3 elements | 278.5 | 139.9 | 1.99× faster |
| isscalar | 1,024 elements | 450.5 | 226.0 | 1.99× faster |
| signbit | 1,024 elements | 420.5 | 210.5 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 799.9 | 400.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,600.0 | 2,800.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,600.0 | 2,800.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,600.0 | 2,800.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 500.0 | 250.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| in-place floor divide | 3 elements | 600.0 | 300.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 600.0 | 300.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 170.0 | 2.00× faster |
| Output reuse: ceil | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: isnan | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: isfinite | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: invert | 8 × 3, int64 | 260.0 | 130.0 | 2.00× faster |
| expm1 | 3 elements | 285.0 | 142.5 | 2.00× faster |
| logical and | 1,024 elements | 1,033.8 | 514.6 | 2.01× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,450.0 | 4,200.0 | 2.01× faster |
| unique | 1,024 elements | 12,579.5 | 6,251.3 | 2.01× faster |
| bitwise or | 3 elements | 271.3 | 134.8 | 2.01× faster |
| integer subtract | 3 elements, int64 | 264.7 | 131.5 | 2.01× faster |
| log1p | 3 elements | 295.0 | 146.5 | 2.01× faster |
| Array method: astype | 3 elements | 220.3 | 109.3 | 2.02× faster |
| Array method: copy | 1,024 elements | 365.0 | 181.0 | 2.02× faster |
| nanmax | 1,024 elements, finite/NaN | 1,884.5 | 931.5 | 2.02× faster |
| arctan2 | 3 elements | 291.6 | 144.0 | 2.02× faster |
| Array protocol: pickle | 3 int64 elements | 3,213.6 | 1,581.1 | 2.03× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,700.0 | 2,800.0 | 2.04× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,850.0 | 1,400.0 | 2.04× faster |
| integer power | 1,024 elements, int64 | 1,321.0 | 648.3 | 2.04× faster |
| log10 | 3 elements | 290.5 | 142.5 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,400.0 | 5,100.0 | 2.04× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,610.0 | 1,770.0 | 2.04× faster |
| integer multiply | 3 elements, int64 | 266.1 | 130.1 | 2.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,250.0 | 1,100.0 | 2.05× faster |
| 3D vector component-wise division | pre-existing rows | 290.5 | 142.0 | 2.05× faster |
| floor divide | 1,024 elements | 7,551.1 | 3,684.8 | 2.05× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,815.0 | 6,250.0 | 2.05× faster |
| integer pow | 1,024 elements, int64 | 1,329.8 | 648.4 | 2.05× faster |
| bitwise xor | 3 elements | 276.5 | 134.6 | 2.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,700.0 | 1,800.0 | 2.06× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| integer add | 3 elements, int64 | 271.6 | 131.9 | 2.06× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 4,850.0 | 2.06× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,600.0 | 2.06× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 330.0 | 160.0 | 2.06× faster |
| Output reuse: sin | 8 × 3, float64 | 330.0 | 160.0 | 2.06× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 160.0 | 2.06× faster |
| Output reuse: copysign | 512 × 3, float64 | 990.0 | 480.0 | 2.06× faster |
| rint | 1,024 elements | 461.5 | 223.5 | 2.06× faster |
| Array method: flatten | 1,024 elements | 373.4 | 180.8 | 2.07× faster |
| log2 | 3 elements | 284.0 | 137.5 | 2.07× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,260.0 | 610.0 | 2.07× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,200.0 | 3,000.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| left shift | 3 elements | 279.5 | 135.0 | 2.07× faster |
| exp | 3 elements | 285.0 | 137.5 | 2.07× faster |
| nanmin | 1,024 elements, finite/NaN | 1,922.5 | 927.5 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| Output reuse: floor | 8 × 3, float64 | 270.0 | 130.0 | 2.08× faster |
| 2D vector component-wise division | pre-existing rows | 290.1 | 139.5 | 2.08× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,215.0 | 3,950.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,250.0 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,500.0 | 2,640.0 | 2.08× faster |
| floor | 3 elements | 246.4 | 117.9 | 2.09× faster |
| signbit | 3 elements | 277.0 | 132.5 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 509.4 | 243.5 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,400.0 | 2.09× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,700.0 | 3,200.0 | 2.09× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 3,100.0 | 2.10× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,400.0 | 1,620.0 | 2.10× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,500.0 | 5,000.0 | 2.10× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,550.0 | 5,500.0 | 2.10× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,400.0 | 4,000.0 | 2.10× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,100.0 | 4,800.0 | 2.10× faster |
| operator.xor | 1,024 elements | 521.1 | 247.6 | 2.10× faster |
| Output reuse: concatenate | 8 × 3, float64 | 600.0 | 285.0 | 2.11× faster |
| integer divmod | 3 elements, int64 | 604.9 | 286.8 | 2.11× faster |
| integer operator.power | 1,024 elements, int64 | 1,340.6 | 635.6 | 2.11× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 515.2 | 244.2 | 2.11× faster |
| logical and | 3 elements | 275.2 | 130.4 | 2.11× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,700.0 | 2,700.0 | 2.11× faster |
| array split | 1,024 elements | 4,000.5 | 1,891.5 | 2.11× faster |
| atleast 2d | 3 elements | 404.0 | 191.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,550.0 | 1,200.0 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 800.0 | 2.12× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 850.0 | 400.0 | 2.12× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 850.0 | 400.0 | 2.12× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 340.0 | 160.0 | 2.12× faster |
| Output reuse: fmin | 512 × 3, float64 | 830.0 | 390.0 | 2.13× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,750.0 | 2,700.0 | 2.13× faster |
| log | 3 elements | 287.0 | 134.5 | 2.13× faster |
| isfinite | 3 elements | 282.0 | 132.0 | 2.14× faster |
| ceil | 3 elements | 248.8 | 116.4 | 2.14× faster |
| where(condition): 1d | 512 elements | 1,155.0 | 540.0 | 2.14× faster |
| squeeze | 1 × 16 × 64 | 257.0 | 120.0 | 2.14× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,530.0 | 1,180.0 | 2.14× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,800.0 | 2,700.0 | 2.15× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,800.0 | 2,700.0 | 2.15× faster |
| integer multiply | 1,024 elements, int64 | 790.0 | 367.4 | 2.15× faster |
| repeat | 1,024 elements | 1,765.0 | 820.5 | 2.15× faster |
| Output reuse: exp | 512 × 3, float64 | 3,250.0 | 1,510.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,300.0 | 2.15× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 840.0 | 390.0 | 2.15× faster |
| Output reuse: fabs | 8 × 3, float64 | 280.0 | 130.0 | 2.15× faster |
| Output reuse: fmax | 512 × 3, float64 | 840.0 | 390.0 | 2.15× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 905.0 | 420.0 | 2.15× faster |
| hypot | 3 elements | 270.1 | 125.3 | 2.16× faster |
| integer operator.subtract | 1,024 elements, int64 | 504.5 | 233.9 | 2.16× faster |
| isinf | 3 elements | 280.5 | 130.0 | 2.16× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 3,800.0 | 2.16× faster |
| less | 1,024 elements | 609.3 | 281.8 | 2.16× faster |
| operator.floordiv | 3 elements | 282.8 | 130.7 | 2.16× faster |
| atleast 2d | 1,024 elements | 413.5 | 191.0 | 2.16× faster |
| less equal | 1,024 elements | 609.1 | 281.2 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 650.0 | 300.0 | 2.17× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,000.0 | 460.0 | 2.17× faster |
| expm1 | 1,024 elements | 2,984.0 | 1,372.0 | 2.17× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 254.7 | 117.0 | 2.18× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,500.0 | 3,900.0 | 2.18× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 850.0 | 390.0 | 2.18× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,075.0 | 1,410.0 | 2.18× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,100.0 | 2.18× faster |
| full like | 1,024 elements | 870.5 | 398.5 | 2.18× faster |
| greater equal | 1,024 elements | 615.8 | 281.8 | 2.19× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 799.9 | 2.19× faster |
| greater | 1,024 elements | 616.4 | 281.6 | 2.19× faster |
| tan | 1,024 elements | 3,809.0 | 1,740.1 | 2.19× faster |
| isnan | 3 elements | 286.0 | 130.5 | 2.19× faster |
| equal | 1,024 elements | 615.4 | 280.6 | 2.19× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,040.0 | 930.0 | 2.19× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,565.0 | 5,725.0 | 2.19× faster |
| Array method: min | 1,024 elements | 535.5 | 243.9 | 2.20× faster |
| arange | 3 elements | 291.0 | 132.5 | 2.20× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: add | 512 × 3, float64 | 660.0 | 300.0 | 2.20× faster |
| exp | 1,024 elements | 2,320.0 | 1,052.5 | 2.20× faster |
| copy | 1,024 elements | 533.0 | 241.5 | 2.21× faster |
| normalize | 1,024 elements | 1,989.4 | 900.7 | 2.21× faster |
| around.decimals | 3 elements | 1,590.5 | 720.0 | 2.21× faster |
| linspace: dtype=float64 | 512 samples | 3,470.0 | 1,570.0 | 2.21× faster |
| Output reuse: power | 8 × 3, float64 | 575.0 | 260.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| result type | 1,024 elements | 151.8 | 68.1 | 2.23× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| result type | 3 elements | 152.0 | 68.1 | 2.23× faster |
| right shift | 3 elements | 303.8 | 136.1 | 2.23× faster |
| round.decimals | 3 elements | 1,620.0 | 725.5 | 2.23× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,445.0 | 1,990.0 | 2.23× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,350.0 | 1,050.0 | 2.24× faster |
| Output reuse: subtract | 512 × 3, float64 | 650.0 | 290.0 | 2.24× faster |
| shape | 1,024 elements | 175.0 | 78.0 | 2.24× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,200.0 | 2,310.0 | 2.25× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,390.0 | 1,060.0 | 2.25× faster |
| arctan | 1,024 elements | 3,604.0 | 1,594.5 | 2.26× faster |
| split | 1,024 elements | 4,425.0 | 1,957.5 | 2.26× faster |
| integer operator.bitwise and | 3 elements, int64 | 284.9 | 126.0 | 2.26× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,300.0 | 1,900.0 | 2.26× faster |
| Output reuse: multiply | 512 × 3, float64 | 660.0 | 290.0 | 2.28× faster |
| Output reuse: cos | 512 × 3, float64 | 4,190.0 | 1,840.0 | 2.28× faster |
| integer operator.less equal | 3 elements, int64 | 284.7 | 125.0 | 2.28× faster |
| Output reuse: divide | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 700.0 | 2.29× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 350.0 | 2.29× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,040.0 | 455.0 | 2.29× faster |
| Output reuse: hypot | 8 × 3, float64 | 480.0 | 210.0 | 2.29× faster |
| Output reuse: vecdot | 8 × 3, float64 | 640.0 | 280.0 | 2.29× faster |
| integer operator.equal | 3 elements, int64 | 285.4 | 124.8 | 2.29× faster |
| Array method: max | 1,024 elements | 543.0 | 237.3 | 2.29× faster |
| copy | 3 elements | 346.0 | 151.0 | 2.29× faster |
| sin | 3 elements | 250.7 | 109.4 | 2.29× faster |
| linalg.norm | 1,024 elements | 1,265.5 | 552.2 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,700.0 | 2.29× faster |
| integer operator.less | 3 elements, int64 | 286.4 | 124.6 | 2.30× faster |
| array split | 3 elements | 3,416.5 | 1,486.0 | 2.30× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| arccos | 3 elements | 253.0 | 110.0 | 2.30× faster |
| integer negative | 3 elements, int64 | 242.7 | 105.4 | 2.30× faster |
| integer operator.greater equal | 3 elements, int64 | 291.8 | 126.7 | 2.30× faster |
| integer operator.multiply | 1,024 elements, int64 | 813.2 | 353.0 | 2.30× faster |
| integer operator.bitwise or | 3 elements, int64 | 286.1 | 124.1 | 2.31× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,000.0 | 5,200.0 | 2.31× faster |
| count nonzero | 3 elements | 230.0 | 99.5 | 2.31× faster |
| minimum | 3 elements | 272.4 | 117.7 | 2.31× faster |
| integer operator.not equal | 3 elements, int64 | 288.2 | 124.3 | 2.32× faster |
| integer operator.remainder | 3 elements, int64 | 280.9 | 121.1 | 2.32× faster |
| cos | 1,024 elements | 2,860.3 | 1,232.4 | 2.32× faster |
| maximum | 3 elements | 272.8 | 117.5 | 2.32× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,070.0 | 460.0 | 2.33× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,350.0 | 5,300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 2,100.0 | 2.33× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 2,100.0 | 2.33× faster |
| Output reuse: add | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| shape | 3 elements | 181.0 | 77.5 | 2.34× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 305.0 | 130.5 | 2.34× faster |
| logical not | 3 elements | 249.9 | 106.9 | 2.34× faster |
| operator.left shift | 3 elements | 290.4 | 124.2 | 2.34× faster |
| integer operator.power | 3 elements, int64 | 289.3 | 123.7 | 2.34× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,550.0 | 2,800.0 | 2.34× faster |
| bitwise invert | 3 elements | 248.0 | 106.0 | 2.34× faster |
| ones like | 1,024 elements | 1,038.5 | 443.0 | 2.34× faster |
| tan | 3 elements | 253.3 | 108.0 | 2.35× faster |
| integer positive | 1,024 elements, int64 | 436.4 | 185.8 | 2.35× faster |
| operator.xor | 3 elements | 296.2 | 126.0 | 2.35× faster |
| Output reuse: round | 8 × 3, float64 | 635.0 | 270.0 | 2.35× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| Arguments: interp period | 512 elements | 11,105.0 | 4,700.0 | 2.36× faster |
| Arguments: tobytes order | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| transpose | 1 × 3 | 286.0 | 121.0 | 2.36× faster |
| invert | 3 elements | 247.5 | 104.4 | 2.37× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 4,850.0 | 2.37× faster |
| integer remainder | 3 elements, int64 | 343.9 | 145.0 | 2.37× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 950.0 | 400.0 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 950.0 | 400.0 | 2.38× faster |
| integer positive | 3 elements, int64 | 242.3 | 102.0 | 2.38× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,545.0 | 5,270.0 | 2.38× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,200.0 | 4,700.0 | 2.38× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,050.0 | 440.0 | 2.39× faster |
| transpose | 16 × 64 | 289.0 | 121.0 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 250.0 | 2.40× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 600.0 | 250.0 | 2.40× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 600.0 | 250.0 | 2.40× faster |
| positive | 3 elements | 246.0 | 102.1 | 2.41× faster |
| operator.right shift | 3 elements | 299.7 | 124.3 | 2.41× faster |
| integer operator.greater | 3 elements, int64 | 302.4 | 125.4 | 2.41× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| Output reuse: multiply | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| sign | 3 elements | 253.5 | 105.0 | 2.41× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,350.0 | 1,800.0 | 2.42× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| integer absolute | 3 elements, int64 | 244.3 | 101.0 | 2.42× faster |
| integer abs | 3 elements, int64 | 245.0 | 101.2 | 2.42× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,090.0 | 450.0 | 2.42× faster |
| Output reuse: sum | 512 × 3, float64 | 4,070.0 | 1,680.0 | 2.42× faster |
| cos | 3 elements | 259.1 | 106.7 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,800.0 | 6,500.0 | 2.43× faster |
| Array method: all | 1,024 elements | 1,169.8 | 480.9 | 2.43× faster |
| bitwise not | 3 elements | 254.3 | 104.5 | 2.43× faster |
| linspace: retstep=True | 512 samples | 3,225.0 | 1,325.0 | 2.43× faster |
| integer operator.subtract | 3 elements, int64 | 281.8 | 115.7 | 2.44× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,850.0 | 6,500.0 | 2.44× faster |
| integer minimum | 3 elements, int64 | 264.6 | 108.3 | 2.44× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 450.0 | 2.44× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 660.0 | 270.0 | 2.44× faster |
| arcsin | 1,024 elements | 4,235.5 | 1,727.5 | 2.45× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,180.0 | 2,520.0 | 2.45× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,700.0 | 6,400.0 | 2.45× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,700.0 | 6,400.0 | 2.45× faster |
| split | 3 elements | 3,850.0 | 1,568.0 | 2.46× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 650.0 | 2.46× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| integer maximum | 3 elements, int64 | 265.8 | 107.9 | 2.46× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,450.0 | 1,400.0 | 2.46× faster |
| indices | 32 × 32 | 2,457.0 | 996.5 | 2.47× faster |
| Output reuse: subtract | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Arguments: index range | 512 × 3, float64 | 17,335.0 | 7,000.0 | 2.48× faster |
| integer operator.multiply | 3 elements, int64 | 284.0 | 114.6 | 2.48× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,400.0 | 6,200.0 | 2.48× faster |
| column stack | 1,024 elements | 2,260.5 | 909.0 | 2.49× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.0 | 6,150.0 | 2.49× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 16,050.0 | 6,450.0 | 2.49× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,450.0 | 6,200.0 | 2.49× faster |
| remainder | 1,024 elements | 7,553.8 | 3,030.8 | 2.49× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 999.9 | 400.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,300.0 | 2.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 300.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| integer operator.add | 3 elements, int64 | 288.0 | 115.2 | 2.50× faster |
| arccos | 1,024 elements | 4,450.3 | 1,776.7 | 2.50× faster |
| integer operator.positive | 1,024 elements, int64 | 452.1 | 180.3 | 2.51× faster |
| mod | 1,024 elements | 7,525.6 | 2,998.9 | 2.51× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,300.0 | 3,700.0 | 2.51× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,410.0 | 560.0 | 2.52× faster |
| Output reuse: remainder | 8 × 3, float64 | 630.0 | 250.0 | 2.52× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,400.0 | 6,100.0 | 2.52× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 3,600.0 | 2.53× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| unravel index | 3 elements | 543.0 | 214.0 | 2.54× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,600.1 | 2,600.0 | 2.54× faster |
| take | 1,024 elements | 2,458.5 | 965.5 | 2.55× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 16,050.0 | 6,300.0 | 2.55× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,550.0 | 6,100.0 | 2.55× faster |
| absolute | 3 elements | 248.2 | 97.3 | 2.55× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,100.0 | 6,300.0 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,100.0 | 6,300.0 | 2.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 3D vector absolute value | pre-existing rows | 248.4 | 97.1 | 2.56× faster |
| sqrt | 3 elements | 239.5 | 93.6 | 2.56× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,370.0 | 925.0 | 2.56× faster |
| abs | 3 elements | 248.8 | 97.1 | 2.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,050.0 | 800.0 | 2.56× faster |
| linspace: dtype=bool | 512 samples | 3,950.0 | 1,540.0 | 2.56× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,650.0 | 6,100.0 | 2.57× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 350.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 350.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 350.0 | 2.57× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,700.0 | 6,100.0 | 2.57× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,700.0 | 6,100.0 | 2.57× faster |
| isclose | 1,024 elements | 11,137.0 | 4,324.0 | 2.58× faster |
| 2D vector absolute value | pre-existing rows | 249.1 | 96.3 | 2.59× faster |
| where | 1,024 elements | 1,145.8 | 442.3 | 2.59× faster |
| nonzero | 3 elements | 404.0 | 155.5 | 2.60× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,950.0 | 750.0 | 2.60× faster |
| bool | scalar 3 | 199.0 | 76.5 | 2.60× faster |
| bool | scalar 1,024 | 199.0 | 76.5 | 2.60× faster |
| fliplr | 3 elements | 275.0 | 105.0 | 2.62× faster |
| negative | 3 elements | 248.3 | 94.8 | 2.62× faster |
| fliplr | 1,024 elements | 275.5 | 105.0 | 2.62× faster |
| Output reuse: sin | 512 × 3, float64 | 4,540.0 | 1,730.0 | 2.62× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,050.0 | 400.0 | 2.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,050.0 | 400.0 | 2.62× faster |
| Output reuse: fmin | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| Output reuse: copysign | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,000.0 | 380.0 | 2.63× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,500.0 | 950.0 | 2.63× faster |
| logical xor | 1,024 elements | 942.6 | 356.5 | 2.64× faster |
| linspace: dtype=int64 | 512 samples | 4,310.0 | 1,630.0 | 2.64× faster |
| Array protocol: iter | 1,024 int64 elements | 19,456.0 | 7,357.7 | 2.64× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 5,550.0 | 2.65× faster |
| logical or | 1,024 elements | 1,038.9 | 392.0 | 2.65× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,010.0 | 4,530.0 | 2.65× faster |
| Output reuse: minimum | 8 × 3, float64 | 425.0 | 160.0 | 2.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 750.0 | 2.67× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,350.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 300.0 | 2.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| frombuffer.offset | 3 elements | 349.5 | 131.0 | 2.67× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,645.0 | 990.0 | 2.67× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 5,600.0 | 2.68× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,901.0 | 7,420.4 | 2.68× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| Output reuse: fmax | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,595.0 | 2,825.0 | 2.69× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,170.0 | 2,665.0 | 2.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| Arguments: tobytes order | 512 × 3, float64 | 970.0 | 360.0 | 2.69× faster |
| frombuffer.offset | 1,024 elements | 353.5 | 131.0 | 2.70× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,890.0 | 700.0 | 2.70× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,100.0 | 2.71× faster |
| Array method: max | 3 elements | 411.3 | 151.7 | 2.71× faster |
| sinh | 1,024 elements | 4,952.0 | 1,825.0 | 2.71× faster |
| integer operator.invert | 3 elements, int64 | 260.3 | 95.9 | 2.71× faster |
| integer operator.positive | 3 elements, int64 | 257.5 | 94.7 | 2.72× faster |
| integer operator.negative | 3 elements, int64 | 258.9 | 95.0 | 2.73× faster |
| 2D vector unary plus | pre-existing rows | 258.6 | 94.8 | 2.73× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 4,050.0 | 2.74× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,650.0 | 600.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 3D vector unary plus | pre-existing rows | 261.2 | 94.7 | 2.76× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,300.0 | 2.77× faster |
| Array method: min | 3 elements | 418.2 | 150.6 | 2.78× faster |
| reshape | 1,024 elements | 467.0 | 168.0 | 2.78× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,390.0 | 4,090.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,300.0 | 2.79× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,300.0 | 2.79× faster |
| integer true divide | 1,024 elements, int64 | 1,753.5 | 628.6 | 2.79× faster |
| integer operator.absolute | 3 elements, int64 | 259.3 | 92.8 | 2.79× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 250.0 | 2.80× faster |
| where(condition): 2d | 512 × 2 | 4,270.0 | 1,520.0 | 2.81× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,250.0 | 800.0 | 2.81× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,800.0 | 2.82× faster |
| integer divide | 1,024 elements, int64 | 1,753.7 | 621.8 | 2.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 850.0 | 300.0 | 2.83× faster |
| array equiv | 3 elements | 1,122.5 | 395.5 | 2.84× faster |
| diag | 32 elements | 1,008.5 | 354.5 | 2.84× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,850.0 | 1,700.0 | 2.85× faster |
| matmul | 1,024 elements | 928.0 | 324.9 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 4,900.0 | 2.86× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 699.9 | 2.86× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,300.0 | 5,000.0 | 2.86× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,300.0 | 1,500.0 | 2.87× faster |
| Output reuse: maximum | 8 × 3, float64 | 430.0 | 150.0 | 2.87× faster |
| empty like | 1,024 elements | 345.5 | 120.5 | 2.87× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,565.0 | 4,730.0 | 2.87× faster |
| unravel index | 1,024 elements | 2,019.0 | 703.5 | 2.87× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,100.0 | 2.87× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,100.0 | 2.87× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,900.0 | 1,700.0 | 2.88× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 259.5 | 90.0 | 2.88× faster |
| Arguments: index range | 8 × 3, float64 | 1,285.0 | 445.0 | 2.89× faster |
| array equal | 3 elements | 941.0 | 325.5 | 2.89× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 3,700.0 | 2.89× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 405.0 | 140.0 | 2.89× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 1,450.0 | 2.90× faster |
| squared distance | 1,024 elements | 1,414.5 | 488.0 | 2.90× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 580.0 | 200.0 | 2.90× faster |
| Output reuse: greater equal | 8 × 3, float64 | 435.0 | 150.0 | 2.90× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,456.5 | 3,949.5 | 2.90× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,500.0 | 1,550.0 | 2.90× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,775.9 | 610.5 | 2.91× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,020.0 | 350.0 | 2.91× faster |
| log2 | 1,024 elements | 3,146.5 | 1,079.5 | 2.91× faster |
| allclose | 1,024 elements | 12,328.5 | 4,224.5 | 2.92× faster |
| Output reuse: log | 512 × 3, float64 | 4,530.0 | 1,550.0 | 2.92× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| log | 1,024 elements | 3,159.0 | 1,077.5 | 2.93× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 440.0 | 150.0 | 2.93× faster |
| array equal | 1,024 elements | 1,375.0 | 468.0 | 2.94× faster |
| Output reuse: var | 512 × 3, float64 | 13,610.0 | 4,630.0 | 2.94× faster |
| array equiv | 1,024 elements | 1,570.0 | 534.0 | 2.94× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,120.0 | 380.0 | 2.95× faster |
| eye | 32 × 32 | 1,057.5 | 358.0 | 2.95× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,080.0 | 2,390.0 | 2.96× faster |
| Array method: prod | 3 elements | 497.0 | 167.5 | 2.97× faster |
| divmod | 3 elements | 636.9 | 214.3 | 2.97× faster |
| linspace: endpoint=False | 512 samples | 3,005.0 | 1,010.0 | 2.98× faster |
| Output reuse: clip | 8 × 3, float64 | 1,280.0 | 430.0 | 2.98× faster |
| Array method: sum | 1,024 elements | 619.9 | 208.2 | 2.98× faster |
| eye | 2 × 2 | 753.5 | 253.0 | 2.98× faster |
| log1p | 1,024 elements | 4,878.5 | 1,637.5 | 2.98× faster |
| sort | 3 elements, non-monotonic | 600.5 | 201.5 | 2.98× faster |
| 3D vector negation | pre-existing rows | 263.9 | 88.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 200.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 200.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,200.0 | 400.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place power | 3 elements | 300.0 | 100.0 | 3.00× faster |
| in-place right shift | 3 elements | 600.0 | 200.0 | 3.00× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 960.0 | 320.0 | 3.00× faster |
| Output reuse: less | 8 × 3, float64 | 420.0 | 140.0 | 3.00× faster |
| outer | 1,024 elements | 7,442.0 | 2,465.5 | 3.02× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 565.4 | 187.2 | 3.02× faster |
| vstack | 1,024 elements | 1,926.0 | 637.5 | 3.02× faster |
| diag | 3 elements | 778.0 | 257.5 | 3.02× faster |
| arctan2 | 1,024 elements | 8,691.8 | 2,876.3 | 3.02× faster |
| 2D vector negation | pre-existing rows | 264.4 | 87.3 | 3.03× faster |
| random.rand | 1,024 elements | 3,826.0 | 1,261.0 | 3.03× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,080.0 | 1,340.0 | 3.04× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,710.0 | 4,500.0 | 3.05× faster |
| int64 | scalar 1,024 | 228.5 | 75.0 | 3.05× faster |
| intp | scalar 3 | 227.0 | 74.5 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 562.8 | 184.6 | 3.05× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 579.4 | 189.9 | 3.05× faster |
| Arguments: var correction | 512 × 3, float64 | 13,690.0 | 4,485.0 | 3.05× faster |
| int64 | scalar 3 | 229.0 | 75.0 | 3.05× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,630.0 | 4,460.0 | 3.06× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 568.6 | 185.6 | 3.06× faster |
| Array method: astype | 1,024 elements | 654.9 | 213.6 | 3.07× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 562.9 | 183.4 | 3.07× faster |
| Output reuse: equal | 8 × 3, float64 | 430.0 | 140.0 | 3.07× faster |
| Output reuse: not equal | 8 × 3, float64 | 430.0 | 140.0 | 3.07× faster |
| Output reuse: greater | 8 × 3, float64 | 430.0 | 140.0 | 3.07× faster |
| clip | 1,024 elements | 1,998.7 | 649.6 | 3.08× faster |
| 2D vector addition | indexed row, tuple as right operand | 564.2 | 183.0 | 3.08× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,730.0 | 560.0 | 3.09× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,350.0 | 760.0 | 3.09× faster |
| intp | scalar 1,024 | 230.5 | 74.5 | 3.09× faster |
| Output reuse: positive | 512 × 3, float64 | 805.0 | 260.0 | 3.10× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 579.9 | 186.5 | 3.11× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,410.0 | 775.0 | 3.11× faster |
| Array method: any | 3 elements | 777.5 | 250.0 | 3.11× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,670.0 | 1,500.0 | 3.11× faster |
| 2D vector addition | indexed row, tuple as left operand | 570.7 | 182.8 | 3.12× faster |
| column stack | 3 elements | 1,337.0 | 428.0 | 3.12× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,250.0 | 400.0 | 3.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,500.0 | 800.0 | 3.12× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,910.0 | 610.0 | 3.13× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,950.0 | 1,900.0 | 3.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,100.0 | 350.0 | 3.14× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,100.0 | 350.0 | 3.14× faster |
| Output reuse: less equal | 8 × 3, float64 | 440.0 | 140.0 | 3.14× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,920.0 | 610.0 | 3.15× faster |
| diff | 1,024 elements | 1,617.5 | 513.5 | 3.15× faster |
| Output reuse: std | 512 × 3, float64 | 14,145.0 | 4,490.0 | 3.15× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,750.0 | 1,500.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 3D vector addition | indexed row, tuple as left operand | 585.9 | 184.7 | 3.17× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 590.0 | 185.9 | 3.17× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 566.3 | 177.6 | 3.19× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,700.0 | 2,100.0 | 3.19× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.0 | 2,100.0 | 3.19× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 500.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,000.0 | 3.20× faster |
| Arguments: index tuple | 8 × 3, float64 | 960.0 | 300.0 | 3.20× faster |
| Arguments: index tuple | 512 × 3, float64 | 960.0 | 300.0 | 3.20× faster |
| 3D vector addition | indexed row, tuple as right operand | 595.7 | 185.9 | 3.20× faster |
| Arguments: take clip | 512 × 3, float64 | 3,750.0 | 1,170.0 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 1,900.0 | 3.21× faster |
| reshape | 3 elements | 491.5 | 153.0 | 3.21× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,410.0 | 750.0 | 3.21× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 578.0 | 179.8 | 3.21× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 1,150.0 | 3.22× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 602.7 | 187.3 | 3.22× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 568.9 | 176.6 | 3.22× faster |
| operator.matmul | 1,024 elements | 930.0 | 288.5 | 3.22× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,100.0 | 2,200.0 | 3.23× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,620.0 | 500.0 | 3.24× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,590.0 | 490.0 | 3.24× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,600.0 | 800.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 650.0 | 200.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 650.0 | 200.0 | 3.25× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,455.0 | 1,370.0 | 3.25× faster |
| vstack | 3 elements | 1,395.5 | 428.0 | 3.26× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,550.0 | 2,000.0 | 3.27× faster |
| 3D vector subtraction | existing row, tuple as right operand | 487.9 | 148.4 | 3.29× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,205.0 | 4,315.0 | 3.29× faster |
| count nonzero | 1,024 elements | 591.0 | 179.5 | 3.29× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,285.0 | 390.0 | 3.29× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,295.0 | 4,330.0 | 3.30× faster |
| determinant | 32 × 32 | 6,421.1 | 1,944.7 | 3.30× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,460.0 | 745.0 | 3.30× faster |
| Arguments: std correction | 512 × 3, float64 | 14,290.0 | 4,320.0 | 3.31× faster |
| isneginf | 1,024 elements | 1,371.0 | 414.0 | 3.31× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,300.0 | 1,900.0 | 3.32× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 2,200.0 | 3.32× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,200.0 | 3.32× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 830.0 | 250.0 | 3.32× faster |
| Array protocol: iter | 3 int64 elements | 396.9 | 119.5 | 3.32× faster |
| matmul | 3 elements | 519.1 | 156.2 | 3.32× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 19,950.0 | 6,000.0 | 3.33× faster |
| trace | 32 × 32 | 772.0 | 232.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 999.9 | 300.0 | 3.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 1,950.0 | 3.33× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,700.0 | 6,200.0 | 3.34× faster |
| Arguments: searchsorted right | 8 elements | 670.0 | 200.0 | 3.35× faster |
| Arguments: reshape copy | 8 × 3, float64 | 740.0 | 220.0 | 3.36× faster |
| cumprod | 1,024 elements | 4,284.9 | 1,273.5 | 3.36× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,750.0 | 520.0 | 3.37× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 601.1 | 178.5 | 3.37× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,785.0 | 530.0 | 3.37× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 495.2 | 146.8 | 3.37× faster |
| linalg.det | 32 × 32 | 6,591.1 | 1,953.8 | 3.37× faster |
| random.rand | 3 elements | 434.5 | 128.0 | 3.39× faster |
| 2D vector subtraction | existing row, tuple as left operand | 469.5 | 138.3 | 3.39× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 2,700.0 | 3.41× faster |
| trace | 1 × 3 | 740.5 | 217.0 | 3.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,250.0 | 2,700.0 | 3.43× faster |
| positive | 1,024 elements | 669.3 | 195.3 | 3.43× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.0 | 2,100.0 | 3.43× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,920.0 | 560.0 | 3.43× faster |
| stack | 1,024 elements | 1,895.8 | 552.7 | 3.43× faster |
| 2D vector subtraction | existing row, tuple as right operand | 475.2 | 138.5 | 3.43× faster |
| random.uniform | 1,024 elements | 4,714.5 | 1,373.5 | 3.43× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 800.0 | 3.44× faster |
| broadcast arrays | 1,024 elements | 862.5 | 250.5 | 3.44× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 1,800.0 | 3.44× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,860.0 | 540.0 | 3.44× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 505.1 | 146.4 | 3.45× faster |
| broadcast arrays | 3 elements | 870.0 | 251.0 | 3.47× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 468.3 | 135.0 | 3.47× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,670.0 | 1,345.0 | 3.47× faster |
| meshgrid | two 32-element vectors | 7,219.5 | 2,076.5 | 3.48× faster |
| distance | 1,024 elements | 1,984.8 | 570.7 | 3.48× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 458.8 | 131.2 | 3.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,300.0 | 1,800.0 | 3.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 700.0 | 200.0 | 3.50× faster |
| Output reuse: mean | 512 × 3, float64 | 5,370.0 | 1,530.0 | 3.51× faster |
| Output reuse: stack | 8 × 3, float64 | 1,650.0 | 470.0 | 3.51× faster |
| 2D vector addition | existing row, tuple as left operand | 479.6 | 136.0 | 3.53× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,990.0 | 1,130.0 | 3.53× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,700.0 | 480.0 | 3.54× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| rollaxis | 1 × 3 | 528.5 | 149.0 | 3.55× faster |
| 3D vector addition | existing row, tuple as left operand | 488.5 | 137.6 | 3.55× faster |
| integer divide | 3 elements, int64 | 568.7 | 160.0 | 3.55× faster |
| sin | 1,024 elements | 4,133.9 | 1,162.9 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| Output reuse: prod | 512 × 3, float64 | 3,840.0 | 1,080.0 | 3.56× faster |
| dot | 1,024 elements | 854.9 | 240.4 | 3.56× faster |
| inner | 1,024 elements | 979.0 | 275.0 | 3.56× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,175.0 | 2,010.0 | 3.57× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 469.6 | 131.5 | 3.57× faster |
| diff | 3 elements | 1,400.0 | 392.0 | 3.57× faster |
| identity | 32 × 32 | 1,388.0 | 387.0 | 3.59× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 2,700.0 | 3.59× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,000.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,250.0 | 1,180.0 | 3.60× faster |
| take | 3 elements | 634.0 | 176.0 | 3.60× faster |
| moveaxis | 1 × 3 | 1,733.0 | 481.0 | 3.60× faster |
| Arguments: unique equal nan | 512 elements | 8,195.0 | 2,270.0 | 3.61× faster |
| rollaxis | 16 × 64 | 538.0 | 149.0 | 3.61× faster |
| Output reuse: argmin | 8 × 3, float64 | 650.0 | 180.0 | 3.61× faster |
| 2D vector addition | existing row, tuple as right operand | 491.8 | 136.0 | 3.62× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,450.0 | 400.0 | 3.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 1,900.0 | 3.63× faster |
| moveaxis | 16 × 64 | 1,740.0 | 479.0 | 3.63× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 496.7 | 136.7 | 3.63× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,000.0 | 1,650.0 | 3.64× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,000.0 | 1,100.0 | 3.64× faster |
| integer true divide | 3 elements, int64 | 583.8 | 159.9 | 3.65× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,750.0 | 3.66× faster |
| all | 1,024 elements | 1,604.1 | 438.1 | 3.66× faster |
| Output reuse: argmax | 8 × 3, float64 | 660.0 | 180.0 | 3.67× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 467.2 | 127.3 | 3.67× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,820.0 | 2,670.0 | 3.68× faster |
| Arguments: astype dtype | 512 × 3, float64 | 920.0 | 250.0 | 3.68× faster |
| integer operator.matmul | 3 elements, int64 | 512.5 | 139.2 | 3.68× faster |
| arcsinh | 1,024 elements | 6,736.0 | 1,829.5 | 3.68× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 1,900.0 | 3.68× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 1,900.0 | 3.68× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,950.0 | 800.0 | 3.69× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,110.0 | 300.0 | 3.70× faster |
| ravel multi index | 3 elements | 669.0 | 180.5 | 3.71× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,670.0 | 450.0 | 3.71× faster |
| cross | 1,024 × 3 | 16,562.5 | 4,459.5 | 3.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 489.1 | 130.0 | 3.76× faster |
| Output reuse: take | 512 × 3, float64 | 3,500.0 | 930.0 | 3.76× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,130.0 | 300.0 | 3.77× faster |
| 3D vector addition | existing row, tuple as right operand | 496.3 | 131.6 | 3.77× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 2,600.0 | 3.81× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,050.0 | 2,900.0 | 3.81× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,600.0 | 3.81× faster |
| identity | 2 × 2 | 1,072.5 | 281.0 | 3.82× faster |
| squared length | 1,024 elements | 882.8 | 230.9 | 3.82× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,570.0 | 410.0 | 3.83× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,625.0 | 1,460.0 | 3.85× faster |
| vecdot | 3 elements | 481.5 | 124.5 | 3.87× faster |
| degrees | 1,024 elements | 1,229.0 | 317.7 | 3.87× faster |
| argmax | 1,024 elements | 1,210.0 | 312.5 | 3.87× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| flatnonzero | 3 elements | 798.5 | 206.0 | 3.88× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,740.0 | 1,220.0 | 3.89× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,535.0 | 1,680.0 | 3.89× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 860.0 | 220.0 | 3.91× faster |
| 3D vector subtraction | existing row, tuple as left operand | 542.3 | 138.7 | 3.91× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,880.0 | 480.0 | 3.92× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 805.0 | 205.0 | 3.93× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,200.0 | 2,850.0 | 3.93× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,690.0 | 430.0 | 3.93× faster |
| rad2deg | 1,024 elements | 1,257.4 | 318.5 | 3.95× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 750.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| in-place bitwise and | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place bitwise or | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place bitwise xor | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place left shift | 3 elements | 600.0 | 150.0 | 4.00× faster |
| Array protocol: repr | 1,024 int64 elements | 16,060.0 | 4,007.4 | 4.01× faster |
| unique: return index | 512 elements | 13,250.0 | 3,300.0 | 4.02× faster |
| Arguments: ones like shape | 8 × 3, float64 | 895.0 | 220.0 | 4.07× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,435.0 | 1,335.0 | 4.07× faster |
| stack | 3 elements | 1,391.1 | 341.2 | 4.08× faster |
| where | 3 elements | 524.9 | 128.2 | 4.09× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,640.0 | 400.0 | 4.10× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,070.0 | 745.0 | 4.12× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,650.0 | 400.0 | 4.12× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,900.0 | 460.0 | 4.13× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,295.0 | 555.0 | 4.14× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,500.0 | 1,330.0 | 4.14× faster |
| Arguments: full like shape | 8 × 3, float64 | 890.0 | 215.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| interp.unordered | 3 elements | 672.0 | 162.0 | 4.15× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,390.0 | 335.0 | 4.15× faster |
| sin out | 512 elements | 2,740.0 | 660.0 | 4.15× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 650.0 | 4.15× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,210.0 | 530.0 | 4.17× faster |
| broadcast shapes | 1,024 elements | 856.0 | 205.0 | 4.18× faster |
| searchsorted | 3 elements | 614.0 | 147.0 | 4.18× faster |
| broadcast to | 3 elements | 1,545.5 | 370.0 | 4.18× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,800.0 | 3,300.0 | 4.18× faster |
| operator.matmul | 3 elements | 505.0 | 120.5 | 4.19× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,765.0 | 1,135.0 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,850.0 | 440.0 | 4.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 590.0 | 140.0 | 4.21× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,395.0 | 330.0 | 4.23× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,750.0 | 650.0 | 4.23× faster |
| broadcast to | 1,024 elements | 1,542.5 | 364.5 | 4.23× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 564.1 | 133.0 | 4.24× faster |
| cumsum | 1,024 elements | 4,280.0 | 1,008.5 | 4.24× faster |
| isposinf | 1,024 elements | 1,779.0 | 419.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,150.0 | 270.0 | 4.26× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| broadcast shapes | 3 elements | 876.5 | 204.5 | 4.29× faster |
| full like | 3 elements | 695.0 | 162.0 | 4.29× faster |
| integer operator.true divide | 3 elements, int64 | 607.9 | 141.6 | 4.29× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 400.0 | 4.38× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,750.0 | 400.0 | 4.38× faster |
| log10 | 1,024 elements | 4,730.5 | 1,078.0 | 4.39× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 500.0 | 4.40× faster |
| interp | 3 elements | 671.0 | 152.0 | 4.41× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,550.0 | 350.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,860.0 | 420.0 | 4.43× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,840.0 | 1,540.0 | 4.44× faster |
| ix  | 1,024 elements | 1,525.1 | 342.9 | 4.45× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,600.0 | 3,050.0 | 4.46× faster |
| around | 1,024 elements | 946.5 | 211.5 | 4.48× faster |
| Array method: mean | 1,024 elements | 1,651.5 | 368.5 | 4.48× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,550.0 | 345.0 | 4.49× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,285.0 | 6,955.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,800.0 | 400.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 900.0 | 200.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 599.9 | 4.50× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,270.0 | 500.0 | 4.54× faster |
| full | 3 elements | 568.0 | 125.0 | 4.54× faster |
| repeat | 3 elements | 639.5 | 140.0 | 4.57× faster |
| ptp | 1,024 elements | 1,766.0 | 386.5 | 4.57× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 700.0 | 4.57× faster |
| ix  | 3 elements | 1,524.7 | 331.5 | 4.60× faster |
| Array method: all | 3 elements | 690.3 | 150.0 | 4.60× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,580.0 | 560.0 | 4.61× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,305.0 | 500.0 | 4.61× faster |
| expand dims | 3 elements | 1,064.0 | 230.5 | 4.62× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,665.0 | 6,850.0 | 4.62× faster |
| expand dims | 1,024 elements | 1,071.0 | 230.0 | 4.66× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,800.0 | 600.0 | 4.67× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,570.0 | 550.0 | 4.67× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,510.0 | 750.0 | 4.68× faster |
| nansum | 1,024 elements, finite/NaN | 4,495.0 | 957.0 | 4.70× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 28,000.0 | 5,945.0 | 4.71× faster |
| round | 1,024 elements | 863.5 | 183.2 | 4.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| hstack | 1,024 elements | 1,516.4 | 321.0 | 4.72× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 550.0 | 4.73× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,500.0 | 740.0 | 4.73× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| fabs | 1,024 elements | 1,564.5 | 329.0 | 4.76× faster |
| interp.unordered | 1,024 elements | 50,524.5 | 10,522.0 | 4.80× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,410.0 | 710.0 | 4.80× faster |
| ravel multi index | 1,024 elements | 3,741.0 | 778.0 | 4.81× faster |
| Array protocol: contains | 1,024 int64 elements | 1,249.4 | 259.8 | 4.81× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,970.0 | 2,070.0 | 4.82× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,625.0 | 5,910.0 | 4.84× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,700.0 | 350.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,700.0 | 350.0 | 4.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,700.0 | 350.0 | 4.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,700.0 | 350.0 | 4.86× faster |
| argmin | 3 elements | 687.5 | 141.5 | 4.86× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,610.0 | 330.0 | 4.88× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,970.0 | 2,040.0 | 4.89× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,520.0 | 310.0 | 4.90× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,520.0 | 310.0 | 4.90× faster |
| 2D vector cross product | pre-existing rows | 347.4 | 70.8 | 4.91× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,360.0 | 480.0 | 4.92× faster |
| Array method: sum | 3 elements | 447.5 | 90.8 | 4.93× faster |
| array | 1,024 elements | 21,054.0 | 4,265.0 | 4.94× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,850.0 | 2,800.0 | 4.95× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,800.0 | 4.96× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,800.0 | 4.96× faster |
| argmax | 3 elements | 696.5 | 140.0 | 4.97× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,950.0 | 2,800.0 | 4.98× faster |
| Array method: any | 1,024 elements | 1,261.5 | 252.5 | 5.00× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,185.0 | 5,040.0 | 5.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 2,800.0 | 5.00× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,050.0 | 610.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,500.0 | 300.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,000.0 | 400.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| std | 1,024 elements | 6,260.5 | 1,245.5 | 5.03× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,255.0 | 5,020.0 | 5.03× faster |
| meshgrid | two 3-element vectors | 6,541.5 | 1,295.5 | 5.05× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,150.0 | 2,800.0 | 5.05× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,680.0 | 330.0 | 5.09× faster |
| inner | 3 elements | 543.0 | 106.0 | 5.12× faster |
| argsort | 3 elements, non-monotonic | 791.5 | 154.0 | 5.14× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 2,800.0 | 5.14× faster |
| around | 3 elements | 701.0 | 136.0 | 5.15× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,780.0 | 4,980.0 | 5.18× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,800.0 | 5.18× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,800.0 | 5.18× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,860.0 | 4,980.0 | 5.19× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,550.0 | 2,800.0 | 5.20× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,600.0 | 500.0 | 5.20× faster |
| sum | 1,024 elements | 1,141.8 | 219.0 | 5.21× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,590.0 | 1,070.0 | 5.22× faster |
| Output reuse: amin | 8 × 3, float64 | 1,310.0 | 250.0 | 5.24× faster |
| Output reuse: amax | 8 × 3, float64 | 1,310.0 | 250.0 | 5.24× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,700.0 | 5,060.0 | 5.28× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 999.9 | 5.30× faster |
| amin | 1,024 elements | 1,030.4 | 194.0 | 5.31× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,980.0 | 560.0 | 5.32× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 299.9 | 5.34× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,945.0 | 5,050.0 | 5.34× faster |
| nonzero | 1,024 elements | 2,980.0 | 555.0 | 5.37× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,700.0 | 5.37× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,525.0 | 470.0 | 5.37× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,025.0 | 5,020.0 | 5.38× faster |
| amax | 1,024 elements | 1,047.2 | 194.3 | 5.39× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,000.0 | 5.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,250.0 | 600.0 | 5.42× faster |
| zeros like | 1,024 elements | 916.0 | 169.0 | 5.42× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,220.0 | 5,000.0 | 5.44× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,700.0 | 2,700.0 | 5.44× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 1,100.0 | 5.45× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,200.0 | 400.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,650.0 | 300.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,650.0 | 300.0 | 5.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,650.0 | 300.0 | 5.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| Output reuse: logical and | 8 × 3, float64 | 990.0 | 180.0 | 5.50× faster |
| zeros like: dtype=int | 512 elements | 945.0 | 170.0 | 5.56× faster |
| Output reuse: radians | 512 × 3, float64 | 1,670.0 | 300.0 | 5.57× faster |
| flatnonzero | 1,024 elements | 3,396.0 | 609.0 | 5.58× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,250.0 | 400.0 | 5.62× faster |
| zeros like: dtype=float | 512 elements | 960.0 | 170.0 | 5.65× faster |
| argwhere | 1,024 elements | 4,029.9 | 711.3 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| Output reuse: logical xor | 8 × 3, float64 | 965.0 | 170.0 | 5.68× faster |
| zeros like: dtype=bool | 8 elements | 800.0 | 140.0 | 5.71× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,350.0 | 410.0 | 5.73× faster |
| Array method: mean | 3 elements | 1,419.5 | 247.5 | 5.74× faster |
| deg2rad | 1,024 elements | 1,231.4 | 214.0 | 5.75× faster |
| radians | 1,024 elements | 1,230.7 | 213.1 | 5.78× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 600.0 | 5.83× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,750.0 | 300.0 | 5.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 600.0 | 5.83× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,640.0 | 450.0 | 5.87× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,670.0 | 455.0 | 5.87× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,350.0 | 400.0 | 5.88× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,350.0 | 400.0 | 5.88× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 900.0 | 5.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 900.0 | 5.89× faster |
| 3D vector dot product | pre-existing rows | 425.9 | 72.2 | 5.90× faster |
| round | 3 elements | 628.7 | 105.5 | 5.96× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 900.0 | 6.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 600.0 | 6.00× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,420.0 | 570.0 | 6.00× faster |
| in-place mod | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place bitwise and | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place bitwise or | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place bitwise xor | 3 elements | 600.0 | 100.0 | 6.00× faster |
| argmin | 1,024 elements | 1,212.5 | 202.0 | 6.00× faster |
| 2D vector dot product | pre-existing rows | 423.6 | 70.5 | 6.01× faster |
| searchsorted | 1,024 elements | 9,553.5 | 1,588.5 | 6.01× faster |
| zeros like: dtype=float | 8 elements | 790.0 | 130.0 | 6.08× faster |
| Output reuse: prod | 8 × 3, float64 | 1,165.0 | 190.0 | 6.13× faster |
| zeros like: dtype=bool | 512 elements | 860.0 | 140.0 | 6.14× faster |
| Output reuse: sum | 8 × 3, float64 | 1,200.0 | 195.0 | 6.15× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,510.0 | 3,480.0 | 6.18× faster |
| Output reuse: logical or | 8 × 3, float64 | 990.0 | 160.0 | 6.19× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| zeros like: dtype=int | 8 elements | 810.0 | 130.0 | 6.23× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 850.0 | 6.24× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,125.0 | 180.0 | 6.25× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,150.0 | 500.0 | 6.30× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 300.0 | 6.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,545.0 | 240.0 | 6.44× faster |
| Arguments: unique options | 512 elements | 21,120.0 | 3,280.0 | 6.44× faster |
| ones like | 3 elements | 841.5 | 129.5 | 6.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 400.0 | 6.50× faster |
| random.randint | 1,024 elements | 8,410.0 | 1,292.5 | 6.51× faster |
| diagflat | 32 elements | 2,709.0 | 410.5 | 6.60× faster |
| Arguments: interp period | 8 elements | 6,145.0 | 925.0 | 6.64× faster |
| cumsum | 3 elements | 900.5 | 135.5 | 6.65× faster |
| outer | 3 elements | 1,214.5 | 181.5 | 6.69× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,120.0 | 165.0 | 6.79× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,700.0 | 250.0 | 6.80× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,865.0 | 420.0 | 6.82× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,845.0 | 270.0 | 6.83× faster |
| prod | 3 elements | 916.5 | 133.5 | 6.87× faster |
| unique: return index | 8 elements | 2,955.0 | 430.0 | 6.87× faster |
| Output reuse: any | 8 × 3, float64 | 1,250.0 | 180.0 | 6.94× faster |
| Output reuse: isneginf | 8 × 3, float64 | 905.0 | 130.0 | 6.96× faster |
| random.uniform | 3 elements | 1,195.0 | 171.0 | 6.99× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,500.0 | 500.0 | 7.00× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 14,057.5 | 1,994.5 | 7.05× faster |
| tile | 1,024 elements | 2,274.0 | 322.5 | 7.05× faster |
| any | 3 elements | 1,182.5 | 167.5 | 7.06× faster |
| ptp | 3 elements | 1,510.0 | 213.0 | 7.09× faster |
| ones | 3 elements | 643.4 | 90.3 | 7.13× faster |
| mean | 1,024 elements | 1,948.0 | 272.5 | 7.15× faster |
| hstack | 3 elements | 1,014.7 | 140.1 | 7.24× faster |
| 3D vector squared length | pre-existing rows | 455.1 | 62.5 | 7.28× faster |
| linspace: dtype=int64 | 8 samples | 3,430.0 | 470.0 | 7.30× faster |
| isneginf | 3 elements | 920.5 | 125.5 | 7.33× faster |
| Output reuse: all | 8 × 3, float64 | 1,250.0 | 170.0 | 7.35× faster |
| clip | 3 elements | 1,240.6 | 167.5 | 7.41× faster |
| squared length | 3 elements | 463.3 | 62.5 | 7.41× faster |
| 2D vector squared length | pre-existing rows | 456.7 | 61.1 | 7.47× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,250.0 | 300.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,700.0 | 360.0 | 7.50× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,280.0 | 170.0 | 7.53× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 700.0 | 7.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 700.0 | 7.57× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,730.0 | 360.0 | 7.58× faster |
| interp.periodic | 3 elements | 6,074.5 | 798.0 | 7.61× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,610.0 | 1,650.0 | 7.64× faster |
| zeros like | 3 elements | 741.6 | 96.9 | 7.65× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 13,030.0 | 1,700.0 | 7.66× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,725.0 | 1,650.0 | 7.71× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,400.0 | 1,600.0 | 7.75× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,550.0 | 1,600.0 | 7.84× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,230.0 | 155.0 | 7.94× faster |
| diagflat | 3 elements | 2,482.0 | 311.0 | 7.98× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 200.0 | 8.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| amax | 3 elements | 882.4 | 110.3 | 8.00× faster |
| cumprod | 3 elements | 834.5 | 104.0 | 8.02× faster |
| linspace: dtype=float64 | 8 samples | 2,990.0 | 370.0 | 8.08× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 450.0 | 8.22× faster |
| Arguments: index memoryview | 8 × 3, float64 | 990.0 | 120.0 | 8.25× faster |
| amin | 3 elements | 888.2 | 107.6 | 8.25× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,080.0 | 130.0 | 8.31× faster |
| indices | 2 × 2 | 1,657.0 | 197.5 | 8.39× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,120.0 | 250.0 | 8.48× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,390.0 | 160.0 | 8.69× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,130.0 | 130.0 | 8.69× faster |
| isposinf | 3 elements | 1,134.5 | 130.5 | 8.69× faster |
| sum | 3 elements | 901.1 | 102.5 | 8.79× faster |
| linspace: dtype=bool | 8 samples | 3,200.0 | 360.0 | 8.89× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,780.0 | 200.0 | 8.90× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,800.0 | 200.0 | 9.00× faster |
| roll | 1,024 elements | 4,000.0 | 443.0 | 9.03× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,285.0 | 140.0 | 9.18× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 400.0 | 9.25× faster |
| Output reuse: any | 512 × 3, float64 | 4,350.0 | 470.0 | 9.26× faster |
| linspace: retstep=True | 8 samples | 2,750.0 | 295.0 | 9.32× faster |
| linspace: endpoint=False | 8 samples | 2,550.0 | 270.0 | 9.44× faster |
| linspace | 1,024 elements | 3,357.9 | 352.3 | 9.53× faster |
| squared distance | 3 elements | 722.9 | 75.8 | 9.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,700.0 | 700.0 | 9.57× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,750.0 | 700.0 | 9.64× faster |
| 3D vector squared distance | pre-existing rows | 731.9 | 75.8 | 9.66× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 700.0 | 9.71× faster |
| Output reuse: all | 512 × 3, float64 | 4,630.0 | 470.0 | 9.85× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| any | 1,024 elements | 1,659.5 | 168.0 | 9.88× faster |
| 2D vector squared distance | pre-existing rows | 721.1 | 72.5 | 9.95× faster |
| distance | 3 elements | 1,177.5 | 118.1 | 9.97× faster |
| 2D vector distance | pre-existing rows | 1,151.9 | 113.8 | 10.12× faster |
| nansum | 3 elements, finite/NaN | 2,365.0 | 232.5 | 10.17× faster |
| 3D vector distance | pre-existing rows | 1,163.5 | 114.3 | 10.18× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,200.0 | 800.0 | 10.25× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,380.0 | 230.0 | 10.35× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,250.0 | 700.0 | 10.36× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,390.0 | 230.0 | 10.39× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,470.0 | 1,290.0 | 10.44× faster |
| all | 3 elements | 1,119.0 | 107.1 | 10.45× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,400.0 | 699.9 | 10.57× faster |
| linalg.norm | 3 elements | 831.1 | 78.5 | 10.59× faster |
| 3D vector length (norm) | pre-existing rows | 833.1 | 78.3 | 10.64× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,825.0 | 170.0 | 10.74× faster |
| determinant | 3 × 3 | 1,471.7 | 137.0 | 10.74× faster |
| random.randint | 3 elements | 2,493.5 | 232.0 | 10.75× faster |
| 2D vector length (norm) | pre-existing rows | 830.0 | 76.8 | 10.81× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,895.0 | 175.0 | 10.83× faster |
| dot | 3 elements | 782.0 | 72.2 | 10.83× faster |
| linalg.det | 3 × 3 | 1,504.9 | 136.9 | 10.99× faster |
| mean | 3 elements | 1,713.5 | 155.0 | 11.05× faster |
| Output reuse: mean | 8 × 3, float64 | 2,350.0 | 200.0 | 11.75× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 600.0 | 12.00× faster |
| tile | 3 elements | 1,758.5 | 143.0 | 12.30× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,400.0 | 600.0 | 12.33× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,660.0 | 130.0 | 12.77× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 500.0 | 12.80× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,800.0 | 450.0 | 12.89× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 500.0 | 13.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 500.0 | 13.00× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,075.0 | 2,140.0 | 13.12× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,115.0 | 2,130.0 | 13.20× faster |
| unique: return counts | 8 elements | 5,020.0 | 380.0 | 13.21× faster |
| Output reuse: var | 8 × 3, float64 | 5,580.0 | 420.0 | 13.29× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,650.0 | 500.0 | 13.30× faster |
| nanmax | 3 elements, finite/NaN | 1,721.0 | 129.0 | 13.34× faster |
| roll | 3 elements | 3,660.0 | 270.5 | 13.53× faster |
| argwhere | 3 elements | 1,425.3 | 104.8 | 13.60× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,455.0 | 2,090.0 | 13.61× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,520.0 | 2,090.0 | 13.65× faster |
| Output reuse: std | 8 × 3, float64 | 5,900.0 | 430.0 | 13.72× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,750.0 | 200.0 | 13.75× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 500.0 | 13.80× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 500.0 | 13.80× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,075.0 | 150.0 | 13.83× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 500.0 | 14.00× faster |
| normalize | 3 elements | 1,290.4 | 91.7 | 14.07× faster |
| nanmin | 3 elements, finite/NaN | 1,759.0 | 125.0 | 14.07× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,500.0 | 520.0 | 14.42× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,810.0 | 610.0 | 14.44× faster |
| 3D vector normalization | pre-existing rows | 1,340.8 | 91.6 | 14.64× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,350.0 | 500.0 | 14.70× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,950.0 | 400.0 | 14.88× faster |
| linspace | 3 elements | 2,608.6 | 175.2 | 14.89× faster |
| 2D vector normalization | pre-existing rows | 1,339.8 | 89.4 | 14.99× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,560.0 | 170.0 | 15.06× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 400.0 | 15.25× faster |
| random.seed | seed value | 1,427.5 | 93.0 | 15.35× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,200.0 | 400.0 | 15.50× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,120.0 | 1,610.0 | 16.22× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,330.0 | 1,620.0 | 16.25× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,550.0 | 400.0 | 16.38× faster |
| Array protocol: contains | 3 int64 elements | 994.5 | 59.7 | 16.66× faster |
| Arguments: unique equal nan | 8 elements | 5,000.0 | 300.0 | 16.67× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,760.0 | 1,580.0 | 16.94× faster |
| Arguments: unique options | 8 elements | 8,730.0 | 510.0 | 17.12× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,850.0 | 400.0 | 17.12× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,035.0 | 1,570.0 | 17.22× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 350.0 | 18.00× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,800.0 | 320.0 | 18.12× faster |
| Arguments: var correction | 8 × 3, float64 | 5,660.0 | 310.0 | 18.26× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,630.0 | 300.0 | 18.77× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,040.0 | 300.0 | 20.13× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,960.0 | 290.0 | 20.55× faster |
| Arguments: std correction | 8 × 3, float64 | 5,990.0 | 290.0 | 20.66× faster |
| unique | 3 elements | 4,100.0 | 192.7 | 21.28× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 300.0 | 21.33× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,090.0 | 835.0 | 21.66× faster |
| std | 3 elements | 5,321.0 | 206.0 | 25.83× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,990.0 | 640.0 | 28.11× faster |
| isclose | 3 elements | 8,456.0 | 286.5 | 29.51× faster |
| unique: axis=0, return index | 8 × 2 | 14,535.0 | 410.0 | 35.45× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 187,450.0 | 5,270.0 | 35.57× faster |
| unique: axis=0, return counts | 512 × 2 | 137,035.0 | 3,815.0 | 35.92× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 20,160.0 | 550.0 | 36.65× faster |
| unique: axis=0, return counts | 8 × 2 | 16,435.0 | 410.0 | 40.09× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 154,365.0 | 3,780.0 | 40.84× faster |
| unique: axis=0, return index | 512 × 2 | 145,790.0 | 3,460.0 | 42.14× faster |
| allclose | 3 elements | 9,558.0 | 182.5 | 52.37× faster |
| 3D vector cross product | pre-existing rows | 10,072.0 | 96.8 | 104.05× faster |
| cross | 3 elements | 10,273.0 | 97.4 | 105.47× faster |
| Array protocol: repr | 3 int64 elements | 11,370.0 | 86.3 | 131.75× faster |
| coplanar | 4 points | 12,877.5 | 66.0 | 195.11× faster |
| coplanar | 1,024 points | 814,767.0 | 989.0 | 823.83× faster |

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

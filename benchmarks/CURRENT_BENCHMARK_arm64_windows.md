# nvarray full benchmark (arm64, windows)

**2026-12-16 00:11 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1987/1997**
Median nvarray vs NumPy: **2.52× faster** · Average nvarray vs NumPy: **4.31× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 77.0 | 82.0 | 1.06× slower |
| asarray **NumPy wins** | 3 elements | 77.0 | 81.5 | 1.06× slower |
| 2D logical xor with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 2,100.0 | 2,200.0 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 76.5 | 79.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 76.5 | 79.0 | 1.03× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 51.3 | 51.6 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.4 | 51.5 | 1.00× slower |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: array copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Array method: tobytes | 1,024 elements | 200.2 | 193.3 | 1.04× faster |
| Output reuse: invert | 512 × 3, int64 | 490.0 | 470.0 | 1.04× faster |
| Array method: tolist | 3 elements | 104.5 | 97.9 | 1.07× faster |
| Array method: tobytes | 3 elements | 84.8 | 77.3 | 1.10× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,434.5 | 45,361.5 | 1.11× faster |
| Output reuse: isinf | 512 × 3, float64 | 445.0 | 400.0 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 55,392.5 | 49,448.5 | 1.12× faster |
| Array protocol: reversed | 3 int64 elements | 214.6 | 191.4 | 1.12× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 400.0 | 1.12× faster |
| Array method: transpose | 3 elements | 167.0 | 147.0 | 1.14× faster |
| Array method: tolist | 1,024 elements | 11,707.0 | 10,174.5 | 1.15× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,900.0 | 1.16× faster |
| Array method: tolist.rows | 3 × 3 float64 | 162.0 | 137.5 | 1.18× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 1,100.0 | 1.18× faster |
| Array method: transpose | 1,024 elements | 173.0 | 145.5 | 1.19× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,465.2 | 1,220.0 | 1.20× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,145.0 | 2,610.0 | 1.20× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 121.5 | 100.5 | 1.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,540.0 | 3,750.0 | 1.21× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 4,000.0 | 3,300.0 | 1.21× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 3,200.0 | 1.22× faster |
| integer mod | 1,024 elements, int64 | 1,426.4 | 1,169.8 | 1.22× faster |
| Output reuse: right shift | 512 × 3, int64 | 720.0 | 590.0 | 1.22× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,370.0 | 2,760.0 | 1.22× faster |
| Arguments: array copy | 8 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| hypot | 1,024 elements | 3,086.8 | 2,518.2 | 1.23× faster |
| Output reuse: left shift | 512 × 3, int64 | 720.0 | 585.0 | 1.23× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 1,700.0 | 1.24× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,432.7 | 1,154.2 | 1.24× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,800.0 | 1.28× faster |
| integer remainder | 1,024 elements, int64 | 1,530.9 | 1,196.5 | 1.28× faster |
| ceil | 1,024 elements | 440.4 | 342.8 | 1.28× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 2,100.0 | 1.29× faster |
| Output reuse: floor | 512 × 3, float64 | 465.0 | 360.0 | 1.29× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,700.0 | 1.29× faster |
| Array method: ravel | 3 elements | 100.2 | 77.4 | 1.29× faster |
| Array method: ravel | 1,024 elements | 103.4 | 79.5 | 1.30× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,175.0 | 39,039.5 | 1.31× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,900.0 | 1.32× faster |
| Array method: prod | 1,024 elements | 1,751.5 | 1,331.0 | 1.32× faster |
| power | 3 elements | 284.3 | 215.8 | 1.32× faster |
| Output reuse: sqrt | 512 × 3, float64 | 790.0 | 595.0 | 1.33× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 47,039.0 | 35,412.0 | 1.33× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,020.0 | 4,520.0 | 1.33× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,010.0 | 4,510.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 300.0 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 120.0 | 90.0 | 1.33× faster |
| Output reuse: sign | 512 × 3, float64 | 1,000.0 | 750.0 | 1.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,750.0 | 2,800.0 | 1.34× faster |
| pow | 3 elements | 282.8 | 210.9 | 1.34× faster |
| integer negative | 1,024 elements, int64 | 436.4 | 325.2 | 1.34× faster |
| integer divmod | 1,024 elements, int64 | 1,935.1 | 1,441.8 | 1.34× faster |
| bincount | 1,024 elements | 1,559.0 | 1,159.5 | 1.34× faster |
| operator.divmod | 1,024 elements | 1,969.2 | 1,462.3 | 1.35× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,650.5 | 1,224.0 | 1.35× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,370.4 | 1,015.5 | 1.35× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.0 | 200.0 | 1.35× faster |
| bitwise invert | 1,024 elements | 441.2 | 326.3 | 1.35× faster |
| fromiter | 1,024 elements | 14,138.5 | 10,401.5 | 1.36× faster |
| Arguments: fromiter count | 512 Python integers | 7,275.0 | 5,335.0 | 1.36× faster |
| Output reuse: logical not | 512 × 3, float64 | 860.0 | 630.0 | 1.37× faster |
| integer add | 1,024 elements, int64 | 490.4 | 356.9 | 1.37× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,600.0 | 1.38× faster |
| Array method: reshape | 1,024 elements | 153.1 | 111.1 | 1.38× faster |
| invert | 1,024 elements | 451.0 | 326.4 | 1.38× faster |
| float64 | scalar 1,024 | 111.5 | 80.5 | 1.39× faster |
| frombuffer.writable | 1,024 elements | 166.5 | 120.0 | 1.39× faster |
| right shift | 1,024 elements | 551.9 | 397.6 | 1.39× faster |
| bitwise not | 1,024 elements | 453.2 | 326.4 | 1.39× faster |
| integer absolute | 1,024 elements, int64 | 449.8 | 323.9 | 1.39× faster |
| divide | 1,024 elements | 510.9 | 367.1 | 1.39× faster |
| left shift | 1,024 elements | 528.8 | 378.9 | 1.40× faster |
| true divide | 1,024 elements | 517.2 | 370.5 | 1.40× faster |
| float64 | scalar 3 | 112.5 | 80.5 | 1.40× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 500.0 | 1.40× faster |
| frombuffer.writable | 3 elements | 166.5 | 118.5 | 1.41× faster |
| isnan | 1,024 elements | 438.5 | 311.5 | 1.41× faster |
| integer maximum | 1,024 elements, int64 | 527.9 | 374.8 | 1.41× faster |
| Output reuse: trunc | 512 × 3, float64 | 465.0 | 330.0 | 1.41× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,810.0 | 11,190.0 | 1.41× faster |
| operator.right shift | 1,024 elements | 556.7 | 393.1 | 1.42× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 340.0 | 240.0 | 1.42× faster |
| integer abs | 1,024 elements, int64 | 457.5 | 322.9 | 1.42× faster |
| integer operator.negative | 1,024 elements, int64 | 451.3 | 318.4 | 1.42× faster |
| integer floor divide | 1,024 elements, int64 | 1,428.8 | 1,007.2 | 1.42× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 1,550.0 | 1.42× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,600.0 | 1.42× faster |
| iterable | 3 elements | 111.0 | 78.0 | 1.42× faster |
| multiply | 3 elements | 267.5 | 187.5 | 1.43× faster |
| subtract | 3 elements | 270.4 | 189.1 | 1.43× faster |
| integer operator.invert | 1,024 elements, int64 | 456.1 | 318.6 | 1.43× faster |
| iterable | 1,024 elements | 111.0 | 77.5 | 1.43× faster |
| Output reuse: stack | 512 × 3, float64 | 4,510.0 | 3,145.0 | 1.43× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,267.5 | 1,581.1 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,300.0 | 1.43× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| Arguments: bincount weights | 512 elements | 1,080.0 | 750.0 | 1.44× faster |
| integer minimum | 1,024 elements, int64 | 536.1 | 371.4 | 1.44× faster |
| remainder | 3 elements | 290.8 | 201.2 | 1.45× faster |
| Output reuse: isfinite | 512 × 3, float64 | 420.0 | 290.0 | 1.45× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 16,105.0 | 11,110.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| mod | 3 elements | 291.5 | 200.3 | 1.46× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,885.0 | 10,910.0 | 1.46× faster |
| Output reuse: divmod | 8 × 3, float64 | 920.0 | 630.0 | 1.46× faster |
| operator.floordiv | 1,024 elements | 1,451.8 | 993.5 | 1.46× faster |
| zeros | 1,024 elements | 244.6 | 167.2 | 1.46× faster |
| frombuffer | 3 elements | 170.0 | 116.0 | 1.47× faster |
| operator.left shift | 1,024 elements | 539.8 | 368.2 | 1.47× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,700.0 | 1.47× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,700.0 | 1.47× faster |
| Output reuse: logical not | 8 × 3, float64 | 265.0 | 180.0 | 1.47× faster |
| integer operator.absolute | 1,024 elements, int64 | 464.4 | 315.2 | 1.47× faster |
| add | 3 elements | 277.0 | 187.9 | 1.47× faster |
| isinf | 1,024 elements | 450.0 | 305.0 | 1.48× faster |
| maximum | 1,024 elements | 510.9 | 344.6 | 1.48× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 1,550.0 | 1.48× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 1,550.0 | 1.48× faster |
| minimum | 1,024 elements | 511.1 | 344.1 | 1.49× faster |
| integer operator.add | 1,024 elements, int64 | 508.6 | 340.5 | 1.49× faster |
| integer not equal | 1,024 elements, int64 | 480.8 | 321.0 | 1.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| Arguments: fromiter count | 8 Python integers | 510.0 | 340.0 | 1.50× faster |
| Output reuse: ceil | 512 × 3, float64 | 465.0 | 310.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 450.0 | 299.9 | 1.50× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 890.0 | 590.0 | 1.51× faster |
| frombuffer | 1,024 elements | 174.5 | 115.5 | 1.51× faster |
| Arguments: transpose axes | 8 × 3, float64 | 365.0 | 240.0 | 1.52× faster |
| nvarray | 3 elements | 134.6 | 88.5 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| fmax | 1,024 elements | 546.0 | 358.0 | 1.53× faster |
| pow | 1,024 elements | 6,851.4 | 4,484.2 | 1.53× faster |
| interp | 1,024 elements | 4,819.0 | 3,154.0 | 1.53× faster |
| Output reuse: square | 8 × 3, float64 | 260.0 | 170.0 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,500.0 | 1.53× faster |
| nvarray | 1,024 elements | 244.8 | 159.4 | 1.54× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 2,600.0 | 1.54× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 900.0 | 585.0 | 1.54× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,750.0 | 2,435.0 | 1.54× faster |
| fmin | 1,024 elements | 557.0 | 361.5 | 1.54× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,400.0 | 2,200.0 | 1.55× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 2,000.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 2,000.0 | 1.55× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 450.0 | 1.56× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,350.0 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,350.0 | 1.56× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,650.0 | 1,700.0 | 1.56× faster |
| Output reuse: radians | 8 × 3, float64 | 265.0 | 170.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 2,050.0 | 1.56× faster |
| Array method: reshape | 3 elements | 150.9 | 96.6 | 1.56× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 1,600.0 | 1.56× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,360.0 | 1,510.0 | 1.56× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,060.0 | 675.0 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| fmin.different | 1,024 elements | 524.5 | 333.0 | 1.58× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,100.0 | 8,300.0 | 1.58× faster |
| Arguments: empty like shape | 8 × 3, float64 | 300.0 | 190.0 | 1.58× faster |
| Output reuse: exp | 8 × 3, float64 | 300.0 | 190.0 | 1.58× faster |
| zeros | 3 elements | 134.7 | 85.2 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 950.0 | 600.0 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 950.0 | 600.0 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| Output reuse: rint | 512 × 3, float64 | 460.0 | 290.0 | 1.59× faster |
| negative | 1,024 elements | 522.1 | 328.9 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| concatenate | 3 elements | 434.0 | 273.0 | 1.59× faster |
| interp.periodic | 1,024 elements | 25,687.5 | 16,142.0 | 1.59× faster |
| fromiter | 3 elements | 388.5 | 243.5 | 1.60× faster |
| power | 1,024 elements | 6,891.8 | 4,312.0 | 1.60× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,847.6 | 2,405.2 | 1.60× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,600.0 | 8,500.0 | 1.60× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 250.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 250.0 | 1.60× faster |
| Output reuse: signbit | 512 × 3, float64 | 400.0 | 250.0 | 1.60× faster |
| logical not | 1,024 elements | 717.2 | 447.2 | 1.60× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,700.0 | 8,500.0 | 1.61× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,290.0 | 1,420.0 | 1.61× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,400.0 | 8,300.0 | 1.61× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| ndim | 1,024 elements | 156.0 | 96.5 | 1.62× faster |
| integer greater equal | 1,024 elements, int64 | 457.1 | 282.3 | 1.62× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 290.0 | 1.62× faster |
| integer less equal | 1,024 elements, int64 | 457.5 | 281.9 | 1.62× faster |
| divide | 3 elements | 260.8 | 160.6 | 1.62× faster |
| true divide | 3 elements | 263.6 | 162.3 | 1.62× faster |
| square | 3 elements | 270.5 | 166.5 | 1.62× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,000.0 | 8,000.0 | 1.62× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 400.0 | 1.62× faster |
| Output reuse: trunc | 8 × 3, float64 | 260.0 | 160.0 | 1.62× faster |
| ndim | 3 elements | 156.0 | 96.0 | 1.62× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,500.0 | 8,300.0 | 1.63× faster |
| Output reuse: log | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| Output reuse: log2 | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 490.0 | 300.0 | 1.63× faster |
| integer less | 1,024 elements, int64 | 460.9 | 282.0 | 1.63× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 550.0 | 1.64× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 550.0 | 1.64× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 2,200.0 | 1.64× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Output reuse: sinh | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,350.0 | 8,150.0 | 1.64× faster |
| empty | 3 elements | 135.4 | 82.6 | 1.64× faster |
| Output reuse: round | 512 × 3, float64 | 870.0 | 530.0 | 1.64× faster |
| integer equal | 1,024 elements, int64 | 461.8 | 281.2 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| integer greater | 1,024 elements, int64 | 466.7 | 283.9 | 1.64× faster |
| 3D vector component-wise multiplication | pre-existing rows | 283.1 | 172.0 | 1.65× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,800.0 | 1,700.0 | 1.65× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,700.0 | 1.65× faster |
| sqrt | 1,024 elements | 639.8 | 387.9 | 1.65× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 2,000.0 | 1.65× faster |
| Output reuse: expm1 | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| 3D vector subtraction | pre-existing rows | 285.2 | 172.8 | 1.65× faster |
| integer operator.not equal | 1,024 elements, int64 | 503.2 | 304.8 | 1.65× faster |
| round.decimals | 1,024 elements | 2,189.0 | 1,322.5 | 1.66× faster |
| floor divide | 3 elements | 292.7 | 176.8 | 1.66× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,100.0 | 7,900.0 | 1.66× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,450.0 | 8,100.0 | 1.66× faster |
| 3D vector addition | pre-existing rows | 285.0 | 171.5 | 1.66× faster |
| prod | 1,024 elements | 2,183.5 | 1,311.0 | 1.67× faster |
| squeeze | 1 × 3 | 256.5 | 154.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D vector component-wise multiplication | pre-existing rows | 282.4 | 169.3 | 1.67× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,870.0 | 1,120.0 | 1.67× faster |
| 2D vector addition | pre-existing rows | 282.9 | 169.3 | 1.67× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 14,050.0 | 8,400.0 | 1.67× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 720.0 | 430.0 | 1.67× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,900.0 | 8,300.0 | 1.67× faster |
| floor | 1,024 elements | 450.0 | 268.7 | 1.67× faster |
| 2D vector subtraction | pre-existing rows | 284.9 | 170.1 | 1.67× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,600.0 | 8,100.0 | 1.68× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,300.0 | 7,900.0 | 1.68× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,600.0 | 1.69× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 490.0 | 290.0 | 1.69× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 490.0 | 290.0 | 1.69× faster |
| Output reuse: maximum | 512 × 3, float64 | 930.0 | 550.0 | 1.69× faster |
| around.decimals | 1,024 elements | 2,218.5 | 1,311.0 | 1.69× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,100.0 | 650.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| var | 1,024 elements | 5,753.5 | 3,395.5 | 1.69× faster |
| trunc | 1,024 elements | 466.0 | 275.0 | 1.69× faster |
| trunc | 3 elements | 279.0 | 164.5 | 1.70× faster |
| copysign | 3 elements | 293.5 | 173.0 | 1.70× faster |
| var | 3 elements | 4,873.0 | 2,866.5 | 1.70× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,100.0 | 3,000.0 | 1.70× faster |
| Output reuse: arctan | 8 × 3, float64 | 340.0 | 200.0 | 1.70× faster |
| array | 3 elements | 233.8 | 137.2 | 1.70× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,300.0 | 7,800.0 | 1.71× faster |
| fabs | 3 elements | 269.5 | 158.0 | 1.71× faster |
| sin out | 8 elements | 290.0 | 170.0 | 1.71× faster |
| where(condition): 1d | 8 elements | 290.0 | 170.0 | 1.71× faster |
| abs | 1,024 elements | 448.5 | 262.1 | 1.71× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,700.0 | 8,000.0 | 1.71× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 2,100.0 | 1.71× faster |
| sqrt out | 512 elements | 480.0 | 280.0 | 1.71× faster |
| Output reuse: arcsin | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 720.0 | 420.0 | 1.71× faster |
| vecdot | 1,024 elements | 923.5 | 538.5 | 1.71× faster |
| Array protocol: unpickle | 3 int64 elements | 2,001.6 | 1,164.7 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| Output reuse: minimum | 512 × 3, float64 | 930.0 | 540.0 | 1.72× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,900.0 | 8,050.0 | 1.73× faster |
| atleast 1d | 3 elements | 232.5 | 134.5 | 1.73× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,300.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,500.0 | 1.73× faster |
| add | 1,024 elements | 516.1 | 297.5 | 1.73× faster |
| atleast 1d | 1,024 elements | 232.5 | 134.0 | 1.74× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,900.0 | 1.74× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,660.0 | 17,050.0 | 1.74× faster |
| Output reuse: clip | 512 × 3, float64 | 2,315.0 | 1,330.0 | 1.74× faster |
| flip | 1,024 elements | 351.0 | 201.5 | 1.74× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 715.0 | 410.0 | 1.74× faster |
| Arguments: take clip | 8 × 3, float64 | 750.0 | 430.0 | 1.74× faster |
| multiply | 1,024 elements | 512.5 | 293.8 | 1.74× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,840.0 | 9,080.0 | 1.74× faster |
| flip | 3 elements | 356.5 | 204.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,150.0 | 1,800.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| fmin | 3 elements | 307.5 | 175.5 | 1.75× faster |
| fmax | 3 elements | 304.0 | 173.5 | 1.75× faster |
| Output reuse: divide | 512 × 3, float64 | 710.0 | 405.0 | 1.75× faster |
| integer operator.less | 1,024 elements, int64 | 469.6 | 267.7 | 1.75× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,300.0 | 1.75× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,550.0 | 6,000.0 | 1.76× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,400.0 | 1.76× faster |
| empty | 1,024 elements | 158.4 | 89.9 | 1.76× faster |
| absolute | 1,024 elements | 468.0 | 265.4 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| Output reuse: amax | 512 × 3, float64 | 9,300.0 | 5,270.0 | 1.76× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,290.0 | 730.0 | 1.77× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,415.0 | 800.0 | 1.77× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| Output reuse: negative | 512 × 3, float64 | 460.0 | 260.0 | 1.77× faster |
| integer operator.less equal | 1,024 elements, int64 | 476.0 | 269.0 | 1.77× faster |
| Output reuse: take | 8 × 3, float64 | 1,045.0 | 590.0 | 1.77× faster |
| subtract | 1,024 elements | 525.0 | 295.5 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 450.0 | 1.78× faster |
| where(condition): 2d | 8 × 2 | 480.0 | 270.0 | 1.78× faster |
| Arguments: empty like shape | 512 × 3, float64 | 320.0 | 180.0 | 1.78× faster |
| integer operator.greater equal | 1,024 elements, int64 | 474.6 | 266.8 | 1.78× faster |
| Array method: copy | 3 elements | 171.7 | 96.5 | 1.78× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,500.0 | 5,900.0 | 1.78× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,380.0 | 17,060.0 | 1.78× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| Output reuse: tan | 512 × 3, float64 | 4,600.0 | 2,570.0 | 1.79× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,150.0 | 6,200.0 | 1.80× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,385.0 | 770.0 | 1.80× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| Output reuse: log10 | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| Output reuse: log1p | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| ones | 1,024 elements | 760.9 | 422.0 | 1.80× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,000.0 | 6,100.0 | 1.80× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,600.0 | 1.81× faster |
| Arguments: searchsorted right | 512 elements | 690.0 | 380.0 | 1.82× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 945.0 | 520.0 | 1.82× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,550.0 | 1,400.0 | 1.82× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,100.0 | 2,800.0 | 1.82× faster |
| integer operator.equal | 1,024 elements, int64 | 486.0 | 266.6 | 1.82× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,700.0 | 1.82× faster |
| arctan | 3 elements | 278.5 | 152.5 | 1.83× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,610.0 | 880.0 | 1.83× faster |
| size | 1,024 elements | 186.0 | 101.5 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| Array method: flatten | 3 elements | 174.9 | 95.4 | 1.83× faster |
| Output reuse: abs | 512 × 3, float64 | 460.0 | 250.0 | 1.84× faster |
| integer operator.greater | 1,024 elements, int64 | 492.4 | 267.3 | 1.84× faster |
| Output reuse: power | 512 × 3, float64 | 10,155.0 | 5,510.0 | 1.84× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 4,500.0 | 1.84× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| integer floor divide | 3 elements, int64 | 265.2 | 143.5 | 1.85× faster |
| arange | 1,024 elements | 487.3 | 263.4 | 1.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,350.0 | 1.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,350.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,150.0 | 1,700.0 | 1.85× faster |
| fmin.different | 3 elements | 273.5 | 147.5 | 1.85× faster |
| size | 3 elements | 186.5 | 100.5 | 1.86× faster |
| Output reuse: isnan | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| empty like | 3 elements | 225.0 | 121.0 | 1.86× faster |
| sinh | 3 elements | 277.0 | 148.5 | 1.87× faster |
| arcsin | 3 elements | 278.0 | 149.0 | 1.87× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 2,300.0 | 1.87× faster |
| Output reuse: amin | 512 × 3, float64 | 9,290.0 | 4,960.0 | 1.87× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 400.0 | 1.88× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 400.0 | 1.88× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 400.0 | 1.88× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 750.0 | 400.0 | 1.88× faster |
| Arguments: take wrap | 8 × 3, float64 | 750.0 | 400.0 | 1.88× faster |
| arcsinh | 3 elements | 288.0 | 153.5 | 1.88× faster |
| Output reuse: less | 512 × 3, float64 | 790.0 | 420.0 | 1.88× faster |
| Output reuse: floor divide | 8 × 3, float64 | 640.0 | 340.0 | 1.88× faster |
| Output reuse: less equal | 512 × 3, float64 | 800.0 | 425.0 | 1.88× faster |
| copysign | 1,024 elements | 731.5 | 388.5 | 1.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,800.0 | 1.89× faster |
| integer greater | 3 elements, int64 | 266.6 | 141.0 | 1.89× faster |
| isscalar | 3 elements | 439.0 | 232.0 | 1.89× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,400.0 | 1.89× faster |
| Output reuse: not equal | 512 × 3, float64 | 795.0 | 420.0 | 1.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,900.0 | 1.89× faster |
| square | 1,024 elements | 467.5 | 246.5 | 1.90× faster |
| integer not equal | 3 elements, int64 | 266.7 | 140.4 | 1.90× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,400.0 | 6,000.0 | 1.90× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 950.0 | 500.0 | 1.90× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 590.0 | 310.0 | 1.90× faster |
| concatenate | 1,024 elements | 884.5 | 464.5 | 1.90× faster |
| Output reuse: equal | 512 × 3, float64 | 800.0 | 420.0 | 1.90× faster |
| Output reuse: greater | 512 × 3, float64 | 800.0 | 420.0 | 1.90× faster |
| Output reuse: greater equal | 512 × 3, float64 | 800.0 | 420.0 | 1.90× faster |
| sign | 1,024 elements | 977.1 | 511.7 | 1.91× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,390.0 | 4,390.0 | 1.91× faster |
| bitwise xor | 1,024 elements | 489.1 | 255.6 | 1.91× faster |
| integer less | 3 elements, int64 | 265.4 | 138.6 | 1.91× faster |
| logical xor | 3 elements | 267.7 | 139.8 | 1.91× faster |
| diagonal | 1 × 3 | 489.5 | 255.5 | 1.92× faster |
| not equal | 1,024 elements | 611.8 | 319.3 | 1.92× faster |
| rint | 3 elements | 269.5 | 140.5 | 1.92× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| sqrt out | 8 elements | 250.0 | 130.0 | 1.92× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: floor | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 130.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,350.0 | 1.93× faster |
| Output reuse: abs | 8 × 3, float64 | 260.0 | 135.0 | 1.93× faster |
| isfinite | 1,024 elements | 442.0 | 229.5 | 1.93× faster |
| integer equal | 3 elements, int64 | 266.0 | 138.1 | 1.93× faster |
| rad2deg | 3 elements | 242.7 | 125.9 | 1.93× faster |
| logical or | 3 elements | 269.8 | 139.9 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| Output reuse: sign | 8 × 3, float64 | 270.0 | 140.0 | 1.93× faster |
| not equal | 3 elements | 273.0 | 141.5 | 1.93× faster |
| greater | 3 elements | 273.2 | 141.6 | 1.93× faster |
| degrees | 3 elements | 242.9 | 125.8 | 1.93× faster |
| exp | 3 elements | 266.5 | 138.0 | 1.93× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,600.0 | 6,000.0 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,500.0 | 1.93× faster |
| Output reuse: concatenate | 8 × 3, float64 | 580.0 | 300.0 | 1.93× faster |
| expm1 | 3 elements | 277.5 | 143.5 | 1.93× faster |
| divmod | 1,024 elements | 7,910.6 | 4,087.6 | 1.94× faster |
| unique: return counts | 512 elements | 7,490.0 | 3,870.0 | 1.94× faster |
| Output reuse: cos | 8 × 3, float64 | 300.0 | 155.0 | 1.94× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| integer less equal | 3 elements, int64 | 267.7 | 138.1 | 1.94× faster |
| integer pow | 3 elements, int64 | 264.7 | 136.5 | 1.94× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 330.0 | 170.0 | 1.94× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 170.0 | 1.94× faster |
| operator.divmod | 3 elements | 591.2 | 304.3 | 1.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 1,800.0 | 1.94× faster |
| integer greater equal | 3 elements, int64 | 268.4 | 138.0 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,900.0 | 1.95× faster |
| bincount | 3 elements | 276.0 | 141.5 | 1.95× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,900.0 | 6,100.0 | 1.95× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,285.0 | 17,050.0 | 1.95× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 410.0 | 210.0 | 1.95× faster |
| less | 3 elements | 272.4 | 139.5 | 1.95× faster |
| diagonal | 32 × 32 | 499.0 | 255.5 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,150.0 | 1,100.0 | 1.95× faster |
| radians | 3 elements | 241.7 | 123.6 | 1.96× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,585.0 | 810.0 | 1.96× faster |
| full | 1,024 elements | 704.5 | 360.0 | 1.96× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,390.0 | 2,240.0 | 1.96× faster |
| Output reuse: left shift | 8 × 3, int64 | 490.0 | 250.0 | 1.96× faster |
| Output reuse: right shift | 8 × 3, int64 | 490.0 | 250.0 | 1.96× faster |
| arctan2 | 3 elements | 286.6 | 146.2 | 1.96× faster |
| right shift | 3 elements | 265.3 | 135.3 | 1.96× faster |
| bitwise or | 1,024 elements | 499.4 | 254.5 | 1.96× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,750.0 | 1,400.0 | 1.96× faster |
| deg2rad | 3 elements | 242.3 | 123.3 | 1.97× faster |
| log1p | 3 elements | 288.0 | 146.5 | 1.97× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,800.0 | 6,000.0 | 1.97× faster |
| Array method: copy | 1,024 elements | 356.9 | 181.3 | 1.97× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,150.0 | 1,600.0 | 1.97× faster |
| floor divide | 1,024 elements | 7,522.2 | 3,817.1 | 1.97× faster |
| Array method: astype | 3 elements | 216.1 | 109.6 | 1.97× faster |
| Array method: flatten | 1,024 elements | 358.2 | 181.5 | 1.97× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,750.0 | 1,900.0 | 1.97× faster |
| log2 | 3 elements | 269.5 | 136.5 | 1.97× faster |
| less equal | 3 elements | 274.7 | 138.9 | 1.98× faster |
| greater equal | 3 elements | 276.5 | 139.6 | 1.98× faster |
| left shift | 3 elements | 266.7 | 134.4 | 1.98× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,745.0 | 17,000.0 | 1.98× faster |
| 3D vector component-wise division | pre-existing rows | 280.4 | 141.1 | 1.99× faster |
| integer subtract | 1,024 elements, int64 | 496.5 | 249.7 | 1.99× faster |
| bitwise xor | 3 elements | 265.9 | 133.7 | 1.99× faster |
| equal | 3 elements | 276.2 | 138.6 | 1.99× faster |
| bitwise or | 3 elements | 267.4 | 134.1 | 1.99× faster |
| isscalar | 1,024 elements | 442.0 | 221.5 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,600.0 | 2,800.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,600.0 | 2,800.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,600.0 | 2,800.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,600.0 | 2,800.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,350.0 | 2.00× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,200.0 | 5,100.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 450.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,350.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 4,200.0 | 2.00× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 950.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 550.0 | 2.00× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 3 elements | 600.0 | 300.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 800.0 | 400.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 170.0 | 2.00× faster |
| Output reuse: ceil | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Array protocol: pickle | 3 int64 elements | 3,193.3 | 1,594.2 | 2.00× faster |
| unique | 1,024 elements | 12,519.0 | 6,243.3 | 2.01× faster |
| nanmax | 1,024 elements, finite/NaN | 1,860.0 | 927.5 | 2.01× faster |
| isnan | 3 elements | 275.0 | 136.5 | 2.01× faster |
| signbit | 3 elements | 269.0 | 133.5 | 2.01× faster |
| integer mod | 3 elements, int64 | 273.0 | 135.4 | 2.02× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,590.0 | 1,780.0 | 2.02× faster |
| integer divmod | 3 elements, int64 | 577.3 | 286.2 | 2.02× faster |
| log10 | 3 elements | 288.5 | 143.0 | 2.02× faster |
| logical and | 1,024 elements | 1,034.4 | 512.6 | 2.02× faster |
| 2D vector component-wise division | pre-existing rows | 279.9 | 138.7 | 2.02× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 4,900.0 | 2.02× faster |
| integer subtract | 3 elements, int64 | 264.3 | 130.8 | 2.02× faster |
| bitwise and | 1,024 elements | 516.2 | 254.6 | 2.03× faster |
| integer multiply | 3 elements, int64 | 268.8 | 132.3 | 2.03× faster |
| integer remainder | 3 elements, int64 | 278.9 | 137.1 | 2.03× faster |
| integer pow | 1,024 elements, int64 | 1,322.9 | 650.1 | 2.03× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,300.0 | 2.04× faster |
| signbit | 1,024 elements | 422.0 | 207.0 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,200.0 | 5,000.0 | 2.04× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,000.0 | 490.0 | 2.04× faster |
| log | 3 elements | 274.5 | 134.5 | 2.04× faster |
| nanmin | 1,024 elements, finite/NaN | 1,890.0 | 923.0 | 2.05× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,820.0 | 6,250.0 | 2.05× faster |
| Arguments: bincount weights | 8 elements | 390.0 | 190.0 | 2.05× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,650.0 | 2,750.0 | 2.05× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,800.0 | 3,300.0 | 2.06× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,100.0 | 4,900.0 | 2.06× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,600.0 | 2.06× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 330.0 | 160.0 | 2.06× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,350.0 | 5,500.0 | 2.06× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| integer add | 3 elements, int64 | 271.9 | 131.4 | 2.07× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 506.3 | 244.5 | 2.07× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| Output reuse: isinf | 8 × 3, float64 | 270.0 | 130.0 | 2.08× faster |
| Output reuse: isfinite | 8 × 3, float64 | 270.0 | 130.0 | 2.08× faster |
| Output reuse: signbit | 8 × 3, float64 | 270.0 | 130.0 | 2.08× faster |
| integer power | 1,024 elements, int64 | 1,351.7 | 649.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| Arguments: astype dtype | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| operator.xor | 1,024 elements | 508.2 | 243.8 | 2.08× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,380.0 | 1,620.0 | 2.09× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,550.0 | 1,700.0 | 2.09× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,515.0 | 2,640.0 | 2.09× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,650.0 | 2,700.0 | 2.09× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,650.0 | 2,700.0 | 2.09× faster |
| squeeze | 1 × 16 × 64 | 254.0 | 121.0 | 2.10× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,550.0 | 5,500.0 | 2.10× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,275.0 | 3,940.0 | 2.10× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,500.0 | 1,190.0 | 2.10× faster |
| integer operator.power | 1,024 elements, int64 | 1,333.4 | 634.3 | 2.10× faster |
| isinf | 3 elements | 276.5 | 131.5 | 2.10× faster |
| isfinite | 3 elements | 275.5 | 131.0 | 2.10× faster |
| atleast 2d | 3 elements | 407.0 | 193.5 | 2.10× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,100.0 | 2,900.0 | 2.10× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,100.0 | 4,800.0 | 2.10× faster |
| floor | 3 elements | 245.7 | 116.6 | 2.11× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,550.0 | 5,000.0 | 2.11× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,700.0 | 2,700.0 | 2.11× faster |
| Output reuse: power | 8 × 3, float64 | 570.0 | 270.0 | 2.11× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,550.0 | 3,100.0 | 2.11× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,280.0 | 605.0 | 2.12× faster |
| atleast 2d | 1,024 elements | 408.5 | 193.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,400.0 | 4,900.0 | 2.12× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 517.3 | 243.5 | 2.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,550.0 | 1,200.0 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 800.0 | 2.12× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 850.0 | 400.0 | 2.12× faster |
| logical and | 3 elements | 272.9 | 128.4 | 2.13× faster |
| round.decimals | 3 elements | 1,590.0 | 748.0 | 2.13× faster |
| around.decimals | 3 elements | 1,576.0 | 740.5 | 2.13× faster |
| ceil | 3 elements | 246.5 | 115.7 | 2.13× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| Output reuse: sin | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| repeat | 1,024 elements | 1,752.5 | 821.0 | 2.13× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 254.9 | 119.4 | 2.13× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,350.0 | 1,100.0 | 2.14× faster |
| hypot | 3 elements | 270.7 | 126.6 | 2.14× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 750.0 | 350.0 | 2.14× faster |
| full like | 1,024 elements | 856.5 | 399.5 | 2.14× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,300.0 | 2.15× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 840.0 | 390.0 | 2.15× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 840.0 | 390.0 | 2.15× faster |
| Output reuse: fabs | 8 × 3, float64 | 280.0 | 130.0 | 2.15× faster |
| Output reuse: fmax | 512 × 3, float64 | 840.0 | 390.0 | 2.15× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,930.0 | 1,360.0 | 2.15× faster |
| integer operator.subtract | 1,024 elements, int64 | 508.9 | 236.2 | 2.15× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,350.0 | 4,800.0 | 2.16× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 3,800.0 | 2.16× faster |
| Output reuse: exp | 512 × 3, float64 | 3,260.0 | 1,510.0 | 2.16× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,250.0 | 2.16× faster |
| operator.floordiv | 3 elements | 280.7 | 129.7 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 650.0 | 300.0 | 2.17× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| where(condition): 1d | 512 elements | 1,170.0 | 540.0 | 2.17× faster |
| Output reuse: multiply | 512 × 3, float64 | 650.0 | 300.0 | 2.17× faster |
| Output reuse: fmin | 512 × 3, float64 | 845.0 | 390.0 | 2.17× faster |
| rint | 1,024 elements | 473.5 | 218.0 | 2.17× faster |
| greater equal | 1,024 elements | 609.5 | 280.4 | 2.17× faster |
| integer multiply | 1,024 elements, int64 | 802.1 | 368.9 | 2.17× faster |
| normalize | 1,024 elements | 1,965.5 | 903.8 | 2.17× faster |
| greater | 1,024 elements | 614.8 | 282.6 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,700.0 | 1,700.0 | 2.18× faster |
| less | 1,024 elements | 615.1 | 282.5 | 2.18× faster |
| linspace: dtype=float64 | 512 samples | 3,420.0 | 1,570.0 | 2.18× faster |
| equal | 1,024 elements | 611.9 | 280.9 | 2.18× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,500.0 | 3,900.0 | 2.18× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,050.0 | 940.0 | 2.18× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| tan | 1,024 elements | 3,747.8 | 1,717.7 | 2.18× faster |
| less equal | 1,024 elements | 613.5 | 280.6 | 2.19× faster |
| expm1 | 1,024 elements | 2,987.5 | 1,365.5 | 2.19× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,050.0 | 2.19× faster |
| exp | 1,024 elements | 2,311.0 | 1,055.0 | 2.19× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,550.0 | 5,725.0 | 2.19× faster |
| copy | 3 elements | 331.5 | 151.0 | 2.20× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,010.0 | 460.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 450.0 | 2.22× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,360.0 | 1,060.0 | 2.23× faster |
| Array method: min | 1,024 elements | 539.7 | 242.2 | 2.23× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| Array method: max | 1,024 elements | 530.6 | 237.7 | 2.23× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,350.0 | 1,500.0 | 2.23× faster |
| arange | 3 elements | 294.5 | 131.8 | 2.23× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,700.0 | 2.24× faster |
| Output reuse: add | 512 × 3, float64 | 660.0 | 295.0 | 2.24× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,350.0 | 1,050.0 | 2.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,150.0 | 1,400.0 | 2.25× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 399.9 | 2.25× faster |
| result type | 3 elements | 151.8 | 67.3 | 2.26× faster |
| result type | 1,024 elements | 152.6 | 67.6 | 2.26× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,215.0 | 2,310.0 | 2.26× faster |
| linalg.norm | 1,024 elements | 1,247.8 | 552.1 | 2.26× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 950.0 | 420.0 | 2.26× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,300.0 | 1,900.0 | 2.26× faster |
| arctan | 1,024 elements | 3,600.5 | 1,590.0 | 2.26× faster |
| operator.left shift | 3 elements | 281.1 | 124.0 | 2.27× faster |
| integer operator.bitwise or | 3 elements, int64 | 283.1 | 124.6 | 2.27× faster |
| Output reuse: subtract | 512 × 3, float64 | 660.0 | 290.0 | 2.28× faster |
| Output reuse: cos | 512 × 3, float64 | 4,190.0 | 1,840.0 | 2.28× faster |
| integer operator.bitwise and | 3 elements, int64 | 283.5 | 124.4 | 2.28× faster |
| shape | 1,024 elements | 179.0 | 78.5 | 2.28× faster |
| maximum | 3 elements | 270.9 | 118.8 | 2.28× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 350.0 | 2.29× faster |
| Output reuse: hypot | 8 × 3, float64 | 480.0 | 210.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 699.9 | 2.29× faster |
| operator.right shift | 3 elements | 281.4 | 123.0 | 2.29× faster |
| ones like | 1,024 elements | 1,015.0 | 442.5 | 2.29× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,950.0 | 850.0 | 2.29× faster |
| integer operator.less | 3 elements, int64 | 284.1 | 123.8 | 2.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,350.0 | 2.30× faster |
| arccos | 3 elements | 254.5 | 110.8 | 2.30× faster |
| copy | 1,024 elements | 545.0 | 237.0 | 2.30× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| integer operator.multiply | 1,024 elements, int64 | 814.8 | 354.0 | 2.30× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 297.0 | 129.0 | 2.30× faster |
| integer operator.not equal | 3 elements, int64 | 285.1 | 123.8 | 2.30× faster |
| integer operator.power | 3 elements, int64 | 282.4 | 122.4 | 2.31× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| integer operator.remainder | 3 elements, int64 | 281.2 | 121.7 | 2.31× faster |
| integer operator.less equal | 3 elements, int64 | 286.3 | 123.8 | 2.31× faster |
| integer operator.equal | 3 elements, int64 | 287.3 | 124.1 | 2.32× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,400.0 | 1,900.0 | 2.32× faster |
| minimum | 3 elements | 271.7 | 117.2 | 2.32× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 580.0 | 250.0 | 2.32× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 5,300.0 | 2.32× faster |
| sin | 3 elements | 252.9 | 108.9 | 2.32× faster |
| shape | 3 elements | 180.0 | 77.5 | 2.32× faster |
| integer operator.greater | 3 elements, int64 | 287.2 | 123.5 | 2.33× faster |
| tan | 3 elements | 253.2 | 108.8 | 2.33× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,060.0 | 455.0 | 2.33× faster |
| integer operator.greater equal | 3 elements, int64 | 287.6 | 123.4 | 2.33× faster |
| cos | 3 elements | 247.2 | 106.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 2,100.0 | 2.33× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,750.0 | 2.34× faster |
| operator.xor | 3 elements | 289.7 | 123.6 | 2.34× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 4,900.0 | 2.35× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,080.0 | 460.0 | 2.35× faster |
| unravel index | 1,024 elements | 1,962.5 | 835.5 | 2.35× faster |
| Arguments: interp period | 512 elements | 11,070.0 | 4,710.0 | 2.35× faster |
| Output reuse: divide | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,600.0 | 2,800.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 660.0 | 280.0 | 2.36× faster |
| bitwise invert | 3 elements | 244.4 | 103.6 | 2.36× faster |
| bitwise not | 3 elements | 245.2 | 103.8 | 2.36× faster |
| invert | 3 elements | 245.2 | 103.6 | 2.37× faster |
| integer negative | 3 elements, int64 | 245.2 | 103.6 | 2.37× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 5,100.0 | 2.37× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 950.0 | 400.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 950.0 | 400.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 950.0 | 400.0 | 2.38× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,000.0 | 2,100.0 | 2.38× faster |
| sign | 3 elements | 249.3 | 104.7 | 2.38× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,550.0 | 5,270.0 | 2.38× faster |
| Output reuse: subtract | 8 × 3, float64 | 405.0 | 170.0 | 2.38× faster |
| transpose | 1 × 3 | 286.0 | 120.0 | 2.38× faster |
| transpose | 16 × 64 | 286.5 | 120.0 | 2.39× faster |
| integer abs | 3 elements, int64 | 245.5 | 102.8 | 2.39× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,050.0 | 6,700.0 | 2.40× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,080.0 | 450.0 | 2.40× faster |
| integer absolute | 3 elements, int64 | 245.8 | 102.4 | 2.40× faster |
| cos | 1,024 elements | 2,953.8 | 1,230.3 | 2.40× faster |
| integer power | 3 elements, int64 | 333.1 | 138.6 | 2.40× faster |
| integer positive | 1,024 elements, int64 | 445.9 | 185.3 | 2.41× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,060.0 | 440.0 | 2.41× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| Array method: all | 1,024 elements | 1,163.9 | 481.6 | 2.42× faster |
| logical not | 3 elements | 252.1 | 104.1 | 2.42× faster |
| integer positive | 3 elements, int64 | 246.7 | 101.7 | 2.43× faster |
| integer operator.multiply | 3 elements, int64 | 283.7 | 116.9 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| bitwise and | 3 elements | 326.3 | 133.9 | 2.44× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,600.0 | 6,400.0 | 2.44× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 16,100.0 | 6,600.0 | 2.44× faster |
| Output reuse: multiply | 8 × 3, float64 | 415.0 | 170.0 | 2.44× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,400.0 | 6,300.0 | 2.44× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 450.0 | 2.44× faster |
| linspace: retstep=True | 512 samples | 3,230.0 | 1,320.0 | 2.45× faster |
| integer operator.add | 3 elements, int64 | 284.0 | 115.9 | 2.45× faster |
| arcsin | 1,024 elements | 4,237.5 | 1,729.0 | 2.45× faster |
| count nonzero | 3 elements | 230.5 | 94.0 | 2.45× faster |
| Arguments: index range | 512 × 3, float64 | 17,130.0 | 6,980.0 | 2.45× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 16,200.0 | 6,600.0 | 2.45× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,190.0 | 2,520.0 | 2.46× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,600.0 | 6,350.0 | 2.46× faster |
| integer minimum | 3 elements, int64 | 264.1 | 107.3 | 2.46× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 650.0 | 2.46× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| Output reuse: round | 8 × 3, float64 | 640.0 | 260.0 | 2.46× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,500.0 | 2.47× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| abs | 3 elements | 249.8 | 101.0 | 2.47× faster |
| integer maximum | 3 elements, int64 | 265.0 | 107.1 | 2.47× faster |
| integer operator.subtract | 3 elements, int64 | 285.0 | 115.1 | 2.48× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,350.0 | 6,600.0 | 2.48× faster |
| column stack | 1,024 elements | 2,262.5 | 913.0 | 2.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,450.0 | 2,600.0 | 2.48× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,390.0 | 560.0 | 2.48× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,400.0 | 6,200.0 | 2.48× faster |
| mod | 1,024 elements | 7,530.1 | 3,012.4 | 2.50× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 16,250.0 | 6,500.0 | 2.50× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 750.0 | 300.0 | 2.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,100.0 | 6,400.0 | 2.52× faster |
| positive | 3 elements | 256.4 | 101.9 | 2.52× faster |
| unravel index | 3 elements | 543.5 | 216.0 | 2.52× faster |
| remainder | 1,024 elements | 7,562.5 | 3,003.7 | 2.52× faster |
| where | 1,024 elements | 1,135.1 | 450.6 | 2.52× faster |
| Output reuse: remainder | 8 × 3, float64 | 630.0 | 250.0 | 2.52× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 3,600.0 | 2.53× faster |
| Output reuse: add | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| Output reuse: fmax | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 16,200.0 | 6,400.0 | 2.53× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,700.0 | 6,200.0 | 2.53× faster |
| indices | 32 × 32 | 2,526.0 | 997.5 | 2.53× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,600.0 | 6,150.0 | 2.54× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,750.0 | 6,200.0 | 2.54× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,400.0 | 3,700.0 | 2.54× faster |
| Arguments: tobytes order | 8 × 3, float64 | 280.0 | 110.0 | 2.55× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,300.0 | 6,400.0 | 2.55× faster |
| absolute | 3 elements | 249.2 | 97.8 | 2.55× faster |
| linspace: dtype=bool | 512 samples | 3,900.0 | 1,530.0 | 2.55× faster |
| sqrt | 3 elements | 239.9 | 94.1 | 2.55× faster |
| frombuffer.offset | 3 elements | 333.0 | 130.5 | 2.55× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 3D vector absolute value | pre-existing rows | 249.4 | 97.4 | 2.56× faster |
| take | 1,024 elements | 2,478.0 | 964.0 | 2.57× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 350.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 350.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 350.0 | 2.57× faster |
| bool | scalar 3 | 198.0 | 77.0 | 2.57× faster |
| bool | scalar 1,024 | 198.0 | 77.0 | 2.57× faster |
| isclose | 1,024 elements | 11,085.5 | 4,310.0 | 2.57× faster |
| nonzero | 3 elements | 406.5 | 158.0 | 2.57× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,380.0 | 925.0 | 2.57× faster |
| 2D vector absolute value | pre-existing rows | 249.4 | 96.9 | 2.57× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,540.0 | 2,920.0 | 2.58× faster |
| integer operator.positive | 1,024 elements, int64 | 460.9 | 178.4 | 2.58× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,800.0 | 6,100.0 | 2.59× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 415.0 | 160.0 | 2.59× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,100.0 | 5,800.0 | 2.60× faster |
| arccos | 1,024 elements | 4,609.4 | 1,767.1 | 2.61× faster |
| sum method: out | 8 × 4 × 3, float64 | 995.0 | 380.0 | 2.62× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| Output reuse: maximum | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| Output reuse: fmin | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| Output reuse: sin | 512 × 3, float64 | 4,550.0 | 1,730.0 | 2.63× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,870.0 | 710.0 | 2.63× faster |
| Output reuse: vecdot | 8 × 3, float64 | 765.0 | 290.0 | 2.64× faster |
| fliplr | 3 elements | 277.0 | 105.0 | 2.64× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 5,600.0 | 2.64× faster |
| Array protocol: iter | 1,024 int64 elements | 19,436.5 | 7,351.8 | 2.64× faster |
| linspace: dtype=int64 | 512 samples | 4,260.0 | 1,610.0 | 2.65× faster |
| frombuffer.offset | 1,024 elements | 348.0 | 131.5 | 2.65× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,450.0 | 1,300.0 | 2.65× faster |
| fliplr | 1,024 elements | 279.0 | 105.0 | 2.66× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,650.0 | 995.0 | 2.66× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,200.0 | 4,200.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| logical xor | 1,024 elements | 948.7 | 354.5 | 2.68× faster |
| logical or | 1,024 elements | 1,049.1 | 391.7 | 2.68× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,700.1 | 2,500.0 | 2.68× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,170.0 | 2,670.0 | 2.69× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 390.0 | 145.0 | 2.69× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,992.5 | 7,429.3 | 2.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| Arguments: tobytes order | 512 × 3, float64 | 970.0 | 360.0 | 2.69× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,200.0 | 2,300.0 | 2.70× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,200.0 | 4,520.0 | 2.70× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 4,100.0 | 2.71× faster |
| sinh | 1,024 elements | 4,948.5 | 1,825.0 | 2.71× faster |
| Array method: max | 3 elements | 417.6 | 153.9 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,500.0 | 2.72× faster |
| Array method: min | 3 elements | 411.6 | 151.1 | 2.72× faster |
| reshape | 1,024 elements | 462.5 | 169.5 | 2.73× faster |
| integer operator.positive | 3 elements, int64 | 257.4 | 94.2 | 2.73× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,100.0 | 1,500.0 | 2.73× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.0 | 2,450.0 | 2.73× faster |
| integer operator.invert | 3 elements, int64 | 258.9 | 94.4 | 2.74× faster |
| integer true divide | 1,024 elements, int64 | 1,765.9 | 643.3 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| integer operator.negative | 3 elements, int64 | 260.7 | 94.4 | 2.76× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,700.0 | 2.76× faster |
| 3D vector unary plus | pre-existing rows | 260.2 | 94.1 | 2.77× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,300.0 | 2.77× faster |
| integer operator.absolute | 3 elements, int64 | 259.4 | 93.6 | 2.77× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,380.0 | 4,090.0 | 2.78× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,300.0 | 2.78× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,300.0 | 2.78× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,300.0 | 2.79× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,700.0 | 2,400.0 | 2.79× faster |
| integer divide | 1,024 elements, int64 | 1,756.0 | 628.5 | 2.79× faster |
| 2D vector unary plus | pre-existing rows | 263.2 | 94.1 | 2.80× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 1,500.0 | 2.80× faster |
| Output reuse: copysign | 8 × 3, float64 | 420.0 | 150.0 | 2.80× faster |
| Output reuse: not equal | 8 × 3, float64 | 420.0 | 150.0 | 2.80× faster |
| where(condition): 2d | 512 × 2 | 4,260.0 | 1,520.0 | 2.80× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,650.0 | 1,300.0 | 2.81× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,350.0 | 2.81× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,800.0 | 2.82× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 2,200.0 | 2.82× faster |
| matmul | 1,024 elements | 925.0 | 327.9 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 850.0 | 300.0 | 2.83× faster |
| diag | 32 elements | 1,004.0 | 354.0 | 2.84× faster |
| Arguments: take clip | 512 × 3, float64 | 3,750.0 | 1,320.0 | 2.84× faster |
| divmod | 3 elements | 603.8 | 212.5 | 2.84× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,550.0 | 2,300.0 | 2.85× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,250.0 | 5,000.0 | 2.85× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 258.0 | 90.5 | 2.85× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 350.0 | 2.86× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,150.0 | 4,950.0 | 2.86× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,150.0 | 3,200.0 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,300.0 | 2,200.0 | 2.86× faster |
| Output reuse: minimum | 8 × 3, float64 | 430.0 | 150.0 | 2.87× faster |
| array equal | 3 elements | 933.0 | 325.0 | 2.87× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,450.0 | 1,200.0 | 2.88× faster |
| Array method: prod | 3 elements | 467.5 | 162.5 | 2.88× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,900.0 | 2,050.0 | 2.88× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 1,250.0 | 2.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,500.0 | 2.88× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.0 | 2,500.0 | 2.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,500.0 | 2.88× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,200.0 | 2,500.0 | 2.88× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,660.0 | 4,730.0 | 2.89× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 3,700.0 | 2.89× faster |
| array equiv | 3 elements | 1,135.0 | 392.0 | 2.90× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 580.0 | 200.0 | 2.90× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,200.0 | 2.91× faster |
| Arguments: index range | 8 × 3, float64 | 1,280.0 | 440.0 | 2.91× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,510.0 | 1,550.0 | 2.91× faster |
| log2 | 1,024 elements | 3,144.0 | 1,078.0 | 2.92× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 549.7 | 188.1 | 2.92× faster |
| allclose | 1,024 elements | 12,318.0 | 4,213.5 | 2.92× faster |
| Output reuse: log | 512 × 3, float64 | 4,540.0 | 1,550.0 | 2.93× faster |
| squared distance | 1,024 elements | 1,399.3 | 477.7 | 2.93× faster |
| Output reuse: var | 512 × 3, float64 | 13,570.0 | 4,620.0 | 2.94× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,000.0 | 340.0 | 2.94× faster |
| log | 1,024 elements | 3,172.0 | 1,076.5 | 2.95× faster |
| column stack | 3 elements | 1,294.5 | 439.0 | 2.95× faster |
| negative | 3 elements | 284.2 | 95.9 | 2.96× faster |
| diag | 3 elements | 783.0 | 264.0 | 2.97× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,090.0 | 2,390.0 | 2.97× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,000.0 | 2.97× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 950.0 | 320.0 | 2.97× faster |
| vstack | 1,024 elements | 1,897.0 | 638.5 | 2.97× faster |
| Array method: sum | 1,024 elements | 617.6 | 207.6 | 2.97× faster |
| 2D vector addition | indexed row, tuple as left operand | 547.9 | 184.0 | 2.98× faster |
| log1p | 1,024 elements | 4,876.0 | 1,637.0 | 2.98× faster |
| 2D vector addition | indexed row, tuple as right operand | 556.6 | 186.8 | 2.98× faster |
| outer | 1,024 elements | 7,344.5 | 2,464.0 | 2.98× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,580.0 | 530.0 | 2.98× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 556.6 | 186.4 | 2.99× faster |
| 3D vector negation | pre-existing rows | 264.0 | 88.3 | 2.99× faster |
| linspace: endpoint=False | 512 samples | 3,020.0 | 1,010.0 | 2.99× faster |
| int64 | scalar 3 | 221.5 | 74.0 | 2.99× faster |
| int64 | scalar 1,024 | 223.0 | 74.5 | 2.99× faster |
| eye | 32 × 32 | 1,064.5 | 355.5 | 2.99× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,830.5 | 611.1 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 200.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,000.0 | 3,000.0 | 3.00× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 370.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place power | 3 elements | 300.0 | 100.0 | 3.00× faster |
| in-place bitwise and | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place bitwise or | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place left shift | 3 elements | 600.0 | 200.0 | 3.00× faster |
| Output reuse: less | 8 × 3, float64 | 420.0 | 140.0 | 3.00× faster |
| Output reuse: less equal | 8 × 3, float64 | 420.0 | 140.0 | 3.00× faster |
| Output reuse: greater | 8 × 3, float64 | 420.0 | 140.0 | 3.00× faster |
| Output reuse: greater equal | 8 × 3, float64 | 420.0 | 140.0 | 3.00× faster |
| intp | scalar 1,024 | 222.0 | 74.0 | 3.00× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 574.9 | 191.5 | 3.00× faster |
| array equal | 1,024 elements | 1,383.5 | 460.5 | 3.00× faster |
| empty like | 1,024 elements | 356.5 | 118.5 | 3.01× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 558.0 | 185.1 | 3.01× faster |
| 2D vector negation | pre-existing rows | 263.7 | 87.4 | 3.02× faster |
| intp | scalar 3 | 225.0 | 74.5 | 3.02× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,950.0 | 2,300.0 | 3.02× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,050.0 | 2,000.0 | 3.02× faster |
| arctan2 | 1,024 elements | 8,694.3 | 2,873.9 | 3.03× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,445.0 | 805.0 | 3.04× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,340.0 | 770.0 | 3.04× faster |
| Output reuse: clip | 8 × 3, float64 | 1,280.0 | 420.0 | 3.05× faster |
| Array method: any | 3 elements | 774.5 | 254.0 | 3.05× faster |
| array equiv | 1,024 elements | 1,607.0 | 527.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 2,000.0 | 3.05× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 765.0 | 250.0 | 3.06× faster |
| Arguments: var correction | 512 × 3, float64 | 13,710.0 | 4,480.0 | 3.06× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,705.0 | 4,470.0 | 3.07× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 568.7 | 185.3 | 3.07× faster |
| Output reuse: equal | 8 × 3, float64 | 430.0 | 140.0 | 3.07× faster |
| Array method: astype | 1,024 elements | 655.8 | 213.5 | 3.07× faster |
| clip | 1,024 elements | 1,996.9 | 649.4 | 3.07× faster |
| sort | 1,024 elements, non-monotonic, repeated | 12,162.5 | 3,951.5 | 3.08× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,570.0 | 510.0 | 3.08× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 580.8 | 188.6 | 3.08× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 578.2 | 187.2 | 3.09× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| Arguments: index tuple | 512 × 3, float64 | 960.0 | 310.0 | 3.10× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 551.5 | 178.0 | 3.10× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,000.0 | 3.10× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,420.0 | 780.0 | 3.10× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,740.0 | 560.0 | 3.11× faster |
| 3D vector addition | indexed row, tuple as right operand | 585.8 | 188.3 | 3.11× faster |
| reshape | 3 elements | 482.5 | 155.0 | 3.11× faster |
| 3D vector addition | indexed row, tuple as left operand | 580.6 | 186.3 | 3.12× faster |
| eye | 2 × 2 | 776.0 | 248.5 | 3.12× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 576.0 | 184.4 | 3.12× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 800.0 | 3.12× faster |
| sort | 3 elements, non-monotonic | 620.5 | 198.5 | 3.13× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,195.0 | 1,340.0 | 3.13× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,095.0 | 4,500.0 | 3.13× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| random.rand | 1,024 elements | 3,832.0 | 1,221.5 | 3.14× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 350.0 | 3.14× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 440.0 | 140.0 | 3.14× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,365.0 | 750.0 | 3.15× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,670.0 | 1,480.0 | 3.16× faster |
| Arguments: index tuple | 8 × 3, float64 | 980.0 | 310.0 | 3.16× faster |
| diff | 1,024 elements | 1,598.0 | 505.0 | 3.16× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 950.0 | 300.0 | 3.17× faster |
| matmul | 3 elements | 500.0 | 157.8 | 3.17× faster |
| Output reuse: std | 512 × 3, float64 | 14,170.0 | 4,470.0 | 3.17× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 597.4 | 188.3 | 3.17× faster |
| vstack | 3 elements | 1,385.0 | 436.5 | 3.17× faster |
| Output reuse: positive | 512 × 3, float64 | 810.0 | 255.0 | 3.18× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 500.0 | 3.20× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 500.0 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 250.0 | 3.20× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 800.0 | 250.0 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 800.0 | 250.0 | 3.20× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 466.7 | 145.2 | 3.21× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 584.8 | 181.9 | 3.21× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,930.0 | 600.0 | 3.22× faster |
| determinant | 32 × 32 | 6,381.6 | 1,970.1 | 3.24× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,620.0 | 500.0 | 3.24× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,600.0 | 800.0 | 3.25× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,955.0 | 600.0 | 3.26× faster |
| trace | 32 × 32 | 757.0 | 232.0 | 3.26× faster |
| linalg.det | 32 × 32 | 6,380.3 | 1,950.6 | 3.27× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,100.0 | 3.27× faster |
| Arguments: reshape copy | 8 × 3, float64 | 720.0 | 220.0 | 3.27× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 6,200.0 | 3.27× faster |
| isneginf | 1,024 elements | 1,351.0 | 412.5 | 3.28× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,950.0 | 900.0 | 3.28× faster |
| operator.matmul | 1,024 elements | 949.0 | 289.5 | 3.28× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,950.0 | 899.9 | 3.28× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 6,100.0 | 3.28× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,300.0 | 1,900.0 | 3.32× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,300.0 | 1,900.0 | 3.32× faster |
| Arguments: std correction | 512 × 3, float64 | 14,365.0 | 4,320.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 999.9 | 300.0 | 3.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,900.0 | 570.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,300.0 | 390.0 | 3.33× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,420.0 | 4,325.0 | 3.33× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,410.0 | 4,320.0 | 3.34× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 604.2 | 179.8 | 3.36× faster |
| Array protocol: iter | 3 int64 elements | 403.3 | 119.6 | 3.37× faster |
| 2D vector subtraction | existing row, tuple as left operand | 483.3 | 143.2 | 3.38× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| trace | 1 × 3 | 737.5 | 218.0 | 3.38× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,050.0 | 900.0 | 3.39× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,050.0 | 900.0 | 3.39× faster |
| cumprod | 1,024 elements | 4,313.9 | 1,272.5 | 3.39× faster |
| count nonzero | 1,024 elements | 588.5 | 173.5 | 3.39× faster |
| random.rand | 3 elements | 436.5 | 128.5 | 3.40× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 850.0 | 250.0 | 3.40× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| Arguments: searchsorted right | 8 elements | 680.0 | 200.0 | 3.40× faster |
| 2D vector subtraction | existing row, tuple as right operand | 465.6 | 136.9 | 3.40× faster |
| random.uniform | 1,024 elements | 4,668.5 | 1,371.5 | 3.40× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 2,700.0 | 3.41× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 850.0 | 3.41× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 850.0 | 3.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| Output reuse: stack | 8 × 3, float64 | 1,640.0 | 480.0 | 3.42× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,250.0 | 2,700.0 | 3.43× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,750.0 | 510.0 | 3.43× faster |
| diff | 3 elements | 1,337.0 | 389.0 | 3.44× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 468.5 | 136.1 | 3.44× faster |
| 2D vector addition | existing row, tuple as right operand | 467.6 | 135.7 | 3.45× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,770.0 | 510.0 | 3.47× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,670.0 | 480.0 | 3.48× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,670.0 | 1,340.0 | 3.49× faster |
| Arguments: unique equal nan | 512 elements | 7,915.0 | 2,270.0 | 3.49× faster |
| 3D vector subtraction | existing row, tuple as left operand | 506.3 | 145.2 | 3.49× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| inner | 1,024 elements | 971.5 | 276.5 | 3.51× faster |
| 3D vector addition | existing row, tuple as left operand | 505.1 | 143.7 | 3.51× faster |
| dot | 1,024 elements | 848.6 | 240.9 | 3.52× faster |
| Output reuse: mean | 512 × 3, float64 | 5,355.0 | 1,520.0 | 3.52× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,000.0 | 1,700.0 | 3.53× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,000.0 | 1,700.0 | 3.53× faster |
| 3D vector subtraction | existing row, tuple as right operand | 491.8 | 139.0 | 3.54× faster |
| moveaxis | 1 × 3 | 1,690.0 | 477.5 | 3.54× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,260.0 | 1,200.0 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,990.0 | 1,120.0 | 3.56× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 456.4 | 127.9 | 3.57× faster |
| sin | 1,024 elements | 4,149.5 | 1,162.6 | 3.57× faster |
| 2D vector addition | existing row, tuple as left operand | 494.5 | 138.3 | 3.58× faster |
| broadcast arrays | 1,024 elements | 864.0 | 241.5 | 3.58× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 468.6 | 130.9 | 3.58× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 492.3 | 137.3 | 3.59× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 2,700.0 | 3.59× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,600.0 | 2,950.0 | 3.59× faster |
| meshgrid | two 32-element vectors | 7,168.0 | 1,992.5 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 900.0 | 250.0 | 3.60× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 497.0 | 138.0 | 3.60× faster |
| rollaxis | 1 × 3 | 529.5 | 147.0 | 3.60× faster |
| positive | 1,024 elements | 669.3 | 185.4 | 3.61× faster |
| integer divide | 3 elements, int64 | 574.4 | 159.1 | 3.61× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 479.0 | 132.6 | 3.61× faster |
| 3D vector addition | existing row, tuple as right operand | 494.1 | 136.7 | 3.61× faster |
| integer true divide | 3 elements, int64 | 573.8 | 158.5 | 3.62× faster |
| moveaxis | 16 × 64 | 1,712.5 | 473.0 | 3.62× faster |
| rollaxis | 16 × 64 | 534.5 | 147.5 | 3.62× faster |
| broadcast arrays | 3 elements | 871.0 | 240.0 | 3.63× faster |
| Output reuse: argmax | 8 × 3, float64 | 640.0 | 175.0 | 3.66× faster |
| integer operator.matmul | 3 elements, int64 | 496.5 | 135.7 | 3.66× faster |
| all | 1,024 elements | 1,598.3 | 436.5 | 3.66× faster |
| identity | 32 × 32 | 1,387.0 | 378.0 | 3.67× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,120.0 | 305.0 | 3.67× faster |
| stack | 1,024 elements | 1,931.9 | 526.0 | 3.67× faster |
| Arguments: astype dtype | 512 × 3, float64 | 920.0 | 250.0 | 3.68× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,830.0 | 2,670.0 | 3.68× faster |
| Output reuse: take | 512 × 3, float64 | 3,470.0 | 940.0 | 3.69× faster |
| arcsinh | 1,024 elements | 6,725.5 | 1,820.5 | 3.69× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,770.0 | 1,290.0 | 3.70× faster |
| cross | 1,024 × 3 | 17,386.0 | 4,670.8 | 3.72× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 471.4 | 126.6 | 3.72× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 478.3 | 128.4 | 3.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 750.0 | 3.73× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,120.0 | 300.0 | 3.73× faster |
| Output reuse: sum | 512 × 3, float64 | 6,250.0 | 1,670.0 | 3.74× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| Output reuse: argmin | 8 × 3, float64 | 640.0 | 170.0 | 3.76× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,475.0 | 1,985.0 | 3.77× faster |
| flatnonzero | 3 elements | 797.0 | 211.5 | 3.77× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,580.0 | 1,480.0 | 3.77× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,750.0 | 2,850.0 | 3.77× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,670.0 | 440.0 | 3.80× faster |
| take | 3 elements | 668.5 | 176.0 | 3.80× faster |
| squared length | 1,024 elements | 876.5 | 230.2 | 3.81× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 2,600.0 | 3.81× faster |
| ravel multi index | 3 elements | 678.5 | 177.5 | 3.82× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,580.0 | 410.0 | 3.85× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,715.0 | 1,220.0 | 3.86× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| rad2deg | 1,024 elements | 1,220.9 | 313.2 | 3.90× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 860.0 | 220.0 | 3.91× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 570.0 | 145.0 | 3.93× faster |
| argmax | 1,024 elements | 1,227.0 | 312.0 | 3.93× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,890.0 | 480.0 | 3.94× faster |
| where | 3 elements | 515.4 | 130.7 | 3.94× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,700.0 | 430.0 | 3.95× faster |
| degrees | 1,024 elements | 1,236.5 | 310.3 | 3.98× faster |
| identity | 2 × 2 | 1,084.5 | 272.0 | 3.99× faster |
| Array protocol: repr | 1,024 int64 elements | 15,987.5 | 4,007.7 | 3.99× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 650.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 800.0 | 200.0 | 4.00× faster |
| in-place bitwise and | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place bitwise xor | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place right shift | 3 elements | 600.0 | 150.0 | 4.00× faster |
| Arguments: full like shape | 8 × 3, float64 | 880.0 | 220.0 | 4.00× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,020.0 | 750.0 | 4.03× faster |
| Arguments: ones like shape | 8 × 3, float64 | 890.0 | 220.0 | 4.05× faster |
| distance | 1,024 elements | 2,081.4 | 514.3 | 4.05× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,380.0 | 340.0 | 4.06× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,250.0 | 800.0 | 4.06× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,250.0 | 800.0 | 4.06× faster |
| unique: return index | 512 elements | 13,330.0 | 3,280.0 | 4.06× faster |
| stack | 3 elements | 1,375.4 | 336.3 | 4.09× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 820.0 | 200.0 | 4.10× faster |
| broadcast shapes | 1,024 elements | 844.5 | 205.5 | 4.11× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,430.0 | 1,320.0 | 4.11× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,360.0 | 330.0 | 4.12× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,185.0 | 530.0 | 4.12× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| interp.unordered | 3 elements | 668.5 | 161.5 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,300.0 | 555.0 | 4.14× faster |
| full like | 3 elements | 675.5 | 162.0 | 4.17× faster |
| sin out | 512 elements | 2,760.0 | 660.0 | 4.18× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,545.0 | 1,325.0 | 4.18× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,350.0 | 800.0 | 4.19× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| isposinf | 1,024 elements | 1,751.0 | 416.0 | 4.21× faster |
| searchsorted | 3 elements | 622.0 | 147.5 | 4.22× faster |
| vecdot | 3 elements | 521.0 | 123.5 | 4.22× faster |
| broadcast shapes | 3 elements | 869.5 | 206.0 | 4.22× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,750.0 | 3,250.0 | 4.23× faster |
| cumsum | 1,024 elements | 4,278.0 | 1,008.5 | 4.24× faster |
| integer operator.true divide | 3 elements, int64 | 596.1 | 140.5 | 4.24× faster |
| full | 3 elements | 524.0 | 123.5 | 4.24× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,660.0 | 390.0 | 4.26× faster |
| interp.unordered | 1,024 elements | 44,886.0 | 10,540.5 | 4.26× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,920.0 | 450.0 | 4.27× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,240.0 | 520.0 | 4.31× faster |
| repeat | 3 elements | 608.5 | 140.5 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 600.0 | 4.33× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,170.0 | 270.0 | 4.33× faster |
| operator.matmul | 3 elements | 516.0 | 119.0 | 4.34× faster |
| log10 | 1,024 elements | 4,727.5 | 1,082.0 | 4.37× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,750.0 | 400.0 | 4.38× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,750.0 | 400.0 | 4.38× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,890.0 | 430.0 | 4.40× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,860.0 | 1,550.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,550.0 | 350.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| ptp | 1,024 elements | 1,707.5 | 385.0 | 4.44× faster |
| interp | 3 elements | 675.0 | 152.0 | 4.44× faster |
| Array method: mean | 1,024 elements | 1,623.5 | 365.5 | 4.44× faster |
| around | 1,024 elements | 944.0 | 212.0 | 4.45× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 650.0 | 4.46× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,860.0 | 415.0 | 4.48× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,350.0 | 300.0 | 4.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 3,000.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 900.0 | 200.0 | 4.50× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| Output reuse: prod | 512 × 3, float64 | 4,880.0 | 1,080.0 | 4.52× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,275.0 | 6,920.0 | 4.52× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,450.0 | 760.0 | 4.54× faster |
| Array method: all | 3 elements | 678.6 | 149.3 | 4.55× faster |
| Array method: sum | 3 elements | 409.7 | 89.9 | 4.56× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,305.0 | 505.0 | 4.56× faster |
| broadcast to | 3 elements | 1,519.5 | 332.5 | 4.57× faster |
| broadcast to | 1,024 elements | 1,510.5 | 330.5 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 700.0 | 4.57× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,480.0 | 760.0 | 4.58× faster |
| expand dims | 3 elements | 1,055.5 | 229.0 | 4.61× faster |
| ix  | 1,024 elements | 1,577.5 | 341.6 | 4.62× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,480.0 | 320.0 | 4.62× faster |
| expand dims | 1,024 elements | 1,064.0 | 229.5 | 4.64× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,510.0 | 6,785.0 | 4.64× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,580.0 | 340.0 | 4.65× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,580.0 | 555.0 | 4.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,570.0 | 550.0 | 4.67× faster |
| round | 1,024 elements | 855.8 | 183.0 | 4.68× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,830.0 | 5,945.0 | 4.68× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,500.0 | 320.0 | 4.69× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| nansum | 1,024 elements, finite/NaN | 4,519.0 | 957.0 | 4.72× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 550.0 | 4.73× faster |
| Array protocol: contains | 1,024 int64 elements | 1,233.4 | 259.8 | 4.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,850.0 | 600.0 | 4.75× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,330.0 | 490.0 | 4.76× faster |
| ix  | 3 elements | 1,560.1 | 326.7 | 4.78× faster |
| ravel multi index | 1,024 elements | 3,719.5 | 776.0 | 4.79× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,970.0 | 2,075.0 | 4.80× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,530.0 | 5,875.0 | 4.86× faster |
| array split | 1,024 elements | 3,983.5 | 818.0 | 4.87× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,460.0 | 710.0 | 4.87× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,950.0 | 400.0 | 4.88× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,980.0 | 2,040.0 | 4.89× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,620.0 | 330.0 | 4.91× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,400.0 | 1,100.0 | 4.91× faster |
| fabs | 1,024 elements | 1,584.5 | 322.5 | 4.91× faster |
| argmin | 3 elements | 697.0 | 141.0 | 4.94× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,850.0 | 2,800.0 | 4.95× faster |
| 2D vector cross product | pre-existing rows | 346.9 | 70.1 | 4.95× faster |
| Output reuse: nansum | 512 × 3, float64 | 8,320.0 | 1,680.0 | 4.95× faster |
| nonzero | 1,024 elements | 2,979.0 | 601.5 | 4.95× faster |
| argmax | 3 elements | 698.5 | 141.0 | 4.95× faster |
| hstack | 1,024 elements | 1,628.5 | 328.3 | 4.96× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,800.0 | 4.96× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,800.0 | 4.96× faster |
| split | 1,024 elements | 4,387.5 | 882.5 | 4.97× faster |
| std | 1,024 elements | 6,152.0 | 1,236.0 | 4.98× faster |
| Array method: any | 1,024 elements | 1,260.5 | 253.0 | 4.98× faster |
| array split | 3 elements | 3,358.5 | 673.5 | 4.99× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,140.0 | 5,030.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 2,800.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,750.0 | 350.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,060.0 | 610.0 | 5.02× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,245.0 | 5,020.0 | 5.03× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,150.0 | 2,800.0 | 5.05× faster |
| split | 3 elements | 3,807.0 | 751.0 | 5.07× faster |
| inner | 3 elements | 540.5 | 106.5 | 5.08× faster |
| around | 3 elements | 696.0 | 137.0 | 5.08× faster |
| Arguments: prod dtype | 512 × 3, float64 | 6,945.0 | 1,360.0 | 5.11× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 450.0 | 5.11× faster |
| sum | 1,024 elements | 1,119.7 | 217.4 | 5.15× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,450.0 | 2,800.0 | 5.16× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,810.0 | 4,985.0 | 5.18× faster |
| meshgrid | two 3-element vectors | 6,457.0 | 1,247.0 | 5.18× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,800.0 | 5.18× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,800.0 | 5.18× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,600.0 | 500.0 | 5.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,720.0 | 330.0 | 5.21× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,600.0 | 2,800.0 | 5.21× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,970.0 | 4,980.0 | 5.21× faster |
| array | 1,024 elements | 20,974.5 | 4,016.7 | 5.22× faster |
| flatnonzero | 1,024 elements | 3,395.0 | 649.0 | 5.23× faster |
| Output reuse: amin | 8 × 3, float64 | 1,310.0 | 250.0 | 5.24× faster |
| Output reuse: amax | 8 × 3, float64 | 1,310.0 | 250.0 | 5.24× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,610.0 | 5,060.0 | 5.26× faster |
| amax | 1,024 elements | 1,023.6 | 194.1 | 5.27× faster |
| amin | 1,024 elements | 1,027.8 | 194.7 | 5.28× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,615.0 | 1,060.0 | 5.30× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,000.0 | 5.30× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,830.0 | 5,050.0 | 5.31× faster |
| argsort | 3 elements, non-monotonic | 807.5 | 151.5 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 2,700.0 | 5.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 150.0 | 5.33× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,975.0 | 555.0 | 5.36× faster |
| zeros like | 1,024 elements | 918.0 | 170.9 | 5.37× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,600.0 | 2,700.0 | 5.41× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,700.0 | 2,700.0 | 5.44× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,235.0 | 5,000.0 | 5.45× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,515.0 | 460.0 | 5.47× faster |
| zeros like: dtype=int | 512 elements | 930.0 | 170.0 | 5.47× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,465.0 | 5,015.0 | 5.48× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,200.0 | 400.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,650.0 | 300.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 550.0 | 100.0 | 5.50× faster |
| zeros like: dtype=float | 512 elements | 940.0 | 170.0 | 5.53× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,000.0 | 180.0 | 5.56× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,435.0 | 610.0 | 5.63× faster |
| zeros like: dtype=bool | 8 elements | 790.0 | 140.0 | 5.64× faster |
| 3D vector dot product | pre-existing rows | 412.3 | 72.8 | 5.66× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 1,050.0 | 5.71× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,750.0 | 1,000.0 | 5.75× faster |
| Array method: mean | 3 elements | 1,384.0 | 240.5 | 5.75× faster |
| Output reuse: radians | 512 × 3, float64 | 1,670.0 | 290.0 | 5.76× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 450.0 | 5.78× faster |
| argwhere | 1,024 elements | 4,131.8 | 712.0 | 5.80× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 550.0 | 5.82× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 600.0 | 5.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 600.0 | 5.83× faster |
| 2D vector dot product | pre-existing rows | 417.2 | 71.4 | 5.84× faster |
| dot | 3 elements | 423.1 | 72.4 | 5.84× faster |
| deg2rad | 1,024 elements | 1,235.9 | 210.4 | 5.87× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 900.0 | 5.89× faster |
| radians | 1,024 elements | 1,238.9 | 210.2 | 5.89× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,370.0 | 400.0 | 5.92× faster |
| round | 3 elements | 630.8 | 106.0 | 5.95× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,105.0 | 185.0 | 5.97× faster |
| argmin | 1,024 elements | 1,210.0 | 202.5 | 5.98× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 900.0 | 6.00× faster |
| zeros like: dtype=int | 8 elements | 780.0 | 130.0 | 6.00× faster |
| in-place mod | 3 elements | 600.0 | 100.0 | 6.00× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,660.0 | 440.0 | 6.05× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,360.0 | 390.0 | 6.05× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,730.0 | 450.0 | 6.07× faster |
| zeros like: dtype=float | 8 elements | 790.0 | 130.0 | 6.08× faster |
| searchsorted | 1,024 elements | 9,752.0 | 1,595.5 | 6.11× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,285.0 | 3,480.0 | 6.12× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 850.0 | 6.12× faster |
| Output reuse: logical xor | 8 × 3, float64 | 980.0 | 160.0 | 6.13× faster |
| zeros like: dtype=bool | 512 elements | 860.0 | 140.0 | 6.14× faster |
| Output reuse: logical or | 8 × 3, float64 | 990.0 | 160.0 | 6.19× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Output reuse: sum | 8 × 3, float64 | 1,190.0 | 190.0 | 6.26× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,150.0 | 500.0 | 6.30× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,150.0 | 500.0 | 6.30× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,150.0 | 500.0 | 6.30× faster |
| ones like | 3 elements | 812.0 | 128.0 | 6.34× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 250.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| Arguments: unique options | 512 elements | 21,070.0 | 3,280.0 | 6.42× faster |
| Output reuse: prod | 8 × 3, float64 | 1,160.0 | 180.0 | 6.44× faster |
| Arguments: interp period | 8 elements | 6,075.0 | 940.0 | 6.46× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,100.0 | 170.0 | 6.47× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,815.0 | 280.0 | 6.48× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,570.0 | 240.0 | 6.54× faster |
| diagflat | 32 elements | 2,738.0 | 415.0 | 6.60× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,650.0 | 400.0 | 6.62× faster |
| cumsum | 3 elements | 911.0 | 135.0 | 6.75× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,840.0 | 420.0 | 6.76× faster |
| outer | 3 elements | 1,204.5 | 178.0 | 6.77× faster |
| random.randint | 1,024 elements | 8,678.0 | 1,278.5 | 6.79× faster |
| clip | 3 elements | 1,244.5 | 182.6 | 6.82× faster |
| ones | 3 elements | 589.9 | 86.5 | 6.82× faster |
| unique: return index | 8 elements | 2,865.0 | 420.0 | 6.82× faster |
| Output reuse: isneginf | 8 × 3, float64 | 890.0 | 130.0 | 6.85× faster |
| ptp | 3 elements | 1,454.5 | 212.0 | 6.86× faster |
| mean | 1,024 elements | 1,872.0 | 272.5 | 6.87× faster |
| random.uniform | 3 elements | 1,193.0 | 172.5 | 6.92× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,905.0 | 1,989.5 | 6.99× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,500.0 | 500.0 | 7.00× faster |
| prod | 3 elements | 913.0 | 130.0 | 7.02× faster |
| isneginf | 3 elements | 885.5 | 125.0 | 7.08× faster |
| tile | 1,024 elements | 2,267.5 | 318.5 | 7.12× faster |
| Output reuse: all | 8 × 3, float64 | 1,220.0 | 170.0 | 7.18× faster |
| hstack | 3 elements | 1,009.2 | 139.7 | 7.22× faster |
| Output reuse: any | 8 × 3, float64 | 1,230.0 | 170.0 | 7.24× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,685.0 | 370.0 | 7.26× faster |
| any | 3 elements | 1,194.0 | 164.0 | 7.28× faster |
| 3D vector squared length | pre-existing rows | 451.6 | 61.8 | 7.31× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,280.0 | 175.0 | 7.31× faster |
| squared length | 3 elements | 453.6 | 62.0 | 7.32× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 300.0 | 7.33× faster |
| linspace: dtype=int64 | 8 samples | 3,390.0 | 460.0 | 7.37× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,505.0 | 1,690.0 | 7.40× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 700.0 | 7.43× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 699.9 | 7.43× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,675.0 | 360.0 | 7.43× faster |
| 2D vector squared length | pre-existing rows | 453.5 | 60.5 | 7.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,930.0 | 1,720.0 | 7.52× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,055.0 | 140.0 | 7.54× faster |
| zeros like | 3 elements | 729.7 | 96.4 | 7.57× faster |
| interp.periodic | 3 elements | 5,946.5 | 781.5 | 7.61× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,200.0 | 1,600.0 | 7.62× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,225.0 | 160.0 | 7.66× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,530.0 | 1,635.0 | 7.66× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,550.0 | 200.0 | 7.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,550.0 | 200.0 | 7.75× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,020.0 | 130.0 | 7.85× faster |
| diagflat | 3 elements | 2,438.0 | 308.5 | 7.90× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,000.0 | 500.0 | 8.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 200.0 | 8.00× faster |
| linspace: dtype=float64 | 8 samples | 2,940.0 | 365.0 | 8.05× faster |
| cumprod | 3 elements | 849.4 | 103.6 | 8.20× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,400.0 | 1,500.0 | 8.27× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,160.0 | 260.0 | 8.31× faster |
| amin | 3 elements | 886.6 | 106.7 | 8.31× faster |
| amax | 3 elements | 899.9 | 107.7 | 8.36× faster |
| indices | 2 × 2 | 1,670.0 | 196.5 | 8.50× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,370.0 | 160.0 | 8.56× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,130.0 | 130.0 | 8.69× faster |
| linspace: dtype=bool | 8 samples | 3,140.0 | 360.0 | 8.72× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,780.0 | 200.0 | 8.90× faster |
| isposinf | 3 elements | 1,127.5 | 126.5 | 8.91× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,255.0 | 140.0 | 8.96× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,800.0 | 200.0 | 9.00× faster |
| sum | 3 elements | 905.8 | 100.3 | 9.03× faster |
| roll | 1,024 elements | 4,013.5 | 442.5 | 9.07× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 400.0 | 9.25× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 200.0 | 9.50× faster |
| linspace: retstep=True | 8 samples | 2,760.0 | 290.0 | 9.52× faster |
| 3D vector squared distance | pre-existing rows | 718.6 | 75.4 | 9.53× faster |
| linspace | 1,024 elements | 3,409.1 | 357.4 | 9.54× faster |
| squared distance | 3 elements | 722.6 | 75.6 | 9.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.0 | 700.0 | 9.57× faster |
| linspace: endpoint=False | 8 samples | 2,590.0 | 270.0 | 9.59× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,750.0 | 700.0 | 9.64× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 700.0 | 9.71× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 700.0 | 9.71× faster |
| 3D vector distance | pre-existing rows | 1,130.7 | 115.5 | 9.79× faster |
| Output reuse: all | 512 × 3, float64 | 4,610.0 | 470.0 | 9.81× faster |
| 2D vector distance | pre-existing rows | 1,130.4 | 114.0 | 9.92× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,105.0 | 810.0 | 10.01× faster |
| 2D vector squared distance | pre-existing rows | 722.1 | 72.0 | 10.03× faster |
| nansum | 3 elements, finite/NaN | 2,359.5 | 233.5 | 10.10× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,340.0 | 230.0 | 10.17× faster |
| any | 1,024 elements | 1,665.5 | 163.5 | 10.19× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,360.0 | 230.0 | 10.26× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 700.0 | 10.29× faster |
| 3D vector length (norm) | pre-existing rows | 815.6 | 78.4 | 10.40× faster |
| linalg.norm | 3 elements | 818.2 | 78.6 | 10.41× faster |
| all | 3 elements | 1,095.8 | 105.1 | 10.43× faster |
| determinant | 3 × 3 | 1,434.1 | 136.8 | 10.48× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,790.0 | 170.0 | 10.53× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,490.0 | 1,280.0 | 10.54× faster |
| 2D vector length (norm) | pre-existing rows | 815.1 | 76.9 | 10.60× faster |
| mean | 3 elements | 1,640.5 | 154.5 | 10.62× faster |
| random.randint | 3 elements | 2,447.0 | 229.0 | 10.69× faster |
| distance | 3 elements | 1,273.6 | 119.1 | 10.69× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,930.0 | 180.0 | 10.72× faster |
| linalg.det | 3 × 3 | 1,473.6 | 136.1 | 10.83× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,800.0 | 500.0 | 11.60× faster |
| Output reuse: mean | 8 × 3, float64 | 2,310.0 | 195.0 | 11.85× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.0 | 600.0 | 12.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,250.0 | 600.0 | 12.08× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,300.0 | 600.0 | 12.17× faster |
| tile | 3 elements | 1,750.5 | 143.0 | 12.24× faster |
| Output reuse: any | 512 × 3, float64 | 5,855.0 | 470.0 | 12.46× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,760.0 | 2,130.0 | 12.56× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,635.0 | 130.0 | 12.58× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,300.0 | 500.0 | 12.60× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,790.0 | 2,120.0 | 12.64× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 500.0 | 12.80× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,450.0 | 500.0 | 12.90× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,100.0 | 2,090.0 | 12.97× faster |
| Output reuse: var | 8 × 3, float64 | 5,450.0 | 420.0 | 12.98× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,230.0 | 2,090.0 | 13.03× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.1 | 500.0 | 13.20× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,650.0 | 200.0 | 13.25× faster |
| unique: return counts | 8 elements | 5,050.0 | 375.0 | 13.47× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,030.0 | 150.0 | 13.53× faster |
| argwhere | 3 elements | 1,418.1 | 104.4 | 13.58× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,800.0 | 500.0 | 13.60× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,725.0 | 200.0 | 13.62× faster |
| Output reuse: std | 8 × 3, float64 | 5,775.0 | 420.0 | 13.75× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 500.0 | 13.80× faster |
| normalize | 3 elements | 1,268.5 | 91.9 | 13.80× faster |
| nanmax | 3 elements, finite/NaN | 1,747.0 | 126.0 | 13.87× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,950.0 | 500.0 | 13.90× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,000.0 | 500.0 | 14.00× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,610.0 | 610.0 | 14.11× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,650.0 | 400.0 | 14.12× faster |
| roll | 3 elements | 3,799.5 | 268.5 | 14.15× faster |
| 3D vector normalization | pre-existing rows | 1,306.4 | 91.3 | 14.31× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,555.0 | 520.0 | 14.53× faster |
| nanmin | 3 elements, finite/NaN | 1,727.5 | 118.0 | 14.64× faster |
| 2D vector normalization | pre-existing rows | 1,320.2 | 88.9 | 14.85× faster |
| linspace | 3 elements | 2,650.3 | 178.3 | 14.86× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,580.0 | 170.0 | 15.18× faster |
| random.seed | seed value | 1,431.0 | 94.0 | 15.22× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 400.0 | 15.25× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,150.0 | 400.0 | 15.37× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,895.0 | 1,600.0 | 15.56× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,250.0 | 400.0 | 15.62× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,125.0 | 1,600.0 | 15.70× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,400.0 | 400.0 | 16.00× faster |
| Array protocol: contains | 3 int64 elements | 967.6 | 60.3 | 16.05× faster |
| Arguments: unique equal nan | 8 elements | 4,890.0 | 300.0 | 16.30× faster |
| Arguments: unique options | 8 elements | 8,645.0 | 530.0 | 16.31× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,510.0 | 1,560.0 | 16.35× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,745.0 | 1,560.0 | 16.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,250.0 | 350.0 | 17.86× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,725.0 | 320.0 | 17.89× faster |
| Arguments: var correction | 8 × 3, float64 | 5,595.0 | 310.0 | 18.05× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,570.0 | 300.0 | 18.57× faster |
| Arguments: std correction | 8 × 3, float64 | 5,890.0 | 300.0 | 19.63× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,005.0 | 300.0 | 20.02× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,895.0 | 290.0 | 20.33× faster |
| unique | 3 elements | 4,000.0 | 191.0 | 20.94× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 300.0 | 21.00× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,120.0 | 830.0 | 21.83× faster |
| std | 3 elements | 5,188.0 | 207.0 | 25.06× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,830.0 | 650.0 | 27.43× faster |
| isclose | 3 elements | 8,536.5 | 271.0 | 31.50× faster |
| unique: axis=0, return index | 8 × 2 | 14,425.0 | 410.0 | 35.18× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 187,255.0 | 5,230.0 | 35.80× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 20,020.0 | 550.0 | 36.40× faster |
| unique: axis=0, return counts | 512 × 2 | 138,900.0 | 3,790.0 | 36.65× faster |
| unique: axis=0, return counts | 8 × 2 | 16,450.0 | 420.0 | 39.17× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 155,500.0 | 3,790.0 | 41.03× faster |
| unique: axis=0, return index | 512 × 2 | 146,300.0 | 3,450.0 | 42.41× faster |
| allclose | 3 elements | 9,504.0 | 180.5 | 52.65× faster |
| 3D vector cross product | pre-existing rows | 9,998.5 | 96.5 | 103.61× faster |
| cross | 3 elements | 10,373.0 | 97.6 | 106.28× faster |
| Array protocol: repr | 3 int64 elements | 11,349.5 | 86.3 | 131.51× faster |
| coplanar | 4 points | 12,723.5 | 66.0 | 192.78× faster |
| coplanar | 1,024 points | 807,605.0 | 987.5 | 817.83× faster |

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

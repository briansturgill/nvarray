# nvarray full benchmark (arm64, windows)

**2026-12-15 18:54 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1989/1997**
Median nvarray vs NumPy: **2.50× faster** · Average nvarray vs NumPy: **4.29× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 77.0 | 82.5 | 1.07× slower |
| asarray **NumPy wins** | 1,024 elements | 77.0 | 81.5 | 1.06× slower |
| 2D logical xor with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 2,100.0 | 2,200.0 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 76.5 | 80.0 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 76.5 | 79.5 | 1.04× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.2 | 51.3 | 1.00× slower |
| Arguments: array copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Output reuse: invert | 512 × 3, int64 | 470.0 | 470.0 | same speed |
| Array protocol: len | 3 int64 elements | 51.7 | 51.5 | 1.00× faster |
| Array method: tobytes | 1,024 elements | 201.0 | 194.3 | 1.03× faster |
| Output reuse: isnan | 512 × 3, float64 | 420.0 | 400.0 | 1.05× faster |
| Array method: tolist | 3 elements | 104.5 | 98.2 | 1.06× faster |
| Array method: tobytes | 3 elements | 84.5 | 78.7 | 1.07× faster |
| Output reuse: isinf | 512 × 3, float64 | 430.0 | 400.0 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 55,628.0 | 50,413.5 | 1.10× faster |
| Array protocol: reversed | 3 int64 elements | 215.4 | 194.5 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,910.0 | 44,729.5 | 1.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 2,000.0 | 1.15× faster |
| Array method: tolist | 1,024 elements | 11,632.0 | 9,982.0 | 1.17× faster |
| Arguments: asarray copy | 8 × 3, float64 | 105.0 | 90.0 | 1.17× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 1,700.0 | 1.18× faster |
| hypot | 1,024 elements | 3,049.2 | 2,582.7 | 1.18× faster |
| Array method: tolist.rows | 3 × 3 float64 | 159.5 | 135.0 | 1.18× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 1,100.0 | 1.18× faster |
| Array method: transpose | 1,024 elements | 175.5 | 148.5 | 1.18× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 119.0 | 99.5 | 1.20× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,135.0 | 2,615.0 | 1.20× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,000.0 | 1.20× faster |
| Array method: transpose | 3 elements | 176.5 | 147.0 | 1.20× faster |
| integer mod | 1,024 elements, int64 | 1,406.1 | 1,170.0 | 1.20× faster |
| Output reuse: left shift | 512 × 3, int64 | 710.0 | 590.0 | 1.20× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,520.0 | 3,750.0 | 1.21× faster |
| integer remainder | 1,024 elements, int64 | 1,413.1 | 1,170.4 | 1.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 4,000.0 | 3,300.0 | 1.21× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,355.0 | 2,760.0 | 1.22× faster |
| Output reuse: right shift | 512 × 3, int64 | 720.0 | 590.0 | 1.22× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,421.1 | 1,155.4 | 1.23× faster |
| ceil | 1,024 elements | 427.1 | 347.0 | 1.23× faster |
| Output reuse: floor | 512 × 3, float64 | 445.0 | 360.0 | 1.24× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,350.0 | 1,900.0 | 1.24× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,455.7 | 1,168.5 | 1.25× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 4,000.0 | 3,200.0 | 1.25× faster |
| Output reuse: ceil | 512 × 3, float64 | 450.0 | 360.0 | 1.25× faster |
| Array method: ravel | 1,024 elements | 100.2 | 79.6 | 1.26× faster |
| Array method: ravel | 3 elements | 100.3 | 79.6 | 1.26× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,900.0 | 1.26× faster |
| integer negative | 1,024 elements, int64 | 419.4 | 331.3 | 1.27× faster |
| Array method: prod | 1,024 elements | 1,726.5 | 1,343.0 | 1.29× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 2,100.0 | 1.29× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.0 | 210.0 | 1.29× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,700.0 | 1.29× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,860.0 | 39,616.0 | 1.31× faster |
| invert | 1,024 elements | 437.0 | 333.8 | 1.31× faster |
| power | 3 elements | 284.1 | 217.0 | 1.31× faster |
| Output reuse: sqrt | 512 × 3, float64 | 780.0 | 595.0 | 1.31× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,940.0 | 4,530.0 | 1.31× faster |
| integer absolute | 1,024 elements, int64 | 428.2 | 326.4 | 1.31× faster |
| bitwise invert | 1,024 elements | 430.4 | 327.5 | 1.31× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,900.0 | 1.32× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,950.0 | 4,520.0 | 1.32× faster |
| integer abs | 1,024 elements, int64 | 434.0 | 329.2 | 1.32× faster |
| bitwise not | 1,024 elements | 433.0 | 326.5 | 1.33× faster |
| Output reuse: sign | 512 × 3, float64 | 995.0 | 750.0 | 1.33× faster |
| right shift | 1,024 elements | 529.5 | 397.8 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 300.0 | 1.33× faster |
| fromiter | 1,024 elements | 13,995.0 | 10,478.0 | 1.34× faster |
| Output reuse: logical not | 512 × 3, float64 | 830.0 | 620.0 | 1.34× faster |
| bincount | 1,024 elements | 1,560.0 | 1,159.5 | 1.35× faster |
| float64 | scalar 3 | 109.0 | 81.0 | 1.35× faster |
| left shift | 1,024 elements | 520.1 | 386.3 | 1.35× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 48,301.5 | 35,759.0 | 1.35× faster |
| integer divmod | 1,024 elements, int64 | 1,949.2 | 1,442.5 | 1.35× faster |
| float64 | scalar 1,024 | 109.0 | 80.5 | 1.35× faster |
| pow | 3 elements | 285.5 | 210.8 | 1.35× faster |
| Arguments: fromiter count | 512 Python integers | 7,340.0 | 5,415.0 | 1.36× faster |
| operator.divmod | 1,024 elements | 1,976.4 | 1,456.7 | 1.36× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,378.7 | 1,013.9 | 1.36× faster |
| true divide | 1,024 elements | 501.4 | 368.7 | 1.36× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 16,020.0 | 11,770.0 | 1.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,500.0 | 1,100.0 | 1.36× faster |
| Output reuse: trunc | 512 × 3, float64 | 450.0 | 330.0 | 1.36× faster |
| divide | 1,024 elements | 501.6 | 367.1 | 1.37× faster |
| Output reuse: logical not | 8 × 3, float64 | 260.0 | 190.0 | 1.37× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,600.0 | 1.38× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 1,600.0 | 1.38× faster |
| frombuffer.writable | 3 elements | 165.5 | 120.0 | 1.38× faster |
| Array method: reshape | 1,024 elements | 150.8 | 109.0 | 1.38× faster |
| frombuffer.writable | 1,024 elements | 166.5 | 120.0 | 1.39× faster |
| integer maximum | 1,024 elements, int64 | 518.1 | 370.9 | 1.40× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 500.0 | 1.40× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| integer minimum | 1,024 elements, int64 | 517.8 | 368.4 | 1.41× faster |
| operator.right shift | 1,024 elements | 543.4 | 386.6 | 1.41× faster |
| integer floor divide | 1,024 elements, int64 | 1,415.1 | 1,005.2 | 1.41× faster |
| iterable | 3 elements | 110.0 | 78.0 | 1.41× faster |
| integer operator.negative | 1,024 elements, int64 | 450.9 | 319.2 | 1.41× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,650.1 | 1,166.1 | 1.42× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 1,200.0 | 1.42× faster |
| integer operator.absolute | 1,024 elements, int64 | 459.7 | 324.1 | 1.42× faster |
| iterable | 1,024 elements | 110.0 | 77.5 | 1.42× faster |
| operator.left shift | 1,024 elements | 526.7 | 370.4 | 1.42× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,600.0 | 1.42× faster |
| subtract | 3 elements | 266.9 | 187.2 | 1.43× faster |
| integer operator.add | 1,024 elements, int64 | 494.8 | 346.5 | 1.43× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 1,400.0 | 1.43× faster |
| integer add | 1,024 elements, int64 | 510.0 | 356.5 | 1.43× faster |
| add | 3 elements | 267.0 | 186.6 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,300.0 | 1.43× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 330.0 | 230.0 | 1.43× faster |
| Output reuse: stack | 512 × 3, float64 | 4,500.0 | 3,135.0 | 1.44× faster |
| Arguments: bincount weights | 512 elements | 1,080.0 | 750.0 | 1.44× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,855.0 | 11,000.0 | 1.44× faster |
| mod | 3 elements | 288.5 | 200.0 | 1.44× faster |
| operator.floordiv | 1,024 elements | 1,428.0 | 988.5 | 1.44× faster |
| zeros | 1,024 elements | 246.7 | 170.5 | 1.45× faster |
| isnan | 1,024 elements | 447.5 | 309.0 | 1.45× faster |
| Output reuse: isfinite | 512 × 3, float64 | 420.0 | 290.0 | 1.45× faster |
| integer operator.invert | 1,024 elements, int64 | 463.6 | 319.0 | 1.45× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,885.0 | 10,930.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,650.0 | 1.45× faster |
| minimum | 1,024 elements | 500.1 | 343.4 | 1.46× faster |
| maximum | 1,024 elements | 500.6 | 343.2 | 1.46× faster |
| isinf | 1,024 elements | 445.0 | 305.0 | 1.46× faster |
| remainder | 3 elements | 291.2 | 199.5 | 1.46× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,800.0 | 2,600.0 | 1.46× faster |
| multiply | 3 elements | 271.9 | 185.3 | 1.47× faster |
| frombuffer | 3 elements | 169.0 | 115.0 | 1.47× faster |
| frombuffer | 1,024 elements | 169.0 | 115.0 | 1.47× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,700.0 | 1.47× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,700.0 | 1.47× faster |
| integer not equal | 1,024 elements, int64 | 470.2 | 318.6 | 1.48× faster |
| Output reuse: divmod | 8 × 3, float64 | 930.0 | 630.0 | 1.48× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,500.0 | 1.48× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 1,550.0 | 1.48× faster |
| Arguments: fromiter count | 8 Python integers | 520.0 | 350.0 | 1.49× faster |
| fmin | 1,024 elements | 536.0 | 359.0 | 1.49× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 450.0 | 300.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| in-place power | 3 elements | 300.0 | 200.0 | 1.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,750.0 | 2,500.0 | 1.50× faster |
| nvarray | 1,024 elements | 247.4 | 163.7 | 1.51× faster |
| fmax | 1,024 elements | 541.5 | 358.0 | 1.51× faster |
| Output reuse: rint | 512 × 3, float64 | 440.0 | 290.0 | 1.52× faster |
| fmin.different | 1,024 elements | 506.0 | 332.5 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| Output reuse: square | 512 × 3, float64 | 450.0 | 295.0 | 1.53× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,700.0 | 1.53× faster |
| Output reuse: square | 8 × 3, float64 | 260.0 | 170.0 | 1.53× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 1,500.0 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,500.0 | 1.53× faster |
| integer equal | 1,024 elements, int64 | 440.3 | 286.3 | 1.54× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 2,600.0 | 1.54× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,316.6 | 1,502.2 | 1.54× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 910.0 | 590.0 | 1.54× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,240.0 | 1,450.0 | 1.54× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,340.0 | 1,510.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 2,000.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 2,000.0 | 1.55× faster |
| Arguments: empty like shape | 8 × 3, float64 | 295.0 | 190.0 | 1.55× faster |
| floor | 1,024 elements | 421.4 | 271.2 | 1.55× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 450.0 | 1.56× faster |
| nvarray | 3 elements | 134.8 | 86.5 | 1.56× faster |
| 2D vector component-wise multiplication | pre-existing rows | 283.9 | 182.1 | 1.56× faster |
| zeros | 3 elements | 134.8 | 86.4 | 1.56× faster |
| interp.periodic | 1,024 elements | 25,787.5 | 16,522.5 | 1.56× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 930.0 | 595.0 | 1.56× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,050.0 | 670.0 | 1.57× faster |
| integer less equal | 1,024 elements, int64 | 443.8 | 283.0 | 1.57× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,350.0 | 8,500.0 | 1.57× faster |
| integer greater equal | 1,024 elements, int64 | 443.6 | 282.3 | 1.57× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| Array method: reshape | 3 elements | 150.6 | 95.4 | 1.58× faster |
| integer less | 1,024 elements, int64 | 444.0 | 281.2 | 1.58× faster |
| Output reuse: exp | 8 × 3, float64 | 300.0 | 190.0 | 1.58× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,950.0 | 2,500.0 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,250.0 | 2,050.0 | 1.59× faster |
| power | 1,024 elements | 6,837.7 | 4,308.0 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,100.0 | 8,250.0 | 1.59× faster |
| integer greater | 1,024 elements, int64 | 447.5 | 281.8 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| Output reuse: radians | 8 × 3, float64 | 270.0 | 170.0 | 1.59× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,600.0 | 8,550.0 | 1.59× faster |
| pow | 1,024 elements | 6,845.2 | 4,303.0 | 1.59× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,910.0 | 1,200.0 | 1.59× faster |
| Output reuse: round | 512 × 3, float64 | 860.0 | 540.0 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,150.0 | 8,250.0 | 1.59× faster |
| integer operator.not equal | 1,024 elements, int64 | 487.5 | 304.7 | 1.60× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,200.0 | 8,250.0 | 1.60× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| Arguments: transpose axes | 8 × 3, float64 | 360.0 | 225.0 | 1.60× faster |
| Output reuse: signbit | 512 × 3, float64 | 400.0 | 250.0 | 1.60× faster |
| abs | 1,024 elements | 421.1 | 261.9 | 1.61× faster |
| sqrt | 1,024 elements | 624.7 | 388.1 | 1.61× faster |
| negative | 1,024 elements | 424.2 | 263.3 | 1.61× faster |
| absolute | 1,024 elements | 422.2 | 261.9 | 1.61× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| concatenate | 3 elements | 445.5 | 274.5 | 1.62× faster |
| trunc | 3 elements | 272.0 | 167.5 | 1.62× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,864.9 | 2,379.0 | 1.62× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 400.0 | 1.62× faster |
| Output reuse: trunc | 8 × 3, float64 | 260.0 | 160.0 | 1.62× faster |
| divide | 3 elements | 261.7 | 160.8 | 1.63× faster |
| Output reuse: log | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| Output reuse: log2 | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| around.decimals | 1,024 elements | 2,154.0 | 1,320.0 | 1.63× faster |
| subtract | 1,024 elements | 504.8 | 309.0 | 1.63× faster |
| floor divide | 3 elements | 292.3 | 178.9 | 1.63× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 2,200.0 | 1.64× faster |
| ndim | 3 elements | 155.5 | 95.0 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,100.0 | 8,000.0 | 1.64× faster |
| sin out | 8 elements | 295.0 | 180.0 | 1.64× faster |
| trunc | 1,024 elements | 457.5 | 279.0 | 1.64× faster |
| empty | 3 elements | 135.5 | 82.6 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,500.0 | 8,200.0 | 1.65× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,800.0 | 1,700.0 | 1.65× faster |
| prod | 1,024 elements | 2,155.5 | 1,307.5 | 1.65× faster |
| Output reuse: expm1 | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| Output reuse: arctan | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| true divide | 3 elements | 266.8 | 161.2 | 1.66× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,750.0 | 8,300.0 | 1.66× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,100.0 | 7,900.0 | 1.66× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,800.0 | 8,300.0 | 1.66× faster |
| round.decimals | 1,024 elements | 2,177.5 | 1,308.0 | 1.66× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 499.9 | 300.0 | 1.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,500.0 | 8,100.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 450.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 750.0 | 450.0 | 1.67× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 210.0 | 1.67× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 300.0 | 1.67× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 700.0 | 420.0 | 1.67× faster |
| square | 3 elements | 273.5 | 164.0 | 1.67× faster |
| ndim | 1,024 elements | 158.5 | 95.0 | 1.67× faster |
| where(condition): 2d | 8 × 2 | 460.0 | 275.0 | 1.67× faster |
| Output reuse: minimum | 512 × 3, float64 | 920.0 | 550.0 | 1.67× faster |
| Output reuse: sinh | 8 × 3, float64 | 360.0 | 215.0 | 1.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,350.0 | 1,400.0 | 1.68× faster |
| 3D vector subtraction | pre-existing rows | 286.1 | 170.4 | 1.68× faster |
| 3D vector component-wise multiplication | pre-existing rows | 284.6 | 169.3 | 1.68× faster |
| Arguments: transpose axes | 512 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| add | 1,024 elements | 493.5 | 293.4 | 1.68× faster |
| Output reuse: divide | 512 × 3, float64 | 690.0 | 410.0 | 1.68× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,650.0 | 8,100.0 | 1.69× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,600.0 | 1.69× faster |
| Output reuse: maximum | 512 × 3, float64 | 920.0 | 545.0 | 1.69× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 710.0 | 420.0 | 1.69× faster |
| 2D vector subtraction | pre-existing rows | 284.3 | 168.0 | 1.69× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| 3D vector addition | pre-existing rows | 284.7 | 168.2 | 1.69× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 500.0 | 295.0 | 1.69× faster |
| vecdot | 1,024 elements | 918.5 | 541.5 | 1.70× faster |
| copysign | 3 elements | 293.5 | 173.0 | 1.70× faster |
| squeeze | 1 × 3 | 260.5 | 153.5 | 1.70× faster |
| logical not | 1,024 elements | 674.7 | 397.5 | 1.70× faster |
| fromiter | 3 elements | 412.0 | 242.0 | 1.70× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,350.0 | 1.70× faster |
| sqrt out | 512 elements | 460.0 | 270.0 | 1.70× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,900.0 | 8,150.0 | 1.71× faster |
| where(condition): 1d | 8 elements | 290.0 | 170.0 | 1.71× faster |
| integer operator.equal | 1,024 elements, int64 | 462.3 | 270.8 | 1.71× faster |
| multiply | 1,024 elements | 500.2 | 292.9 | 1.71× faster |
| Arguments: empty like shape | 512 × 3, float64 | 325.0 | 190.0 | 1.71× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,350.0 | 7,800.0 | 1.71× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,700.0 | 8,000.0 | 1.71× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| Arguments: take clip | 8 × 3, float64 | 720.0 | 420.0 | 1.71× faster |
| Output reuse: log1p | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 720.0 | 420.0 | 1.71× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,400.0 | 7,800.0 | 1.72× faster |
| Output reuse: clip | 512 × 3, float64 | 2,295.0 | 1,335.0 | 1.72× faster |
| 2D vector addition | pre-existing rows | 286.0 | 166.2 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 290.0 | 1.72× faster |
| Output reuse: negative | 512 × 3, float64 | 450.0 | 260.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 5,300.0 | 1.74× faster |
| integer operator.less equal | 1,024 elements, int64 | 460.7 | 265.3 | 1.74× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,900.0 | 1.74× faster |
| integer operator.greater | 1,024 elements, int64 | 464.4 | 267.2 | 1.74× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,675.0 | 17,050.0 | 1.74× faster |
| integer operator.less | 1,024 elements, int64 | 463.6 | 266.3 | 1.74× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,360.0 | 780.0 | 1.74× faster |
| Array protocol: unpickle | 3 int64 elements | 1,979.0 | 1,134.5 | 1.74× faster |
| integer operator.greater equal | 1,024 elements, int64 | 466.9 | 267.6 | 1.74× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.0 | 5,950.0 | 1.75× faster |
| array | 3 elements | 237.1 | 135.6 | 1.75× faster |
| var | 1,024 elements | 5,748.5 | 3,287.5 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 350.0 | 200.0 | 1.75× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 350.0 | 200.0 | 1.75× faster |
| Arguments: searchsorted right | 512 elements | 665.0 | 380.0 | 1.75× faster |
| empty | 1,024 elements | 158.1 | 90.1 | 1.75× faster |
| var | 3 elements | 4,866.5 | 2,772.5 | 1.76× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,300.0 | 740.0 | 1.76× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,400.0 | 1.76× faster |
| flip | 1,024 elements | 355.5 | 202.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| Output reuse: abs | 512 × 3, float64 | 450.0 | 255.0 | 1.76× faster |
| atleast 1d | 3 elements | 231.5 | 131.0 | 1.77× faster |
| atleast 1d | 1,024 elements | 232.5 | 131.5 | 1.77× faster |
| Output reuse: amax | 512 × 3, float64 | 9,320.0 | 5,270.0 | 1.77× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,750.0 | 1.77× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,560.0 | 880.0 | 1.77× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,295.0 | 17,060.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 450.0 | 1.78× faster |
| fmin | 3 elements | 305.5 | 171.5 | 1.78× faster |
| Output reuse: tan | 512 × 3, float64 | 4,580.0 | 2,570.0 | 1.78× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 140.0 | 1.79× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 140.0 | 1.79× faster |
| flip | 3 elements | 358.5 | 200.5 | 1.79× faster |
| Array method: copy | 3 elements | 172.6 | 96.5 | 1.79× faster |
| rad2deg | 3 elements | 240.9 | 134.1 | 1.80× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,600.0 | 5,900.0 | 1.80× faster |
| fabs | 3 elements | 280.5 | 156.0 | 1.80× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 500.0 | 1.80× faster |
| fmax | 3 elements | 305.5 | 169.5 | 1.80× faster |
| ones | 1,024 elements | 766.6 | 424.5 | 1.81× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,350.0 | 1,300.0 | 1.81× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,350.0 | 1,300.0 | 1.81× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,600.0 | 1.81× faster |
| size | 3 elements | 189.5 | 104.5 | 1.81× faster |
| Output reuse: not equal | 512 × 3, float64 | 780.0 | 430.0 | 1.81× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,900.0 | 6,000.0 | 1.82× faster |
| Output reuse: take | 8 × 3, float64 | 1,045.0 | 575.0 | 1.82× faster |
| arange | 1,024 elements | 490.1 | 269.3 | 1.82× faster |
| diagonal | 1 × 3 | 486.5 | 267.0 | 1.82× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,440.0 | 790.0 | 1.82× faster |
| size | 1,024 elements | 190.5 | 104.5 | 1.82× faster |
| integer floor divide | 3 elements, int64 | 265.8 | 145.8 | 1.82× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,700.0 | 1.82× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 930.0 | 510.0 | 1.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 550.0 | 300.0 | 1.83× faster |
| Output reuse: greater | 512 × 3, float64 | 780.0 | 425.0 | 1.84× faster |
| square | 1,024 elements | 454.5 | 247.5 | 1.84× faster |
| Output reuse: equal | 512 × 3, float64 | 790.0 | 430.0 | 1.84× faster |
| Output reuse: less equal | 512 × 3, float64 | 790.0 | 430.0 | 1.84× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,255.0 | 8,815.0 | 1.84× faster |
| copysign | 1,024 elements | 717.5 | 389.0 | 1.84× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| degrees | 3 elements | 260.8 | 141.1 | 1.85× faster |
| arcsinh | 3 elements | 287.5 | 155.5 | 1.85× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,350.0 | 1.85× faster |
| deg2rad | 3 elements | 242.3 | 130.8 | 1.85× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,950.0 | 5,900.0 | 1.86× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,400.0 | 1.86× faster |
| Output reuse: less | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| concatenate | 1,024 elements | 863.0 | 464.0 | 1.86× faster |
| sign | 1,024 elements | 956.2 | 514.1 | 1.86× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 2,300.0 | 1.87× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,050.0 | 2,700.0 | 1.87× faster |
| Output reuse: amin | 512 × 3, float64 | 9,300.0 | 4,970.0 | 1.87× faster |
| empty like | 3 elements | 227.5 | 121.5 | 1.87× faster |
| bitwise and | 1,024 elements | 477.7 | 254.9 | 1.87× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 400.0 | 1.88× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 400.0 | 1.88× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 400.0 | 1.88× faster |
| Output reuse: greater equal | 512 × 3, float64 | 790.0 | 420.0 | 1.88× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 320.0 | 170.0 | 1.88× faster |
| Output reuse: floor divide | 8 × 3, float64 | 640.0 | 340.0 | 1.88× faster |
| not equal | 1,024 elements | 599.3 | 318.3 | 1.88× faster |
| radians | 3 elements | 246.7 | 130.9 | 1.88× faster |
| bitwise or | 1,024 elements | 479.7 | 254.5 | 1.88× faster |
| Array method: flatten | 3 elements | 180.6 | 95.8 | 1.89× faster |
| bitwise xor | 1,024 elements | 479.6 | 253.7 | 1.89× faster |
| fmin.different | 3 elements | 273.5 | 144.5 | 1.89× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,650.0 | 1,400.0 | 1.89× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,400.0 | 1.89× faster |
| Output reuse: log10 | 8 × 3, float64 | 360.0 | 190.0 | 1.89× faster |
| sinh | 3 elements | 281.5 | 148.5 | 1.90× faster |
| diagonal | 32 × 32 | 510.0 | 269.0 | 1.90× faster |
| Arguments: take wrap | 8 × 3, float64 | 740.0 | 390.0 | 1.90× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,330.0 | 4,390.0 | 1.90× faster |
| logical xor | 3 elements | 269.1 | 141.5 | 1.90× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,560.0 | 820.0 | 1.90× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 400.0 | 210.0 | 1.90× faster |
| expm1 | 3 elements | 270.5 | 142.0 | 1.90× faster |
| isscalar | 3 elements | 443.0 | 232.5 | 1.91× faster |
| unique: return counts | 512 elements | 7,380.0 | 3,870.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| rint | 3 elements | 267.5 | 140.0 | 1.91× faster |
| isfinite | 1,024 elements | 439.5 | 230.0 | 1.91× faster |
| integer subtract | 1,024 elements, int64 | 480.5 | 250.7 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,250.0 | 1.92× faster |
| arctan | 3 elements | 286.5 | 149.0 | 1.92× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| sqrt out | 8 elements | 250.0 | 130.0 | 1.92× faster |
| Output reuse: floor | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: power | 512 × 3, float64 | 10,140.0 | 5,270.0 | 1.92× faster |
| log1p | 3 elements | 280.0 | 145.5 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,350.0 | 1.93× faster |
| integer equal | 3 elements, int64 | 266.2 | 138.2 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| Output reuse: sign | 8 × 3, float64 | 270.0 | 140.0 | 1.93× faster |
| divmod | 1,024 elements | 7,897.6 | 4,088.7 | 1.93× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,500.0 | 1.93× faster |
| integer greater | 3 elements, int64 | 267.2 | 138.1 | 1.93× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,900.0 | 6,150.0 | 1.93× faster |
| integer power | 3 elements, int64 | 267.9 | 138.3 | 1.94× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| arcsin | 3 elements | 285.0 | 147.0 | 1.94× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 320.0 | 165.0 | 1.94× faster |
| integer less | 3 elements, int64 | 269.0 | 138.6 | 1.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 1,800.0 | 1.94× faster |
| signbit | 1,024 elements | 408.5 | 210.0 | 1.95× faster |
| isscalar | 1,024 elements | 446.5 | 229.5 | 1.95× faster |
| integer less equal | 3 elements, int64 | 269.3 | 138.3 | 1.95× faster |
| integer greater equal | 3 elements, int64 | 269.7 | 138.5 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,700.0 | 1,900.0 | 1.95× faster |
| Arguments: bincount weights | 8 elements | 370.0 | 190.0 | 1.95× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,500.0 | 5,900.0 | 1.95× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,245.0 | 17,050.0 | 1.95× faster |
| integer mod | 3 elements, int64 | 265.6 | 136.2 | 1.95× faster |
| integer remainder | 3 elements, int64 | 266.1 | 136.2 | 1.95× faster |
| bitwise and | 3 elements | 266.7 | 136.3 | 1.96× faster |
| right shift | 3 elements | 264.8 | 135.1 | 1.96× faster |
| less equal | 3 elements | 272.8 | 139.1 | 1.96× faster |
| Output reuse: negative | 8 × 3, float64 | 255.0 | 130.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,600.0 | 5,900.0 | 1.97× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,500.0 | 1,780.0 | 1.97× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 590.0 | 300.0 | 1.97× faster |
| bitwise or | 3 elements | 266.3 | 135.4 | 1.97× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,150.0 | 1,600.0 | 1.97× faster |
| full | 1,024 elements | 710.0 | 360.5 | 1.97× faster |
| bincount | 3 elements | 276.0 | 140.0 | 1.97× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,850.0 | 1,950.0 | 1.97× faster |
| left shift | 3 elements | 267.4 | 135.4 | 1.97× faster |
| greater | 3 elements | 274.9 | 139.1 | 1.98× faster |
| exp | 3 elements | 273.0 | 138.0 | 1.98× faster |
| equal | 3 elements | 275.1 | 139.0 | 1.98× faster |
| Output reuse: copysign | 512 × 3, float64 | 970.0 | 490.0 | 1.98× faster |
| Output reuse: right shift | 8 × 3, int64 | 495.0 | 250.0 | 1.98× faster |
| integer pow | 3 elements, int64 | 273.5 | 138.0 | 1.98× faster |
| integer not equal | 3 elements, int64 | 274.4 | 138.3 | 1.98× faster |
| 3D vector component-wise division | pre-existing rows | 278.3 | 140.2 | 1.99× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,835.0 | 17,015.0 | 1.99× faster |
| less | 3 elements | 277.1 | 139.2 | 1.99× faster |
| unique | 1,024 elements | 12,500.5 | 6,271.3 | 1.99× faster |
| Array method: flatten | 1,024 elements | 361.8 | 181.5 | 1.99× faster |
| Array method: astype | 3 elements | 215.4 | 108.0 | 1.99× faster |
| bitwise xor | 3 elements | 269.1 | 134.8 | 2.00× faster |
| Array protocol: pickle | 3 int64 elements | 3,172.7 | 1,587.1 | 2.00× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 599.9 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,600.0 | 2,800.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,600.0 | 2,800.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.0 | 4,900.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,350.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 350.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 4,200.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 450.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 450.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 3 elements | 600.0 | 300.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 800.0 | 400.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: sqrt | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 165.0 | 2.00× faster |
| Output reuse: ceil | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: isnan | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: isfinite | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: signbit | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 250.0 | 2.00× faster |
| nanmax | 1,024 elements, finite/NaN | 1,854.5 | 926.5 | 2.00× faster |
| greater equal | 3 elements | 277.7 | 138.6 | 2.00× faster |
| not equal | 3 elements | 278.6 | 138.9 | 2.01× faster |
| Array method: copy | 1,024 elements | 363.7 | 181.2 | 2.01× faster |
| log2 | 3 elements | 274.0 | 136.5 | 2.01× faster |
| integer power | 1,024 elements, int64 | 1,305.3 | 650.1 | 2.01× faster |
| log | 3 elements | 272.5 | 135.5 | 2.01× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 495.0 | 245.9 | 2.01× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,900.0 | 1,440.0 | 2.01× faster |
| integer pow | 1,024 elements, int64 | 1,309.9 | 649.2 | 2.02× faster |
| arctan2 | 3 elements | 290.1 | 143.3 | 2.02× faster |
| logical and | 1,024 elements | 1,034.1 | 510.8 | 2.02× faster |
| logical or | 3 elements | 280.0 | 138.3 | 2.02× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 494.5 | 243.6 | 2.03× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,700.1 | 3,300.0 | 2.03× faster |
| log10 | 3 elements | 290.5 | 143.0 | 2.03× faster |
| nanmin | 1,024 elements, finite/NaN | 1,887.5 | 928.5 | 2.03× faster |
| operator.xor | 1,024 elements | 496.1 | 244.0 | 2.03× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,100.0 | 3,000.0 | 2.03× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 12,200.0 | 6,000.0 | 2.03× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,850.0 | 1,400.0 | 2.04× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.0 | 280.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,500.0 | 2,700.0 | 2.04× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,300.0 | 2.04× faster |
| Output reuse: positive | 8 × 3, float64 | 265.0 | 130.0 | 2.04× faster |
| integer divmod | 3 elements, int64 | 581.4 | 284.9 | 2.04× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 4,850.0 | 2.04× faster |
| floor divide | 1,024 elements | 7,539.5 | 3,692.8 | 2.04× faster |
| 2D vector component-wise division | pre-existing rows | 280.9 | 137.4 | 2.04× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,820.0 | 6,260.0 | 2.05× faster |
| signbit | 3 elements | 272.5 | 133.0 | 2.05× faster |
| operator.divmod | 3 elements | 619.5 | 301.4 | 2.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,700.0 | 1,800.0 | 2.06× faster |
| integer subtract | 3 elements, int64 | 268.9 | 130.7 | 2.06× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| Output reuse: cos | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| isnan | 3 elements | 274.5 | 132.5 | 2.07× faster |
| ceil | 3 elements | 246.4 | 118.9 | 2.07× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,700.0 | 2,750.0 | 2.07× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,600.0 | 2,700.0 | 2.07× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,175.0 | 3,940.0 | 2.07× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 4,000.0 | 2.08× faster |
| rint | 1,024 elements | 452.5 | 218.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| Output reuse: isinf | 8 × 3, float64 | 270.0 | 130.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,250.0 | 2.08× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,400.0 | 5,000.0 | 2.08× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,370.0 | 1,620.0 | 2.08× faster |
| integer operator.power | 1,024 elements, int64 | 1,320.4 | 634.4 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| Arguments: astype dtype | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,500.0 | 2,640.0 | 2.08× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,460.0 | 1,180.0 | 2.08× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,400.0 | 2.09× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,500.0 | 5,000.0 | 2.10× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 820.0 | 390.0 | 2.10× faster |
| Output reuse: fmax | 512 × 3, float64 | 820.0 | 390.0 | 2.10× faster |
| isfinite | 3 elements | 273.5 | 130.0 | 2.10× faster |
| integer multiply | 3 elements, int64 | 274.2 | 130.3 | 2.10× faster |
| round.decimals | 3 elements | 1,579.0 | 750.0 | 2.11× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,600.0 | 5,500.0 | 2.11× faster |
| integer multiply | 1,024 elements, int64 | 774.2 | 367.0 | 2.11× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,700.0 | 2,700.0 | 2.11× faster |
| squeeze | 1 × 16 × 64 | 254.5 | 120.5 | 2.11× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,150.0 | 4,800.0 | 2.11× faster |
| equal | 1,024 elements | 597.0 | 282.3 | 2.11× faster |
| less equal | 1,024 elements | 595.2 | 281.4 | 2.12× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,250.0 | 3,900.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| less | 1,024 elements | 595.6 | 280.9 | 2.12× faster |
| integer add | 3 elements, int64 | 287.8 | 135.7 | 2.12× faster |
| integer operator.subtract | 1,024 elements, int64 | 498.9 | 235.2 | 2.12× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,400.0 | 4,900.0 | 2.12× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 575.7 | 271.1 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 800.0 | 2.12× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,200.0 | 4,800.0 | 2.12× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,550.0 | 1,200.0 | 2.12× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 850.0 | 400.0 | 2.12× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 160.0 | 2.12× faster |
| greater | 1,024 elements | 597.8 | 280.9 | 2.13× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 830.0 | 390.0 | 2.13× faster |
| Output reuse: fmin | 512 × 3, float64 | 830.0 | 390.0 | 2.13× faster |
| array split | 1,024 elements | 4,044.0 | 1,898.5 | 2.13× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,300.0 | 610.0 | 2.13× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| Output reuse: add | 512 × 3, float64 | 640.0 | 300.0 | 2.13× faster |
| atleast 2d | 1,024 elements | 406.5 | 190.5 | 2.13× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 750.0 | 350.0 | 2.14× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,250.0 | 1,050.0 | 2.14× faster |
| Output reuse: exp | 512 × 3, float64 | 3,240.0 | 1,510.0 | 2.15× faster |
| atleast 2d | 3 elements | 409.0 | 190.0 | 2.15× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,600.0 | 2,600.0 | 2.15× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,300.0 | 2.15× faster |
| greater equal | 1,024 elements | 602.8 | 279.8 | 2.15× faster |
| floor | 3 elements | 253.3 | 117.5 | 2.16× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,050.0 | 950.0 | 2.16× faster |
| hypot | 3 elements | 271.1 | 125.6 | 2.16× faster |
| isinf | 3 elements | 278.5 | 129.0 | 2.16× faster |
| around.decimals | 3 elements | 1,542.0 | 714.0 | 2.16× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 252.8 | 116.9 | 2.16× faster |
| full like | 1,024 elements | 866.5 | 400.5 | 2.16× faster |
| tan | 1,024 elements | 3,720.3 | 1,718.1 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 650.0 | 300.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 650.0 | 300.0 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 3,000.0 | 2.17× faster |
| Output reuse: subtract | 512 × 3, float64 | 650.0 | 300.0 | 2.17× faster |
| linspace: dtype=float64 | 512 samples | 3,450.0 | 1,585.0 | 2.18× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,310.0 | 1,060.0 | 2.18× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,500.0 | 3,900.0 | 2.18× faster |
| repeat | 1,024 elements | 1,790.5 | 821.0 | 2.18× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,100.0 | 2.18× faster |
| logical and | 3 elements | 281.1 | 128.8 | 2.18× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 800.0 | 2.19× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,050.0 | 2.19× faster |
| exp | 1,024 elements | 2,310.0 | 1,054.5 | 2.19× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,550.0 | 5,725.0 | 2.19× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,850.0 | 1,300.0 | 2.19× faster |
| Output reuse: power | 8 × 3, float64 | 570.0 | 260.0 | 2.19× faster |
| arange | 3 elements | 289.8 | 132.1 | 2.19× faster |
| normalize | 1,024 elements | 1,990.5 | 906.8 | 2.20× faster |
| expm1 | 1,024 elements | 3,014.5 | 1,370.5 | 2.20× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| Output reuse: sin | 8 × 3, float64 | 330.0 | 150.0 | 2.20× faster |
| Output reuse: multiply | 512 × 3, float64 | 640.0 | 290.0 | 2.21× faster |
| where(condition): 1d | 512 elements | 1,170.0 | 530.0 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,600.0 | 4,800.0 | 2.21× faster |
| Array method: min | 1,024 elements | 524.1 | 237.1 | 2.21× faster |
| Array method: max | 1,024 elements | 525.8 | 237.6 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,020.0 | 460.0 | 2.22× faster |
| operator.floordiv | 3 elements | 286.3 | 129.1 | 2.22× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,350.0 | 2.22× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,350.0 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 450.0 | 2.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| copy | 1,024 elements | 531.5 | 239.0 | 2.22× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,300.0 | 2.23× faster |
| Output reuse: fabs | 8 × 3, float64 | 290.0 | 130.0 | 2.23× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,440.0 | 1,990.0 | 2.23× faster |
| result type | 1,024 elements | 152.0 | 68.1 | 2.23× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 960.0 | 430.0 | 2.23× faster |
| integer operator.bitwise and | 3 elements, int64 | 284.4 | 127.3 | 2.23× faster |
| split | 1,024 elements | 4,411.0 | 1,974.0 | 2.23× faster |
| result type | 3 elements | 152.0 | 67.9 | 2.24× faster |
| integer operator.multiply | 1,024 elements, int64 | 787.7 | 351.8 | 2.24× faster |
| integer positive | 1,024 elements, int64 | 421.3 | 187.6 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 450.0 | 200.0 | 2.25× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 399.9 | 2.25× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,200.0 | 2,310.0 | 2.25× faster |
| arccos | 3 elements | 250.1 | 110.6 | 2.26× faster |
| shape | 3 elements | 176.5 | 78.0 | 2.26× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,300.0 | 1,900.0 | 2.26× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,500.0 | 2.27× faster |
| shape | 1,024 elements | 177.0 | 78.0 | 2.27× faster |
| cos | 1,024 elements | 2,847.6 | 1,253.6 | 2.27× faster |
| operator.left shift | 3 elements | 282.2 | 124.1 | 2.27× faster |
| arctan | 1,024 elements | 3,607.5 | 1,585.5 | 2.28× faster |
| linalg.norm | 1,024 elements | 1,262.8 | 555.0 | 2.28× faster |
| operator.xor | 3 elements | 283.5 | 124.5 | 2.28× faster |
| ones like | 1,024 elements | 1,014.5 | 444.5 | 2.28× faster |
| operator.right shift | 3 elements | 282.8 | 123.9 | 2.28× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,050.0 | 460.0 | 2.28× faster |
| Output reuse: cos | 512 × 3, float64 | 4,180.0 | 1,830.0 | 2.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,400.0 | 2,800.0 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 350.0 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 350.0 | 2.29× faster |
| maximum | 3 elements | 271.4 | 118.6 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 1,700.0 | 2.29× faster |
| integer operator.remainder | 3 elements, int64 | 279.7 | 121.9 | 2.29× faster |
| array split | 3 elements | 3,437.5 | 1,498.0 | 2.29× faster |
| minimum | 3 elements | 271.3 | 118.0 | 2.30× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| logical not | 3 elements | 243.8 | 105.9 | 2.30× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,060.0 | 460.0 | 2.30× faster |
| sin | 3 elements | 252.4 | 109.4 | 2.31× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| copy | 3 elements | 345.0 | 149.5 | 2.31× faster |
| integer operator.less equal | 3 elements, int64 | 284.5 | 123.0 | 2.31× faster |
| tan | 3 elements | 249.7 | 107.9 | 2.31× faster |
| integer operator.power | 3 elements, int64 | 281.9 | 121.7 | 2.32× faster |
| cos | 3 elements | 248.5 | 107.2 | 2.32× faster |
| integer operator.equal | 3 elements, int64 | 287.6 | 123.8 | 2.32× faster |
| integer operator.less | 3 elements, int64 | 286.6 | 123.3 | 2.32× faster |
| Output reuse: vecdot | 8 × 3, float64 | 640.0 | 275.0 | 2.33× faster |
| integer operator.greater | 3 elements, int64 | 287.2 | 123.4 | 2.33× faster |
| integer negative | 3 elements, int64 | 244.0 | 104.8 | 2.33× faster |
| integer operator.not equal | 3 elements, int64 | 288.5 | 123.7 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,350.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,350.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 700.0 | 300.0 | 2.33× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 2,100.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 300.0 | 2.33× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 2,100.0 | 2.33× faster |
| Output reuse: divide | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| integer operator.bitwise or | 3 elements, int64 | 290.4 | 124.4 | 2.33× faster |
| sign | 3 elements | 249.2 | 106.5 | 2.34× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 4,900.0 | 2.35× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,150.0 | 2.35× faster |
| isclose | 1,024 elements | 10,830.0 | 4,600.0 | 2.35× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,800.0 | 6,700.0 | 2.36× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,800.0 | 6,700.0 | 2.36× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 590.0 | 250.0 | 2.36× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,700.0 | 2.36× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,040.0 | 440.0 | 2.36× faster |
| transpose | 1 × 3 | 288.5 | 122.0 | 2.36× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 5,200.0 | 2.37× faster |
| Arguments: interp period | 512 elements | 11,165.0 | 4,720.0 | 2.37× faster |
| integer operator.greater equal | 3 elements, int64 | 292.4 | 123.5 | 2.37× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,500.0 | 1,900.0 | 2.37× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,500.0 | 5,270.0 | 2.37× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 5,100.0 | 2.37× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 950.0 | 400.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 950.0 | 400.0 | 2.38× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 799.9 | 2.38× faster |
| invert | 3 elements | 247.4 | 104.1 | 2.38× faster |
| integer abs | 3 elements, int64 | 244.1 | 102.7 | 2.38× faster |
| bitwise invert | 3 elements | 247.5 | 103.8 | 2.38× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,300.0 | 2.38× faster |
| bitwise not | 3 elements | 247.7 | 103.8 | 2.39× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,750.0 | 6,600.0 | 2.39× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,750.0 | 6,600.0 | 2.39× faster |
| positive | 3 elements | 245.8 | 102.9 | 2.39× faster |
| transpose | 16 × 64 | 290.0 | 121.0 | 2.40× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 250.0 | 2.40× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,080.0 | 450.0 | 2.40× faster |
| Output reuse: hypot | 8 × 3, float64 | 480.0 | 200.0 | 2.40× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 650.0 | 270.0 | 2.41× faster |
| Arguments: tobytes order | 8 × 3, float64 | 265.0 | 110.0 | 2.41× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,350.0 | 560.0 | 2.41× faster |
| Output reuse: add | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| integer positive | 3 elements, int64 | 249.4 | 103.1 | 2.42× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,500.0 | 6,400.0 | 2.42× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,300.0 | 2.42× faster |
| linspace: retstep=True | 512 samples | 3,200.0 | 1,320.0 | 2.42× faster |
| Array method: all | 1,024 elements | 1,166.6 | 480.2 | 2.43× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 313.5 | 129.0 | 2.43× faster |
| Output reuse: sum | 512 × 3, float64 | 4,060.0 | 1,670.0 | 2.43× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,500.0 | 6,350.0 | 2.44× faster |
| Output reuse: subtract | 8 × 3, float64 | 415.0 | 170.0 | 2.44× faster |
| integer minimum | 3 elements, int64 | 267.0 | 109.2 | 2.45× faster |
| column stack | 1,024 elements | 2,239.0 | 914.0 | 2.45× faster |
| arcsin | 1,024 elements | 4,235.0 | 1,728.0 | 2.45× faster |
| integer absolute | 3 elements, int64 | 249.3 | 101.7 | 2.45× faster |
| Arguments: index range | 512 × 3, float64 | 17,140.0 | 6,990.0 | 2.45× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,180.0 | 2,520.0 | 2.45× faster |
| integer operator.multiply | 3 elements, int64 | 280.8 | 114.5 | 2.45× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,500.0 | 2,650.0 | 2.45× faster |
| indices | 32 × 32 | 2,455.5 | 999.5 | 2.46× faster |
| split | 3 elements | 3,838.5 | 1,561.0 | 2.46× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,500.0 | 6,300.0 | 2.46× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,500.0 | 6,300.0 | 2.46× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| Output reuse: round | 8 × 3, float64 | 640.0 | 260.0 | 2.46× faster |
| integer operator.add | 3 elements, int64 | 286.8 | 116.5 | 2.46× faster |
| Output reuse: multiply | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Output reuse: fmax | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,100.0 | 6,500.0 | 2.48× faster |
| unravel index | 3 elements | 529.5 | 212.5 | 2.49× faster |
| count nonzero | 3 elements | 233.0 | 93.5 | 2.49× faster |
| frombuffer.offset | 1,024 elements | 331.5 | 133.0 | 2.49× faster |
| arccos | 1,024 elements | 4,564.1 | 1,828.9 | 2.50× faster |
| integer maximum | 3 elements, int64 | 270.6 | 108.3 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 499.9 | 200.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,750.0 | 1,500.0 | 2.50× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 16,000.0 | 6,400.0 | 2.50× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,000.0 | 3,600.0 | 2.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 300.0 | 2.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,800.0 | 6,300.0 | 2.51× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,800.0 | 6,300.0 | 2.51× faster |
| where | 1,024 elements | 1,135.6 | 452.1 | 2.51× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,300.0 | 3,700.0 | 2.51× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 16,100.0 | 6,400.0 | 2.52× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,335.0 | 925.0 | 2.52× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,500.0 | 2,970.0 | 2.53× faster |
| linspace: dtype=bool | 512 samples | 3,890.0 | 1,540.0 | 2.53× faster |
| remainder | 1,024 elements | 7,542.5 | 2,985.7 | 2.53× faster |
| mod | 1,024 elements | 7,505.7 | 2,964.8 | 2.53× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| bool | scalar 3 | 196.5 | 77.5 | 2.54× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 420.0 | 165.0 | 2.55× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,800.0 | 6,200.0 | 2.55× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,800.0 | 6,200.0 | 2.55× faster |
| take | 1,024 elements | 2,477.5 | 972.0 | 2.55× faster |
| integer operator.subtract | 3 elements, int64 | 294.1 | 115.3 | 2.55× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,350.0 | 6,400.0 | 2.55× faster |
| integer operator.positive | 1,024 elements, int64 | 458.0 | 179.0 | 2.56× faster |
| Output reuse: remainder | 8 × 3, float64 | 640.0 | 250.0 | 2.56× faster |
| abs | 3 elements | 248.8 | 97.1 | 2.56× faster |
| absolute | 3 elements | 248.8 | 97.1 | 2.56× faster |
| bool | scalar 1,024 | 197.5 | 77.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 350.0 | 2.57× faster |
| frombuffer.offset | 3 elements | 339.5 | 132.0 | 2.57× faster |
| 3D vector absolute value | pre-existing rows | 249.3 | 96.8 | 2.58× faster |
| 2D vector absolute value | pre-existing rows | 249.0 | 96.6 | 2.58× faster |
| sqrt | 3 elements | 244.6 | 94.8 | 2.58× faster |
| fliplr | 3 elements | 276.0 | 106.0 | 2.60× faster |
| linspace: dtype=int64 | 512 samples | 4,220.0 | 1,620.0 | 2.60× faster |
| Output reuse: sin | 512 × 3, float64 | 4,530.0 | 1,735.0 | 2.61× faster |
| logical xor | 1,024 elements | 927.4 | 354.8 | 2.61× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 650.0 | 2.62× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| fliplr | 1,024 elements | 275.0 | 105.0 | 2.62× faster |
| logical or | 1,024 elements | 1,027.4 | 391.6 | 2.62× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,050.0 | 400.0 | 2.62× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| Output reuse: maximum | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| negative | 3 elements | 250.2 | 94.7 | 2.64× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,880.0 | 710.0 | 2.65× faster |
| Array protocol: iter | 1,024 int64 elements | 19,527.0 | 7,357.7 | 2.65× faster |
| Output reuse: fmin | 8 × 3, float64 | 425.0 | 160.0 | 2.66× faster |
| allclose | 1,024 elements | 12,020.0 | 4,520.5 | 2.66× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,350.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,650.0 | 990.0 | 2.68× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,160.0 | 2,670.0 | 2.68× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,921.0 | 7,423.0 | 2.68× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,050.0 | 5,600.0 | 2.69× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 561.2 | 208.7 | 2.69× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 5,500.0 | 2.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| nonzero | 3 elements | 416.5 | 154.5 | 2.70× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,000.0 | 370.0 | 2.70× faster |
| sinh | 1,024 elements | 4,930.0 | 1,822.5 | 2.71× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 4,100.0 | 2.71× faster |
| Array method: min | 3 elements | 404.0 | 149.2 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 699.9 | 2.71× faster |
| Arguments: tobytes order | 512 × 3, float64 | 965.0 | 355.0 | 2.72× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,500.0 | 2.72× faster |
| reshape | 1,024 elements | 457.0 | 168.0 | 2.72× faster |
| Array method: max | 3 elements | 407.4 | 149.7 | 2.72× faster |
| integer divide | 1,024 elements, int64 | 1,710.9 | 628.6 | 2.72× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,330.0 | 4,530.0 | 2.72× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,200.0 | 4,100.0 | 2.73× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,300.0 | 2.74× faster |
| integer true divide | 1,024 elements, int64 | 1,723.2 | 628.4 | 2.74× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,500.0 | 2.76× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,350.0 | 2,300.0 | 2.76× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D vector addition | indexed row, tuple as left operand | 566.1 | 204.4 | 2.77× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,450.0 | 2.78× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,500.0 | 900.0 | 2.78× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,370.0 | 4,090.0 | 2.78× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 2,300.0 | 2.78× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,300.0 | 2.78× faster |
| matmul | 1,024 elements | 924.0 | 331.8 | 2.78× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,300.0 | 2.79× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,850.0 | 2,450.0 | 2.80× faster |
| Output reuse: minimum | 8 × 3, float64 | 420.0 | 150.0 | 2.80× faster |
| divmod | 3 elements | 598.3 | 212.9 | 2.81× faster |
| where(condition): 2d | 512 × 2 | 4,245.0 | 1,510.0 | 2.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,700.0 | 2.82× faster |
| diag | 32 elements | 1,005.0 | 355.5 | 2.83× faster |
| Arguments: reshape copy | 512 × 3, float64 | 990.0 | 350.0 | 2.83× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,250.0 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 850.0 | 300.0 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 850.0 | 300.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 850.0 | 300.0 | 2.83× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,727.3 | 609.0 | 2.84× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,800.0 | 3,800.0 | 2.84× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,505.0 | 4,750.0 | 2.84× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,250.0 | 5,000.0 | 2.85× faster |
| unravel index | 1,024 elements | 1,976.5 | 693.5 | 2.85× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 257.0 | 90.0 | 2.86× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 4,900.0 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,000.0 | 350.0 | 2.86× faster |
| array equiv | 1,024 elements | 1,505.5 | 526.0 | 2.86× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,550.0 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,300.0 | 2,200.0 | 2.86× faster |
| Array method: prod | 3 elements | 478.0 | 166.5 | 2.87× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,100.0 | 2.87× faster |
| Output reuse: var | 512 × 3, float64 | 13,315.0 | 4,630.0 | 2.88× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,050.0 | 2,100.0 | 2.88× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,900.0 | 1,700.0 | 2.88× faster |
| empty like | 1,024 elements | 345.5 | 119.5 | 2.89× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 1,450.0 | 2.90× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,490.0 | 1,550.0 | 2.90× faster |
| integer operator.positive | 3 elements, int64 | 275.0 | 94.8 | 2.90× faster |
| log2 | 1,024 elements | 3,134.5 | 1,080.0 | 2.90× faster |
| integer operator.negative | 3 elements, int64 | 275.8 | 95.0 | 2.90× faster |
| 2D vector unary plus | pre-existing rows | 274.7 | 94.5 | 2.91× faster |
| squared distance | 1,024 elements | 1,387.8 | 477.3 | 2.91× faster |
| array equiv | 3 elements | 1,111.0 | 382.0 | 2.91× faster |
| array equal | 1,024 elements | 1,339.5 | 460.5 | 2.91× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,200.0 | 2.91× faster |
| Arguments: index range | 8 × 3, float64 | 1,280.0 | 440.0 | 2.91× faster |
| Array method: sum | 1,024 elements | 605.2 | 208.0 | 2.91× faster |
| Output reuse: log | 512 × 3, float64 | 4,520.0 | 1,550.0 | 2.92× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 600.0 | 2.92× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 3,700.0 | 2.92× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 2,500.0 | 2.92× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 600.0 | 205.0 | 2.93× faster |
| 3D vector unary plus | pre-existing rows | 276.9 | 94.6 | 2.93× faster |
| log | 1,024 elements | 3,163.5 | 1,080.5 | 2.93× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,250.0 | 2.93× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 440.0 | 150.0 | 2.93× faster |
| integer operator.absolute | 3 elements, int64 | 277.5 | 94.4 | 2.94× faster |
| linspace: endpoint=False | 512 samples | 2,970.0 | 1,010.0 | 2.94× faster |
| vstack | 1,024 elements | 1,872.0 | 635.0 | 2.95× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,070.0 | 2,390.0 | 2.96× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,700.0 | 1,250.0 | 2.96× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,577.5 | 3,906.5 | 2.96× faster |
| Output reuse: copysign | 8 × 3, float64 | 415.0 | 140.0 | 2.96× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,300.0 | 1,450.0 | 2.97× faster |
| int64 | scalar 3 | 222.5 | 75.0 | 2.97× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 950.0 | 320.0 | 2.97× faster |
| log1p | 1,024 elements | 4,870.0 | 1,637.5 | 2.97× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,700.0 | 570.0 | 2.98× faster |
| eye | 32 × 32 | 1,036.5 | 347.5 | 2.98× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 580.2 | 194.5 | 2.98× faster |
| intp | scalar 3 | 224.5 | 75.0 | 2.99× faster |
| variable-count repeat | 8 elements, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,200.0 | 400.0 | 3.00× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,000.0 | 3,000.0 | 3.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| in-place bitwise and | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place bitwise or | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place left shift | 3 elements | 600.0 | 200.0 | 3.00× faster |
| Output reuse: not equal | 8 × 3, float64 | 420.0 | 140.0 | 3.00× faster |
| in-place bitwise xor | 3 elements | 600.0 | 199.9 | 3.00× faster |
| in-place right shift | 3 elements | 600.0 | 199.9 | 3.00× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,530.0 | 4,500.0 | 3.01× faster |
| outer | 1,024 elements | 7,434.0 | 2,471.5 | 3.01× faster |
| Arguments: var correction | 512 × 3, float64 | 13,480.0 | 4,480.0 | 3.01× faster |
| integer operator.invert | 3 elements, int64 | 284.4 | 94.4 | 3.01× faster |
| int64 | scalar 1,024 | 223.5 | 74.0 | 3.02× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,250.0 | 2,400.0 | 3.02× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,050.0 | 1,340.0 | 3.02× faster |
| 2D vector addition | indexed row, tuple as right operand | 557.8 | 184.4 | 3.02× faster |
| diag | 3 elements | 782.0 | 258.5 | 3.03× faster |
| arctan2 | 1,024 elements | 8,681.9 | 2,862.4 | 3.03× faster |
| intp | scalar 1,024 | 227.5 | 75.0 | 3.03× faster |
| array equal | 3 elements | 968.0 | 319.0 | 3.03× faster |
| column stack | 3 elements | 1,307.0 | 430.5 | 3.04× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,125.0 | 370.0 | 3.04× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 582.1 | 191.2 | 3.04× faster |
| Output reuse: clip | 8 × 3, float64 | 1,310.0 | 430.0 | 3.05× faster |
| sort | 3 elements, non-monotonic | 600.5 | 197.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 2,000.0 | 3.05× faster |
| clip | 1,024 elements | 1,982.0 | 648.8 | 3.05× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 577.7 | 189.1 | 3.05× faster |
| Output reuse: equal | 8 × 3, float64 | 430.0 | 140.0 | 3.07× faster |
| Output reuse: less | 8 × 3, float64 | 430.0 | 140.0 | 3.07× faster |
| Output reuse: less equal | 8 × 3, float64 | 430.0 | 140.0 | 3.07× faster |
| Output reuse: greater | 8 × 3, float64 | 430.0 | 140.0 | 3.07× faster |
| Output reuse: greater equal | 8 × 3, float64 | 430.0 | 140.0 | 3.07× faster |
| Array method: astype | 1,024 elements | 654.1 | 212.4 | 3.08× faster |
| 3D vector addition | indexed row, tuple as left operand | 590.4 | 191.7 | 3.08× faster |
| Output reuse: std | 512 × 3, float64 | 13,870.0 | 4,500.0 | 3.08× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 805.0 | 260.0 | 3.10× faster |
| Arguments: index tuple | 512 × 3, float64 | 960.0 | 310.0 | 3.10× faster |
| Array method: any | 3 elements | 764.0 | 246.5 | 3.10× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,645.0 | 530.0 | 3.10× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 547.9 | 176.5 | 3.10× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,360.0 | 760.0 | 3.11× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,555.0 | 500.0 | 3.11× faster |
| eye | 2 × 2 | 756.5 | 243.0 | 3.11× faster |
| diff | 1,024 elements | 1,601.0 | 513.5 | 3.12× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 574.3 | 184.1 | 3.12× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,450.0 | 785.0 | 3.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,500.0 | 800.0 | 3.12× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 582.1 | 186.1 | 3.13× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,895.0 | 605.0 | 3.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,500.0 | 3.13× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 586.8 | 187.2 | 3.13× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| Output reuse: positive | 512 × 3, float64 | 800.0 | 255.0 | 3.14× faster |
| random.rand | 1,024 elements | 3,854.0 | 1,225.0 | 3.15× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,920.0 | 610.0 | 3.15× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,300.0 | 2,000.0 | 3.15× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,710.0 | 1,490.0 | 3.16× faster |
| Arguments: take clip | 512 × 3, float64 | 3,700.0 | 1,170.0 | 3.16× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 950.0 | 300.0 | 3.17× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,380.0 | 750.0 | 3.17× faster |
| reshape | 3 elements | 484.5 | 152.5 | 3.18× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,100.0 | 3.18× faster |
| random.rand | 3 elements | 417.0 | 131.0 | 3.18× faster |
| operator.matmul | 1,024 elements | 926.0 | 290.0 | 3.19× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,000.0 | 3.20× faster |
| Arguments: index tuple | 8 × 3, float64 | 960.0 | 300.0 | 3.20× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 499.9 | 3.20× faster |
| determinant | 32 × 32 | 6,494.5 | 2,027.8 | 3.20× faster |
| vstack | 3 elements | 1,376.0 | 428.5 | 3.21× faster |
| matmul | 3 elements | 501.0 | 156.0 | 3.21× faster |
| 3D vector negation | pre-existing rows | 281.5 | 87.6 | 3.21× faster |
| isneginf | 1,024 elements | 1,335.0 | 415.0 | 3.22× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,610.0 | 500.0 | 3.22× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,550.0 | 1,100.0 | 3.23× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 562.7 | 174.2 | 3.23× faster |
| 3D vector addition | indexed row, tuple as right operand | 600.2 | 185.7 | 3.23× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,410.0 | 1,360.0 | 3.24× faster |
| 2D vector negation | pre-existing rows | 281.5 | 86.8 | 3.24× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 650.0 | 200.0 | 3.25× faster |
| Arguments: std correction | 512 × 3, float64 | 14,070.0 | 4,315.0 | 3.26× faster |
| Arguments: reshape copy | 8 × 3, float64 | 750.0 | 230.0 | 3.26× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 584.1 | 178.7 | 3.27× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,180.0 | 4,330.0 | 3.27× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,400.0 | 6,200.0 | 3.29× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,720.0 | 4,470.0 | 3.29× faster |
| trace | 32 × 32 | 768.5 | 233.0 | 3.30× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,950.0 | 1,500.0 | 3.30× faster |
| Array protocol: iter | 3 int64 elements | 403.4 | 121.9 | 3.31× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,455.0 | 740.0 | 3.32× faster |
| Arguments: searchsorted right | 8 elements | 665.0 | 200.0 | 3.33× faster |
| linalg.det | 32 × 32 | 6,528.7 | 1,960.6 | 3.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 6,000.0 | 3.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,350.0 | 1,900.0 | 3.34× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,310.0 | 390.0 | 3.36× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,920.0 | 570.0 | 3.37× faster |
| cumprod | 1,024 elements | 4,308.1 | 1,271.9 | 3.39× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 999.9 | 3.40× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 2,700.0 | 3.41× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 2,700.0 | 3.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| count nonzero | 1,024 elements | 597.0 | 174.5 | 3.42× faster |
| random.uniform | 1,024 elements | 4,709.5 | 1,370.5 | 3.44× faster |
| 2D vector subtraction | existing row, tuple as right operand | 469.9 | 136.7 | 3.44× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 800.0 | 3.44× faster |
| broadcast arrays | 1,024 elements | 860.0 | 250.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,550.0 | 450.0 | 3.44× faster |
| diff | 3 elements | 1,333.5 | 387.0 | 3.45× faster |
| positive | 1,024 elements | 646.5 | 187.5 | 3.45× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,690.0 | 490.0 | 3.45× faster |
| broadcast arrays | 3 elements | 862.5 | 250.0 | 3.45× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,905.0 | 4,320.0 | 3.45× faster |
| trace | 1 × 3 | 752.0 | 217.5 | 3.46× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 467.3 | 135.1 | 3.46× faster |
| 2D vector subtraction | existing row, tuple as left operand | 468.7 | 135.5 | 3.46× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,765.0 | 510.0 | 3.46× faster |
| Output reuse: stack | 8 × 3, float64 | 1,630.0 | 470.0 | 3.47× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,900.0 | 1,700.0 | 3.47× faster |
| Output reuse: mean | 512 × 3, float64 | 5,320.0 | 1,530.0 | 3.48× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,660.0 | 1,340.0 | 3.48× faster |
| 2D vector addition | existing row, tuple as right operand | 470.6 | 135.1 | 3.48× faster |
| dot | 1,024 elements | 846.7 | 242.9 | 3.49× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,950.0 | 1,700.0 | 3.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise xor | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| inner | 1,024 elements | 975.5 | 278.5 | 3.50× faster |
| 2D vector addition | existing row, tuple as left operand | 474.9 | 135.4 | 3.51× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,790.0 | 510.0 | 3.51× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 453.4 | 129.1 | 3.51× faster |
| Arguments: unique equal nan | 512 elements | 7,995.0 | 2,275.0 | 3.51× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 477.3 | 135.3 | 3.53× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 850.0 | 3.53× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,600.0 | 3,000.0 | 3.53× faster |
| meshgrid | two 32-element vectors | 7,245.0 | 2,050.0 | 3.53× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,000.0 | 1,130.0 | 3.54× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 462.1 | 130.3 | 3.55× faster |
| sin | 1,024 elements | 4,124.0 | 1,162.3 | 3.55× faster |
| 3D vector subtraction | existing row, tuple as left operand | 487.4 | 137.2 | 3.55× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 450.0 | 3.56× faster |
| Output reuse: argmax | 8 × 3, float64 | 640.0 | 180.0 | 3.56× faster |
| 3D vector subtraction | existing row, tuple as right operand | 494.6 | 138.7 | 3.57× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,700.0 | 3,000.0 | 3.57× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,135.0 | 2,000.0 | 3.57× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 662.8 | 184.8 | 3.59× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,950.0 | 1,100.0 | 3.59× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 2,700.0 | 3.59× faster |
| rollaxis | 1 × 3 | 533.5 | 148.5 | 3.59× faster |
| Output reuse: prod | 512 × 3, float64 | 3,850.0 | 1,070.0 | 3.60× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,700.0 | 750.0 | 3.60× faster |
| moveaxis | 1 × 3 | 1,715.5 | 476.5 | 3.60× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,260.0 | 1,180.0 | 3.61× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 495.5 | 137.2 | 3.61× faster |
| distance | 1,024 elements | 1,860.4 | 514.6 | 3.62× faster |
| Arguments: astype dtype | 512 × 3, float64 | 905.0 | 250.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| integer true divide | 3 elements, int64 | 583.5 | 160.8 | 3.63× faster |
| integer divide | 3 elements, int64 | 575.8 | 158.4 | 3.64× faster |
| rollaxis | 16 × 64 | 538.0 | 148.0 | 3.64× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 498.2 | 136.5 | 3.65× faster |
| identity | 32 × 32 | 1,378.0 | 377.5 | 3.65× faster |
| integer operator.matmul | 3 elements, int64 | 498.1 | 136.4 | 3.65× faster |
| ravel multi index | 3 elements | 650.5 | 178.0 | 3.65× faster |
| moveaxis | 16 × 64 | 1,745.0 | 477.0 | 3.66× faster |
| stack | 1,024 elements | 1,959.9 | 535.0 | 3.66× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 460.9 | 125.7 | 3.67× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,810.0 | 2,670.0 | 3.67× faster |
| 3D vector addition | existing row, tuple as right operand | 500.9 | 136.3 | 3.67× faster |
| arcsinh | 1,024 elements | 6,725.5 | 1,826.5 | 3.68× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 488.2 | 132.0 | 3.70× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,000.0 | 2,700.0 | 3.70× faster |
| 3D vector addition | existing row, tuple as left operand | 507.7 | 136.9 | 3.71× faster |
| Output reuse: take | 512 × 3, float64 | 3,490.0 | 940.0 | 3.71× faster |
| cross | 1,024 × 3 | 16,897.0 | 4,519.7 | 3.74× faster |
| all | 1,024 elements | 1,630.5 | 435.2 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| argmin | 3 elements | 694.5 | 185.0 | 3.75× faster |
| take | 3 elements | 652.5 | 173.5 | 3.76× faster |
| Output reuse: argmin | 8 × 3, float64 | 640.0 | 170.0 | 3.76× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,660.0 | 440.0 | 3.77× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,140.0 | 300.0 | 3.80× faster |
| rad2deg | 1,024 elements | 1,210.7 | 317.7 | 3.81× faster |
| where | 3 elements | 522.5 | 137.1 | 3.81× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,690.0 | 1,230.0 | 3.81× faster |
| Arguments: full like shape | 8 × 3, float64 | 880.0 | 230.0 | 3.83× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,570.0 | 410.0 | 3.83× faster |
| vecdot | 3 elements | 479.0 | 125.0 | 3.83× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,150.0 | 300.0 | 3.83× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,610.0 | 1,460.0 | 3.84× faster |
| squared length | 1,024 elements | 886.2 | 230.5 | 3.84× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,465.0 | 1,680.0 | 3.85× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 491.9 | 127.7 | 3.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| argmax | 1,024 elements | 1,207.0 | 312.5 | 3.86× faster |
| flatnonzero | 3 elements | 801.5 | 207.5 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| Array protocol: repr | 1,024 int64 elements | 15,924.0 | 4,103.9 | 3.88× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,320.0 | 340.0 | 3.88× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,880.0 | 480.0 | 3.92× faster |
| degrees | 1,024 elements | 1,322.1 | 335.4 | 3.94× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,680.0 | 425.0 | 3.95× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 870.0 | 220.0 | 3.95× faster |
| identity | 2 × 2 | 1,077.5 | 270.5 | 3.98× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 350.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| in-place bitwise and | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place bitwise or | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,890.0 | 470.0 | 4.02× faster |
| unique: return index | 512 elements | 13,240.0 | 3,290.0 | 4.02× faster |
| Arguments: ones like shape | 8 × 3, float64 | 890.0 | 220.0 | 4.05× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,040.0 | 750.0 | 4.05× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,250.0 | 800.0 | 4.06× faster |
| isposinf | 1,024 elements | 1,676.0 | 412.0 | 4.07× faster |
| stack | 3 elements | 1,387.3 | 341.0 | 4.07× faster |
| sin out | 512 elements | 2,730.0 | 670.0 | 4.07× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,430.0 | 1,330.0 | 4.08× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,210.0 | 540.0 | 4.09× faster |
| searchsorted | 3 elements | 605.5 | 147.0 | 4.12× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,650.0 | 400.0 | 4.12× faster |
| interp.unordered | 1,024 elements | 44,165.0 | 10,701.0 | 4.13× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,405.0 | 340.0 | 4.13× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,450.0 | 350.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 830.0 | 200.0 | 4.15× faster |
| full like | 3 elements | 682.5 | 164.0 | 4.16× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,750.0 | 1,140.0 | 4.17× faster |
| broadcast shapes | 1,024 elements | 855.5 | 205.0 | 4.17× faster |
| around | 1,024 elements | 887.5 | 212.5 | 4.18× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 585.0 | 140.0 | 4.18× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,800.0 | 3,300.0 | 4.18× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| broadcast shapes | 3 elements | 864.0 | 205.5 | 4.20× faster |
| operator.matmul | 3 elements | 499.0 | 118.5 | 4.21× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,650.0 | 390.0 | 4.23× faster |
| integer operator.true divide | 3 elements, int64 | 592.8 | 140.1 | 4.23× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,630.0 | 1,330.0 | 4.23× faster |
| cumsum | 1,024 elements | 4,287.0 | 1,011.0 | 4.24× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,700.0 | 400.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 850.0 | 200.0 | 4.25× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,190.0 | 280.0 | 4.25× faster |
| broadcast to | 3 elements | 1,548.0 | 364.0 | 4.25× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,300.0 | 540.0 | 4.26× faster |
| broadcast to | 1,024 elements | 1,559.0 | 364.5 | 4.28× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,840.0 | 430.0 | 4.28× faster |
| full | 3 elements | 535.5 | 125.0 | 4.28× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 650.0 | 4.31× faster |
| interp.unordered | 3 elements | 695.5 | 161.0 | 4.32× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 600.0 | 4.33× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,220.0 | 510.0 | 4.35× faster |
| log10 | 1,024 elements | 4,716.0 | 1,079.5 | 4.37× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,550.0 | 3,100.0 | 4.37× faster |
| ptp | 1,024 elements | 1,687.5 | 386.0 | 4.37× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 500.0 | 4.40× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,850.0 | 420.0 | 4.40× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,830.0 | 1,550.0 | 4.41× faster |
| repeat | 3 elements | 617.5 | 139.5 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,550.0 | 350.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,550.0 | 350.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| Array method: mean | 1,024 elements | 1,624.5 | 365.5 | 4.44× faster |
| ix  | 1,024 elements | 1,525.4 | 340.8 | 4.48× faster |
| round | 1,024 elements | 826.3 | 183.8 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,150.0 | 700.0 | 4.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,250.0 | 500.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 900.0 | 200.0 | 4.50× faster |
| Array method: sum | 3 elements | 406.9 | 90.3 | 4.51× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,255.0 | 6,915.0 | 4.52× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,450.0 | 760.0 | 4.54× faster |
| Array method: all | 3 elements | 680.1 | 149.5 | 4.55× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 700.0 | 4.57× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,520.0 | 330.0 | 4.61× faster |
| Array protocol: contains | 1,024 int64 elements | 1,202.8 | 261.0 | 4.61× faster |
| ix  | 3 elements | 1,522.8 | 329.9 | 4.62× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,545.0 | 6,820.0 | 4.63× faster |
| expand dims | 1,024 elements | 1,067.0 | 230.5 | 4.63× faster |
| expand dims | 3 elements | 1,071.5 | 230.5 | 4.65× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 700.0 | 150.0 | 4.67× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,500.0 | 750.0 | 4.67× faster |
| interp | 3 elements | 707.0 | 151.5 | 4.67× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,335.0 | 500.0 | 4.67× faster |
| nansum | 1,024 elements, finite/NaN | 4,456.5 | 954.0 | 4.67× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,570.0 | 550.0 | 4.67× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,570.0 | 550.0 | 4.67× faster |
| interp | 1,024 elements | 14,786.5 | 3,158.0 | 4.68× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,550.0 | 330.0 | 4.70× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,835.0 | 5,925.0 | 4.70× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| ravel multi index | 1,024 elements | 3,706.0 | 775.5 | 4.78× faster |
| hstack | 1,024 elements | 1,545.7 | 322.4 | 4.79× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,930.0 | 2,070.0 | 4.80× faster |
| argmax | 3 elements | 678.5 | 141.0 | 4.81× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,450.0 | 300.0 | 4.83× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,520.0 | 5,900.0 | 4.83× faster |
| fabs | 1,024 elements | 1,557.5 | 322.0 | 4.84× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,600.0 | 330.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 350.0 | 4.86× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,940.0 | 2,045.0 | 4.86× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,515.0 | 310.0 | 4.89× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,350.0 | 480.0 | 4.90× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,500.0 | 710.0 | 4.93× faster |
| std | 1,024 elements | 6,111.0 | 1,238.5 | 4.93× faster |
| inner | 3 elements | 535.5 | 108.5 | 4.94× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,450.0 | 1,100.0 | 4.95× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 2,800.0 | 5.00× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 2,800.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 400.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,000.0 | 200.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 499.9 | 5.00× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,290.0 | 5,030.0 | 5.03× faster |
| Array method: any | 1,024 elements | 1,248.0 | 248.0 | 5.03× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,345.0 | 5,030.0 | 5.04× faster |
| 2D vector cross product | pre-existing rows | 356.8 | 70.8 | 5.04× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,030.0 | 600.0 | 5.05× faster |
| sum | 1,024 elements | 1,101.7 | 217.9 | 5.06× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,850.0 | 2,700.0 | 5.13× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 2,800.0 | 5.14× faster |
| meshgrid | two 3-element vectors | 6,557.5 | 1,274.5 | 5.15× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,700.0 | 5.15× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,700.0 | 5.15× faster |
| amin | 1,024 elements | 1,001.9 | 194.6 | 5.15× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,700.0 | 330.0 | 5.15× faster |
| amax | 1,024 elements | 1,040.8 | 202.0 | 5.15× faster |
| deg2rad | 1,024 elements | 1,215.6 | 235.4 | 5.16× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,875.0 | 5,000.0 | 5.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,800.0 | 5.18× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,800.0 | 5.18× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,800.0 | 5.18× faster |
| Output reuse: amax | 8 × 3, float64 | 1,300.0 | 250.0 | 5.20× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,950.0 | 4,985.0 | 5.21× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,650.0 | 700.0 | 5.21× faster |
| around | 3 elements | 704.5 | 135.0 | 5.22× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,700.0 | 2,800.0 | 5.25× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,675.0 | 5,060.0 | 5.27× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,850.0 | 350.0 | 5.29× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,000.0 | 5.30× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,970.0 | 560.0 | 5.30× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,400.0 | 2,700.0 | 5.33× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 2,700.0 | 5.33× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,930.0 | 5,035.0 | 5.35× faster |
| nonzero | 1,024 elements | 2,981.0 | 557.0 | 5.35× faster |
| array | 1,024 elements | 21,365.5 | 3,969.8 | 5.38× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,120.0 | 5,020.0 | 5.40× faster |
| Array method: mean | 3 elements | 1,416.0 | 261.5 | 5.41× faster |
| argsort | 3 elements, non-monotonic | 820.5 | 151.5 | 5.42× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,190.0 | 5,000.0 | 5.44× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,450.0 | 1,000.0 | 5.45× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 1,100.0 | 5.45× faster |
| Output reuse: logical and | 8 × 3, float64 | 985.0 | 180.0 | 5.47× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,520.0 | 460.0 | 5.48× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,650.0 | 300.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,650.0 | 300.0 | 5.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,650.0 | 300.0 | 5.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| Output reuse: amin | 8 × 3, float64 | 1,320.0 | 240.0 | 5.50× faster |
| Output reuse: radians | 512 × 3, float64 | 1,650.0 | 300.0 | 5.50× faster |
| zeros like | 1,024 elements | 939.6 | 170.4 | 5.51× faster |
| flatnonzero | 1,024 elements | 3,376.0 | 606.5 | 5.57× faster |
| zeros like: dtype=int | 512 elements | 950.0 | 170.0 | 5.59× faster |
| zeros like: dtype=float | 512 elements | 950.0 | 170.0 | 5.59× faster |
| radians | 1,024 elements | 1,211.4 | 216.2 | 5.60× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,250.0 | 400.0 | 5.62× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,250.0 | 400.0 | 5.62× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,985.0 | 1,060.0 | 5.65× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,650.0 | 1,000.0 | 5.65× faster |
| argwhere | 1,024 elements | 4,018.3 | 711.2 | 5.65× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,670.0 | 470.0 | 5.68× faster |
| dot | 3 elements | 416.7 | 73.0 | 5.71× faster |
| 3D vector dot product | pre-existing rows | 415.4 | 72.7 | 5.71× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,300.0 | 400.0 | 5.75× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 400.0 | 5.75× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 900.0 | 5.78× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,370.0 | 410.0 | 5.78× faster |
| zeros like: dtype=int | 8 elements | 810.0 | 140.0 | 5.79× faster |
| zeros like: dtype=bool | 8 elements | 810.0 | 140.0 | 5.79× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 600.0 | 5.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 600.0 | 5.83× faster |
| 2D vector dot product | pre-existing rows | 418.5 | 71.6 | 5.84× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 900.0 | 5.89× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,360.0 | 400.0 | 5.90× faster |
| argmin | 1,024 elements | 1,213.5 | 204.0 | 5.95× faster |
| round | 3 elements | 631.1 | 105.7 | 5.97× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 850.0 | 6.00× faster |
| zeros like: dtype=float | 8 elements | 810.0 | 135.0 | 6.00× faster |
| in-place mod | 3 elements | 600.0 | 100.0 | 6.00× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,675.0 | 445.0 | 6.01× faster |
| Output reuse: logical xor | 8 × 3, float64 | 965.0 | 160.0 | 6.03× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,460.0 | 570.0 | 6.07× faster |
| searchsorted | 1,024 elements | 9,709.0 | 1,589.5 | 6.11× faster |
| Output reuse: logical or | 8 × 3, float64 | 980.0 | 160.0 | 6.13× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,110.0 | 180.0 | 6.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 499.9 | 6.20× faster |
| zeros like: dtype=bool | 512 elements | 870.0 | 140.0 | 6.21× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,610.0 | 3,460.0 | 6.25× faster |
| Output reuse: sum | 8 × 3, float64 | 1,190.0 | 190.0 | 6.26× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,150.0 | 500.0 | 6.30× faster |
| Arguments: interp period | 8 elements | 6,155.0 | 970.0 | 6.35× faster |
| Output reuse: prod | 8 × 3, float64 | 1,145.0 | 180.0 | 6.36× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 250.0 | 6.40× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 250.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 250.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| ones like | 3 elements | 816.0 | 127.5 | 6.40× faster |
| unique: return index | 8 elements | 2,915.0 | 455.0 | 6.41× faster |
| random.randint | 1,024 elements | 8,281.5 | 1,289.0 | 6.42× faster |
| outer | 3 elements | 1,211.0 | 186.5 | 6.49× faster |
| Arguments: unique options | 512 elements | 21,530.0 | 3,300.0 | 6.52× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,110.0 | 170.0 | 6.53× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,840.0 | 280.0 | 6.57× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| diagflat | 32 elements | 2,715.5 | 408.5 | 6.65× faster |
| cumsum | 3 elements | 908.5 | 135.5 | 6.70× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,700.0 | 400.0 | 6.75× faster |
| ones | 3 elements | 589.0 | 86.7 | 6.79× faster |
| mean | 1,024 elements | 1,883.0 | 277.0 | 6.80× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,860.0 | 420.0 | 6.81× faster |
| ptp | 3 elements | 1,458.0 | 212.5 | 6.86× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,595.0 | 230.0 | 6.93× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| Output reuse: isneginf | 8 × 3, float64 | 910.0 | 130.0 | 7.00× faster |
| prod | 3 elements | 923.0 | 131.5 | 7.02× faster |
| tile | 1,024 elements | 2,270.0 | 320.0 | 7.09× faster |
| any | 3 elements | 1,191.0 | 167.0 | 7.13× faster |
| random.uniform | 3 elements | 1,213.5 | 169.5 | 7.16× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 14,316.5 | 1,994.0 | 7.18× faster |
| squared length | 3 elements | 449.1 | 62.5 | 7.19× faster |
| 3D vector squared length | pre-existing rows | 449.6 | 62.5 | 7.19× faster |
| linspace: dtype=int64 | 8 samples | 3,395.0 | 470.0 | 7.22× faster |
| hstack | 3 elements | 1,013.9 | 140.0 | 7.24× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,450.0 | 200.0 | 7.25× faster |
| Output reuse: any | 8 × 3, float64 | 1,235.0 | 170.0 | 7.26× faster |
| Output reuse: all | 8 × 3, float64 | 1,240.0 | 170.0 | 7.29× faster |
| clip | 3 elements | 1,231.0 | 167.8 | 7.34× faster |
| 2D vector squared length | pre-existing rows | 449.0 | 61.2 | 7.34× faster |
| isneginf | 3 elements | 935.0 | 126.5 | 7.39× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 500.0 | 7.40× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 700.0 | 7.43× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,680.0 | 360.0 | 7.44× faster |
| interp.periodic | 3 elements | 5,905.5 | 792.0 | 7.46× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,935.0 | 1,715.0 | 7.54× faster |
| zeros like | 3 elements | 737.8 | 97.8 | 7.54× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 700.0 | 7.57× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,730.0 | 360.0 | 7.58× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,150.0 | 1,600.0 | 7.59× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,535.0 | 1,650.0 | 7.60× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,200.0 | 1,600.0 | 7.62× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,615.0 | 1,650.0 | 7.65× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,300.0 | 170.0 | 7.65× faster |
| amin | 3 elements | 932.3 | 120.9 | 7.71× faster |
| diagflat | 3 elements | 2,425.5 | 310.5 | 7.81× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 200.0 | 8.00× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,080.0 | 135.0 | 8.00× faster |
| amax | 3 elements | 889.5 | 109.1 | 8.15× faster |
| linspace: dtype=float64 | 8 samples | 3,020.0 | 370.0 | 8.16× faster |
| cumprod | 3 elements | 852.6 | 104.2 | 8.18× faster |
| indices | 2 × 2 | 1,643.0 | 197.5 | 8.32× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,005.0 | 120.0 | 8.38× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,260.0 | 150.0 | 8.40× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,110.0 | 250.0 | 8.44× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,280.0 | 150.0 | 8.53× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,140.0 | 130.0 | 8.77× faster |
| linspace: dtype=bool | 8 samples | 3,170.0 | 360.0 | 8.81× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,370.0 | 155.0 | 8.84× faster |
| roll | 1,024 elements | 3,976.0 | 448.0 | 8.88× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,790.0 | 200.0 | 8.95× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 400.0 | 9.00× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,800.0 | 200.0 | 9.00× faster |
| sum | 3 elements | 907.9 | 100.6 | 9.02× faster |
| Output reuse: any | 512 × 3, float64 | 4,345.0 | 480.0 | 9.05× faster |
| isposinf | 3 elements | 1,133.5 | 122.0 | 9.29× faster |
| linspace | 1,024 elements | 3,364.3 | 355.4 | 9.47× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 200.0 | 9.50× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 400.0 | 9.50× faster |
| linspace: retstep=True | 8 samples | 2,755.0 | 290.0 | 9.50× faster |
| squared distance | 3 elements | 720.1 | 75.7 | 9.51× faster |
| linspace: endpoint=False | 8 samples | 2,570.0 | 270.0 | 9.52× faster |
| 3D vector squared distance | pre-existing rows | 724.8 | 75.9 | 9.55× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,700.0 | 700.0 | 9.57× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 700.0 | 9.71× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 700.0 | 9.71× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,165.0 | 840.0 | 9.72× faster |
| Output reuse: all | 512 × 3, float64 | 4,650.0 | 475.0 | 9.79× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| any | 1,024 elements | 1,656.0 | 167.5 | 9.89× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,390.0 | 240.0 | 9.96× faster |
| nansum | 3 elements, finite/NaN | 2,309.0 | 231.5 | 9.97× faster |
| 2D vector squared distance | pre-existing rows | 727.2 | 72.5 | 10.03× faster |
| 3D vector distance | pre-existing rows | 1,151.8 | 114.1 | 10.09× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,180.0 | 1,300.0 | 10.14× faster |
| distance | 3 elements | 1,162.4 | 114.4 | 10.16× faster |
| 2D vector distance | pre-existing rows | 1,157.7 | 113.2 | 10.23× faster |
| determinant | 3 × 3 | 1,451.1 | 140.9 | 10.30× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,370.0 | 230.0 | 10.30× faster |
| all | 3 elements | 1,101.0 | 106.3 | 10.36× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,300.0 | 700.0 | 10.43× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,300.0 | 700.0 | 10.43× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,400.0 | 700.0 | 10.57× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,400.0 | 700.0 | 10.57× faster |
| mean | 3 elements | 1,678.0 | 158.5 | 10.59× faster |
| linalg.norm | 3 elements | 838.5 | 78.8 | 10.64× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,830.0 | 170.0 | 10.76× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 250.0 | 10.80× faster |
| random.randint | 3 elements | 2,485.5 | 230.0 | 10.81× faster |
| 2D vector length (norm) | pre-existing rows | 839.8 | 77.1 | 10.89× faster |
| linalg.det | 3 × 3 | 1,488.7 | 136.5 | 10.91× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,895.0 | 170.0 | 11.15× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 550.0 | 11.64× faster |
| 3D vector length (norm) | pre-existing rows | 918.5 | 78.9 | 11.64× faster |
| Output reuse: mean | 8 × 3, float64 | 2,315.0 | 190.0 | 12.18× faster |
| tile | 3 elements | 1,749.0 | 141.0 | 12.40× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,690.0 | 135.0 | 12.52× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,720.0 | 2,120.0 | 12.60× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,700.0 | 2,110.0 | 12.65× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 500.0 | 12.80× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,400.0 | 500.0 | 12.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 500.0 | 12.80× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,165.0 | 2,090.0 | 13.00× faster |
| unique: return counts | 8 elements | 5,020.0 | 385.0 | 13.04× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,190.0 | 2,080.0 | 13.07× faster |
| Output reuse: var | 8 × 3, float64 | 5,500.0 | 420.0 | 13.10× faster |
| roll | 3 elements | 3,599.5 | 274.5 | 13.11× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,575.0 | 640.0 | 13.40× faster |
| argwhere | 3 elements | 1,415.5 | 104.8 | 13.51× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,740.0 | 200.0 | 13.70× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 500.0 | 13.80× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 500.0 | 13.80× faster |
| Output reuse: std | 8 × 3, float64 | 5,800.0 | 420.0 | 13.81× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,950.0 | 500.0 | 13.90× faster |
| nanmax | 3 elements, finite/NaN | 1,699.5 | 122.0 | 13.93× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,050.0 | 500.0 | 14.10× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,650.0 | 400.0 | 14.12× faster |
| nanmin | 3 elements, finite/NaN | 1,726.5 | 122.0 | 14.15× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,560.0 | 180.0 | 14.22× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,700.0 | 400.0 | 14.25× faster |
| normalize | 3 elements | 1,305.3 | 91.4 | 14.28× faster |
| 3D vector normalization | pre-existing rows | 1,334.4 | 92.0 | 14.50× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,560.0 | 520.0 | 14.54× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,040.0 | 140.0 | 14.57× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 400.0 | 14.75× faster |
| linspace | 3 elements | 2,608.2 | 176.3 | 14.79× faster |
| 2D vector normalization | pre-existing rows | 1,357.6 | 89.3 | 15.20× faster |
| random.seed | seed value | 1,426.5 | 93.0 | 15.34× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,905.0 | 1,620.0 | 15.37× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,060.0 | 1,610.0 | 15.57× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,300.0 | 400.0 | 15.75× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,300.0 | 400.0 | 15.75× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 400.0 | 15.75× faster |
| Arguments: unique options | 8 elements | 8,690.0 | 540.0 | 16.09× faster |
| Arguments: unique equal nan | 8 elements | 4,865.0 | 300.0 | 16.22× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,675.0 | 1,580.0 | 16.25× faster |
| Array protocol: contains | 3 int64 elements | 977.8 | 59.8 | 16.35× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,960.0 | 1,570.0 | 16.54× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,650.1 | 400.0 | 16.63× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 350.0 | 17.14× faster |
| Arguments: var correction | 8 × 3, float64 | 5,595.0 | 310.0 | 18.05× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,795.0 | 320.0 | 18.11× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,615.0 | 290.0 | 19.36× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,040.0 | 310.0 | 19.48× faster |
| Arguments: std correction | 8 × 3, float64 | 5,925.0 | 300.0 | 19.75× faster |
| unique | 3 elements | 3,900.0 | 192.1 | 20.30× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,920.0 | 285.0 | 20.77× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,110.0 | 830.0 | 21.82× faster |
| std | 3 elements | 5,202.5 | 205.0 | 25.38× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,900.0 | 655.0 | 27.33× faster |
| isclose | 3 elements | 8,357.0 | 267.5 | 31.24× faster |
| unique: axis=0, return index | 8 × 2 | 14,545.0 | 420.0 | 34.63× faster |
| unique: axis=0, return counts | 512 × 2 | 137,220.0 | 3,850.0 | 35.64× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 20,085.0 | 550.0 | 36.52× faster |
| unique: axis=0, return counts | 8 × 2 | 16,410.0 | 420.0 | 39.07× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 156,210.0 | 3,780.0 | 41.33× faster |
| unique: axis=0, return index | 512 × 2 | 146,465.0 | 3,500.0 | 41.85× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 229,195.0 | 5,270.0 | 43.49× faster |
| allclose | 3 elements | 9,486.0 | 181.5 | 52.26× faster |
| cross | 3 elements | 10,124.0 | 97.1 | 104.26× faster |
| 3D vector cross product | pre-existing rows | 10,219.0 | 96.7 | 105.68× faster |
| Array protocol: repr | 3 int64 elements | 11,348.5 | 86.3 | 131.50× faster |
| coplanar | 4 points | 12,511.0 | 66.5 | 188.14× faster |
| coplanar | 1,024 points | 799,333.5 | 987.5 | 809.45× faster |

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

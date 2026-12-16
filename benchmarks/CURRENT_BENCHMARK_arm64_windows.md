# nvarray full benchmark (arm64, windows)

**2026-12-15 17:55 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1990/1997**
Median nvarray vs NumPy: **2.54× faster** · Average nvarray vs NumPy: **4.33× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D logical xor with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 2,050.0 | 2,200.0 | 1.07× slower |
| asarray **NumPy wins** | 3 elements | 76.5 | 81.5 | 1.07× slower |
| asarray **NumPy wins** | 1,024 elements | 77.0 | 82.0 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 76.5 | 79.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 77.0 | 79.0 | 1.03× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.2 | 51.5 | 1.01× slower |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Array protocol: len | 3 int64 elements | 51.6 | 51.1 | 1.01× faster |
| Output reuse: invert | 512 × 3, int64 | 480.0 | 470.0 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 200.9 | 194.7 | 1.03× faster |
| Array method: tolist | 3 elements | 104.3 | 99.2 | 1.05× faster |
| Array method: tobytes | 3 elements | 84.4 | 78.3 | 1.08× faster |
| Arguments: array copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Output reuse: isnan | 512 × 3, float64 | 440.0 | 400.0 | 1.10× faster |
| Output reuse: isinf | 512 × 3, float64 | 440.0 | 400.0 | 1.10× faster |
| Arguments: array copy | 8 × 3, float64 | 105.0 | 95.0 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 214.6 | 192.2 | 1.12× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 49,777.0 | 44,507.5 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 55,053.5 | 48,980.5 | 1.12× faster |
| Array method: transpose | 1,024 elements | 174.0 | 152.5 | 1.14× faster |
| Array method: tolist | 1,024 elements | 11,728.0 | 10,088.5 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,450.6 | 1,234.2 | 1.18× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 1,700.0 | 1.18× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 1,100.0 | 1.18× faster |
| Array method: tolist.rows | 3 × 3 float64 | 160.5 | 135.5 | 1.18× faster |
| Array method: transpose | 3 elements | 173.5 | 146.0 | 1.19× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,110.0 | 2,600.0 | 1.20× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,000.0 | 1.20× faster |
| Arguments: astype copy | 8 × 3, float64 | 120.0 | 100.0 | 1.20× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 119.0 | 99.0 | 1.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 4,000.0 | 3,300.0 | 1.21× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 4,000.0 | 3,300.0 | 1.21× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,335.0 | 2,750.0 | 1.21× faster |
| hypot | 1,024 elements | 3,060.0 | 2,517.4 | 1.22× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,575.0 | 3,750.0 | 1.22× faster |
| Output reuse: right shift | 512 × 3, int64 | 720.0 | 590.0 | 1.22× faster |
| integer remainder | 1,024 elements, int64 | 1,425.1 | 1,166.2 | 1.22× faster |
| Arguments: asarray copy | 8 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| integer mod | 1,024 elements, int64 | 1,427.8 | 1,165.7 | 1.22× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,700.0 | 1.24× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,350.0 | 1,900.0 | 1.24× faster |
| Output reuse: left shift | 512 × 3, int64 | 720.0 | 580.0 | 1.24× faster |
| ceil | 1,024 elements | 430.2 | 345.9 | 1.24× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,438.7 | 1,152.0 | 1.25× faster |
| Array method: ravel | 3 elements | 100.1 | 78.6 | 1.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,800.0 | 1.28× faster |
| Array method: ravel | 1,024 elements | 100.5 | 78.4 | 1.28× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 50,623.5 | 38,873.5 | 1.30× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 360.0 | 1.31× faster |
| frombuffer.writable | 1,024 elements | 166.0 | 127.0 | 1.31× faster |
| Array method: prod | 1,024 elements | 1,745.0 | 1,334.5 | 1.31× faster |
| frombuffer.writable | 3 elements | 166.0 | 126.5 | 1.31× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,900.0 | 1.32× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 2,050.0 | 1.32× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 46,654.0 | 35,279.0 | 1.32× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,980.0 | 4,520.0 | 1.32× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,635.8 | 1,232.8 | 1.33× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,010.0 | 4,520.0 | 1.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 1,200.0 | 1.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,200.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 600.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 120.0 | 90.0 | 1.33× faster |
| Output reuse: degrees | 8 × 3, float64 | 280.0 | 210.0 | 1.33× faster |
| integer negative | 1,024 elements, int64 | 434.6 | 325.5 | 1.34× faster |
| Output reuse: sqrt | 512 × 3, float64 | 790.0 | 590.0 | 1.34× faster |
| bitwise not | 1,024 elements | 447.4 | 333.8 | 1.34× faster |
| bincount | 1,024 elements | 1,554.5 | 1,159.0 | 1.34× faster |
| Arguments: fromiter count | 512 Python integers | 7,200.0 | 5,365.0 | 1.34× faster |
| operator.divmod | 1,024 elements | 1,962.3 | 1,460.5 | 1.34× faster |
| Output reuse: sign | 512 × 3, float64 | 1,010.0 | 750.0 | 1.35× faster |
| integer divmod | 1,024 elements, int64 | 1,945.6 | 1,444.4 | 1.35× faster |
| invert | 1,024 elements | 440.8 | 326.2 | 1.35× faster |
| integer absolute | 1,024 elements, int64 | 436.9 | 323.3 | 1.35× faster |
| iterable | 3 elements | 109.5 | 81.0 | 1.35× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,371.7 | 1,014.5 | 1.35× faster |
| bitwise invert | 1,024 elements | 442.9 | 326.6 | 1.36× faster |
| integer abs | 1,024 elements, int64 | 439.6 | 322.9 | 1.36× faster |
| fromiter | 1,024 elements | 14,182.0 | 10,413.5 | 1.36× faster |
| Output reuse: logical not | 512 × 3, float64 | 845.0 | 620.0 | 1.36× faster |
| Array method: reshape | 1,024 elements | 150.7 | 109.8 | 1.37× faster |
| integer add | 1,024 elements, int64 | 494.2 | 359.5 | 1.37× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 1,600.0 | 1.38× faster |
| iterable | 1,024 elements | 110.0 | 80.0 | 1.38× faster |
| left shift | 1,024 elements | 524.2 | 379.0 | 1.38× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,600.0 | 2,600.0 | 1.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,600.0 | 2,600.0 | 1.38× faster |
| right shift | 1,024 elements | 552.9 | 398.4 | 1.39× faster |
| pow | 3 elements | 295.4 | 212.8 | 1.39× faster |
| float64 | scalar 3 | 109.0 | 78.5 | 1.39× faster |
| float64 | scalar 1,024 | 109.5 | 78.5 | 1.39× faster |
| power | 3 elements | 290.3 | 208.1 | 1.40× faster |
| integer operator.negative | 1,024 elements, int64 | 449.0 | 320.1 | 1.40× faster |
| divide | 1,024 elements | 510.3 | 363.3 | 1.40× faster |
| true divide | 1,024 elements | 512.6 | 363.6 | 1.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,700.0 | 1.41× faster |
| integer floor divide | 1,024 elements, int64 | 1,422.8 | 1,006.9 | 1.41× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,960.0 | 11,240.0 | 1.42× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 330.0 | 1.42× faster |
| subtract | 3 elements | 267.3 | 187.5 | 1.43× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,825.0 | 11,080.0 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,300.0 | 1.43× faster |
| integer operator.invert | 1,024 elements, int64 | 457.2 | 318.6 | 1.44× faster |
| add | 3 elements | 267.1 | 185.8 | 1.44× faster |
| integer operator.absolute | 1,024 elements, int64 | 453.9 | 315.2 | 1.44× faster |
| Output reuse: stack | 512 × 3, float64 | 4,510.0 | 3,130.0 | 1.44× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,450.0 | 1,700.0 | 1.44× faster |
| integer minimum | 1,024 elements, int64 | 532.9 | 369.2 | 1.44× faster |
| integer maximum | 1,024 elements, int64 | 533.4 | 369.1 | 1.45× faster |
| Arguments: bincount weights | 512 elements | 1,085.0 | 750.0 | 1.45× faster |
| multiply | 3 elements | 268.8 | 185.5 | 1.45× faster |
| isnan | 1,024 elements | 444.5 | 306.0 | 1.45× faster |
| operator.right shift | 1,024 elements | 561.6 | 386.5 | 1.45× faster |
| minimum | 1,024 elements | 527.4 | 362.6 | 1.45× faster |
| maximum | 1,024 elements | 518.0 | 355.6 | 1.46× faster |
| Output reuse: divmod | 8 × 3, float64 | 920.0 | 630.0 | 1.46× faster |
| operator.floordiv | 1,024 elements | 1,450.0 | 992.3 | 1.46× faster |
| isinf | 1,024 elements | 451.5 | 308.0 | 1.47× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,500.0 | 1.47× faster |
| zeros | 1,024 elements | 244.9 | 166.9 | 1.47× faster |
| frombuffer | 1,024 elements | 170.5 | 116.0 | 1.47× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,700.0 | 1.47× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,700.0 | 1.47× faster |
| remainder | 3 elements | 292.1 | 198.2 | 1.47× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,820.0 | 10,730.0 | 1.47× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 340.0 | 230.0 | 1.48× faster |
| operator.left shift | 1,024 elements | 543.4 | 367.5 | 1.48× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,500.0 | 1.48× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,500.0 | 1.48× faster |
| mod | 3 elements | 297.2 | 200.7 | 1.48× faster |
| Output reuse: square | 8 × 3, float64 | 260.0 | 175.0 | 1.49× faster |
| integer operator.add | 1,024 elements, int64 | 507.1 | 339.3 | 1.49× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 899.9 | 600.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 2,000.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 450.0 | 300.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 450.0 | 300.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| in-place power | 3 elements | 300.0 | 200.0 | 1.50× faster |
| Arguments: fromiter count | 8 Python integers | 510.0 | 340.0 | 1.50× faster |
| Output reuse: ceil | 512 × 3, float64 | 460.0 | 305.0 | 1.51× faster |
| integer not equal | 1,024 elements, int64 | 481.3 | 318.9 | 1.51× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,221.6 | 1,471.1 | 1.51× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,760.0 | 2,465.0 | 1.53× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 900.0 | 590.0 | 1.53× faster |
| sin out | 8 elements | 290.0 | 190.0 | 1.53× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,700.0 | 1.53× faster |
| interp | 1,024 elements | 4,821.5 | 3,146.0 | 1.53× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 1,500.0 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,500.0 | 1.53× faster |
| fmax | 1,024 elements | 553.0 | 360.5 | 1.53× faster |
| Output reuse: isfinite | 512 × 3, float64 | 430.0 | 280.0 | 1.54× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 2,600.0 | 1.54× faster |
| frombuffer | 3 elements | 178.5 | 116.0 | 1.54× faster |
| nvarray | 1,024 elements | 244.5 | 158.8 | 1.54× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,400.0 | 2,200.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 2,000.0 | 1.55× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 900.0 | 580.0 | 1.55× faster |
| Output reuse: square | 512 × 3, float64 | 450.0 | 290.0 | 1.55× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,040.0 | 670.0 | 1.55× faster |
| fromiter | 3 elements | 401.5 | 258.5 | 1.55× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,900.0 | 8,300.0 | 1.55× faster |
| Output reuse: logical not | 8 × 3, float64 | 280.0 | 180.0 | 1.56× faster |
| nvarray | 3 elements | 134.6 | 86.5 | 1.56× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,350.0 | 1,510.0 | 1.56× faster |
| fmin | 1,024 elements | 558.5 | 358.0 | 1.56× faster |
| Output reuse: trunc | 8 × 3, float64 | 250.0 | 160.0 | 1.56× faster |
| interp.periodic | 1,024 elements | 25,708.0 | 16,432.5 | 1.56× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,000.0 | 8,300.0 | 1.57× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,350.0 | 1,500.0 | 1.57× faster |
| Arguments: empty like shape | 8 × 3, float64 | 290.0 | 185.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,400.0 | 8,500.0 | 1.58× faster |
| Output reuse: exp | 8 × 3, float64 | 300.0 | 190.0 | 1.58× faster |
| zeros | 3 elements | 134.7 | 85.2 | 1.58× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,245.0 | 1,420.0 | 1.58× faster |
| Array method: reshape | 3 elements | 151.2 | 95.4 | 1.58× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,855.0 | 1,170.0 | 1.59× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,450.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| in-place floor divide | 1,024 elements | 1,750.0 | 1,100.0 | 1.59× faster |
| power | 1,024 elements | 6,869.2 | 4,307.5 | 1.59× faster |
| ndim | 3 elements | 155.5 | 97.5 | 1.59× faster |
| pow | 1,024 elements | 6,884.2 | 4,304.3 | 1.60× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 250.0 | 1.60× faster |
| Output reuse: log2 | 8 × 3, float64 | 320.0 | 200.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 499.9 | 1.60× faster |
| integer equal | 1,024 elements, int64 | 452.3 | 281.6 | 1.61× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,500.0 | 8,400.0 | 1.61× faster |
| floor | 1,024 elements | 475.9 | 295.8 | 1.61× faster |
| ndim | 1,024 elements | 157.0 | 97.5 | 1.61× faster |
| fmin.different | 1,024 elements | 533.5 | 330.5 | 1.61× faster |
| integer less | 1,024 elements, int64 | 460.7 | 285.3 | 1.61× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,100.0 | 8,100.0 | 1.62× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 1,700.0 | 1.62× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,950.0 | 8,000.0 | 1.62× faster |
| integer less equal | 1,024 elements, int64 | 458.8 | 283.4 | 1.62× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,150.0 | 8,100.0 | 1.62× faster |
| integer greater | 1,024 elements, int64 | 458.5 | 282.2 | 1.62× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 400.0 | 1.62× faster |
| true divide | 3 elements | 261.2 | 160.2 | 1.63× faster |
| concatenate | 3 elements | 446.0 | 273.5 | 1.63× faster |
| divide | 3 elements | 261.8 | 160.4 | 1.63× faster |
| empty | 3 elements | 135.1 | 82.6 | 1.64× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 2,200.0 | 1.64× faster |
| Arguments: transpose axes | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,600.0 | 8,300.0 | 1.64× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 250.0 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,800.0 | 7,800.0 | 1.64× faster |
| integer greater equal | 1,024 elements, int64 | 460.7 | 280.6 | 1.64× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,300.0 | 8,100.0 | 1.64× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,300.0 | 8,100.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,400.0 | 1.64× faster |
| Output reuse: rint | 512 × 3, float64 | 460.0 | 280.0 | 1.64× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,875.5 | 2,356.9 | 1.64× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,800.0 | 1,700.0 | 1.65× faster |
| Output reuse: radians | 8 × 3, float64 | 280.0 | 170.0 | 1.65× faster |
| absolute | 1,024 elements | 440.8 | 267.2 | 1.65× faster |
| round.decimals | 1,024 elements | 2,181.0 | 1,322.0 | 1.65× faster |
| Output reuse: expm1 | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| around.decimals | 1,024 elements | 2,202.0 | 1,330.5 | 1.66× faster |
| integer operator.not equal | 1,024 elements, int64 | 500.1 | 302.1 | 1.66× faster |
| square | 3 elements | 275.0 | 166.0 | 1.66× faster |
| prod | 1,024 elements | 2,170.5 | 1,310.0 | 1.66× faster |
| sqrt | 1,024 elements | 642.2 | 387.3 | 1.66× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 2,050.0 | 1.66× faster |
| 3D vector subtraction | pre-existing rows | 282.7 | 170.3 | 1.66× faster |
| negative | 1,024 elements | 436.1 | 262.4 | 1.66× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,800.0 | 8,300.0 | 1.66× faster |
| trunc | 3 elements | 279.0 | 167.5 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| floor divide | 3 elements | 296.7 | 177.6 | 1.67× faster |
| Array protocol: unpickle | 3 int64 elements | 1,944.2 | 1,162.5 | 1.67× faster |
| vecdot | 1,024 elements | 926.5 | 552.0 | 1.68× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,350.0 | 1,400.0 | 1.68× faster |
| abs | 1,024 elements | 438.4 | 261.0 | 1.68× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 2,500.0 | 1.68× faster |
| Output reuse: sinh | 8 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| 3D vector component-wise multiplication | pre-existing rows | 284.2 | 168.9 | 1.68× faster |
| 2D vector subtraction | pre-existing rows | 282.6 | 167.9 | 1.68× faster |
| array | 3 elements | 234.7 | 139.4 | 1.68× faster |
| 3D vector addition | pre-existing rows | 283.1 | 168.1 | 1.68× faster |
| Output reuse: log | 8 × 3, float64 | 320.0 | 190.0 | 1.68× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,150.0 | 7,800.0 | 1.69× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D vector component-wise multiplication | pre-existing rows | 282.2 | 166.9 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,050.0 | 1,800.0 | 1.69× faster |
| squeeze | 1 × 3 | 258.5 | 152.5 | 1.70× faster |
| Arguments: take clip | 8 × 3, float64 | 730.0 | 430.0 | 1.70× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,100.0 | 7,700.0 | 1.70× faster |
| trunc | 1,024 elements | 476.5 | 280.0 | 1.70× faster |
| Output reuse: arctan | 8 × 3, float64 | 350.0 | 205.0 | 1.71× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,500.0 | 7,900.0 | 1.71× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,400.0 | 1,400.0 | 1.71× faster |
| sqrt out | 512 elements | 480.0 | 280.0 | 1.71× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| Output reuse: log1p | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| Output reuse: arcsin | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| Output reuse: clip | 512 × 3, float64 | 2,280.0 | 1,330.0 | 1.71× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 720.0 | 420.0 | 1.71× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,550.0 | 7,900.0 | 1.72× faster |
| 2D vector addition | pre-existing rows | 285.5 | 166.4 | 1.72× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 5,350.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,605.0 | 17,190.0 | 1.72× faster |
| Output reuse: maximum | 512 × 3, float64 | 930.0 | 540.0 | 1.72× faster |
| subtract | 1,024 elements | 503.7 | 292.4 | 1.72× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 2,900.0 | 1.72× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 500.0 | 290.0 | 1.72× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 290.0 | 1.72× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 290.0 | 1.72× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,700.0 | 6,200.0 | 1.73× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 725.0 | 420.0 | 1.73× faster |
| Output reuse: round | 512 × 3, float64 | 915.0 | 530.0 | 1.73× faster |
| Output reuse: minimum | 512 × 3, float64 | 950.0 | 550.0 | 1.73× faster |
| fabs | 3 elements | 276.5 | 160.0 | 1.73× faster |
| add | 1,024 elements | 506.5 | 292.3 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,500.0 | 1.73× faster |
| var | 1,024 elements | 5,849.5 | 3,368.0 | 1.74× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 730.0 | 420.0 | 1.74× faster |
| logical not | 1,024 elements | 694.5 | 398.5 | 1.74× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.0 | 5,950.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 350.0 | 200.0 | 1.75× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,700.0 | 6,100.0 | 1.75× faster |
| copysign | 3 elements | 304.5 | 173.5 | 1.76× faster |
| empty | 1,024 elements | 158.1 | 90.0 | 1.76× faster |
| multiply | 1,024 elements | 514.1 | 292.4 | 1.76× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,400.0 | 1.76× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,250.0 | 1.76× faster |
| Arguments: searchsorted right | 512 elements | 670.0 | 380.0 | 1.76× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,300.0 | 17,175.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| where(condition): 1d | 8 elements | 300.0 | 170.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| integer operator.greater | 1,024 elements, int64 | 472.6 | 267.5 | 1.77× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,290.0 | 730.0 | 1.77× faster |
| Output reuse: amax | 512 × 3, float64 | 9,300.0 | 5,260.0 | 1.77× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| integer operator.equal | 1,024 elements, int64 | 470.6 | 265.6 | 1.77× faster |
| var | 3 elements | 4,939.0 | 2,787.5 | 1.77× faster |
| integer operator.less equal | 1,024 elements, int64 | 475.2 | 268.0 | 1.77× faster |
| integer operator.less | 1,024 elements, int64 | 475.7 | 268.2 | 1.77× faster |
| fmax | 3 elements | 306.0 | 172.5 | 1.77× faster |
| Output reuse: divide | 512 × 3, float64 | 710.0 | 400.0 | 1.77× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,300.0 | 5,800.0 | 1.78× faster |
| Output reuse: take | 8 × 3, float64 | 1,030.0 | 580.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,350.0 | 1.78× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 450.0 | 1.78× faster |
| Arguments: empty like shape | 512 × 3, float64 | 320.0 | 180.0 | 1.78× faster |
| integer operator.greater equal | 1,024 elements, int64 | 473.9 | 266.1 | 1.78× faster |
| Output reuse: tan | 512 × 3, float64 | 4,580.0 | 2,570.0 | 1.78× faster |
| flip | 1,024 elements | 352.0 | 197.5 | 1.78× faster |
| atleast 1d | 3 elements | 234.5 | 131.5 | 1.78× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,410.0 | 790.0 | 1.78× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| diagonal | 32 × 32 | 479.5 | 268.5 | 1.79× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,380.0 | 770.0 | 1.79× faster |
| flip | 3 elements | 354.5 | 197.5 | 1.79× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 499.9 | 1.80× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,350.0 | 1,300.0 | 1.81× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,350.0 | 1,300.0 | 1.81× faster |
| atleast 1d | 1,024 elements | 236.5 | 130.5 | 1.81× faster |
| Array method: copy | 3 elements | 175.2 | 96.5 | 1.82× faster |
| ones | 1,024 elements | 769.3 | 422.9 | 1.82× faster |
| arange | 1,024 elements | 485.9 | 267.0 | 1.82× faster |
| Array method: flatten | 3 elements | 175.0 | 96.0 | 1.82× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,700.0 | 1.82× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 930.0 | 510.0 | 1.82× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,985.0 | 8,745.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| rad2deg | 3 elements | 241.9 | 131.9 | 1.83× faster |
| fmin | 3 elements | 311.0 | 169.5 | 1.83× faster |
| Output reuse: negative | 512 × 3, float64 | 460.0 | 250.0 | 1.84× faster |
| degrees | 3 elements | 242.4 | 131.7 | 1.84× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,620.0 | 880.0 | 1.84× faster |
| diagonal | 1 × 3 | 494.5 | 268.5 | 1.84× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| where(condition): 2d | 8 × 2 | 480.0 | 260.0 | 1.85× faster |
| size | 1,024 elements | 187.5 | 101.5 | 1.85× faster |
| integer floor divide | 3 elements, int64 | 265.1 | 143.3 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,000.0 | 1.85× faster |
| Output reuse: floor divide | 8 × 3, float64 | 630.0 | 340.0 | 1.85× faster |
| Output reuse: floor | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: ceil | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| deg2rad | 3 elements | 241.4 | 129.7 | 1.86× faster |
| radians | 3 elements | 241.5 | 129.6 | 1.86× faster |
| size | 3 elements | 187.5 | 100.5 | 1.87× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 400.0 | 1.88× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 400.0 | 1.88× faster |
| sign | 1,024 elements | 966.3 | 515.0 | 1.88× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 250.0 | 1.88× faster |
| Output reuse: amin | 512 × 3, float64 | 9,345.0 | 4,970.0 | 1.88× faster |
| empty like | 3 elements | 229.5 | 122.0 | 1.88× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,200.0 | 5,950.0 | 1.88× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,450.0 | 1,300.0 | 1.88× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,550.0 | 820.0 | 1.89× faster |
| isscalar | 3 elements | 441.5 | 233.5 | 1.89× faster |
| arcsinh | 3 elements | 301.0 | 159.0 | 1.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,900.0 | 1.89× faster |
| Output reuse: log10 | 8 × 3, float64 | 360.0 | 190.0 | 1.89× faster |
| rint | 3 elements | 274.0 | 144.5 | 1.90× faster |
| copysign | 1,024 elements | 744.5 | 392.5 | 1.90× faster |
| arctan | 3 elements | 287.0 | 151.0 | 1.90× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,600.0 | 6,100.0 | 1.90× faster |
| integer subtract | 1,024 elements, int64 | 497.4 | 261.0 | 1.91× faster |
| sinh | 3 elements | 286.0 | 150.0 | 1.91× faster |
| square | 1,024 elements | 472.0 | 247.5 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| concatenate | 1,024 elements | 887.0 | 464.0 | 1.91× faster |
| isfinite | 1,024 elements | 445.5 | 232.5 | 1.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,150.0 | 600.0 | 1.92× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| Output reuse: greater | 512 × 3, float64 | 805.0 | 420.0 | 1.92× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,700.0 | 6,100.0 | 1.92× faster |
| arcsin | 3 elements | 283.0 | 147.5 | 1.92× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,425.0 | 4,390.0 | 1.92× faster |
| integer multiply | 3 elements, int64 | 268.3 | 139.6 | 1.92× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| sqrt out | 8 elements | 250.0 | 130.0 | 1.92× faster |
| Arguments: take wrap | 8 × 3, float64 | 750.0 | 390.0 | 1.92× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 130.0 | 1.92× faster |
| bitwise xor | 1,024 elements | 490.8 | 254.7 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| Output reuse: sign | 8 × 3, float64 | 270.0 | 140.0 | 1.93× faster |
| Output reuse: less | 512 × 3, float64 | 810.0 | 420.0 | 1.93× faster |
| Output reuse: less equal | 512 × 3, float64 | 810.0 | 420.0 | 1.93× faster |
| Output reuse: greater equal | 512 × 3, float64 | 810.0 | 420.0 | 1.93× faster |
| bitwise or | 1,024 elements | 491.2 | 254.5 | 1.93× faster |
| integer not equal | 3 elements, int64 | 268.2 | 138.9 | 1.93× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,300.0 | 5,850.0 | 1.93× faster |
| Output reuse: power | 512 × 3, float64 | 10,180.0 | 5,270.0 | 1.93× faster |
| integer power | 3 elements, int64 | 265.3 | 137.3 | 1.93× faster |
| fmin.different | 3 elements | 277.5 | 143.5 | 1.93× faster |
| unique: return counts | 512 elements | 7,465.0 | 3,860.0 | 1.93× faster |
| logical xor | 3 elements | 270.7 | 139.6 | 1.94× faster |
| integer pow | 3 elements, int64 | 265.9 | 137.1 | 1.94× faster |
| integer greater | 3 elements, int64 | 267.7 | 138.0 | 1.94× faster |
| integer less equal | 3 elements, int64 | 267.9 | 138.1 | 1.94× faster |
| not equal | 1,024 elements | 618.9 | 319.0 | 1.94× faster |
| Output reuse: equal | 512 × 3, float64 | 815.0 | 420.0 | 1.94× faster |
| floor divide | 1,024 elements | 7,534.2 | 3,882.6 | 1.94× faster |
| full | 1,024 elements | 701.5 | 361.5 | 1.94× faster |
| bitwise and | 1,024 elements | 495.7 | 255.4 | 1.94× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,365.0 | 17,140.0 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,900.0 | 1.95× faster |
| operator.divmod | 3 elements | 594.4 | 305.1 | 1.95× faster |
| bincount | 3 elements | 276.0 | 141.5 | 1.95× faster |
| integer greater equal | 3 elements, int64 | 268.7 | 137.7 | 1.95× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 410.0 | 210.0 | 1.95× faster |
| Output reuse: not equal | 512 × 3, float64 | 820.0 | 420.0 | 1.95× faster |
| divmod | 1,024 elements | 7,885.4 | 4,036.4 | 1.95× faster |
| integer equal | 3 elements, int64 | 270.2 | 138.3 | 1.95× faster |
| integer less | 3 elements, int64 | 270.0 | 138.0 | 1.96× faster |
| Output reuse: left shift | 8 × 3, int64 | 490.0 | 250.0 | 1.96× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 5,100.0 | 1.96× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 5,100.0 | 1.96× faster |
| left shift | 3 elements | 264.2 | 134.4 | 1.97× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,650.0 | 17,100.0 | 1.97× faster |
| bitwise and | 3 elements | 265.1 | 134.7 | 1.97× faster |
| not equal | 3 elements | 274.2 | 139.3 | 1.97× faster |
| less equal | 3 elements | 273.9 | 139.0 | 1.97× faster |
| equal | 3 elements | 273.3 | 138.6 | 1.97× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,550.0 | 1,800.0 | 1.97× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,500.0 | 1,770.0 | 1.98× faster |
| integer remainder | 3 elements, int64 | 270.7 | 136.7 | 1.98× faster |
| bitwise or | 3 elements | 264.9 | 133.7 | 1.98× faster |
| 3D vector component-wise division | pre-existing rows | 282.9 | 142.7 | 1.98× faster |
| Array method: astype | 3 elements | 217.5 | 109.7 | 1.98× faster |
| log1p | 3 elements | 294.5 | 148.5 | 1.98× faster |
| 2D vector component-wise division | pre-existing rows | 278.0 | 140.1 | 1.98× faster |
| integer mod | 3 elements, int64 | 271.4 | 136.1 | 1.99× faster |
| Array method: copy | 1,024 elements | 360.8 | 180.8 | 2.00× faster |
| isscalar | 1,024 elements | 440.5 | 220.5 | 2.00× faster |
| arctan2 | 3 elements | 286.3 | 143.3 | 2.00× faster |
| unique | 1,024 elements | 12,511.0 | 6,256.6 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 799.9 | 400.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,600.0 | 2,800.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,600.0 | 2,800.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,600.0 | 2,800.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,600.0 | 4,800.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 350.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 400.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 800.0 | 400.0 | 2.00× faster |
| greater | 3 elements | 279.0 | 139.5 | 2.00× faster |
| in-place floor divide | 3 elements | 600.0 | 300.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: bincount weights | 8 elements | 380.0 | 190.0 | 2.00× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 600.0 | 300.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 165.0 | 2.00× faster |
| Output reuse: isinf | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: isfinite | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 250.0 | 2.00× faster |
| logical or | 3 elements | 275.3 | 137.5 | 2.00× faster |
| integer divmod | 3 elements, int64 | 583.2 | 289.7 | 2.01× faster |
| right shift | 3 elements | 270.5 | 134.3 | 2.01× faster |
| greater equal | 3 elements | 279.5 | 138.5 | 2.02× faster |
| exp | 3 elements | 279.5 | 138.5 | 2.02× faster |
| less | 3 elements | 278.9 | 138.2 | 2.02× faster |
| bitwise xor | 3 elements | 269.9 | 133.7 | 2.02× faster |
| expm1 | 3 elements | 291.5 | 144.0 | 2.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 4,100.0 | 2.02× faster |
| signbit | 1,024 elements | 424.0 | 209.0 | 2.03× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,700.0 | 3,300.0 | 2.03× faster |
| integer pow | 1,024 elements, int64 | 1,320.0 | 648.2 | 2.04× faster |
| integer power | 1,024 elements, int64 | 1,321.6 | 648.8 | 2.04× faster |
| Output reuse: isnan | 8 × 3, float64 | 265.0 | 130.0 | 2.04× faster |
| log2 | 3 elements | 278.5 | 136.0 | 2.05× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,830.0 | 6,265.0 | 2.05× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 4,100.0 | 2.05× faster |
| integer add | 3 elements, int64 | 270.6 | 131.9 | 2.05× faster |
| logical and | 1,024 elements | 1,048.9 | 510.8 | 2.05× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,750.0 | 2,800.0 | 2.05× faster |
| Array method: flatten | 1,024 elements | 373.1 | 181.6 | 2.05× faster |
| nanmin | 1,024 elements, finite/NaN | 1,909.0 | 929.0 | 2.05× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 165.0 | 2.06× faster |
| log10 | 3 elements | 291.0 | 141.0 | 2.06× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| Output reuse: cos | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: concatenate | 8 × 3, float64 | 580.0 | 280.0 | 2.07× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,950.0 | 4,800.0 | 2.07× faster |
| nanmax | 1,024 elements, finite/NaN | 1,919.5 | 925.5 | 2.07× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,600.0 | 2,700.0 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,350.0 | 2.07× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,250.0 | 2.08× faster |
| Array protocol: pickle | 3 int64 elements | 3,258.1 | 1,563.9 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 4,800.0 | 2.08× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,800.0 | 4,700.0 | 2.09× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,505.0 | 2,640.0 | 2.09× faster |
| log | 3 elements | 281.0 | 134.5 | 2.09× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,275.0 | 610.0 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,500.0 | 5,500.0 | 2.09× faster |
| signbit | 3 elements | 275.0 | 131.5 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,400.0 | 2.09× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,370.0 | 1,610.0 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,050.0 | 2.10× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 3,100.0 | 2.10× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,925.0 | 1,395.0 | 2.10× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 510.0 | 243.2 | 2.10× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,270.0 | 3,940.0 | 2.10× faster |
| operator.xor | 1,024 elements | 509.8 | 242.8 | 2.10× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 513.6 | 244.6 | 2.10× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,300.0 | 3,000.0 | 2.10× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,300.0 | 4,900.0 | 2.10× faster |
| rint | 1,024 elements | 467.5 | 222.0 | 2.11× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,700.0 | 2,700.0 | 2.11× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,700.0 | 2,700.0 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 950.0 | 450.0 | 2.11× faster |
| Output reuse: power | 8 × 3, float64 | 570.0 | 270.0 | 2.11× faster |
| integer operator.power | 1,024 elements, int64 | 1,340.3 | 633.6 | 2.12× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,750.0 | 1,300.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,700.0 | 2.12× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,500.0 | 1,180.0 | 2.12× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,400.0 | 4,900.0 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 800.0 | 2.12× faster |
| logical and | 3 elements | 274.9 | 129.3 | 2.13× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 840.0 | 395.0 | 2.13× faster |
| ceil | 3 elements | 244.7 | 114.8 | 2.13× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| array split | 1,024 elements | 4,028.5 | 1,886.0 | 2.14× faster |
| repeat | 1,024 elements | 1,755.5 | 821.5 | 2.14× faster |
| isinf | 3 elements | 282.5 | 132.0 | 2.14× faster |
| Output reuse: fmax | 512 × 3, float64 | 835.0 | 390.0 | 2.14× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 350.0 | 2.14× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 350.0 | 2.14× faster |
| full like | 1,024 elements | 869.0 | 405.5 | 2.14× faster |
| isfinite | 3 elements | 282.0 | 131.5 | 2.14× faster |
| floor | 3 elements | 247.7 | 115.5 | 2.14× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,030.0 | 480.0 | 2.15× faster |
| Output reuse: exp | 512 × 3, float64 | 3,250.0 | 1,510.0 | 2.15× faster |
| integer operator.subtract | 1,024 elements, int64 | 506.5 | 235.2 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,400.0 | 3,900.0 | 2.15× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 840.0 | 390.0 | 2.15× faster |
| Output reuse: fmin | 512 × 3, float64 | 840.0 | 390.0 | 2.15× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 3,800.0 | 2.16× faster |
| squeeze | 1 × 16 × 64 | 258.0 | 119.5 | 2.16× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,250.0 | 2.16× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,010.0 | 930.0 | 2.16× faster |
| atleast 2d | 3 elements | 410.0 | 189.5 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 650.0 | 300.0 | 2.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| where(condition): 1d | 512 elements | 1,170.0 | 540.0 | 2.17× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| atleast 2d | 1,024 elements | 410.0 | 189.0 | 2.17× faster |
| tan | 1,024 elements | 3,733.7 | 1,720.9 | 2.17× faster |
| equal | 1,024 elements | 611.2 | 281.7 | 2.17× faster |
| expm1 | 1,024 elements | 2,983.0 | 1,373.0 | 2.17× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,000.0 | 460.0 | 2.17× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 370.0 | 170.0 | 2.18× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 251.6 | 115.5 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,650.0 | 2.18× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,100.0 | 2.18× faster |
| normalize | 1,024 elements | 1,976.6 | 905.8 | 2.18× faster |
| integer multiply | 1,024 elements, int64 | 824.1 | 377.5 | 2.18× faster |
| less | 1,024 elements | 612.8 | 280.4 | 2.19× faster |
| greater | 1,024 elements | 616.4 | 281.9 | 2.19× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| greater equal | 1,024 elements | 616.1 | 281.6 | 2.19× faster |
| integer subtract | 3 elements, int64 | 286.8 | 131.0 | 2.19× faster |
| operator.floordiv | 3 elements | 280.4 | 128.0 | 2.19× faster |
| Output reuse: fabs | 8 × 3, float64 | 285.0 | 130.0 | 2.19× faster |
| less equal | 1,024 elements | 617.6 | 281.7 | 2.19× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,560.0 | 5,725.0 | 2.19× faster |
| around.decimals | 3 elements | 1,540.0 | 701.0 | 2.20× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: sin | 8 × 3, float64 | 330.0 | 150.0 | 2.20× faster |
| isnan | 3 elements | 286.0 | 130.0 | 2.20× faster |
| linspace: dtype=float64 | 512 samples | 3,455.0 | 1,570.0 | 2.20× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,380.0 | 1,990.0 | 2.20× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,450.0 | 2.21× faster |
| round.decimals | 3 elements | 1,569.0 | 710.5 | 2.21× faster |
| exp | 1,024 elements | 2,321.5 | 1,051.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| hypot | 3 elements | 276.0 | 124.4 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 450.0 | 2.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 935.0 | 420.0 | 2.23× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,800.0 | 2,600.0 | 2.23× faster |
| shape | 3 elements | 174.0 | 78.0 | 2.23× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 380.0 | 170.0 | 2.24× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,370.0 | 1,060.0 | 2.24× faster |
| Output reuse: add | 512 × 3, float64 | 650.0 | 290.0 | 2.24× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 899.9 | 400.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 450.0 | 200.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| shape | 1,024 elements | 175.5 | 78.0 | 2.25× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,210.0 | 2,310.0 | 2.26× faster |
| copy | 1,024 elements | 542.5 | 240.0 | 2.26× faster |
| result type | 1,024 elements | 152.0 | 67.2 | 2.26× faster |
| result type | 3 elements | 152.0 | 67.1 | 2.27× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,500.0 | 2.27× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,020.0 | 450.0 | 2.27× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,800.1 | 3,000.0 | 2.27× faster |
| split | 1,024 elements | 4,451.5 | 1,963.5 | 2.27× faster |
| Output reuse: subtract | 512 × 3, float64 | 660.0 | 290.0 | 2.28× faster |
| Output reuse: multiply | 512 × 3, float64 | 660.0 | 290.0 | 2.28× faster |
| linalg.norm | 1,024 elements | 1,261.0 | 553.7 | 2.28× faster |
| Array method: max | 1,024 elements | 538.9 | 236.6 | 2.28× faster |
| Output reuse: add | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| arctan | 1,024 elements | 3,618.0 | 1,586.5 | 2.28× faster |
| Array method: min | 1,024 elements | 535.5 | 234.8 | 2.28× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 350.0 | 2.29× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 350.0 | 2.29× faster |
| Output reuse: hypot | 8 × 3, float64 | 480.0 | 210.0 | 2.29× faster |
| integer operator.bitwise or | 3 elements, int64 | 281.5 | 123.0 | 2.29× faster |
| sin | 3 elements | 250.4 | 109.4 | 2.29× faster |
| Output reuse: cos | 512 × 3, float64 | 4,190.0 | 1,830.0 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,700.0 | 2.29× faster |
| operator.right shift | 3 elements | 280.9 | 122.4 | 2.29× faster |
| operator.left shift | 3 elements | 283.0 | 123.3 | 2.30× faster |
| minimum | 3 elements | 269.8 | 117.5 | 2.30× faster |
| ones like | 1,024 elements | 1,026.5 | 446.5 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| array split | 3 elements | 3,410.0 | 1,482.0 | 2.30× faster |
| integer operator.multiply | 1,024 elements, int64 | 809.5 | 351.8 | 2.30× faster |
| integer operator.bitwise and | 3 elements, int64 | 282.9 | 122.9 | 2.30× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,850.0 | 2,100.0 | 2.31× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,400.0 | 1,900.0 | 2.32× faster |
| cos | 3 elements | 247.2 | 106.6 | 2.32× faster |
| arccos | 3 elements | 256.5 | 110.6 | 2.32× faster |
| integer operator.equal | 3 elements, int64 | 286.3 | 123.4 | 2.32× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,250.0 | 1,400.0 | 2.32× faster |
| integer operator.greater | 3 elements, int64 | 284.7 | 122.5 | 2.32× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 5,200.0 | 2.33× faster |
| maximum | 3 elements | 273.2 | 117.3 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 699.9 | 300.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 2,100.0 | 2.33× faster |
| Output reuse: subtract | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: multiply | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| integer operator.greater equal | 3 elements, int64 | 286.9 | 122.8 | 2.34× faster |
| operator.xor | 3 elements | 286.3 | 122.4 | 2.34× faster |
| tan | 3 elements | 253.6 | 108.3 | 2.34× faster |
| integer operator.less equal | 3 elements, int64 | 287.1 | 122.6 | 2.34× faster |
| copy | 3 elements | 353.0 | 150.5 | 2.35× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,200.0 | 5,200.0 | 2.35× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,080.0 | 460.0 | 2.35× faster |
| integer operator.less | 3 elements, int64 | 290.6 | 123.5 | 2.35× faster |
| integer operator.remainder | 3 elements, int64 | 284.5 | 120.7 | 2.36× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 590.0 | 250.0 | 2.36× faster |
| integer operator.not equal | 3 elements, int64 | 290.0 | 122.8 | 2.36× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,700.0 | 2.36× faster |
| integer operator.power | 3 elements, int64 | 287.9 | 121.9 | 2.36× faster |
| integer positive | 1,024 elements, int64 | 438.5 | 185.6 | 2.36× faster |
| Arguments: interp period | 512 elements | 11,140.0 | 4,710.0 | 2.37× faster |
| cos | 1,024 elements | 2,915.1 | 1,231.6 | 2.37× faster |
| integer negative | 3 elements, int64 | 245.0 | 103.3 | 2.37× faster |
| integer positive | 3 elements, int64 | 242.7 | 102.3 | 2.37× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,400.0 | 4,800.0 | 2.38× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 950.0 | 400.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 950.0 | 400.0 | 2.38× faster |
| invert | 3 elements | 244.8 | 103.0 | 2.38× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 305.5 | 128.5 | 2.38× faster |
| bitwise not | 3 elements | 244.0 | 102.5 | 2.38× faster |
| bitwise invert | 3 elements | 244.7 | 102.7 | 2.38× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,560.0 | 5,265.0 | 2.39× faster |
| positive | 3 elements | 244.3 | 102.4 | 2.39× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,050.0 | 440.0 | 2.39× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,300.0 | 1,800.0 | 2.39× faster |
| sign | 3 elements | 248.8 | 104.0 | 2.39× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 600.0 | 250.0 | 2.40× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 250.0 | 2.40× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,085.0 | 450.0 | 2.41× faster |
| Output reuse: divide | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| Array method: all | 1,024 elements | 1,167.1 | 483.6 | 2.41× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,000.0 | 6,200.0 | 2.42× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,000.0 | 6,200.0 | 2.42× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,300.0 | 2.42× faster |
| integer absolute | 3 elements, int64 | 244.2 | 100.7 | 2.43× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,400.0 | 6,350.0 | 2.43× faster |
| where | 1,024 elements | 1,129.2 | 465.6 | 2.43× faster |
| transpose | 16 × 64 | 290.0 | 119.5 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| Output reuse: sum | 512 × 3, float64 | 4,060.0 | 1,670.0 | 2.43× faster |
| integer abs | 3 elements, int64 | 245.2 | 100.6 | 2.44× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,350.0 | 2.44× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 660.0 | 270.0 | 2.44× faster |
| count nonzero | 3 elements | 231.0 | 94.5 | 2.44× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 899.9 | 2.44× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,650.0 | 6,400.0 | 2.45× faster |
| indices | 32 × 32 | 2,454.5 | 1,002.5 | 2.45× faster |
| integer operator.multiply | 3 elements, int64 | 279.4 | 114.1 | 2.45× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,175.0 | 2,520.0 | 2.45× faster |
| logical not | 3 elements | 257.0 | 104.8 | 2.45× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| Arguments: tobytes order | 8 × 3, float64 | 270.0 | 110.0 | 2.45× faster |
| integer minimum | 3 elements, int64 | 264.0 | 107.5 | 2.46× faster |
| Output reuse: fmax | 8 × 3, float64 | 430.0 | 175.0 | 2.46× faster |
| integer operator.add | 3 elements, int64 | 282.5 | 114.9 | 2.46× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,500.0 | 6,300.0 | 2.46× faster |
| integer operator.subtract | 3 elements, int64 | 282.7 | 114.9 | 2.46× faster |
| Arguments: index range | 512 × 3, float64 | 17,180.0 | 6,980.0 | 2.46× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| transpose | 1 × 3 | 294.5 | 119.5 | 2.46× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,500.0 | 2.47× faster |
| integer maximum | 3 elements, int64 | 264.7 | 107.3 | 2.47× faster |
| linspace: retstep=True | 512 samples | 3,235.0 | 1,310.0 | 2.47× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,200.0 | 6,150.0 | 2.47× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,600.0 | 6,300.0 | 2.48× faster |
| split | 3 elements | 3,882.5 | 1,566.0 | 2.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,700.1 | 2,700.0 | 2.48× faster |
| arcsin | 1,024 elements | 4,369.5 | 1,760.5 | 2.48× faster |
| column stack | 1,024 elements | 2,253.5 | 907.5 | 2.48× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,395.0 | 560.0 | 2.49× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,200.0 | 6,100.0 | 2.49× faster |
| bool | scalar 3 | 197.0 | 79.0 | 2.49× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| Output reuse: round | 8 × 3, float64 | 650.0 | 260.0 | 2.50× faster |
| Output reuse: vecdot | 8 × 3, float64 | 750.0 | 300.0 | 2.50× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,330.0 | 930.0 | 2.51× faster |
| arccos | 1,024 elements | 4,440.0 | 1,769.6 | 2.51× faster |
| bool | scalar 1,024 | 198.5 | 79.0 | 2.51× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,300.0 | 3,700.0 | 2.51× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,350.0 | 6,100.0 | 2.52× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 3,600.0 | 2.53× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,700.0 | 6,200.0 | 2.53× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,550.0 | 1,400.0 | 2.54× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| frombuffer.offset | 1,024 elements | 336.5 | 132.5 | 2.54× faster |
| remainder | 1,024 elements | 7,530.5 | 2,964.8 | 2.54× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,750.0 | 6,200.0 | 2.54× faster |
| mod | 1,024 elements | 7,551.1 | 2,968.3 | 2.54× faster |
| integer operator.positive | 1,024 elements, int64 | 453.7 | 178.3 | 2.54× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,400.0 | 6,050.0 | 2.55× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,800.0 | 6,200.0 | 2.55× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,300.0 | 6,000.0 | 2.55× faster |
| isclose | 1,024 elements | 10,996.5 | 4,304.0 | 2.55× faster |
| linspace: dtype=bool | 512 samples | 3,910.0 | 1,530.0 | 2.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| Output reuse: remainder | 8 × 3, float64 | 640.0 | 250.0 | 2.56× faster |
| abs | 3 elements | 247.7 | 96.6 | 2.56× faster |
| sqrt | 3 elements | 240.1 | 93.6 | 2.57× faster |
| unravel index | 3 elements | 544.0 | 212.0 | 2.57× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,400.0 | 6,000.0 | 2.57× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 350.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 350.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 350.0 | 2.57× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,700.0 | 6,100.0 | 2.57× faster |
| take | 1,024 elements | 2,480.5 | 963.0 | 2.58× faster |
| 3D vector absolute value | pre-existing rows | 248.4 | 96.4 | 2.58× faster |
| frombuffer.offset | 3 elements | 342.0 | 132.5 | 2.58× faster |
| 2D vector absolute value | pre-existing rows | 248.1 | 96.1 | 2.58× faster |
| absolute | 3 elements | 249.0 | 96.4 | 2.58× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,350.0 | 2.59× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,680.0 | 2,945.0 | 2.61× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,610.0 | 1,000.0 | 2.61× faster |
| Output reuse: sin | 512 × 3, float64 | 4,540.0 | 1,730.0 | 2.62× faster |
| Output reuse: fmin | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| linspace: dtype=int64 | 512 samples | 4,260.0 | 1,620.0 | 2.63× faster |
| negative | 3 elements | 248.9 | 94.6 | 2.63× faster |
| fliplr | 1,024 elements | 275.5 | 104.5 | 2.64× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,960.0 | 4,530.0 | 2.64× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,200.0 | 2.64× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,850.0 | 700.0 | 2.64× faster |
| Array protocol: iter | 1,024 int64 elements | 19,484.0 | 7,347.4 | 2.65× faster |
| logical xor | 1,024 elements | 946.0 | 356.1 | 2.66× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 14,900.0 | 5,600.0 | 2.66× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 799.9 | 300.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,870.0 | 700.0 | 2.67× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 5,500.0 | 2.67× faster |
| logical or | 1,024 elements | 1,047.7 | 391.0 | 2.68× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,913.0 | 7,430.4 | 2.68× faster |
| nonzero | 3 elements | 414.5 | 154.5 | 2.68× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,165.0 | 2,670.0 | 2.68× faster |
| sinh | 1,024 elements | 4,941.5 | 1,841.0 | 2.68× faster |
| Output reuse: minimum | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,300.0 | 2.69× faster |
| Arguments: tobytes order | 512 × 3, float64 | 970.0 | 360.0 | 2.69× faster |
| fliplr | 3 elements | 280.5 | 104.0 | 2.70× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 4,100.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| reshape | 1,024 elements | 461.5 | 170.0 | 2.71× faster |
| integer operator.positive | 3 elements, int64 | 257.8 | 94.6 | 2.73× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,010.0 | 370.0 | 2.73× faster |
| integer operator.negative | 3 elements, int64 | 259.2 | 94.8 | 2.73× faster |
| 3D vector unary plus | pre-existing rows | 259.1 | 94.6 | 2.74× faster |
| 2D vector unary plus | pre-existing rows | 259.4 | 94.5 | 2.74× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| integer operator.invert | 3 elements, int64 | 259.0 | 94.1 | 2.75× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 3,300.0 | 2.76× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 145.0 | 2.76× faster |
| Array method: min | 3 elements | 411.4 | 149.1 | 2.76× faster |
| integer divide | 1,024 elements, int64 | 1,738.0 | 628.5 | 2.77× faster |
| Array method: max | 3 elements | 419.5 | 151.5 | 2.77× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,375.0 | 4,100.0 | 2.77× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 5,100.0 | 2.78× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,300.0 | 2.79× faster |
| arange | 3 elements | 388.2 | 139.1 | 2.79× faster |
| integer true divide | 1,024 elements, int64 | 1,754.8 | 628.4 | 2.79× faster |
| where(condition): 2d | 512 × 2 | 4,255.0 | 1,520.0 | 2.80× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 1,500.0 | 2.80× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 590.0 | 210.0 | 2.81× faster |
| integer operator.absolute | 3 elements, int64 | 259.5 | 92.3 | 2.81× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,250.0 | 800.0 | 2.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 850.0 | 300.0 | 2.83× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,020.0 | 360.0 | 2.83× faster |
| unravel index | 1,024 elements | 1,974.0 | 696.5 | 2.83× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,900.0 | 4,900.0 | 2.84× faster |
| matmul | 1,024 elements | 932.0 | 328.4 | 2.84× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,410.0 | 4,715.0 | 2.84× faster |
| Arguments: index range | 8 × 3, float64 | 1,280.0 | 450.0 | 2.84× faster |
| diag | 32 elements | 1,004.0 | 351.5 | 2.86× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,000.0 | 350.0 | 2.86× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 350.0 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 350.0 | 2.86× faster |
| Output reuse: maximum | 8 × 3, float64 | 430.0 | 150.0 | 2.87× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,100.0 | 2.87× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,100.0 | 2.87× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,900.0 | 1,700.0 | 2.88× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,700.0 | 2.89× faster |
| allclose | 1,024 elements | 12,226.5 | 4,226.5 | 2.89× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,766.2 | 610.1 | 2.89× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,495.0 | 1,550.0 | 2.90× faster |
| empty like | 1,024 elements | 345.5 | 119.0 | 2.90× faster |
| divmod | 3 elements | 617.0 | 212.0 | 2.91× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,502.5 | 3,947.0 | 2.91× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 3,700.0 | 2.92× faster |
| log2 | 1,024 elements | 3,147.5 | 1,078.0 | 2.92× faster |
| log | 1,024 elements | 3,151.0 | 1,079.0 | 2.92× faster |
| Output reuse: log | 512 × 3, float64 | 4,530.0 | 1,550.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,100.0 | 1,400.0 | 2.93× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| array equiv | 3 elements | 1,148.0 | 392.0 | 2.93× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 440.0 | 150.0 | 2.93× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,090.0 | 370.0 | 2.95× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 265.5 | 90.0 | 2.95× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,250.0 | 2.96× faster |
| diag | 3 elements | 778.5 | 263.0 | 2.96× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,080.0 | 2,390.0 | 2.96× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 950.0 | 320.0 | 2.97× faster |
| linspace: endpoint=False | 512 samples | 3,000.0 | 1,010.0 | 2.97× faster |
| Array method: prod | 3 elements | 486.0 | 163.5 | 2.97× faster |
| log1p | 1,024 elements | 4,882.0 | 1,639.5 | 2.98× faster |
| array equiv | 1,024 elements | 1,583.5 | 531.0 | 2.98× faster |
| squared distance | 1,024 elements | 1,426.3 | 477.7 | 2.99× faster |
| Array method: sum | 1,024 elements | 620.4 | 207.6 | 2.99× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,600.0 | 535.0 | 2.99× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 556.9 | 186.0 | 2.99× faster |
| sort | 3 elements, non-monotonic | 594.5 | 198.5 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 599.9 | 200.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 200.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 500.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,200.0 | 400.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 400.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place mod | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place bitwise or | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place left shift | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place right shift | 3 elements | 600.0 | 200.0 | 3.00× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 750.0 | 250.0 | 3.00× faster |
| array equal | 3 elements | 944.5 | 314.5 | 3.00× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,065.0 | 1,350.0 | 3.01× faster |
| outer | 1,024 elements | 7,396.0 | 2,456.0 | 3.01× faster |
| intp | scalar 1,024 | 226.0 | 75.0 | 3.01× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 580.5 | 192.2 | 3.02× faster |
| Output reuse: clip | 8 × 3, float64 | 1,300.0 | 430.0 | 3.02× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,405.0 | 795.0 | 3.03× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,565.0 | 4,480.0 | 3.03× faster |
| 2D vector negation | pre-existing rows | 263.0 | 86.8 | 3.03× faster |
| intp | scalar 3 | 226.0 | 74.5 | 3.03× faster |
| arctan2 | 1,024 elements | 8,697.4 | 2,860.9 | 3.04× faster |
| Arguments: var correction | 512 × 3, float64 | 13,585.0 | 4,460.0 | 3.05× faster |
| 3D vector negation | pre-existing rows | 267.2 | 87.7 | 3.05× faster |
| int64 | scalar 3 | 227.0 | 74.5 | 3.05× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,595.0 | 4,460.0 | 3.05× faster |
| array equal | 1,024 elements | 1,387.5 | 455.0 | 3.05× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,380.0 | 780.0 | 3.05× faster |
| eye | 32 × 32 | 1,062.0 | 348.0 | 3.05× faster |
| int64 | scalar 1,024 | 229.0 | 75.0 | 3.05× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 559.3 | 183.1 | 3.05× faster |
| vstack | 1,024 elements | 1,935.0 | 632.5 | 3.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,450.0 | 800.0 | 3.06× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 573.7 | 187.2 | 3.06× faster |
| clip | 1,024 elements | 1,994.3 | 650.7 | 3.06× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,330.0 | 760.0 | 3.07× faster |
| Output reuse: copysign | 8 × 3, float64 | 430.0 | 140.0 | 3.07× faster |
| Output reuse: greater equal | 8 × 3, float64 | 430.0 | 140.0 | 3.07× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 565.5 | 184.1 | 3.07× faster |
| reshape | 3 elements | 475.0 | 154.5 | 3.07× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 564.4 | 183.5 | 3.08× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,570.0 | 510.0 | 3.08× faster |
| eye | 2 × 2 | 744.0 | 241.5 | 3.08× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D vector addition | indexed row, tuple as right operand | 561.7 | 181.6 | 3.09× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,735.0 | 560.0 | 3.10× faster |
| Array method: astype | 1,024 elements | 656.6 | 211.4 | 3.11× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 570.3 | 183.4 | 3.11× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,850.0 | 2,200.0 | 3.11× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,340.0 | 750.0 | 3.12× faster |
| column stack | 3 elements | 1,320.0 | 422.5 | 3.12× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,250.0 | 2,000.0 | 3.12× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,250.0 | 2,000.0 | 3.12× faster |
| Array method: any | 3 elements | 787.5 | 252.0 | 3.12× faster |
| 2D vector addition | indexed row, tuple as left operand | 564.5 | 180.5 | 3.13× faster |
| Output reuse: std | 512 × 3, float64 | 13,955.0 | 4,460.0 | 3.13× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,910.0 | 610.0 | 3.13× faster |
| 3D vector addition | indexed row, tuple as right operand | 578.7 | 184.8 | 3.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| Output reuse: less | 8 × 3, float64 | 440.0 | 140.0 | 3.14× faster |
| Output reuse: less equal | 8 × 3, float64 | 440.0 | 140.0 | 3.14× faster |
| random.rand | 1,024 elements | 3,884.0 | 1,234.0 | 3.15× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,890.0 | 600.0 | 3.15× faster |
| Output reuse: positive | 512 × 3, float64 | 805.0 | 255.0 | 3.16× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 950.0 | 300.0 | 3.17× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,690.0 | 1,480.0 | 3.17× faster |
| diff | 1,024 elements | 1,626.0 | 512.5 | 3.17× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,620.0 | 510.0 | 3.18× faster |
| Output reuse: equal | 8 × 3, float64 | 445.0 | 140.0 | 3.18× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 590.5 | 185.6 | 3.18× faster |
| Arguments: take clip | 512 × 3, float64 | 3,730.0 | 1,170.0 | 3.19× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,900.0 | 1,850.0 | 3.19× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,700.0 | 2,100.0 | 3.19× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.0 | 2,100.0 | 3.19× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 591.1 | 185.2 | 3.19× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 560.6 | 175.6 | 3.19× faster |
| operator.matmul | 1,024 elements | 929.0 | 290.5 | 3.20× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,000.0 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 800.0 | 250.0 | 3.20× faster |
| Arguments: index tuple | 8 × 3, float64 | 960.0 | 300.0 | 3.20× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 499.9 | 3.20× faster |
| matmul | 3 elements | 507.9 | 158.6 | 3.20× faster |
| Output reuse: not equal | 8 × 3, float64 | 450.0 | 140.0 | 3.21× faster |
| Output reuse: greater | 8 × 3, float64 | 450.0 | 140.0 | 3.21× faster |
| random.rand | 3 elements | 426.0 | 132.0 | 3.23× faster |
| Arguments: index tuple | 512 × 3, float64 | 970.0 | 300.0 | 3.23× faster |
| 3D vector addition | indexed row, tuple as left operand | 589.2 | 182.2 | 3.23× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,100.0 | 3.24× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,450.0 | 3.24× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 597.9 | 183.6 | 3.26× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,200.0 | 6,200.0 | 3.26× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,440.0 | 1,360.0 | 3.26× faster |
| Arguments: reshape copy | 8 × 3, float64 | 720.0 | 220.0 | 3.27× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,900.0 | 1,800.0 | 3.28× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,140.0 | 4,300.0 | 3.29× faster |
| vstack | 3 elements | 1,399.5 | 425.0 | 3.29× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,910.0 | 580.0 | 3.29× faster |
| determinant | 32 × 32 | 6,417.9 | 1,948.7 | 3.29× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,230.0 | 4,310.0 | 3.30× faster |
| linalg.det | 32 × 32 | 6,400.0 | 1,933.0 | 3.31× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,300.0 | 1,900.0 | 3.32× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 587.4 | 177.0 | 3.32× faster |
| Arguments: std correction | 512 × 3, float64 | 14,295.0 | 4,300.0 | 3.32× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 19,950.0 | 6,000.0 | 3.33× faster |
| Array protocol: iter | 3 int64 elements | 400.2 | 120.3 | 3.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 999.9 | 300.0 | 3.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 450.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| isneginf | 1,024 elements | 1,380.0 | 413.0 | 3.34× faster |
| Arguments: searchsorted right | 8 elements | 670.0 | 200.0 | 3.35× faster |
| Output reuse: var | 512 × 3, float64 | 15,570.0 | 4,630.0 | 3.36× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| count nonzero | 1,024 elements | 589.5 | 175.0 | 3.37× faster |
| trace | 32 × 32 | 776.0 | 230.0 | 3.37× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,450.0 | 1,900.0 | 3.39× faster |
| cumprod | 1,024 elements | 4,329.6 | 1,273.9 | 3.40× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| random.uniform | 1,024 elements | 4,711.0 | 1,383.0 | 3.41× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 2,700.0 | 3.41× faster |
| diff | 3 elements | 1,337.0 | 392.0 | 3.41× faster |
| meshgrid | two 32-element vectors | 7,168.5 | 2,099.5 | 3.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,300.0 | 380.0 | 3.42× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,850.0 | 2,000.0 | 3.43× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,200.0 | 2,100.0 | 3.43× faster |
| broadcast arrays | 3 elements | 857.0 | 249.5 | 3.43× faster |
| broadcast arrays | 1,024 elements | 857.5 | 249.5 | 3.44× faster |
| 2D vector subtraction | existing row, tuple as right operand | 467.6 | 135.9 | 3.44× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 1,800.0 | 3.44× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,200.0 | 1,800.0 | 3.44× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,690.0 | 490.0 | 3.45× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,760.0 | 510.0 | 3.45× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,760.0 | 510.0 | 3.45× faster |
| Output reuse: stack | 8 × 3, float64 | 1,630.0 | 470.0 | 3.47× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 2,100.0 | 3.48× faster |
| trace | 1 × 3 | 746.0 | 214.5 | 3.48× faster |
| Arguments: unique equal nan | 512 elements | 7,940.0 | 2,280.0 | 3.48× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 471.8 | 135.1 | 3.49× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,650.0 | 1,330.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,300.0 | 1,800.0 | 3.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 799.9 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 399.9 | 3.50× faster |
| 2D vector addition | existing row, tuple as left operand | 468.5 | 133.7 | 3.50× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 471.1 | 134.4 | 3.51× faster |
| 2D vector subtraction | existing row, tuple as left operand | 473.7 | 134.6 | 3.52× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 2,600.0 | 3.54× faster |
| stack | 1,024 elements | 1,896.7 | 535.6 | 3.54× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,970.0 | 1,120.0 | 3.54× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| Output reuse: mean | 512 × 3, float64 | 5,390.0 | 1,520.0 | 3.55× faster |
| sin | 1,024 elements | 4,128.6 | 1,164.0 | 3.55× faster |
| positive | 1,024 elements | 658.0 | 185.5 | 3.55× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,100.0 | 2,000.0 | 3.55× faster |
| all | 1,024 elements | 1,622.5 | 455.6 | 3.56× faster |
| dot | 1,024 elements | 859.2 | 240.3 | 3.58× faster |
| identity | 32 × 32 | 1,382.0 | 386.5 | 3.58× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 1,900.0 | 3.58× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,800.0 | 1,900.0 | 3.58× faster |
| inner | 1,024 elements | 993.5 | 277.5 | 3.58× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 455.1 | 127.1 | 3.58× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,700.0 | 3.59× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 2,700.0 | 3.59× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 466.2 | 129.6 | 3.60× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,000.0 | 3.60× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D vector addition | existing row, tuple as right operand | 483.1 | 134.1 | 3.60× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,170.0 | 1,990.0 | 3.60× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 491.2 | 136.1 | 3.61× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,260.0 | 1,180.0 | 3.61× faster |
| 3D vector subtraction | existing row, tuple as right operand | 499.2 | 137.9 | 3.62× faster |
| rollaxis | 16 × 64 | 534.5 | 147.5 | 3.62× faster |
| argmax | 1,024 elements | 1,219.5 | 336.5 | 3.62× faster |
| Output reuse: prod | 512 × 3, float64 | 3,880.0 | 1,070.0 | 3.63× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 495.0 | 136.5 | 3.63× faster |
| integer divide | 3 elements, int64 | 575.8 | 158.7 | 3.63× faster |
| rollaxis | 1 × 3 | 533.5 | 147.0 | 3.63× faster |
| integer operator.matmul | 3 elements, int64 | 503.2 | 138.6 | 3.63× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 1,900.0 | 3.63× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,000.0 | 1,100.0 | 3.64× faster |
| 3D vector subtraction | existing row, tuple as left operand | 497.0 | 136.5 | 3.64× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,750.0 | 2,950.0 | 3.64× faster |
| moveaxis | 1 × 3 | 1,723.5 | 472.0 | 3.65× faster |
| take | 3 elements | 635.5 | 174.0 | 3.65× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 465.7 | 127.5 | 3.65× faster |
| cross | 1,024 × 3 | 16,744.0 | 4,583.7 | 3.65× faster |
| integer true divide | 3 elements, int64 | 576.6 | 157.8 | 3.65× faster |
| 3D vector addition | existing row, tuple as right operand | 496.2 | 135.6 | 3.66× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| arcsinh | 1,024 elements | 6,742.5 | 1,835.5 | 3.67× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,820.0 | 2,670.0 | 3.68× faster |
| 3D vector addition | existing row, tuple as left operand | 497.2 | 135.1 | 3.68× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 482.6 | 131.0 | 3.68× faster |
| vecdot | 3 elements | 496.0 | 134.5 | 3.69× faster |
| distance | 1,024 elements | 1,907.7 | 514.7 | 3.71× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,750.0 | 2,900.0 | 3.71× faster |
| Output reuse: argmin | 8 × 3, float64 | 650.0 | 175.0 | 3.71× faster |
| Output reuse: argmax | 8 × 3, float64 | 650.0 | 175.0 | 3.71× faster |
| Arguments: astype dtype | 512 × 3, float64 | 930.0 | 250.0 | 3.72× faster |
| Output reuse: take | 512 × 3, float64 | 3,465.0 | 925.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,000.0 | 1,600.0 | 3.75× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 750.0 | 200.0 | 3.75× faster |
| moveaxis | 16 × 64 | 1,747.0 | 464.5 | 3.76× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,670.0 | 440.0 | 3.80× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,585.0 | 1,470.0 | 3.80× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,140.0 | 300.0 | 3.80× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,140.0 | 300.0 | 3.80× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 2,600.0 | 3.81× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,870.0 | 490.0 | 3.82× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,610.0 | 420.0 | 3.83× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 498.3 | 129.5 | 3.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,700.0 | 700.0 | 3.86× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 699.9 | 3.86× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,710.0 | 1,220.0 | 3.86× faster |
| squared length | 1,024 elements | 888.6 | 229.9 | 3.87× faster |
| interp.unordered | 1,024 elements | 41,370.5 | 10,690.5 | 3.87× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| degrees | 1,024 elements | 1,227.6 | 315.9 | 3.89× faster |
| ravel multi index | 3 elements | 687.0 | 176.5 | 3.89× faster |
| rad2deg | 1,024 elements | 1,233.0 | 316.2 | 3.90× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 800.0 | 205.0 | 3.90× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,680.0 | 430.0 | 3.91× faster |
| identity | 2 × 2 | 1,066.0 | 272.0 | 3.92× faster |
| flatnonzero | 3 elements | 815.5 | 207.0 | 3.94× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 799.9 | 200.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 750.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 350.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| in-place bitwise and | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place bitwise xor | 3 elements | 600.0 | 150.0 | 4.00× faster |
| in-place bitwise xor | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| Array protocol: repr | 1,024 int64 elements | 15,995.0 | 3,989.4 | 4.01× faster |
| unique: return index | 512 elements | 13,270.0 | 3,300.0 | 4.02× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,395.0 | 1,330.0 | 4.06× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,815.0 | 1,680.0 | 4.06× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,380.0 | 340.0 | 4.06× faster |
| stack | 3 elements | 1,389.5 | 341.8 | 4.07× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 860.0 | 210.0 | 4.10× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,850.0 | 450.0 | 4.11× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,360.0 | 330.0 | 4.12× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,650.0 | 400.0 | 4.12× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,650.0 | 400.0 | 4.12× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,630.0 | 395.0 | 4.13× faster |
| full like | 3 elements | 694.5 | 168.0 | 4.13× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,500.0 | 1,330.0 | 4.14× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,760.0 | 1,150.0 | 4.14× faster |
| operator.matmul | 3 elements | 501.0 | 121.0 | 4.14× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,195.0 | 530.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,450.0 | 350.0 | 4.14× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,260.0 | 545.0 | 4.15× faster |
| sin out | 512 elements | 2,740.0 | 660.0 | 4.15× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,890.0 | 455.0 | 4.15× faster |
| interp.unordered | 3 elements | 680.0 | 163.5 | 4.16× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,800.0 | 3,300.0 | 4.18× faster |
| where | 3 elements | 534.2 | 127.4 | 4.19× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,110.0 | 740.0 | 4.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 590.0 | 140.0 | 4.21× faster |
| integer operator.true divide | 3 elements, int64 | 594.2 | 140.7 | 4.22× faster |
| searchsorted | 3 elements | 613.0 | 145.0 | 4.23× faster |
| broadcast shapes | 1,024 elements | 859.5 | 203.0 | 4.23× faster |
| Arguments: full like shape | 8 × 3, float64 | 890.0 | 210.0 | 4.24× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,170.0 | 510.0 | 4.25× faster |
| isposinf | 1,024 elements | 1,756.5 | 412.5 | 4.26× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,155.0 | 270.0 | 4.28× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,840.0 | 430.0 | 4.28× faster |
| broadcast to | 3 elements | 1,533.5 | 358.0 | 4.28× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| Arguments: ones like shape | 8 × 3, float64 | 900.0 | 210.0 | 4.29× faster |
| broadcast shapes | 3 elements | 875.0 | 204.0 | 4.29× faster |
| cumsum | 1,024 elements | 4,342.0 | 1,008.5 | 4.31× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 600.0 | 4.33× faster |
| around | 1,024 elements | 923.5 | 213.0 | 4.34× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 3,100.0 | 4.35× faster |
| full | 3 elements | 544.5 | 125.0 | 4.36× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,830.0 | 420.0 | 4.36× faster |
| ix  | 1,024 elements | 1,515.0 | 346.9 | 4.37× faster |
| interp | 3 elements | 668.5 | 153.0 | 4.37× faster |
| log10 | 1,024 elements | 4,728.0 | 1,077.5 | 4.39× faster |
| broadcast to | 1,024 elements | 1,525.5 | 347.0 | 4.40× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,840.0 | 1,550.0 | 4.41× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,650.0 | 600.0 | 4.42× faster |
| Array method: all | 3 elements | 677.6 | 153.2 | 4.42× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,550.0 | 350.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 699.9 | 4.43× faster |
| Array method: sum | 3 elements | 400.1 | 90.1 | 4.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 900.0 | 200.0 | 4.50× faster |
| ptp | 1,024 elements | 1,727.5 | 383.5 | 4.50× faster |
| repeat | 3 elements | 632.5 | 140.0 | 4.52× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,260.0 | 500.0 | 4.52× faster |
| Array method: mean | 1,024 elements | 1,652.5 | 365.0 | 4.53× faster |
| ix  | 3 elements | 1,513.8 | 334.3 | 4.53× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,200.0 | 6,890.0 | 4.53× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| expand dims | 3 elements | 1,055.0 | 230.5 | 4.58× faster |
| expand dims | 1,024 elements | 1,055.0 | 230.0 | 4.59× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,635.0 | 6,870.0 | 4.60× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 650.0 | 4.62× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,475.0 | 750.0 | 4.63× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,480.0 | 750.0 | 4.64× faster |
| round | 1,024 elements | 854.5 | 183.4 | 4.66× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 700.0 | 150.0 | 4.67× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,845.0 | 5,955.0 | 4.68× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,550.0 | 330.0 | 4.70× faster |
| hstack | 1,024 elements | 1,510.5 | 320.9 | 4.71× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,590.0 | 550.0 | 4.71× faster |
| Array protocol: contains | 1,024 int64 elements | 1,227.3 | 260.4 | 4.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,650.0 | 350.0 | 4.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| argmax | 3 elements | 686.5 | 144.5 | 4.75× faster |
| nansum | 1,024 elements, finite/NaN | 4,554.5 | 955.5 | 4.77× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,390.0 | 710.0 | 4.77× faster |
| fabs | 1,024 elements | 1,572.0 | 326.0 | 4.82× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,325.0 | 480.0 | 4.84× faster |
| ravel multi index | 1,024 elements | 3,759.5 | 774.5 | 4.85× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| Array method: any | 1,024 elements | 1,269.5 | 261.0 | 4.86× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,665.0 | 5,890.0 | 4.87× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,950.0 | 400.0 | 4.88× faster |
| Output reuse: nanmin | 512 × 3, float64 | 10,000.0 | 2,040.0 | 4.90× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,520.0 | 310.0 | 4.90× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,525.0 | 310.0 | 4.92× faster |
| argmin | 3 elements | 697.5 | 141.5 | 4.93× faster |
| 2D vector cross product | pre-existing rows | 347.3 | 70.4 | 4.93× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,800.0 | 4.96× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,800.0 | 4.96× faster |
| Output reuse: nanmax | 512 × 3, float64 | 10,325.0 | 2,070.0 | 4.99× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,160.0 | 5,040.0 | 4.99× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 999.9 | 200.0 | 5.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,600.0 | 320.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,500.0 | 1,100.0 | 5.00× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,705.0 | 540.0 | 5.01× faster |
| meshgrid | two 3-element vectors | 6,490.5 | 1,294.0 | 5.02× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,050.0 | 2,800.0 | 5.02× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,225.0 | 5,020.0 | 5.02× faster |
| around | 3 elements | 687.5 | 136.5 | 5.04× faster |
| Output reuse: amax | 8 × 3, float64 | 1,310.0 | 260.0 | 5.04× faster |
| std | 1,024 elements | 6,243.0 | 1,236.0 | 5.05× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,050.0 | 600.0 | 5.08× faster |
| sum | 1,024 elements | 1,119.7 | 219.2 | 5.11× faster |
| argsort | 3 elements, non-monotonic | 788.5 | 153.5 | 5.14× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,700.0 | 330.0 | 5.15× faster |
| inner | 3 elements | 554.5 | 107.5 | 5.16× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,450.0 | 2,800.0 | 5.16× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,795.0 | 4,990.0 | 5.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,800.0 | 5.18× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,800.0 | 5.18× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 2,700.0 | 5.19× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,840.0 | 4,980.0 | 5.19× faster |
| amin | 1,024 elements | 1,027.0 | 196.6 | 5.22× faster |
| Output reuse: amin | 8 × 3, float64 | 1,310.0 | 250.0 | 5.24× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,700.0 | 2,800.0 | 5.25× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,590.0 | 5,055.0 | 5.26× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,580.0 | 1,060.0 | 5.26× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,800.0 | 2,800.0 | 5.29× faster |
| amax | 1,024 elements | 1,020.1 | 192.9 | 5.29× faster |
| array | 1,024 elements | 21,411.5 | 4,043.5 | 5.30× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,300.0 | 2,700.0 | 5.30× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,650.0 | 500.0 | 5.30× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,000.0 | 5.30× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,970.0 | 560.0 | 5.30× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,785.0 | 5,040.0 | 5.31× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| nonzero | 1,024 elements | 2,980.0 | 558.5 | 5.34× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,975.0 | 5,010.0 | 5.38× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| zeros like | 1,024 elements | 912.5 | 168.3 | 5.42× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,100.0 | 2,600.0 | 5.42× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,500.0 | 460.0 | 5.43× faster |
| Output reuse: logical and | 8 × 3, float64 | 980.0 | 180.0 | 5.44× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,225.0 | 5,000.0 | 5.45× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 1,100.0 | 5.45× faster |
| zeros like: dtype=int | 512 elements | 930.0 | 170.0 | 5.47× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,200.0 | 400.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,650.0 | 300.0 | 5.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,650.0 | 300.0 | 5.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,650.0 | 300.0 | 5.50× faster |
| Output reuse: logical or | 8 × 3, float64 | 990.0 | 180.0 | 5.50× faster |
| zeros like: dtype=float | 512 elements | 940.0 | 170.0 | 5.53× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,600.0 | 650.0 | 5.54× faster |
| flatnonzero | 1,024 elements | 3,390.5 | 608.5 | 5.57× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 15,100.0 | 2,700.0 | 5.59× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,350.0 | 950.0 | 5.63× faster |
| Array method: mean | 3 elements | 1,406.5 | 249.0 | 5.65× faster |
| Output reuse: radians | 512 × 3, float64 | 1,670.0 | 295.0 | 5.66× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| deg2rad | 1,024 elements | 1,231.8 | 215.6 | 5.71× faster |
| zeros like: dtype=bool | 8 elements | 800.0 | 140.0 | 5.71× faster |
| radians | 1,024 elements | 1,231.1 | 215.3 | 5.72× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,300.0 | 399.9 | 5.75× faster |
| argwhere | 1,024 elements | 4,117.8 | 714.7 | 5.76× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 3D vector dot product | pre-existing rows | 421.1 | 72.1 | 5.84× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 900.0 | 5.89× faster |
| argmin | 1,024 elements | 1,216.0 | 205.0 | 5.93× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,450.0 | 580.0 | 5.95× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,380.0 | 400.0 | 5.95× faster |
| dot | 3 elements | 428.5 | 71.8 | 5.97× faster |
| 2D vector dot product | pre-existing rows | 421.0 | 70.4 | 5.98× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 900.0 | 6.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,800.0 | 300.0 | 6.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,400.0 | 400.0 | 6.00× faster |
| in-place bitwise and | 3 elements | 600.0 | 100.0 | 6.00× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,645.0 | 440.0 | 6.01× faster |
| round | 3 elements | 632.0 | 105.0 | 6.02× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,360.0 | 390.0 | 6.05× faster |
| Output reuse: logical xor | 8 × 3, float64 | 970.0 | 160.0 | 6.06× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,670.0 | 440.0 | 6.07× faster |
| zeros like: dtype=bool | 512 elements | 850.0 | 140.0 | 6.07× faster |
| zeros like: dtype=float | 8 elements | 795.0 | 130.0 | 6.12× faster |
| searchsorted | 1,024 elements | 9,750.5 | 1,585.5 | 6.15× faster |
| zeros like: dtype=int | 8 elements | 800.0 | 130.0 | 6.15× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Output reuse: sum | 8 × 3, float64 | 1,180.0 | 190.0 | 6.21× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,405.0 | 3,435.0 | 6.23× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 400.0 | 6.25× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,785.0 | 285.0 | 6.26× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,130.0 | 180.0 | 6.28× faster |
| Output reuse: prod | 8 × 3, float64 | 1,150.0 | 180.0 | 6.39× faster |
| ones like | 3 elements | 819.0 | 128.0 | 6.40× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 250.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| random.randint | 1,024 elements | 8,254.0 | 1,284.5 | 6.43× faster |
| Arguments: unique options | 512 elements | 21,330.0 | 3,290.0 | 6.48× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,950.0 | 300.0 | 6.50× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 800.0 | 6.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 650.0 | 100.0 | 6.50× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,110.0 | 170.0 | 6.53× faster |
| Arguments: interp period | 8 elements | 6,110.0 | 930.0 | 6.57× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| outer | 3 elements | 1,205.5 | 180.5 | 6.68× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,350.0 | 500.0 | 6.70× faster |
| Output reuse: all | 8 × 3, float64 | 1,210.0 | 180.0 | 6.72× faster |
| diagflat | 32 elements | 2,756.5 | 407.5 | 6.76× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,560.0 | 230.0 | 6.78× faster |
| unique: return index | 8 elements | 2,920.0 | 430.0 | 6.79× faster |
| ones | 3 elements | 593.1 | 86.7 | 6.84× faster |
| prod | 3 elements | 920.5 | 134.0 | 6.87× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,890.0 | 420.0 | 6.88× faster |
| Output reuse: isneginf | 8 × 3, float64 | 900.0 | 130.0 | 6.92× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,876.0 | 2,000.5 | 6.94× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,500.0 | 500.0 | 7.00× faster |
| ptp | 3 elements | 1,492.5 | 212.5 | 7.02× faster |
| random.uniform | 3 elements | 1,223.5 | 174.0 | 7.03× faster |
| tile | 1,024 elements | 2,270.5 | 321.5 | 7.06× faster |
| linspace: dtype=int64 | 8 samples | 3,400.0 | 480.0 | 7.08× faster |
| mean | 1,024 elements | 1,953.0 | 273.5 | 7.14× faster |
| hstack | 3 elements | 1,013.8 | 140.3 | 7.23× faster |
| Output reuse: any | 8 × 3, float64 | 1,230.0 | 170.0 | 7.24× faster |
| any | 3 elements | 1,185.5 | 163.5 | 7.25× faster |
| cumsum | 3 elements | 969.5 | 133.5 | 7.26× faster |
| squared length | 3 elements | 454.4 | 62.0 | 7.33× faster |
| isneginf | 3 elements | 899.0 | 122.5 | 7.34× faster |
| 3D vector squared length | pre-existing rows | 459.9 | 61.9 | 7.43× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,750.0 | 500.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,835.0 | 1,710.0 | 7.51× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,670.0 | 355.0 | 7.52× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,710.0 | 360.0 | 7.53× faster |
| 2D vector squared length | pre-existing rows | 457.9 | 60.6 | 7.56× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,560.0 | 1,660.0 | 7.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 700.0 | 7.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 700.0 | 7.57× faster |
| interp.periodic | 3 elements | 6,009.5 | 793.0 | 7.58× faster |
| clip | 3 elements | 1,294.0 | 170.4 | 7.59× faster |
| zeros like | 3 elements | 730.8 | 95.9 | 7.62× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,200.0 | 1,600.0 | 7.62× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,585.0 | 1,650.0 | 7.63× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,080.0 | 140.0 | 7.71× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,180.0 | 150.0 | 7.87× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,260.0 | 160.0 | 7.88× faster |
| diagflat | 3 elements | 2,507.0 | 313.5 | 8.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 200.0 | 8.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 200.0 | 8.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| linspace: dtype=float64 | 8 samples | 2,980.0 | 370.0 | 8.05× faster |
| Arguments: index memoryview | 8 × 3, float64 | 985.0 | 120.0 | 8.21× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,400.0 | 1,500.0 | 8.27× faster |
| amin | 3 elements | 889.1 | 107.4 | 8.28× faster |
| amax | 3 elements | 891.5 | 107.3 | 8.31× faster |
| cumprod | 3 elements | 863.0 | 103.7 | 8.32× faster |
| indices | 2 × 2 | 1,657.5 | 199.0 | 8.33× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,350.0 | 160.0 | 8.44× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,130.0 | 250.0 | 8.52× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,130.0 | 130.0 | 8.69× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,280.0 | 145.0 | 8.83× faster |
| linspace: dtype=bool | 8 samples | 3,200.0 | 360.0 | 8.89× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,790.0 | 200.0 | 8.95× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,800.0 | 200.0 | 9.00× faster |
| sum | 3 elements | 915.6 | 100.7 | 9.09× faster |
| roll | 1,024 elements | 4,018.0 | 438.0 | 9.17× faster |
| Output reuse: any | 512 × 3, float64 | 4,330.0 | 470.0 | 9.21× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 400.0 | 9.25× faster |
| linspace | 1,024 elements | 3,357.7 | 355.9 | 9.43× faster |
| linspace: endpoint=False | 8 samples | 2,555.0 | 270.0 | 9.46× faster |
| 3D vector squared distance | pre-existing rows | 722.0 | 76.2 | 9.48× faster |
| squared distance | 3 elements | 728.1 | 76.2 | 9.56× faster |
| isposinf | 3 elements | 1,161.5 | 121.5 | 9.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.0 | 700.0 | 9.57× faster |
| linspace: retstep=True | 8 samples | 2,790.0 | 290.0 | 9.62× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,750.0 | 700.0 | 9.64× faster |
| 2D vector squared distance | pre-existing rows | 717.2 | 73.1 | 9.81× faster |
| Output reuse: all | 512 × 3, float64 | 4,620.0 | 470.0 | 9.83× faster |
| 3D vector distance | pre-existing rows | 1,156.8 | 116.2 | 9.96× faster |
| distance | 3 elements | 1,163.0 | 115.5 | 10.07× faster |
| any | 1,024 elements | 1,671.5 | 165.5 | 10.10× faster |
| all | 3 elements | 1,097.8 | 108.4 | 10.13× faster |
| 2D vector distance | pre-existing rows | 1,152.6 | 113.2 | 10.18× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 700.0 | 10.29× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,135.0 | 790.0 | 10.30× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,370.0 | 230.0 | 10.30× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,370.0 | 230.0 | 10.30× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,450.0 | 1,305.0 | 10.31× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,700.0 | 650.0 | 10.31× faster |
| nansum | 3 elements, finite/NaN | 2,408.5 | 231.0 | 10.43× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 650.0 | 10.46× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,885.0 | 180.0 | 10.47× faster |
| linalg.norm | 3 elements | 832.7 | 78.4 | 10.62× faster |
| 3D vector length (norm) | pre-existing rows | 833.0 | 78.3 | 10.64× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,825.0 | 170.0 | 10.74× faster |
| determinant | 3 × 3 | 1,466.0 | 136.5 | 10.74× faster |
| 2D vector length (norm) | pre-existing rows | 828.1 | 76.9 | 10.77× faster |
| random.randint | 3 elements | 2,497.5 | 229.5 | 10.88× faster |
| linalg.det | 3 × 3 | 1,488.3 | 136.3 | 10.92× faster |
| mean | 3 elements | 1,682.0 | 153.0 | 10.99× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,700.0 | 500.0 | 11.40× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,750.0 | 500.0 | 11.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,100.0 | 600.0 | 11.83× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 600.0 | 12.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.0 | 600.0 | 12.00× faster |
| Output reuse: mean | 8 × 3, float64 | 2,330.0 | 190.0 | 12.26× faster |
| tile | 3 elements | 1,762.0 | 142.0 | 12.41× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,300.0 | 500.0 | 12.60× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,400.0 | 500.0 | 12.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 500.0 | 12.80× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,670.0 | 130.0 | 12.85× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 500.0 | 13.00× faster |
| Output reuse: var | 8 × 3, float64 | 5,465.0 | 420.0 | 13.01× faster |
| unique: return counts | 8 elements | 5,000.0 | 380.0 | 13.16× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,935.0 | 2,110.0 | 13.24× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,010.0 | 2,110.0 | 13.27× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 500.0 | 13.60× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,725.0 | 200.0 | 13.62× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,465.0 | 2,080.0 | 13.69× faster |
| roll | 3 elements | 3,646.0 | 266.0 | 13.71× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,445.0 | 2,070.0 | 13.74× faster |
| argwhere | 3 elements | 1,565.5 | 113.7 | 13.77× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 500.0 | 13.80× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,950.0 | 500.0 | 13.90× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,045.0 | 145.0 | 14.10× faster |
| Output reuse: std | 8 × 3, float64 | 5,790.0 | 410.0 | 14.12× faster |
| normalize | 3 elements | 1,288.0 | 91.2 | 14.12× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,815.0 | 620.0 | 14.22× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,500.0 | 520.0 | 14.42× faster |
| nanmin | 3 elements, finite/NaN | 1,800.0 | 124.5 | 14.46× faster |
| nanmax | 3 elements, finite/NaN | 1,755.5 | 121.0 | 14.51× faster |
| 3D vector normalization | pre-existing rows | 1,333.9 | 91.1 | 14.64× faster |
| linspace | 3 elements | 2,620.0 | 174.9 | 14.98× faster |
| 2D vector normalization | pre-existing rows | 1,337.2 | 88.8 | 15.06× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,570.0 | 170.0 | 15.12× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,850.0 | 450.0 | 15.22× faster |
| random.seed | seed value | 1,430.5 | 93.0 | 15.38× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,250.0 | 400.0 | 15.62× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 400.0 | 15.75× faster |
| Arguments: unique equal nan | 8 elements | 4,910.0 | 310.0 | 15.84× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,765.0 | 1,610.0 | 16.00× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,500.0 | 400.0 | 16.25× faster |
| Arguments: unique options | 8 elements | 8,635.0 | 530.0 | 16.29× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,550.0 | 400.0 | 16.38× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,385.0 | 1,610.0 | 16.39× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,800.0 | 350.0 | 16.57× faster |
| Array protocol: contains | 3 int64 elements | 991.4 | 59.6 | 16.63× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,720.0 | 1,570.0 | 17.02× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,955.0 | 1,560.0 | 17.28× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,780.0 | 320.0 | 18.06× faster |
| Arguments: var correction | 8 × 3, float64 | 5,620.0 | 310.0 | 18.13× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,560.0 | 290.0 | 19.17× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,990.0 | 300.0 | 19.97× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 300.0 | 20.00× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,890.0 | 290.0 | 20.31× faster |
| Arguments: std correction | 8 × 3, float64 | 5,920.0 | 290.0 | 20.41× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,120.0 | 830.0 | 21.83× faster |
| unique | 3 elements | 4,900.0 | 191.8 | 25.55× faster |
| std | 3 elements | 5,306.5 | 204.5 | 25.95× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,690.0 | 660.0 | 26.80× faster |
| isclose | 3 elements | 8,366.5 | 273.5 | 30.59× faster |
| unique: axis=0, return index | 8 × 2 | 14,340.0 | 410.0 | 34.98× faster |
| unique: axis=0, return counts | 512 × 2 | 138,715.0 | 3,800.0 | 36.50× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 20,095.0 | 550.0 | 36.54× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 192,875.0 | 5,240.0 | 36.81× faster |
| unique: axis=0, return counts | 8 × 2 | 16,385.0 | 420.0 | 39.01× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 155,285.0 | 3,790.0 | 40.97× faster |
| unique: axis=0, return index | 512 × 2 | 147,005.0 | 3,480.0 | 42.24× faster |
| allclose | 3 elements | 9,502.0 | 184.5 | 51.50× faster |
| 3D vector cross product | pre-existing rows | 10,127.0 | 96.5 | 104.94× faster |
| cross | 3 elements | 10,141.0 | 96.6 | 104.98× faster |
| Array protocol: repr | 3 int64 elements | 11,288.0 | 87.2 | 129.45× faster |
| coplanar | 4 points | 12,669.5 | 66.0 | 191.96× faster |
| coplanar | 1,024 points | 810,671.0 | 997.0 | 813.11× faster |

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

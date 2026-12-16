# nvarray full benchmark (arm64, windows)

**2026-12-16 00:31 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1990/1997**
Median nvarray vs NumPy: **2.50× faster** · Average nvarray vs NumPy: **4.30× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 76.5 | 81.5 | 1.07× slower |
| asarray **NumPy wins** | 3 elements | 77.0 | 82.0 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 76.5 | 79.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 77.0 | 79.5 | 1.03× slower |
| Array protocol: len | 3 int64 elements | 51.2 | 51.2 | same speed |
| Arguments: array copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 51.2 | 51.1 | 1.00× faster |
| Output reuse: invert | 512 × 3, int64 | 480.0 | 470.0 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 201.9 | 193.7 | 1.04× faster |
| Array method: tolist | 3 elements | 104.2 | 98.4 | 1.06× faster |
| Array method: tobytes | 3 elements | 84.3 | 77.5 | 1.09× faster |
| Arguments: array copy | 8 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Output reuse: isnan | 512 × 3, float64 | 440.0 | 400.0 | 1.10× faster |
| Output reuse: isinf | 512 × 3, float64 | 440.0 | 400.0 | 1.10× faster |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 215.9 | 194.3 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 55,130.0 | 49,150.0 | 1.12× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,173.0 | 44,459.5 | 1.13× faster |
| Arguments: astype copy | 8 × 3, float64 | 115.0 | 100.0 | 1.15× faster |
| Array method: tolist | 1,024 elements | 11,729.5 | 10,112.0 | 1.16× faster |
| Array method: transpose | 3 elements | 173.0 | 147.0 | 1.18× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,250.0 | 2,760.0 | 1.18× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,095.0 | 2,615.0 | 1.18× faster |
| Array method: tolist.rows | 3 × 3 float64 | 161.0 | 136.0 | 1.18× faster |
| Array method: transpose | 1,024 elements | 173.5 | 146.0 | 1.19× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,414.6 | 1,178.7 | 1.20× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 119.5 | 99.0 | 1.21× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,530.0 | 3,750.0 | 1.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| integer mod | 1,024 elements, int64 | 1,424.6 | 1,171.1 | 1.22× faster |
| hypot | 1,024 elements | 3,067.6 | 2,517.3 | 1.22× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 3,200.0 | 1.22× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 3,200.0 | 1.22× faster |
| Output reuse: left shift | 512 × 3, int64 | 720.0 | 590.0 | 1.22× faster |
| Output reuse: right shift | 512 × 3, int64 | 720.0 | 590.0 | 1.22× faster |
| integer remainder | 1,024 elements, int64 | 1,435.8 | 1,171.7 | 1.23× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 1,700.0 | 1.24× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,700.0 | 1.24× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 1,050.0 | 1.24× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,436.6 | 1,155.8 | 1.24× faster |
| Output reuse: floor | 512 × 3, float64 | 460.0 | 370.0 | 1.24× faster |
| Array method: ravel | 3 elements | 100.1 | 79.6 | 1.26× faster |
| Array method: ravel | 1,024 elements | 100.4 | 79.6 | 1.26× faster |
| ceil | 1,024 elements | 441.8 | 348.2 | 1.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,800.0 | 1.28× faster |
| Array method: prod | 1,024 elements | 1,741.5 | 1,337.0 | 1.30× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 50,795.0 | 38,703.0 | 1.31× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,900.0 | 1.32× faster |
| pow | 3 elements | 282.8 | 213.9 | 1.32× faster |
| Output reuse: sign | 512 × 3, float64 | 1,000.0 | 755.0 | 1.32× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 46,922.5 | 35,273.5 | 1.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,200.0 | 1.33× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 2,100.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 300.0 | 1.33× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 900.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 300.0 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 120.0 | 90.0 | 1.33× faster |
| Output reuse: sqrt | 512 × 3, float64 | 800.0 | 600.0 | 1.33× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,040.0 | 4,520.0 | 1.34× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,090.0 | 4,530.0 | 1.34× faster |
| integer divmod | 1,024 elements, int64 | 1,944.2 | 1,444.6 | 1.35× faster |
| power | 3 elements | 288.3 | 213.9 | 1.35× faster |
| bincount | 1,024 elements | 1,565.0 | 1,159.5 | 1.35× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.0 | 200.0 | 1.35× faster |
| operator.divmod | 1,024 elements | 1,979.3 | 1,461.2 | 1.35× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,592.7 | 1,175.2 | 1.36× faster |
| Arguments: fromiter count | 512 Python integers | 7,295.0 | 5,380.0 | 1.36× faster |
| integer negative | 1,024 elements, int64 | 442.1 | 325.4 | 1.36× faster |
| Array method: reshape | 1,024 elements | 151.0 | 110.8 | 1.36× faster |
| fromiter | 1,024 elements | 14,155.0 | 10,386.0 | 1.36× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 2,200.0 | 1.36× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,384.3 | 1,011.8 | 1.37× faster |
| invert | 1,024 elements | 446.0 | 325.9 | 1.37× faster |
| Output reuse: logical not | 512 × 3, float64 | 850.0 | 620.0 | 1.37× faster |
| right shift | 1,024 elements | 548.4 | 399.6 | 1.37× faster |
| bitwise invert | 1,024 elements | 448.4 | 326.0 | 1.38× faster |
| bitwise not | 1,024 elements | 449.5 | 326.2 | 1.38× faster |
| left shift | 1,024 elements | 527.8 | 382.4 | 1.38× faster |
| true divide | 1,024 elements | 514.0 | 370.4 | 1.39× faster |
| divide | 1,024 elements | 519.3 | 372.7 | 1.39× faster |
| Output reuse: trunc | 512 × 3, float64 | 460.0 | 330.0 | 1.39× faster |
| integer abs | 1,024 elements, int64 | 451.6 | 323.9 | 1.39× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 500.0 | 1.40× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| iterable | 1,024 elements | 109.5 | 78.0 | 1.40× faster |
| float64 | scalar 1,024 | 110.5 | 78.5 | 1.41× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 2,200.0 | 1.41× faster |
| float64 | scalar 3 | 111.5 | 79.0 | 1.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,700.0 | 1.41× faster |
| integer absolute | 1,024 elements, int64 | 457.1 | 323.4 | 1.41× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 850.0 | 600.0 | 1.42× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 1,200.0 | 1.42× faster |
| integer floor divide | 1,024 elements, int64 | 1,434.2 | 1,010.5 | 1.42× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,550.0 | 1.42× faster |
| iterable | 3 elements | 110.0 | 77.5 | 1.42× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,835.0 | 11,140.0 | 1.42× faster |
| subtract | 3 elements | 267.7 | 188.2 | 1.42× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,885.0 | 11,155.0 | 1.42× faster |
| frombuffer.writable | 3 elements | 169.5 | 119.0 | 1.42× faster |
| integer add | 1,024 elements, int64 | 509.7 | 357.4 | 1.43× faster |
| integer operator.negative | 1,024 elements, int64 | 457.9 | 319.0 | 1.44× faster |
| operator.left shift | 1,024 elements | 536.7 | 373.3 | 1.44× faster |
| frombuffer | 3 elements | 169.0 | 117.5 | 1.44× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 16,105.0 | 11,185.0 | 1.44× faster |
| Output reuse: stack | 512 × 3, float64 | 4,500.0 | 3,125.0 | 1.44× faster |
| multiply | 3 elements | 270.1 | 187.1 | 1.44× faster |
| operator.floordiv | 1,024 elements | 1,438.2 | 992.6 | 1.45× faster |
| operator.right shift | 1,024 elements | 563.8 | 388.3 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| remainder | 3 elements | 295.1 | 202.7 | 1.46× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,350.0 | 2,300.0 | 1.46× faster |
| integer operator.invert | 1,024 elements, int64 | 464.1 | 318.6 | 1.46× faster |
| add | 3 elements | 273.2 | 187.4 | 1.46× faster |
| mod | 3 elements | 295.8 | 202.8 | 1.46× faster |
| integer minimum | 1,024 elements, int64 | 539.6 | 369.6 | 1.46× faster |
| integer maximum | 1,024 elements, int64 | 539.4 | 369.2 | 1.46× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,800.0 | 2,600.0 | 1.46× faster |
| integer operator.absolute | 1,024 elements, int64 | 465.1 | 318.1 | 1.46× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,050.0 | 1,400.0 | 1.46× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 1,500.0 | 1.47× faster |
| Arguments: bincount weights | 512 elements | 1,110.0 | 755.0 | 1.47× faster |
| zeros | 1,024 elements | 247.6 | 168.4 | 1.47× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,700.0 | 1.47× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 1,700.0 | 1.47× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,700.0 | 1.47× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,234.1 | 1,515.5 | 1.47× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 2,100.0 | 1.48× faster |
| Output reuse: divmod | 8 × 3, float64 | 930.0 | 630.0 | 1.48× faster |
| minimum | 1,024 elements | 510.4 | 345.7 | 1.48× faster |
| isinf | 1,024 elements | 454.5 | 307.5 | 1.48× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 355.0 | 240.0 | 1.48× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,500.0 | 1.48× faster |
| maximum | 1,024 elements | 511.6 | 345.3 | 1.48× faster |
| Output reuse: isfinite | 512 × 3, float64 | 430.0 | 290.0 | 1.48× faster |
| frombuffer | 1,024 elements | 172.0 | 116.0 | 1.48× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 1,550.0 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 2,150.0 | 1.49× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,780.0 | 2,530.0 | 1.49× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 450.0 | 300.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 900.0 | 600.0 | 1.50× faster |
| Output reuse: logical not | 8 × 3, float64 | 270.0 | 180.0 | 1.50× faster |
| frombuffer.writable | 1,024 elements | 179.5 | 119.5 | 1.50× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,150.0 | 8,700.0 | 1.51× faster |
| Arguments: fromiter count | 8 Python integers | 530.0 | 350.0 | 1.51× faster |
| integer operator.add | 1,024 elements, int64 | 514.7 | 339.8 | 1.51× faster |
| isnan | 1,024 elements | 463.0 | 305.5 | 1.52× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 310.0 | 1.52× faster |
| integer not equal | 1,024 elements, int64 | 484.9 | 319.8 | 1.52× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,900.0 | 8,500.0 | 1.52× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,800.0 | 2,500.0 | 1.52× faster |
| nvarray | 3 elements | 134.7 | 88.5 | 1.52× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,020.0 | 670.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| fmax | 1,024 elements | 552.0 | 361.5 | 1.53× faster |
| nvarray | 1,024 elements | 244.8 | 160.1 | 1.53× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 1,500.0 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,500.0 | 1.53× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,900.0 | 8,400.0 | 1.54× faster |
| fmin | 1,024 elements | 553.0 | 360.0 | 1.54× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 650.0 | 1.54× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 2,600.0 | 1.54× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 910.0 | 590.0 | 1.54× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,300.0 | 8,600.0 | 1.55× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,600.0 | 8,100.0 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,100.0 | 8,400.0 | 1.56× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,355.0 | 1,510.0 | 1.56× faster |
| zeros | 3 elements | 134.8 | 86.4 | 1.56× faster |
| Array method: reshape | 3 elements | 151.1 | 96.7 | 1.56× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,800.0 | 8,150.0 | 1.57× faster |
| fmin.different | 1,024 elements | 524.0 | 333.5 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,050.0 | 8,300.0 | 1.57× faster |
| Output reuse: exp | 8 × 3, float64 | 300.0 | 190.0 | 1.58× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 490.0 | 310.0 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 950.0 | 600.0 | 1.58× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,300.0 | 1,450.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,700.0 | 1.59× faster |
| Output reuse: radians | 8 × 3, float64 | 270.0 | 170.0 | 1.59× faster |
| Output reuse: square | 8 × 3, float64 | 270.0 | 170.0 | 1.59× faster |
| power | 1,024 elements | 6,862.7 | 4,320.9 | 1.59× faster |
| pow | 1,024 elements | 6,861.3 | 4,313.5 | 1.59× faster |
| interp.periodic | 1,024 elements | 25,657.5 | 16,114.5 | 1.59× faster |
| sqrt out | 512 elements | 470.0 | 295.0 | 1.59× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| divide | 3 elements | 260.8 | 162.7 | 1.60× faster |
| empty | 3 elements | 134.8 | 84.0 | 1.60× faster |
| floor divide | 3 elements | 288.2 | 179.0 | 1.61× faster |
| Arguments: empty like shape | 8 × 3, float64 | 290.0 | 180.0 | 1.61× faster |
| integer less | 1,024 elements, int64 | 460.2 | 285.3 | 1.61× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,889.7 | 2,408.6 | 1.61× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,100.0 | 8,100.0 | 1.62× faster |
| integer equal | 1,024 elements, int64 | 461.3 | 285.2 | 1.62× faster |
| true divide | 3 elements | 263.0 | 162.4 | 1.62× faster |
| Output reuse: rint | 512 × 3, float64 | 470.0 | 290.0 | 1.62× faster |
| integer less equal | 1,024 elements, int64 | 462.4 | 285.0 | 1.62× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 400.0 | 1.62× faster |
| Output reuse: trunc | 8 × 3, float64 | 260.0 | 160.0 | 1.62× faster |
| sqrt | 1,024 elements | 632.8 | 389.4 | 1.63× faster |
| integer operator.not equal | 1,024 elements, int64 | 498.6 | 306.2 | 1.63× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,200.0 | 8,100.0 | 1.63× faster |
| integer greater | 1,024 elements, int64 | 465.0 | 284.5 | 1.63× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,650.0 | 1.64× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 550.0 | 1.64× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 2,200.0 | 1.64× faster |
| Arguments: transpose axes | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Output reuse: sinh | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| 3D vector subtraction | pre-existing rows | 282.8 | 172.6 | 1.64× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,600.0 | 8,300.0 | 1.64× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 250.0 | 1.64× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,450.0 | 8,200.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,400.0 | 1.64× faster |
| integer greater equal | 1,024 elements, int64 | 469.7 | 285.2 | 1.65× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,010.0 | 1,220.0 | 1.65× faster |
| trunc | 3 elements | 276.5 | 167.5 | 1.65× faster |
| 3D vector component-wise multiplication | pre-existing rows | 283.6 | 171.4 | 1.65× faster |
| floor | 1,024 elements | 451.6 | 272.0 | 1.66× faster |
| vecdot | 1,024 elements | 908.0 | 545.5 | 1.66× faster |
| prod | 1,024 elements | 2,177.0 | 1,307.5 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,000.0 | 7,800.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 300.0 | 1.67× faster |
| 2D vector subtraction | pre-existing rows | 283.7 | 169.8 | 1.67× faster |
| array | 3 elements | 233.7 | 139.6 | 1.67× faster |
| trunc | 1,024 elements | 465.5 | 278.0 | 1.67× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,400.0 | 8,000.0 | 1.68× faster |
| 2D vector component-wise multiplication | pre-existing rows | 283.3 | 169.1 | 1.68× faster |
| 3D vector addition | pre-existing rows | 285.1 | 170.1 | 1.68× faster |
| around.decimals | 1,024 elements | 2,190.5 | 1,304.5 | 1.68× faster |
| Output reuse: round | 512 × 3, float64 | 890.0 | 530.0 | 1.68× faster |
| fromiter | 3 elements | 410.5 | 244.0 | 1.68× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,050.0 | 3,000.0 | 1.68× faster |
| Arguments: empty like shape | 512 × 3, float64 | 320.0 | 190.0 | 1.68× faster |
| Output reuse: log2 | 8 × 3, float64 | 320.0 | 190.0 | 1.68× faster |
| square | 3 elements | 276.5 | 164.0 | 1.69× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 725.0 | 430.0 | 1.69× faster |
| squeeze | 1 × 3 | 258.5 | 153.0 | 1.69× faster |
| Output reuse: minimum | 512 × 3, float64 | 930.0 | 550.0 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| round.decimals | 1,024 elements | 2,208.5 | 1,305.0 | 1.69× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,400.0 | 7,900.0 | 1.70× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 730.0 | 430.0 | 1.70× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 730.0 | 430.0 | 1.70× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 850.0 | 500.0 | 1.70× faster |
| Output reuse: expm1 | 8 × 3, float64 | 340.0 | 200.0 | 1.70× faster |
| Output reuse: arctan | 8 × 3, float64 | 340.0 | 200.0 | 1.70× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,100.0 | 7,700.0 | 1.70× faster |
| 2D vector addition | pre-existing rows | 286.2 | 168.1 | 1.70× faster |
| sin out | 8 elements | 290.0 | 170.0 | 1.71× faster |
| Output reuse: maximum | 512 × 3, float64 | 930.0 | 545.0 | 1.71× faster |
| copysign | 3 elements | 300.0 | 175.5 | 1.71× faster |
| absolute | 1,024 elements | 450.2 | 263.2 | 1.71× faster |
| Output reuse: log | 8 × 3, float64 | 325.0 | 190.0 | 1.71× faster |
| add | 1,024 elements | 505.4 | 295.4 | 1.71× faster |
| Array protocol: unpickle | 3 int64 elements | 1,974.0 | 1,153.7 | 1.71× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| Output reuse: arcsin | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| Output reuse: clip | 512 × 3, float64 | 2,320.0 | 1,350.0 | 1.72× faster |
| var | 1,024 elements | 5,830.0 | 3,391.5 | 1.72× faster |
| multiply | 1,024 elements | 507.3 | 295.0 | 1.72× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 2,500.0 | 1.72× faster |
| abs | 1,024 elements | 452.3 | 262.9 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 290.0 | 1.72× faster |
| empty | 1,024 elements | 159.0 | 92.2 | 1.72× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,500.0 | 1.73× faster |
| subtract | 1,024 elements | 509.1 | 294.6 | 1.73× faster |
| where(condition): 2d | 8 × 2 | 450.0 | 260.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.0 | 6,000.0 | 1.73× faster |
| fabs | 3 elements | 272.5 | 157.0 | 1.74× faster |
| Output reuse: log1p | 8 × 3, float64 | 365.0 | 210.0 | 1.74× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,730.0 | 17,050.0 | 1.74× faster |
| Arguments: take clip | 8 × 3, float64 | 750.0 | 430.0 | 1.74× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,310.0 | 750.0 | 1.75× faster |
| flip | 1,024 elements | 350.5 | 200.5 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 699.9 | 400.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,800.0 | 1,600.0 | 1.75× faster |
| var | 3 elements | 4,911.5 | 2,805.5 | 1.75× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,300.0 | 1.75× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,900.0 | 6,200.0 | 1.76× faster |
| fmax | 3 elements | 309.5 | 175.5 | 1.76× faster |
| where(condition): 1d | 8 elements | 300.0 | 170.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| Output reuse: amax | 512 × 3, float64 | 9,300.0 | 5,270.0 | 1.76× faster |
| integer operator.less | 1,024 elements, int64 | 475.1 | 268.9 | 1.77× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| Arguments: searchsorted right | 512 elements | 690.0 | 390.0 | 1.77× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,450.0 | 5,900.0 | 1.77× faster |
| Array method: copy | 3 elements | 173.4 | 97.9 | 1.77× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 450.0 | 1.78× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,320.0 | 17,040.0 | 1.78× faster |
| atleast 1d | 1,024 elements | 232.5 | 130.5 | 1.78× faster |
| integer operator.less equal | 1,024 elements, int64 | 478.9 | 268.5 | 1.78× faster |
| logical not | 1,024 elements | 707.1 | 396.3 | 1.78× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| sqrt out | 8 elements | 250.0 | 140.0 | 1.79× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,430.0 | 800.0 | 1.79× faster |
| atleast 1d | 3 elements | 233.5 | 130.5 | 1.79× faster |
| Output reuse: tan | 512 × 3, float64 | 4,600.0 | 2,570.0 | 1.79× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,950.0 | 6,100.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 450.0 | 250.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| Output reuse: sign | 8 × 3, float64 | 270.0 | 150.0 | 1.80× faster |
| Output reuse: divide | 512 × 3, float64 | 720.0 | 400.0 | 1.80× faster |
| integer operator.greater equal | 1,024 elements, int64 | 484.8 | 268.8 | 1.80× faster |
| flip | 3 elements | 362.0 | 200.5 | 1.81× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,550.0 | 1.81× faster |
| integer operator.equal | 1,024 elements, int64 | 482.7 | 266.7 | 1.81× faster |
| integer operator.greater | 1,024 elements, int64 | 488.5 | 269.9 | 1.81× faster |
| Output reuse: less equal | 512 × 3, float64 | 800.0 | 440.0 | 1.82× faster |
| size | 3 elements | 185.5 | 102.0 | 1.82× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,420.0 | 780.0 | 1.82× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,550.0 | 1,400.0 | 1.82× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,100.0 | 2,800.0 | 1.82× faster |
| fmin | 3 elements | 313.5 | 172.0 | 1.82× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,100.0 | 1,700.0 | 1.82× faster |
| Array method: flatten | 3 elements | 177.6 | 97.2 | 1.83× faster |
| integer floor divide | 3 elements, int64 | 265.9 | 145.5 | 1.83× faster |
| Output reuse: greater | 512 × 3, float64 | 795.0 | 435.0 | 1.83× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,610.0 | 880.0 | 1.83× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,925.0 | 8,700.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 550.0 | 300.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| size | 1,024 elements | 185.5 | 101.0 | 1.84× faster |
| Output reuse: not equal | 512 × 3, float64 | 800.0 | 435.0 | 1.84× faster |
| Output reuse: abs | 512 × 3, float64 | 460.0 | 250.0 | 1.84× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| sinh | 3 elements | 284.0 | 154.0 | 1.84× faster |
| Output reuse: take | 8 × 3, float64 | 1,070.0 | 580.0 | 1.84× faster |
| Output reuse: power | 512 × 3, float64 | 10,170.0 | 5,510.0 | 1.85× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| Output reuse: negative | 512 × 3, float64 | 480.0 | 260.0 | 1.85× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,350.0 | 1.85× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 270.0 | 1.85× faster |
| square | 1,024 elements | 458.5 | 247.5 | 1.85× faster |
| Output reuse: floor divide | 8 × 3, float64 | 630.0 | 340.0 | 1.85× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,400.0 | 1.86× faster |
| Output reuse: abs | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: sqrt | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| ndim | 3 elements | 177.5 | 95.5 | 1.86× faster |
| Output reuse: greater equal | 512 × 3, float64 | 800.0 | 430.0 | 1.86× faster |
| concatenate | 3 elements | 515.0 | 276.0 | 1.87× faster |
| ones | 1,024 elements | 782.6 | 418.2 | 1.87× faster |
| arange | 1,024 elements | 495.3 | 264.6 | 1.87× faster |
| Output reuse: equal | 512 × 3, float64 | 805.0 | 430.0 | 1.87× faster |
| integer equal | 3 elements, int64 | 265.4 | 141.7 | 1.87× faster |
| ndim | 1,024 elements | 178.0 | 95.0 | 1.87× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 400.0 | 1.88× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 400.0 | 1.88× faster |
| Output reuse: cos | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: amin | 512 × 3, float64 | 9,300.0 | 4,960.0 | 1.88× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 960.0 | 510.0 | 1.88× faster |
| Output reuse: less | 512 × 3, float64 | 810.0 | 430.0 | 1.88× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,450.0 | 1,300.0 | 1.88× faster |
| fmin.different | 3 elements | 278.0 | 147.5 | 1.88× faster |
| logical xor | 3 elements | 269.2 | 142.8 | 1.89× faster |
| negative | 1,024 elements | 497.1 | 263.5 | 1.89× faster |
| integer greater equal | 3 elements, int64 | 266.3 | 140.6 | 1.89× faster |
| integer less equal | 3 elements, int64 | 265.8 | 140.3 | 1.89× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,900.0 | 1.89× faster |
| Output reuse: log10 | 8 × 3, float64 | 360.0 | 190.0 | 1.89× faster |
| sign | 1,024 elements | 972.8 | 513.0 | 1.90× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 950.0 | 500.0 | 1.90× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| Arguments: take wrap | 8 × 3, float64 | 760.0 | 400.0 | 1.90× faster |
| degrees | 3 elements | 240.9 | 126.5 | 1.90× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 800.0 | 420.0 | 1.90× faster |
| empty like | 3 elements | 232.5 | 122.0 | 1.91× faster |
| integer pow | 3 elements, int64 | 264.0 | 138.4 | 1.91× faster |
| integer less | 3 elements, int64 | 269.4 | 141.2 | 1.91× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 4,400.0 | 1.91× faster |
| copysign | 1,024 elements | 751.0 | 393.0 | 1.91× faster |
| integer power | 3 elements, int64 | 265.1 | 138.7 | 1.91× faster |
| concatenate | 1,024 elements | 912.5 | 477.0 | 1.91× faster |
| arctan | 3 elements | 288.0 | 150.5 | 1.91× faster |
| diagonal | 1 × 3 | 482.5 | 252.0 | 1.91× faster |
| bitwise and | 1,024 elements | 490.1 | 255.9 | 1.92× faster |
| arcsin | 3 elements | 283.5 | 148.0 | 1.92× faster |
| integer greater | 3 elements, int64 | 269.0 | 140.1 | 1.92× faster |
| left shift | 3 elements | 264.1 | 137.5 | 1.92× faster |
| radians | 3 elements | 241.3 | 125.6 | 1.92× faster |
| deg2rad | 3 elements | 241.5 | 125.7 | 1.92× faster |
| integer not equal | 3 elements, int64 | 269.4 | 140.2 | 1.92× faster |
| divmod | 1,024 elements | 7,921.7 | 4,120.3 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: negative | 8 × 3, float64 | 260.0 | 135.0 | 1.93× faster |
| isscalar | 1,024 elements | 431.5 | 224.0 | 1.93× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,460.0 | 4,390.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 405.0 | 210.0 | 1.93× faster |
| isfinite | 1,024 elements | 447.5 | 232.0 | 1.93× faster |
| bitwise or | 1,024 elements | 493.4 | 255.7 | 1.93× faster |
| not equal | 1,024 elements | 615.7 | 319.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,600.0 | 2,900.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,600.0 | 2,900.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,600.0 | 2,900.0 | 1.93× faster |
| equal | 3 elements | 273.9 | 141.7 | 1.93× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,590.0 | 820.0 | 1.94× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 320.0 | 165.0 | 1.94× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 330.0 | 170.0 | 1.94× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 170.0 | 1.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,900.0 | 1.95× faster |
| right shift | 3 elements | 265.8 | 136.4 | 1.95× faster |
| operator.divmod | 3 elements | 595.2 | 305.2 | 1.95× faster |
| arcsinh | 3 elements | 302.5 | 155.0 | 1.95× faster |
| bitwise xor | 1,024 elements | 498.4 | 255.3 | 1.95× faster |
| logical or | 3 elements | 275.9 | 141.3 | 1.95× faster |
| rad2deg | 3 elements | 246.7 | 126.3 | 1.95× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,300.0 | 17,040.0 | 1.95× faster |
| greater | 3 elements | 274.1 | 140.1 | 1.96× faster |
| rint | 3 elements | 276.0 | 141.0 | 1.96× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,350.0 | 1,200.0 | 1.96× faster |
| diagonal | 32 × 32 | 495.5 | 253.0 | 1.96× faster |
| unique: return counts | 512 elements | 7,560.0 | 3,860.0 | 1.96× faster |
| Output reuse: right shift | 8 × 3, int64 | 490.0 | 250.0 | 1.96× faster |
| isscalar | 3 elements | 441.5 | 225.0 | 1.96× faster |
| integer subtract | 1,024 elements, int64 | 493.4 | 251.3 | 1.96× faster |
| bitwise and | 3 elements | 266.6 | 135.7 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,700.0 | 2,900.0 | 1.97× faster |
| not equal | 3 elements | 275.1 | 139.9 | 1.97× faster |
| less equal | 3 elements | 275.7 | 140.2 | 1.97× faster |
| expm1 | 3 elements | 286.0 | 145.0 | 1.97× faster |
| 3D vector component-wise division | pre-existing rows | 280.3 | 142.1 | 1.97× faster |
| full | 1,024 elements | 715.5 | 362.0 | 1.98× faster |
| bitwise xor | 3 elements | 268.2 | 135.5 | 1.98× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,680.0 | 17,015.0 | 1.98× faster |
| greater equal | 3 elements | 276.4 | 139.6 | 1.98× faster |
| less | 3 elements | 279.7 | 140.9 | 1.99× faster |
| integer remainder | 3 elements, int64 | 272.0 | 136.9 | 1.99× faster |
| bitwise or | 3 elements | 269.3 | 135.4 | 1.99× faster |
| 2D vector component-wise division | pre-existing rows | 278.2 | 139.6 | 1.99× faster |
| integer mod | 3 elements, int64 | 273.9 | 137.3 | 1.99× faster |
| Array protocol: pickle | 3 int64 elements | 3,169.9 | 1,588.3 | 2.00× faster |
| log1p | 3 elements | 296.5 | 148.5 | 2.00× faster |
| Array method: copy | 1,024 elements | 364.3 | 182.4 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,500.0 | 5,750.0 | 2.00× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,400.0 | 5,700.0 | 2.00× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.0 | 4,900.0 | 2.00× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,200.0 | 5,100.0 | 2.00× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,200.0 | 5,100.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 400.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 3 elements | 600.0 | 300.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 800.0 | 400.0 | 2.00× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 170.0 | 2.00× faster |
| Output reuse: ceil | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: isnan | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: isinf | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: signbit | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| bincount | 3 elements | 284.0 | 142.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 399.9 | 2.00× faster |
| integer multiply | 3 elements, int64 | 264.8 | 131.9 | 2.01× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,850.0 | 5,900.0 | 2.01× faster |
| unique | 1,024 elements | 12,612.0 | 6,254.7 | 2.02× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,590.0 | 1,780.0 | 2.02× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,900.0 | 5,900.0 | 2.02× faster |
| arctan2 | 3 elements | 290.3 | 143.8 | 2.02× faster |
| integer pow | 1,024 elements, int64 | 1,313.6 | 650.3 | 2.02× faster |
| Output reuse: copysign | 512 × 3, float64 | 990.0 | 490.0 | 2.02× faster |
| signbit | 3 elements | 269.0 | 133.0 | 2.02× faster |
| integer add | 3 elements, int64 | 270.1 | 133.5 | 2.02× faster |
| floor divide | 1,024 elements | 7,530.5 | 3,718.6 | 2.03× faster |
| log10 | 3 elements | 290.0 | 143.0 | 2.03× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,250.0 | 1,600.0 | 2.03× faster |
| signbit | 1,024 elements | 424.0 | 208.5 | 2.03× faster |
| floor | 3 elements | 245.9 | 120.7 | 2.04× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 4,900.0 | 2.04× faster |
| logical and | 1,024 elements | 1,047.0 | 512.6 | 2.04× faster |
| integer divmod | 3 elements, int64 | 587.2 | 287.2 | 2.04× faster |
| nanmin | 1,024 elements, finite/NaN | 1,896.0 | 926.0 | 2.05× faster |
| integer power | 1,024 elements, int64 | 1,333.0 | 650.0 | 2.05× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,825.0 | 6,250.0 | 2.05× faster |
| Arguments: bincount weights | 8 elements | 390.0 | 190.0 | 2.05× faster |
| integer subtract | 3 elements, int64 | 270.6 | 131.6 | 2.06× faster |
| ceil | 3 elements | 245.6 | 119.4 | 2.06× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,700.0 | 2.06× faster |
| nanmax | 1,024 elements, finite/NaN | 1,906.5 | 925.5 | 2.06× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,990.0 | 1,450.0 | 2.06× faster |
| Output reuse: sin | 8 × 3, float64 | 330.0 | 160.0 | 2.06× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 504.2 | 244.3 | 2.06× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 506.2 | 245.2 | 2.06× faster |
| exp | 3 elements | 288.0 | 139.5 | 2.06× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| Output reuse: vecdot | 8 × 3, float64 | 600.0 | 290.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,350.0 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,350.0 | 2.07× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 4,000.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| Output reuse: floor | 8 × 3, float64 | 270.0 | 130.0 | 2.08× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,520.0 | 2,650.0 | 2.08× faster |
| log2 | 3 elements | 288.5 | 138.5 | 2.08× faster |
| squeeze | 1 × 16 × 64 | 252.5 | 121.0 | 2.09× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,500.0 | 5,500.0 | 2.09× faster |
| operator.xor | 1,024 elements | 510.3 | 243.9 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,400.0 | 2.09× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,700.0 | 3,200.0 | 2.09× faster |
| log | 3 elements | 286.0 | 136.5 | 2.10× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 3,100.0 | 2.10× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,390.0 | 1,615.0 | 2.10× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,300.0 | 3,000.0 | 2.10× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 840.0 | 400.0 | 2.10× faster |
| Array method: flatten | 1,024 elements | 383.5 | 182.3 | 2.10× faster |
| logical and | 3 elements | 276.1 | 131.2 | 2.10× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,700.0 | 2,700.0 | 2.11× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,700.0 | 2,700.0 | 2.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,800.0 | 1,800.0 | 2.11× faster |
| Output reuse: power | 8 × 3, float64 | 570.0 | 270.0 | 2.11× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,290.0 | 610.0 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,345.0 | 3,940.0 | 2.12× faster |
| Array method: astype | 3 elements | 234.0 | 110.4 | 2.12× faster |
| integer operator.power | 1,024 elements, int64 | 1,345.8 | 634.9 | 2.12× faster |
| Output reuse: fmin | 512 × 3, float64 | 830.0 | 390.0 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,550.0 | 2.13× faster |
| Output reuse: add | 512 × 3, float64 | 660.0 | 310.0 | 2.13× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,750.0 | 2,700.0 | 2.13× faster |
| isfinite | 3 elements | 281.5 | 132.0 | 2.13× faster |
| rint | 1,024 elements | 466.0 | 218.5 | 2.13× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,350.0 | 1,100.0 | 2.14× faster |
| less | 1,024 elements | 615.2 | 287.8 | 2.14× faster |
| Output reuse: concatenate | 8 × 3, float64 | 600.0 | 280.0 | 2.14× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,650.0 | 1,700.0 | 2.15× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,800.0 | 2,700.0 | 2.15× faster |
| hypot | 3 elements | 270.3 | 125.7 | 2.15× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,560.0 | 1,190.0 | 2.15× faster |
| Output reuse: exp | 512 × 3, float64 | 3,250.0 | 1,510.0 | 2.15× faster |
| isinf | 3 elements | 282.0 | 131.0 | 2.15× faster |
| integer multiply | 1,024 elements, int64 | 794.5 | 369.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,300.0 | 2.15× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 840.0 | 390.0 | 2.15× faster |
| Output reuse: positive | 8 × 3, float64 | 280.0 | 130.0 | 2.15× faster |
| Output reuse: isfinite | 8 × 3, float64 | 280.0 | 130.0 | 2.15× faster |
| Output reuse: fmax | 512 × 3, float64 | 840.0 | 390.0 | 2.15× faster |
| atleast 2d | 1,024 elements | 409.5 | 190.0 | 2.16× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 3,800.0 | 2.16× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 259.5 | 120.2 | 2.16× faster |
| Arguments: astype dtype | 8 × 3, float64 | 270.0 | 125.0 | 2.16× faster |
| greater equal | 1,024 elements | 612.5 | 283.0 | 2.16× faster |
| greater | 1,024 elements | 612.0 | 282.7 | 2.16× faster |
| where(condition): 1d | 512 elements | 1,180.0 | 545.0 | 2.17× faster |
| isnan | 3 elements | 280.5 | 129.5 | 2.17× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,200.0 | 2.17× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 650.0 | 300.0 | 2.17× faster |
| equal | 1,024 elements | 617.3 | 284.9 | 2.17× faster |
| repeat | 1,024 elements | 1,782.0 | 821.5 | 2.17× faster |
| less equal | 1,024 elements | 617.2 | 284.0 | 2.17× faster |
| atleast 2d | 3 elements | 413.0 | 190.0 | 2.17× faster |
| tan | 1,024 elements | 3,742.7 | 1,719.8 | 2.18× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,050.0 | 1,400.0 | 2.18× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,500.0 | 3,900.0 | 2.18× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| full like | 1,024 elements | 878.5 | 402.5 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,500.0 | 4,800.0 | 2.19× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| operator.floordiv | 3 elements | 285.8 | 130.4 | 2.19× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,550.0 | 5,720.0 | 2.19× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,070.0 | 940.0 | 2.20× faster |
| result type | 1,024 elements | 151.8 | 68.9 | 2.20× faster |
| integer operator.subtract | 1,024 elements, int64 | 518.5 | 235.3 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,250.0 | 4,650.0 | 2.20× faster |
| around.decimals | 3 elements | 1,567.0 | 710.5 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,150.0 | 4,600.0 | 2.21× faster |
| exp | 1,024 elements | 2,329.5 | 1,054.5 | 2.21× faster |
| result type | 3 elements | 152.1 | 68.8 | 2.21× faster |
| operator.left shift | 3 elements | 281.9 | 127.5 | 2.21× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,380.0 | 1,980.0 | 2.21× faster |
| expm1 | 1,024 elements | 3,036.5 | 1,372.5 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,400.0 | 4,700.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| normalize | 1,024 elements | 2,004.1 | 902.0 | 2.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| linspace: dtype=float64 | 512 samples | 3,490.0 | 1,570.0 | 2.22× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,300.0 | 2.23× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,015.0 | 455.0 | 2.23× faster |
| Output reuse: fabs | 8 × 3, float64 | 290.0 | 130.0 | 2.23× faster |
| shape | 3 elements | 174.0 | 78.0 | 2.23× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,350.0 | 1,500.0 | 2.23× faster |
| Output reuse: subtract | 512 × 3, float64 | 670.0 | 300.0 | 2.23× faster |
| Output reuse: multiply | 512 × 3, float64 | 670.0 | 300.0 | 2.23× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,700.0 | 2.24× faster |
| linalg.norm | 1,024 elements | 1,265.8 | 566.1 | 2.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,250.0 | 2.24× faster |
| shape | 1,024 elements | 175.0 | 78.0 | 2.24× faster |
| round.decimals | 3 elements | 1,609.5 | 716.0 | 2.25× faster |
| operator.xor | 3 elements | 281.0 | 125.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 899.9 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 899.9 | 400.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,150.0 | 1,400.0 | 2.25× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 800.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 399.9 | 2.25× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 290.5 | 129.0 | 2.25× faster |
| arccos | 3 elements | 251.2 | 111.4 | 2.25× faster |
| operator.right shift | 3 elements | 281.9 | 124.8 | 2.26× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,220.0 | 2,310.0 | 2.26× faster |
| copy | 1,024 elements | 541.5 | 239.5 | 2.26× faster |
| integer operator.bitwise and | 3 elements, int64 | 282.9 | 125.1 | 2.26× faster |
| integer operator.multiply | 1,024 elements, int64 | 798.0 | 352.7 | 2.26× faster |
| integer operator.less equal | 3 elements, int64 | 284.9 | 125.9 | 2.26× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,300.0 | 1,900.0 | 2.26× faster |
| Output reuse: add | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 750.0 | 2.27× faster |
| integer operator.greater equal | 3 elements, int64 | 286.2 | 126.2 | 2.27× faster |
| integer operator.greater | 3 elements, int64 | 290.3 | 127.6 | 2.28× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,050.0 | 900.0 | 2.28× faster |
| integer operator.power | 3 elements, int64 | 282.3 | 123.9 | 2.28× faster |
| maximum | 3 elements | 271.1 | 118.9 | 2.28× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,440.0 | 1,070.0 | 2.28× faster |
| Array method: max | 1,024 elements | 540.0 | 236.8 | 2.28× faster |
| sin | 3 elements | 250.7 | 109.9 | 2.28× faster |
| integer operator.equal | 3 elements, int64 | 286.3 | 125.5 | 2.28× faster |
| Output reuse: cos | 512 × 3, float64 | 4,200.0 | 1,840.0 | 2.28× faster |
| integer operator.less | 3 elements, int64 | 286.8 | 125.6 | 2.28× faster |
| arctan | 1,024 elements | 3,619.0 | 1,584.5 | 2.28× faster |
| arange | 3 elements | 303.0 | 132.6 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 700.0 | 2.29× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 350.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 350.0 | 2.29× faster |
| minimum | 3 elements | 274.0 | 119.8 | 2.29× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,100.0 | 6,600.0 | 2.29× faster |
| Array method: min | 1,024 elements | 540.0 | 235.8 | 2.29× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,600.0 | 6,800.0 | 2.29× faster |
| tan | 3 elements | 249.6 | 108.8 | 2.29× faster |
| integer operator.remainder | 3 elements, int64 | 283.1 | 123.3 | 2.30× faster |
| integer operator.bitwise or | 3 elements, int64 | 286.8 | 124.7 | 2.30× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,100.0 | 6,550.0 | 2.31× faster |
| cos | 3 elements | 245.5 | 106.4 | 2.31× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,850.0 | 800.0 | 2.31× faster |
| integer negative | 3 elements, int64 | 243.1 | 105.0 | 2.32× faster |
| Output reuse: multiply | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.0 | 6,600.0 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,300.0 | 6,600.0 | 2.32× faster |
| logical not | 3 elements | 245.8 | 105.9 | 2.32× faster |
| cos | 1,024 elements | 2,856.1 | 1,229.7 | 2.32× faster |
| ones like | 1,024 elements | 1,034.5 | 445.0 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,600.0 | 6,700.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 699.9 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,550.0 | 1,950.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 700.0 | 300.0 | 2.33× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 2,100.0 | 2.33× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 2,100.0 | 2.33× faster |
| Output reuse: fmin | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,650.0 | 6,700.0 | 2.34× faster |
| bitwise invert | 3 elements | 243.3 | 104.1 | 2.34× faster |
| integer operator.not equal | 3 elements, int64 | 294.4 | 125.9 | 2.34× faster |
| integer positive | 3 elements, int64 | 246.5 | 105.4 | 2.34× faster |
| integer absolute | 3 elements, int64 | 244.6 | 104.5 | 2.34× faster |
| Output reuse: hypot | 8 × 3, float64 | 480.0 | 205.0 | 2.34× faster |
| bitwise not | 3 elements | 244.5 | 104.3 | 2.34× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 4,900.0 | 2.35× faster |
| transpose | 1 × 3 | 287.5 | 122.5 | 2.35× faster |
| invert | 3 elements | 243.9 | 103.9 | 2.35× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,350.0 | 1,000.0 | 2.35× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,800.0 | 6,700.0 | 2.36× faster |
| Arguments: interp period | 512 elements | 11,140.0 | 4,720.0 | 2.36× faster |
| copy | 3 elements | 353.0 | 149.5 | 2.36× faster |
| transpose | 16 × 64 | 289.0 | 122.0 | 2.37× faster |
| sign | 3 elements | 249.3 | 105.1 | 2.37× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 5,100.0 | 2.37× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 950.0 | 400.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 950.0 | 400.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 799.9 | 2.38× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,570.0 | 5,280.0 | 2.38× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,200.0 | 4,700.0 | 2.38× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,550.0 | 2.39× faster |
| Output reuse: subtract | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,100.0 | 460.0 | 2.39× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,350.0 | 1,400.0 | 2.39× faster |
| positive | 3 elements | 249.2 | 104.1 | 2.39× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,000.0 | 2.40× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 660.0 | 275.0 | 2.40× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,080.0 | 450.0 | 2.40× faster |
| integer abs | 3 elements, int64 | 248.4 | 103.5 | 2.40× faster |
| integer positive | 1,024 elements, int64 | 448.6 | 186.4 | 2.41× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 605.0 | 250.0 | 2.42× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,300.0 | 2.42× faster |
| integer operator.multiply | 3 elements, int64 | 283.5 | 116.8 | 2.43× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 850.0 | 350.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 699.9 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 699.9 | 2.43× faster |
| Output reuse: sum | 512 × 3, float64 | 4,060.0 | 1,670.0 | 2.43× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,070.0 | 440.0 | 2.43× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,950.0 | 800.0 | 2.44× faster |
| remainder | 1,024 elements | 7,519.2 | 3,082.4 | 2.44× faster |
| integer minimum | 3 elements, int64 | 265.7 | 108.9 | 2.44× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,350.0 | 2.44× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,100.0 | 450.0 | 2.44× faster |
| Array method: all | 1,024 elements | 1,178.6 | 480.9 | 2.45× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,750.0 | 5,200.0 | 2.45× faster |
| integer maximum | 3 elements, int64 | 266.5 | 108.6 | 2.45× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| Arguments: tobytes order | 8 × 3, float64 | 270.0 | 110.0 | 2.45× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,190.0 | 2,520.0 | 2.46× faster |
| Arguments: index range | 512 × 3, float64 | 17,200.0 | 7,000.0 | 2.46× faster |
| integer operator.subtract | 3 elements, int64 | 287.8 | 117.1 | 2.46× faster |
| arcsin | 1,024 elements | 4,246.5 | 1,727.0 | 2.46× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,390.0 | 565.0 | 2.46× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,350.0 | 3,800.0 | 2.46× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| Output reuse: round | 8 × 3, float64 | 640.0 | 260.0 | 2.46× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,900.0 | 2,800.0 | 2.46× faster |
| linspace: retstep=True | 512 samples | 3,255.0 | 1,320.0 | 2.47× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| mod | 1,024 elements | 7,558.6 | 3,060.4 | 2.47× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Output reuse: divide | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Output reuse: fmax | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| indices | 32 × 32 | 2,483.0 | 1,001.5 | 2.48× faster |
| count nonzero | 3 elements | 233.5 | 94.0 | 2.48× faster |
| column stack | 1,024 elements | 2,265.0 | 911.5 | 2.48× faster |
| integer operator.add | 3 elements, int64 | 291.7 | 117.2 | 2.49× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 999.9 | 400.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 999.9 | 400.0 | 2.50× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 16,000.0 | 6,400.0 | 2.50× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,000.0 | 6,400.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,900.0 | 6,350.0 | 2.50× faster |
| unravel index | 3 elements | 539.0 | 215.0 | 2.51× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,700.0 | 6,250.0 | 2.51× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,600.0 | 6,200.0 | 2.52× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,600.0 | 6,200.0 | 2.52× faster |
| sqrt | 3 elements | 239.4 | 94.9 | 2.52× faster |
| isclose | 1,024 elements | 11,448.0 | 4,536.0 | 2.52× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 3,600.0 | 2.53× faster |
| take | 1,024 elements | 2,455.5 | 970.5 | 2.53× faster |
| where | 1,024 elements | 1,141.8 | 450.6 | 2.53× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,999.9 | 6,300.0 | 2.54× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,500.0 | 6,100.0 | 2.54× faster |
| frombuffer.offset | 3 elements | 342.0 | 134.0 | 2.55× faster |
| integer operator.positive | 1,024 elements, int64 | 458.7 | 179.7 | 2.55× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,380.0 | 930.0 | 2.56× faster |
| frombuffer.offset | 1,024 elements | 343.0 | 134.0 | 2.56× faster |
| Output reuse: remainder | 8 × 3, float64 | 640.0 | 250.0 | 2.56× faster |
| 3D vector absolute value | pre-existing rows | 251.2 | 98.0 | 2.56× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 350.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 350.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 350.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 350.0 | 2.57× faster |
| negative | 3 elements | 246.5 | 95.6 | 2.58× faster |
| abs | 3 elements | 253.4 | 98.2 | 2.58× faster |
| linspace: dtype=bool | 512 samples | 3,980.0 | 1,540.0 | 2.58× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 850.0 | 2.59× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,350.0 | 2.59× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,350.0 | 2.59× faster |
| bool | scalar 1,024 | 201.0 | 77.5 | 2.59× faster |
| arccos | 1,024 elements | 4,590.3 | 1,767.9 | 2.60× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 390.0 | 150.0 | 2.60× faster |
| fliplr | 1,024 elements | 279.5 | 107.5 | 2.60× faster |
| 2D vector absolute value | pre-existing rows | 252.6 | 97.1 | 2.60× faster |
| fliplr | 3 elements | 278.5 | 107.0 | 2.60× faster |
| absolute | 3 elements | 255.6 | 98.2 | 2.60× faster |
| bool | scalar 3 | 201.5 | 77.0 | 2.62× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| Output reuse: sin | 512 × 3, float64 | 4,565.0 | 1,735.0 | 2.63× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 5,700.0 | 2.63× faster |
| nonzero | 3 elements | 416.5 | 158.0 | 2.64× faster |
| logical or | 1,024 elements | 1,039.2 | 394.0 | 2.64× faster |
| Array protocol: iter | 1,024 int64 elements | 19,417.5 | 7,349.6 | 2.64× faster |
| linspace: dtype=int64 | 512 samples | 4,320.0 | 1,630.0 | 2.65× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,900.0 | 2,600.0 | 2.65× faster |
| logical xor | 1,024 elements | 948.3 | 356.6 | 2.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 750.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,400.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 900.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| in-place bitwise xor | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| in-place right shift | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| sum method: out | 8 × 4 × 3, float64 | 990.0 | 370.0 | 2.68× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,951.0 | 7,426.3 | 2.69× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,160.0 | 2,665.0 | 2.69× faster |
| Output reuse: greater | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| integer operator.absolute | 3 elements, int64 | 262.0 | 97.4 | 2.69× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,690.0 | 1,000.0 | 2.69× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,910.0 | 710.0 | 2.69× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,300.0 | 4,200.0 | 2.69× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,165.0 | 4,520.0 | 2.69× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,300.0 | 2.69× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,585.0 | 2,810.0 | 2.70× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 4,100.0 | 2.71× faster |
| integer operator.positive | 3 elements, int64 | 259.0 | 95.6 | 2.71× faster |
| sinh | 1,024 elements | 4,952.5 | 1,827.5 | 2.71× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 950.0 | 350.0 | 2.71× faster |
| 2D vector unary plus | pre-existing rows | 259.3 | 95.4 | 2.72× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.0 | 2,500.0 | 2.72× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,500.0 | 2.72× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 5,400.0 | 2.72× faster |
| reshape | 1,024 elements | 465.5 | 171.0 | 2.72× faster |
| integer operator.invert | 3 elements, int64 | 263.1 | 96.6 | 2.72× faster |
| 3D vector unary plus | pre-existing rows | 259.9 | 95.4 | 2.72× faster |
| integer operator.negative | 3 elements, int64 | 262.1 | 95.9 | 2.73× faster |
| Array method: max | 3 elements | 417.5 | 152.6 | 2.74× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 550.0 | 200.0 | 2.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,050.0 | 5,100.0 | 2.75× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 3,300.0 | 2.76× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,350.0 | 2,300.0 | 2.76× faster |
| Arguments: tobytes order | 512 × 3, float64 | 995.0 | 360.0 | 2.76× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,700.0 | 2.76× faster |
| Array method: min | 3 elements | 420.6 | 152.0 | 2.77× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| allclose | 1,024 elements | 12,534.0 | 4,522.0 | 2.77× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,380.0 | 4,090.0 | 2.78× faster |
| diag | 32 elements | 1,002.0 | 359.5 | 2.79× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,300.0 | 2.79× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.0 | 2,400.0 | 2.79× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 1,500.0 | 2.80× faster |
| Output reuse: maximum | 8 × 3, float64 | 420.0 | 150.0 | 2.80× faster |
| Output reuse: equal | 8 × 3, float64 | 420.0 | 150.0 | 2.80× faster |
| Output reuse: not equal | 8 × 3, float64 | 420.0 | 150.0 | 2.80× faster |
| Output reuse: less | 8 × 3, float64 | 420.0 | 150.0 | 2.80× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,000.0 | 3,200.0 | 2.81× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 760.0 | 270.0 | 2.81× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,800.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,700.0 | 2.82× faster |
| where(condition): 2d | 512 × 2 | 4,295.0 | 1,520.0 | 2.83× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,300.0 | 2.83× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,300.0 | 2.83× faster |
| variable-count repeat | 8 elements, float64, contiguous | 850.0 | 300.0 | 2.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,020.0 | 360.0 | 2.83× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 5,000.0 | 2.84× faster |
| divmod | 3 elements | 601.9 | 211.9 | 2.84× faster |
| matmul | 1,024 elements | 929.1 | 326.7 | 2.84× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 2,250.0 | 2.84× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,550.0 | 2,300.0 | 2.85× faster |
| unravel index | 1,024 elements | 1,979.0 | 693.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,000.0 | 2,450.0 | 2.86× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 350.0 | 2.86× faster |
| empty like | 1,024 elements | 341.5 | 119.5 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,300.0 | 2,200.0 | 2.86× faster |
| Output reuse: minimum | 8 × 3, float64 | 430.0 | 150.0 | 2.87× faster |
| Output reuse: less equal | 8 × 3, float64 | 430.0 | 150.0 | 2.87× faster |
| Output reuse: greater equal | 8 × 3, float64 | 430.0 | 150.0 | 2.87× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,100.0 | 2.87× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,337.5 | 3,945.0 | 2.87× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,150.0 | 400.0 | 2.88× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,750.0 | 1,300.0 | 2.88× faster |
| integer divide | 1,024 elements, int64 | 1,812.7 | 628.4 | 2.88× faster |
| integer true divide | 1,024 elements, int64 | 1,816.4 | 629.6 | 2.89× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 580.0 | 200.0 | 2.90× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,750.0 | 3,700.0 | 2.91× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,774.1 | 610.6 | 2.91× faster |
| Output reuse: var | 512 × 3, float64 | 13,435.0 | 4,620.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,510.0 | 1,550.0 | 2.91× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 261.0 | 89.5 | 2.92× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,500.0 | 2.92× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| log2 | 1,024 elements | 3,152.0 | 1,077.5 | 2.93× faster |
| Output reuse: log | 512 × 3, float64 | 4,540.0 | 1,550.0 | 2.93× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,905.0 | 4,745.0 | 2.93× faster |
| array equiv | 3 elements | 1,135.0 | 387.0 | 2.93× faster |
| array equal | 3 elements | 954.0 | 324.5 | 2.94× faster |
| log | 1,024 elements | 3,168.0 | 1,077.5 | 2.94× faster |
| outer | 1,024 elements | 7,255.5 | 2,464.5 | 2.94× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 557.1 | 189.0 | 2.95× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,200.0 | 2,100.0 | 2.95× faster |
| Array method: sum | 1,024 elements | 616.5 | 208.6 | 2.96× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,250.0 | 2,450.0 | 2.96× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,400.0 | 2,500.0 | 2.96× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 430.0 | 145.0 | 2.97× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,090.0 | 2,390.0 | 2.97× faster |
| squared distance | 1,024 elements | 1,421.7 | 478.3 | 2.97× faster |
| array equal | 1,024 elements | 1,363.5 | 458.0 | 2.98× faster |
| Arguments: index range | 8 × 3, float64 | 1,310.0 | 440.0 | 2.98× faster |
| log1p | 1,024 elements | 4,886.0 | 1,637.5 | 2.98× faster |
| intp | scalar 1,024 | 228.5 | 76.5 | 2.99× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,660.0 | 555.0 | 2.99× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 556.4 | 186.0 | 2.99× faster |
| vstack | 1,024 elements | 1,918.0 | 640.5 | 2.99× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 899.9 | 300.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 500.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| in-place power | 3 elements | 300.0 | 100.0 | 3.00× faster |
| in-place bitwise or | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place bitwise xor | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place left shift | 3 elements | 600.0 | 200.0 | 3.00× faster |
| Output reuse: copysign | 8 × 3, float64 | 420.0 | 140.0 | 3.00× faster |
| 3D vector negation | pre-existing rows | 265.8 | 88.5 | 3.00× faster |
| 2D vector addition | indexed row, tuple as right operand | 558.4 | 185.7 | 3.01× faster |
| array equiv | 1,024 elements | 1,590.5 | 528.5 | 3.01× faster |
| linspace: endpoint=False | 512 samples | 3,070.0 | 1,020.0 | 3.01× faster |
| intp | scalar 3 | 229.0 | 76.0 | 3.01× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 560.8 | 186.1 | 3.01× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,115.0 | 370.0 | 3.01× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,950.0 | 2,300.0 | 3.02× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 560.7 | 185.2 | 3.03× faster |
| 2D vector addition | indexed row, tuple as left operand | 558.4 | 184.2 | 3.03× faster |
| arctan2 | 1,024 elements | 8,698.3 | 2,866.6 | 3.03× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,655.0 | 4,500.0 | 3.03× faster |
| Arguments: var correction | 512 × 3, float64 | 13,630.0 | 4,480.0 | 3.04× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,615.0 | 4,470.0 | 3.05× faster |
| eye | 32 × 32 | 1,058.5 | 347.5 | 3.05× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 582.9 | 191.3 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 2,000.0 | 3.05× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,090.0 | 1,340.0 | 3.05× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 980.0 | 320.0 | 3.06× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,360.0 | 770.0 | 3.06× faster |
| diag | 3 elements | 777.0 | 253.5 | 3.07× faster |
| int64 | scalar 1,024 | 228.5 | 74.5 | 3.07× faster |
| Array method: any | 3 elements | 798.5 | 260.0 | 3.07× faster |
| 2D vector negation | pre-existing rows | 269.2 | 87.6 | 3.07× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,430.0 | 790.0 | 3.08× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 578.1 | 187.9 | 3.08× faster |
| column stack | 3 elements | 1,308.0 | 425.0 | 3.08× faster |
| clip | 1,024 elements | 2,013.5 | 653.2 | 3.08× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 580.6 | 188.1 | 3.09× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,650.0 | 1,500.0 | 3.10× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,550.0 | 500.0 | 3.10× faster |
| reshape | 3 elements | 487.0 | 157.0 | 3.10× faster |
| Array method: prod | 3 elements | 500.0 | 161.0 | 3.11× faster |
| int64 | scalar 3 | 232.0 | 74.5 | 3.11× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 561.9 | 180.4 | 3.11× faster |
| Output reuse: positive | 512 × 3, float64 | 810.0 | 260.0 | 3.12× faster |
| Output reuse: clip | 8 × 3, float64 | 1,340.0 | 430.0 | 3.12× faster |
| 3D vector addition | indexed row, tuple as right operand | 584.3 | 187.3 | 3.12× faster |
| random.rand | 1,024 elements | 3,823.0 | 1,224.5 | 3.12× faster |
| 3D vector addition | indexed row, tuple as left operand | 580.1 | 185.7 | 3.12× faster |
| Arguments: reshape copy | 8 × 3, float64 | 720.0 | 230.0 | 3.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,450.0 | 1,100.0 | 3.14× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 585.9 | 186.6 | 3.14× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,760.0 | 560.0 | 3.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,150.0 | 1,000.0 | 3.15× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,050.0 | 650.0 | 3.15× faster |
| Output reuse: std | 512 × 3, float64 | 14,105.0 | 4,470.0 | 3.16× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 560.8 | 177.7 | 3.16× faster |
| sort | 3 elements, non-monotonic | 624.0 | 197.5 | 3.16× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,710.0 | 1,490.0 | 3.16× faster |
| Arguments: index tuple | 8 × 3, float64 | 980.0 | 310.0 | 3.16× faster |
| Arguments: index tuple | 512 × 3, float64 | 980.0 | 310.0 | 3.16× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,930.0 | 610.0 | 3.16× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 950.0 | 300.0 | 3.17× faster |
| vstack | 3 elements | 1,395.0 | 439.5 | 3.17× faster |
| Arguments: take clip | 512 × 3, float64 | 3,750.0 | 1,180.0 | 3.18× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,000.0 | 2,200.0 | 3.18× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.1 | 2,200.0 | 3.18× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,390.0 | 750.0 | 3.19× faster |
| Array method: astype | 1,024 elements | 681.8 | 213.8 | 3.19× faster |
| matmul | 3 elements | 501.9 | 157.0 | 3.20× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 799.9 | 250.0 | 3.20× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 500.0 | 3.20× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 500.0 | 3.20× faster |
| eye | 2 × 2 | 774.5 | 242.0 | 3.20× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,955.0 | 610.0 | 3.20× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 583.0 | 181.9 | 3.21× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 577.3 | 179.7 | 3.21× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,645.0 | 510.0 | 3.23× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| diff | 1,024 elements | 1,629.5 | 499.0 | 3.27× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,450.0 | 1,360.0 | 3.27× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 6,200.0 | 3.27× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,215.0 | 4,330.0 | 3.28× faster |
| isneginf | 1,024 elements | 1,365.0 | 415.5 | 3.29× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,180.0 | 4,315.0 | 3.29× faster |
| Arguments: std correction | 512 × 3, float64 | 14,190.0 | 4,315.0 | 3.29× faster |
| determinant | 32 × 32 | 6,371.0 | 1,921.6 | 3.32× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,300.0 | 1,900.0 | 3.32× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,490.0 | 750.0 | 3.32× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,295.0 | 390.0 | 3.32× faster |
| linalg.det | 32 × 32 | 6,477.3 | 1,948.5 | 3.32× faster |
| Array protocol: iter | 3 int64 elements | 399.3 | 119.9 | 3.33× faster |
| trace | 32 × 32 | 764.5 | 229.5 | 3.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 6,000.0 | 3.33× faster |
| Arguments: searchsorted right | 8 elements | 670.0 | 200.0 | 3.35× faster |
| random.rand | 3 elements | 435.5 | 130.0 | 3.35× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,650.0 | 490.0 | 3.37× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| count nonzero | 1,024 elements | 589.5 | 175.0 | 3.37× faster |
| operator.matmul | 1,024 elements | 971.5 | 288.0 | 3.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,050.0 | 1,200.0 | 3.38× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,050.0 | 899.9 | 3.39× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 461.4 | 136.1 | 3.39× faster |
| cumprod | 1,024 elements | 4,318.3 | 1,273.6 | 3.39× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 500.0 | 3.40× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 850.0 | 250.0 | 3.40× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 999.9 | 3.40× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,940.0 | 570.0 | 3.40× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 2,700.0 | 3.41× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 2,700.0 | 3.41× faster |
| random.uniform | 1,024 elements | 4,680.5 | 1,373.0 | 3.41× faster |
| 2D vector subtraction | existing row, tuple as right operand | 470.2 | 137.3 | 3.42× faster |
| 2D vector subtraction | existing row, tuple as left operand | 472.9 | 136.8 | 3.46× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 473.1 | 136.2 | 3.47× faster |
| diff | 3 elements | 1,352.5 | 389.0 | 3.48× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,810.0 | 520.0 | 3.48× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,670.0 | 1,340.0 | 3.49× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,800.0 | 515.0 | 3.50× faster |
| 3D vector subtraction | existing row, tuple as right operand | 487.8 | 139.5 | 3.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| stack | 1,024 elements | 1,894.1 | 539.8 | 3.51× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,650.0 | 2,750.0 | 3.51× faster |
| Output reuse: mean | 512 × 3, float64 | 5,380.0 | 1,530.0 | 3.52× faster |
| 2D vector addition | existing row, tuple as left operand | 475.8 | 135.3 | 3.52× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,690.0 | 480.0 | 3.52× faster |
| Arguments: unique equal nan | 512 elements | 7,995.0 | 2,270.0 | 3.52× faster |
| 2D vector addition | existing row, tuple as right operand | 477.6 | 135.4 | 3.53× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,270.0 | 1,210.0 | 3.53× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 850.0 | 3.53× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 850.0 | 3.53× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,000.0 | 1,700.0 | 3.53× faster |
| Output reuse: stack | 8 × 3, float64 | 1,660.0 | 470.0 | 3.53× faster |
| rollaxis | 1 × 3 | 536.5 | 151.5 | 3.54× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,550.0 | 1,000.0 | 3.55× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 468.7 | 131.9 | 3.55× faster |
| rollaxis | 16 × 64 | 535.0 | 150.5 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,020.0 | 1,130.0 | 3.56× faster |
| trace | 1 × 3 | 766.5 | 215.0 | 3.57× faster |
| sin | 1,024 elements | 4,143.3 | 1,162.0 | 3.57× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 492.1 | 137.8 | 3.57× faster |
| dot | 1,024 elements | 863.1 | 241.3 | 3.58× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 493.7 | 137.6 | 3.59× faster |
| 3D vector subtraction | existing row, tuple as left operand | 498.2 | 138.8 | 3.59× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 463.8 | 129.2 | 3.59× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,950.0 | 1,100.0 | 3.59× faster |
| Output reuse: prod | 512 × 3, float64 | 3,850.0 | 1,070.0 | 3.60× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,700.0 | 750.0 | 3.60× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 250.0 | 3.60× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 458.6 | 127.3 | 3.60× faster |
| Output reuse: argmax | 8 × 3, float64 | 650.0 | 180.0 | 3.61× faster |
| meshgrid | two 32-element vectors | 7,219.5 | 1,998.5 | 3.61× faster |
| positive | 1,024 elements | 673.7 | 186.4 | 3.61× faster |
| 3D vector addition | existing row, tuple as left operand | 493.4 | 136.5 | 3.61× faster |
| inner | 1,024 elements | 994.0 | 274.5 | 3.62× faster |
| 3D vector addition | existing row, tuple as right operand | 497.5 | 137.1 | 3.63× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,250.0 | 1,990.0 | 3.64× faster |
| distance | 1,024 elements | 1,876.1 | 514.6 | 3.65× faster |
| moveaxis | 1 × 3 | 1,721.0 | 472.0 | 3.65× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 850.0 | 3.65× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 487.8 | 133.4 | 3.66× faster |
| integer operator.matmul | 3 elements, int64 | 499.5 | 136.3 | 3.66× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 2,700.0 | 3.67× faster |
| moveaxis | 16 × 64 | 1,728.0 | 471.0 | 3.67× faster |
| ravel multi index | 3 elements | 671.5 | 183.0 | 3.67× faster |
| broadcast arrays | 1,024 elements | 855.0 | 233.0 | 3.67× faster |
| integer true divide | 3 elements, int64 | 593.7 | 161.5 | 3.68× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,830.0 | 2,670.0 | 3.68× faster |
| identity | 32 × 32 | 1,394.0 | 378.5 | 3.68× faster |
| integer divide | 3 elements, int64 | 594.4 | 161.1 | 3.69× faster |
| arcsinh | 1,024 elements | 6,735.5 | 1,823.5 | 3.69× faster |
| broadcast arrays | 3 elements | 859.0 | 232.0 | 3.70× faster |
| all | 1,024 elements | 1,630.4 | 439.1 | 3.71× faster |
| Arguments: astype dtype | 512 × 3, float64 | 930.0 | 250.0 | 3.72× faster |
| vecdot | 3 elements | 481.0 | 128.5 | 3.74× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,750.0 | 1,000.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 750.0 | 200.0 | 3.75× faster |
| cross | 1,024 × 3 | 16,886.0 | 4,500.3 | 3.75× faster |
| Output reuse: take | 512 × 3, float64 | 3,490.0 | 930.0 | 3.75× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,900.0 | 2,900.0 | 3.76× faster |
| take | 3 elements | 657.5 | 173.5 | 3.79× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,670.0 | 440.0 | 3.80× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,720.0 | 1,235.0 | 3.82× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,150.0 | 300.0 | 3.83× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,150.0 | 300.0 | 3.83× faster |
| squared length | 1,024 elements | 882.6 | 230.2 | 3.83× faster |
| flatnonzero | 3 elements | 807.5 | 210.5 | 3.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 700.0 | 3.86× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 499.7 | 129.2 | 3.87× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,610.0 | 1,450.0 | 3.87× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| Output reuse: argmin | 8 × 3, float64 | 660.0 | 170.0 | 3.88× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,595.0 | 410.0 | 3.89× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,900.0 | 2,800.0 | 3.89× faster |
| argmax | 1,024 elements | 1,223.0 | 312.0 | 3.92× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,550.0 | 1,670.0 | 3.92× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,690.0 | 430.0 | 3.93× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,150.0 | 800.0 | 3.94× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,900.0 | 480.0 | 3.96× faster |
| identity | 2 × 2 | 1,075.5 | 271.5 | 3.96× faster |
| degrees | 1,024 elements | 1,232.0 | 310.0 | 3.97× faster |
| where | 3 elements | 524.5 | 131.9 | 3.98× faster |
| rad2deg | 1,024 elements | 1,240.9 | 310.3 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 799.9 | 200.0 | 4.00× faster |
| in-place bitwise and | 1,024 elements | 799.9 | 200.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| in-place bitwise or | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| Arguments: full like shape | 8 × 3, float64 | 880.0 | 220.0 | 4.00× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 870.0 | 215.0 | 4.05× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,440.0 | 1,340.0 | 4.06× faster |
| unique: return index | 512 elements | 13,400.0 | 3,290.0 | 4.07× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,250.0 | 550.0 | 4.09× faster |
| interp.unordered | 3 elements | 676.0 | 165.0 | 4.10× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 820.0 | 200.0 | 4.10× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,375.0 | 335.0 | 4.10× faster |
| integer operator.true divide | 3 elements, int64 | 588.4 | 142.9 | 4.12× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,095.0 | 750.0 | 4.13× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,530.0 | 1,340.0 | 4.13× faster |
| Array protocol: repr | 1,024 int64 elements | 16,136.0 | 3,904.3 | 4.13× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 580.0 | 140.0 | 4.14× faster |
| isposinf | 1,024 elements | 1,719.0 | 412.5 | 4.17× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,210.0 | 530.0 | 4.17× faster |
| sin out | 512 elements | 2,755.0 | 660.0 | 4.17× faster |
| stack | 3 elements | 1,416.3 | 338.8 | 4.18× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,800.0 | 3,300.0 | 4.18× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,300.0 | 550.0 | 4.18× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,930.0 | 460.0 | 4.20× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,790.0 | 1,140.0 | 4.20× faster |
| searchsorted | 3 elements | 622.5 | 148.0 | 4.21× faster |
| broadcast shapes | 1,024 elements | 859.5 | 204.0 | 4.21× faster |
| cumsum | 1,024 elements | 4,300.0 | 1,012.5 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 850.0 | 200.0 | 4.25× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,405.0 | 330.0 | 4.26× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,880.0 | 440.0 | 4.27× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,500.0 | 350.0 | 4.29× faster |
| Arguments: ones like shape | 8 × 3, float64 | 900.0 | 210.0 | 4.29× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,675.0 | 390.0 | 4.29× faster |
| broadcast shapes | 3 elements | 877.0 | 204.0 | 4.30× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,150.0 | 500.0 | 4.30× faster |
| full like | 3 elements | 710.5 | 164.0 | 4.33× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 3,100.0 | 4.35× faster |
| log10 | 1,024 elements | 4,735.0 | 1,079.5 | 4.39× faster |
| full | 3 elements | 551.0 | 125.5 | 4.39× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,890.0 | 430.0 | 4.40× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 750.0 | 4.40× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 500.0 | 4.40× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 500.0 | 4.40× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,245.0 | 510.0 | 4.40× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,190.0 | 270.0 | 4.41× faster |
| ix  | 1,024 elements | 1,519.5 | 344.1 | 4.42× faster |
| interp | 3 elements | 688.5 | 155.5 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,550.0 | 350.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| repeat | 3 elements | 617.0 | 139.0 | 4.44× faster |
| around | 1,024 elements | 945.0 | 212.5 | 4.45× faster |
| ptp | 1,024 elements | 1,728.5 | 388.0 | 4.45× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,870.0 | 1,540.0 | 4.46× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 899.9 | 200.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 400.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 900.0 | 200.0 | 4.50× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,180.0 | 6,885.0 | 4.53× faster |
| operator.matmul | 3 elements | 538.5 | 118.5 | 4.54× faster |
| broadcast to | 3 elements | 1,516.5 | 333.0 | 4.55× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,580.0 | 6,920.0 | 4.56× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 700.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,600.0 | 350.0 | 4.57× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,520.0 | 770.0 | 4.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 500.0 | 4.60× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,500.0 | 760.0 | 4.61× faster |
| broadcast to | 1,024 elements | 1,525.0 | 331.0 | 4.61× faster |
| hstack | 1,024 elements | 1,488.8 | 322.7 | 4.61× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,570.0 | 340.0 | 4.62× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,850.0 | 6,030.0 | 4.62× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,360.0 | 510.0 | 4.63× faster |
| Array method: all | 3 elements | 702.9 | 151.4 | 4.64× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,250.0 | 700.0 | 4.64× faster |
| round | 1,024 elements | 863.3 | 185.9 | 4.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| Array method: mean | 1,024 elements | 1,684.5 | 360.5 | 4.67× faster |
| ix  | 3 elements | 1,533.0 | 328.0 | 4.67× faster |
| expand dims | 1,024 elements | 1,075.0 | 230.0 | 4.67× faster |
| Array method: sum | 3 elements | 421.0 | 90.0 | 4.68× faster |
| interp.unordered | 1,024 elements | 49,514.0 | 10,584.0 | 4.68× faster |
| expand dims | 3 elements | 1,075.0 | 229.5 | 4.68× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,580.0 | 550.0 | 4.69× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,590.0 | 550.0 | 4.71× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 550.0 | 4.73× faster |
| nansum | 1,024 elements, finite/NaN | 4,533.0 | 957.5 | 4.73× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| ravel multi index | 1,024 elements | 3,719.5 | 779.5 | 4.77× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,530.0 | 320.0 | 4.78× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,560.0 | 5,960.0 | 4.79× faster |
| Array protocol: contains | 1,024 int64 elements | 1,250.1 | 259.1 | 4.82× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,990.0 | 2,060.0 | 4.85× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,700.0 | 350.0 | 4.86× faster |
| fabs | 1,024 elements | 1,569.5 | 322.0 | 4.87× faster |
| argmin | 3 elements | 701.0 | 143.5 | 4.89× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,520.0 | 720.0 | 4.89× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,980.0 | 2,040.0 | 4.89× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 550.0 | 4.91× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,620.0 | 330.0 | 4.91× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,400.0 | 1,100.0 | 4.91× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,360.0 | 480.0 | 4.92× faster |
| argmax | 3 elements | 695.0 | 140.5 | 4.95× faster |
| 2D vector cross product | pre-existing rows | 347.4 | 70.2 | 4.95× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,800.0 | 4.96× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,800.0 | 4.96× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,800.0 | 4.96× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,545.0 | 310.0 | 4.98× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 2,800.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,000.0 | 400.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| Array method: any | 1,024 elements | 1,273.0 | 254.0 | 5.01× faster |
| nonzero | 1,024 elements | 2,994.0 | 597.0 | 5.02× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,235.0 | 5,030.0 | 5.02× faster |
| std | 1,024 elements | 6,234.0 | 1,241.0 | 5.02× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,335.0 | 5,020.0 | 5.05× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,110.0 | 615.0 | 5.06× faster |
| array split | 1,024 elements | 4,003.5 | 791.5 | 5.06× faster |
| split | 1,024 elements | 4,448.0 | 872.5 | 5.10× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,550.0 | 500.0 | 5.10× faster |
| split | 3 elements | 3,869.0 | 754.0 | 5.13× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 2,800.0 | 5.14× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,450.0 | 2,800.0 | 5.16× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,785.0 | 4,980.0 | 5.18× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,500.0 | 2,800.0 | 5.18× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,800.0 | 5.18× faster |
| array split | 3 elements | 3,421.5 | 660.5 | 5.18× faster |
| sum | 1,024 elements | 1,142.2 | 220.0 | 5.19× faster |
| amin | 1,024 elements | 1,010.3 | 194.3 | 5.20× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,870.0 | 4,970.0 | 5.21× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,600.0 | 2,800.0 | 5.21× faster |
| flatnonzero | 1,024 elements | 3,412.5 | 653.0 | 5.23× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,610.0 | 1,070.0 | 5.24× faster |
| around | 3 elements | 706.0 | 134.5 | 5.25× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,025.0 | 575.0 | 5.26× faster |
| meshgrid | two 3-element vectors | 6,514.5 | 1,238.0 | 5.26× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,645.0 | 5,060.0 | 5.27× faster |
| Output reuse: amin | 8 × 3, float64 | 1,320.0 | 250.0 | 5.28× faster |
| Output reuse: amax | 8 × 3, float64 | 1,320.0 | 250.0 | 5.28× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,300.0 | 2,700.0 | 5.30× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,000.0 | 5.30× faster |
| array | 1,024 elements | 21,020.5 | 3,964.3 | 5.30× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,835.0 | 5,040.0 | 5.32× faster |
| amax | 1,024 elements | 1,025.3 | 192.5 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| argsort | 3 elements, non-monotonic | 810.5 | 151.5 | 5.35× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,350.0 | 1,000.0 | 5.35× faster |
| inner | 3 elements | 563.5 | 105.0 | 5.37× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,720.0 | 320.0 | 5.38× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,035.0 | 5,010.0 | 5.40× faster |
| zeros like | 1,024 elements | 920.5 | 170.5 | 5.40× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,540.0 | 470.0 | 5.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 15,200.0 | 2,800.0 | 5.43× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,220.0 | 5,000.0 | 5.44× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,700.0 | 2,700.0 | 5.44× faster |
| Output reuse: logical and | 8 × 3, float64 | 980.0 | 180.0 | 5.44× faster |
| zeros like: dtype=bool | 8 elements | 790.0 | 145.0 | 5.45× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 1,100.0 | 5.45× faster |
| interp | 1,024 elements | 4,826.0 | 881.5 | 5.47× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,650.0 | 300.0 | 5.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,650.0 | 300.0 | 5.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| Output reuse: radians | 512 × 3, float64 | 1,670.0 | 300.0 | 5.57× faster |
| zeros like: dtype=float | 512 elements | 950.0 | 170.0 | 5.59× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 250.0 | 5.60× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,250.0 | 400.0 | 5.62× faster |
| zeros like: dtype=int | 512 elements | 960.0 | 170.0 | 5.65× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,650.0 | 1,000.0 | 5.65× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,380.0 | 420.0 | 5.67× faster |
| argwhere | 1,024 elements | 4,044.1 | 712.2 | 5.68× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,150.0 | 900.0 | 5.72× faster |
| Array method: mean | 3 elements | 1,425.5 | 248.0 | 5.75× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,300.0 | 400.0 | 5.75× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,450.0 | 600.0 | 5.75× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 900.0 | 5.78× faster |
| radians | 1,024 elements | 1,227.1 | 212.3 | 5.78× faster |
| dot | 3 elements | 422.5 | 73.0 | 5.79× faster |
| zeros like: dtype=bool | 512 elements | 870.0 | 150.0 | 5.80× faster |
| deg2rad | 1,024 elements | 1,236.7 | 212.4 | 5.82× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 600.0 | 5.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 600.0 | 5.83× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,120.0 | 190.0 | 5.89× faster |
| argmin | 1,024 elements | 1,222.5 | 205.5 | 5.95× faster |
| 2D vector dot product | pre-existing rows | 427.3 | 71.7 | 5.96× faster |
| 3D vector dot product | pre-existing rows | 434.1 | 72.8 | 5.96× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 900.0 | 6.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 900.0 | 6.00× faster |
| zeros like: dtype=int | 8 elements | 810.0 | 135.0 | 6.00× faster |
| in-place mod | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place bitwise and | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place right shift | 3 elements | 600.0 | 100.0 | 6.00× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,380.0 | 395.0 | 6.03× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,655.0 | 440.0 | 6.03× faster |
| Output reuse: logical xor | 8 × 3, float64 | 970.0 | 160.0 | 6.06× faster |
| searchsorted | 1,024 elements | 9,636.0 | 1,587.5 | 6.07× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,680.0 | 440.0 | 6.09× faster |
| Output reuse: prod | 8 × 3, float64 | 1,160.0 | 190.0 | 6.11× faster |
| zeros like: dtype=float | 8 elements | 800.0 | 130.0 | 6.15× faster |
| round | 3 elements | 654.5 | 106.0 | 6.17× faster |
| Output reuse: logical or | 8 × 3, float64 | 990.0 | 160.0 | 6.19× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,550.0 | 250.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,730.0 | 3,450.0 | 6.30× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 300.0 | 6.33× faster |
| Output reuse: sum | 8 × 3, float64 | 1,210.0 | 190.0 | 6.37× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 250.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| random.randint | 1,024 elements | 8,274.0 | 1,280.5 | 6.46× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,600.0 | 400.0 | 6.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,600.0 | 400.0 | 6.50× faster |
| Arguments: unique options | 512 elements | 21,555.0 | 3,300.0 | 6.53× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,115.0 | 170.0 | 6.56× faster |
| ones like | 3 elements | 849.5 | 129.5 | 6.56× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,575.0 | 240.0 | 6.56× faster |
| cumsum | 3 elements | 920.5 | 138.5 | 6.65× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,870.0 | 280.0 | 6.68× faster |
| Arguments: interp period | 8 elements | 6,220.0 | 930.0 | 6.69× faster |
| ones | 3 elements | 592.8 | 88.3 | 6.71× faster |
| unique: return index | 8 elements | 2,955.0 | 440.0 | 6.72× faster |
| diagflat | 32 elements | 2,814.5 | 415.0 | 6.78× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,870.0 | 420.0 | 6.83× faster |
| outer | 3 elements | 1,249.5 | 180.5 | 6.92× faster |
| Output reuse: isneginf | 8 × 3, float64 | 910.0 | 130.0 | 7.00× faster |
| prod | 3 elements | 926.5 | 132.0 | 7.02× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,884.5 | 1,977.5 | 7.02× faster |
| mean | 1,024 elements | 1,925.5 | 273.5 | 7.04× faster |
| ptp | 3 elements | 1,530.0 | 216.5 | 7.07× faster |
| tile | 1,024 elements | 2,256.0 | 318.5 | 7.08× faster |
| clip | 3 elements | 1,252.8 | 175.6 | 7.13× faster |
| random.uniform | 3 elements | 1,212.5 | 169.5 | 7.15× faster |
| linspace: dtype=int64 | 8 samples | 3,440.0 | 480.0 | 7.17× faster |
| hstack | 3 elements | 1,008.2 | 140.3 | 7.19× faster |
| isneginf | 3 elements | 906.5 | 126.0 | 7.19× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 500.0 | 7.20× faster |
| Output reuse: all | 8 × 3, float64 | 1,230.0 | 170.0 | 7.24× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,160.0 | 160.0 | 7.25× faster |
| Output reuse: any | 8 × 3, float64 | 1,245.0 | 170.0 | 7.32× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 300.0 | 7.33× faster |
| squared length | 3 elements | 455.3 | 62.0 | 7.34× faster |
| 3D vector squared length | pre-existing rows | 455.3 | 61.9 | 7.36× faster |
| any | 3 elements | 1,236.5 | 168.0 | 7.36× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,730.0 | 370.0 | 7.38× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,750.0 | 500.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,670.0 | 1,680.0 | 7.54× faster |
| 2D vector squared length | pre-existing rows | 456.9 | 60.5 | 7.55× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 700.0 | 7.57× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,950.0 | 1,710.0 | 7.57× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,600.0 | 1,660.0 | 7.59× faster |
| zeros like | 3 elements | 742.8 | 97.4 | 7.63× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,750.0 | 360.0 | 7.64× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,300.0 | 170.0 | 7.65× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,300.0 | 1,600.0 | 7.69× faster |
| interp.periodic | 3 elements | 6,058.5 | 788.0 | 7.69× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 700.0 | 7.71× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,450.0 | 1,600.0 | 7.78× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,100.0 | 140.0 | 7.86× faster |
| diagflat | 3 elements | 2,455.5 | 310.0 | 7.92× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,050.0 | 130.0 | 8.08× faster |
| linspace: dtype=float64 | 8 samples | 3,025.0 | 370.0 | 8.18× faster |
| cumprod | 3 elements | 856.1 | 104.7 | 8.18× faster |
| amin | 3 elements | 896.3 | 108.1 | 8.29× faster |
| indices | 2 × 2 | 1,663.5 | 200.5 | 8.30× faster |
| amax | 3 elements | 894.1 | 107.7 | 8.30× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,130.0 | 250.0 | 8.52× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,370.0 | 160.0 | 8.56× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,300.0 | 150.0 | 8.67× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,820.0 | 210.0 | 8.67× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,130.0 | 130.0 | 8.69× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,500.0 | 400.0 | 8.75× faster |
| linspace: dtype=bool | 8 samples | 3,240.0 | 370.0 | 8.76× faster |
| isposinf | 3 elements | 1,117.0 | 125.0 | 8.94× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,820.0 | 200.0 | 9.10× faster |
| sum | 3 elements | 910.7 | 100.0 | 9.11× faster |
| roll | 1,024 elements | 4,034.5 | 441.0 | 9.15× faster |
| Output reuse: any | 512 × 3, float64 | 4,360.0 | 470.0 | 9.28× faster |
| 3D vector squared distance | pre-existing rows | 721.9 | 75.1 | 9.61× faster |
| squared distance | 3 elements | 726.0 | 75.2 | 9.65× faster |
| linspace: retstep=True | 8 samples | 2,800.0 | 290.0 | 9.66× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 700.0 | 9.71× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 700.0 | 9.71× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 700.0 | 9.71× faster |
| linspace: endpoint=False | 8 samples | 2,630.0 | 270.0 | 9.74× faster |
| linspace | 1,024 elements | 3,447.7 | 353.2 | 9.76× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,900.0 | 700.0 | 9.86× faster |
| any | 1,024 elements | 1,683.5 | 168.0 | 10.02× faster |
| 2D vector squared distance | pre-existing rows | 725.2 | 72.0 | 10.07× faster |
| Output reuse: all | 512 × 3, float64 | 4,660.0 | 460.0 | 10.13× faster |
| nansum | 3 elements, finite/NaN | 2,377.0 | 234.5 | 10.14× faster |
| 3D vector distance | pre-existing rows | 1,173.3 | 114.3 | 10.27× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,395.0 | 1,300.0 | 10.30× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,265.0 | 800.0 | 10.33× faster |
| all | 3 elements | 1,130.6 | 109.1 | 10.36× faster |
| distance | 3 elements | 1,172.8 | 112.7 | 10.41× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 700.0 | 10.43× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,350.0 | 700.0 | 10.50× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,420.0 | 230.0 | 10.52× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,420.0 | 230.0 | 10.52× faster |
| 2D vector distance | pre-existing rows | 1,176.4 | 111.4 | 10.56× faster |
| linalg.norm | 3 elements | 842.7 | 78.6 | 10.72× faster |
| 3D vector length (norm) | pre-existing rows | 844.7 | 78.4 | 10.77× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,840.0 | 170.0 | 10.82× faster |
| determinant | 3 × 3 | 1,482.0 | 136.4 | 10.87× faster |
| random.randint | 3 elements | 2,496.0 | 227.5 | 10.97× faster |
| mean | 3 elements | 1,696.0 | 154.5 | 10.98× faster |
| 2D vector length (norm) | pre-existing rows | 847.3 | 76.9 | 11.02× faster |
| linalg.det | 3 × 3 | 1,516.4 | 136.1 | 11.14× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,900.0 | 170.0 | 11.18× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,300.0 | 650.0 | 11.23× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,300.0 | 650.0 | 11.23× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,750.0 | 500.0 | 11.50× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,740.0 | 150.0 | 11.60× faster |
| Output reuse: mean | 8 × 3, float64 | 2,350.0 | 195.0 | 12.05× faster |
| tile | 3 elements | 1,754.5 | 142.5 | 12.31× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,690.0 | 2,140.0 | 12.47× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,300.0 | 500.0 | 12.60× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,810.0 | 2,120.0 | 12.65× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,400.0 | 500.0 | 12.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 500.0 | 12.80× faster |
| Output reuse: var | 8 × 3, float64 | 5,540.0 | 430.0 | 12.88× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 500.0 | 13.00× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,070.0 | 2,080.0 | 13.01× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,255.0 | 2,080.0 | 13.10× faster |
| unique: return counts | 8 elements | 5,115.0 | 390.0 | 13.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,700.0 | 500.0 | 13.40× faster |
| argwhere | 3 elements | 1,417.5 | 105.3 | 13.46× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 200.0 | 13.50× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,760.0 | 200.0 | 13.80× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.1 | 500.0 | 13.80× faster |
| normalize | 3 elements | 1,295.2 | 93.3 | 13.88× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,950.0 | 500.0 | 13.90× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,950.0 | 500.0 | 13.90× faster |
| Output reuse: std | 8 × 3, float64 | 5,845.0 | 420.0 | 13.92× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,000.0 | 500.0 | 14.00× faster |
| roll | 3 elements | 3,712.0 | 264.0 | 14.06× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,560.0 | 180.0 | 14.22× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,740.0 | 610.0 | 14.33× faster |
| nanmax | 3 elements, finite/NaN | 1,766.0 | 122.5 | 14.42× faster |
| 3D vector normalization | pre-existing rows | 1,339.6 | 92.7 | 14.45× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,800.0 | 400.0 | 14.50× faster |
| nanmin | 3 elements, finite/NaN | 1,750.5 | 120.5 | 14.53× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,715.0 | 530.0 | 14.56× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 400.0 | 14.75× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,090.0 | 140.0 | 14.93× faster |
| 2D vector normalization | pre-existing rows | 1,351.7 | 90.5 | 14.94× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,855.0 | 1,640.0 | 15.16× faster |
| Arguments: unique equal nan | 8 elements | 4,910.0 | 320.0 | 15.34× faster |
| linspace | 3 elements | 2,691.4 | 174.9 | 15.39× faster |
| random.seed | seed value | 1,426.5 | 92.5 | 15.42× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,060.0 | 1,610.0 | 15.57× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,300.0 | 400.0 | 15.75× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 400.0 | 15.75× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,400.0 | 400.0 | 16.00× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,525.0 | 1,565.0 | 16.31× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,735.0 | 1,570.0 | 16.39× faster |
| Arguments: unique options | 8 elements | 8,730.0 | 530.0 | 16.47× faster |
| Array protocol: contains | 3 int64 elements | 991.7 | 60.1 | 16.50× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,810.0 | 320.0 | 18.16× faster |
| Arguments: var correction | 8 × 3, float64 | 5,675.0 | 310.0 | 18.31× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,630.0 | 300.0 | 18.77× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,060.0 | 310.0 | 19.55× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,970.0 | 300.0 | 19.90× faster |
| Arguments: std correction | 8 × 3, float64 | 6,020.0 | 300.0 | 20.07× faster |
| unique | 3 elements | 3,900.0 | 192.4 | 20.27× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 300.0 | 20.33× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,110.0 | 830.0 | 21.82× faster |
| std | 3 elements | 5,331.5 | 208.5 | 25.57× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,980.0 | 660.0 | 27.24× faster |
| isclose | 3 elements | 8,538.0 | 270.5 | 31.56× faster |
| unique: axis=0, return index | 8 × 2 | 14,640.0 | 440.0 | 33.27× faster |
| unique: axis=0, return counts | 512 × 2 | 138,670.0 | 3,790.0 | 36.59× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 192,360.0 | 5,235.0 | 36.74× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 20,385.0 | 550.0 | 37.06× faster |
| unique: axis=0, return counts | 8 × 2 | 16,660.0 | 420.0 | 39.67× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 155,530.0 | 3,790.0 | 41.04× faster |
| unique: axis=0, return index | 512 × 2 | 147,820.0 | 3,470.0 | 42.60× faster |
| allclose | 3 elements | 9,554.0 | 180.5 | 52.93× faster |
| cross | 3 elements | 10,130.0 | 97.7 | 103.68× faster |
| 3D vector cross product | pre-existing rows | 10,132.0 | 97.4 | 104.02× faster |
| Array protocol: repr | 3 int64 elements | 11,381.5 | 86.2 | 132.04× faster |
| coplanar | 4 points | 12,705.5 | 66.0 | 192.51× faster |
| coplanar | 1,024 points | 818,556.5 | 987.0 | 829.34× faster |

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

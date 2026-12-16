# nvarray full benchmark (arm64, windows)

**2026-12-15 23:58 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1987/1997**
Median nvarray vs NumPy: **2.55× faster** · Average nvarray vs NumPy: **4.36× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 76.5 | 81.5 | 1.07× slower |
| asarray **NumPy wins** | 3 elements | 77.0 | 82.0 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 76.5 | 79.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 77.0 | 80.0 | 1.04× slower |
| 2D logical xor with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 2,100.0 | 2,150.0 | 1.02× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.4 | 51.7 | 1.01× slower |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: array copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Output reuse: invert | 512 × 3, int64 | 470.0 | 470.0 | same speed |
| Array protocol: len | 3 int64 elements | 51.5 | 51.4 | 1.00× faster |
| Array method: tobytes | 1,024 elements | 201.7 | 192.9 | 1.05× faster |
| Array method: tolist | 3 elements | 104.5 | 98.0 | 1.07× faster |
| Array method: tobytes | 3 elements | 85.0 | 78.5 | 1.08× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Output reuse: isnan | 512 × 3, float64 | 440.0 | 400.0 | 1.10× faster |
| Output reuse: isinf | 512 × 3, float64 | 440.0 | 400.0 | 1.10× faster |
| Array protocol: reversed | 3 int64 elements | 214.5 | 193.6 | 1.11× faster |
| Arguments: array copy | 8 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 55,275.5 | 49,639.5 | 1.11× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,456.5 | 44,740.0 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,374.6 | 1,172.9 | 1.17× faster |
| Array method: transpose | 1,024 elements | 172.0 | 146.0 | 1.18× faster |
| Array method: tolist.rows | 3 × 3 float64 | 160.0 | 135.5 | 1.18× faster |
| Array method: transpose | 3 elements | 172.5 | 146.0 | 1.18× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 1,100.0 | 1.18× faster |
| Array method: tolist | 1,024 elements | 11,695.5 | 9,894.1 | 1.18× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,110.0 | 2,620.0 | 1.19× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,950.0 | 3,300.0 | 1.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 2,000.0 | 1.20× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,335.0 | 2,760.0 | 1.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,540.0 | 3,750.0 | 1.21× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 120.5 | 99.5 | 1.21× faster |
| hypot | 1,024 elements | 3,090.9 | 2,518.0 | 1.23× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 1,700.0 | 1.24× faster |
| Output reuse: left shift | 512 × 3, int64 | 730.0 | 590.0 | 1.24× faster |
| Output reuse: right shift | 512 × 3, int64 | 730.0 | 590.0 | 1.24× faster |
| Array method: ravel | 1,024 elements | 100.9 | 81.5 | 1.24× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,446.9 | 1,159.4 | 1.25× faster |
| integer mod | 1,024 elements, int64 | 1,503.7 | 1,204.8 | 1.25× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 4,000.0 | 3,200.0 | 1.25× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,250.0 | 1,000.0 | 1.25× faster |
| integer remainder | 1,024 elements, int64 | 1,478.6 | 1,175.2 | 1.26× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,800.0 | 1.28× faster |
| Output reuse: floor | 512 × 3, float64 | 460.0 | 360.0 | 1.28× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 50,895.0 | 39,714.5 | 1.28× faster |
| ceil | 1,024 elements | 454.6 | 354.2 | 1.28× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 2,100.0 | 1.29× faster |
| Array method: prod | 1,024 elements | 1,717.0 | 1,330.0 | 1.29× faster |
| Array method: ravel | 3 elements | 103.0 | 78.7 | 1.31× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,900.0 | 1.32× faster |
| Output reuse: sign | 512 × 3, float64 | 1,000.0 | 760.0 | 1.32× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,573.7 | 1,187.8 | 1.32× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 46,909.0 | 35,374.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 300.0 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 120.0 | 90.0 | 1.33× faster |
| Array method: reshape | 1,024 elements | 151.5 | 113.6 | 1.33× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,030.0 | 4,520.0 | 1.33× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,040.0 | 4,520.0 | 1.34× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,383.8 | 1,035.0 | 1.34× faster |
| Output reuse: sqrt | 512 × 3, float64 | 790.0 | 590.0 | 1.34× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.0 | 200.0 | 1.35× faster |
| bincount | 1,024 elements | 1,564.5 | 1,158.5 | 1.35× faster |
| Arguments: fromiter count | 512 Python integers | 7,270.0 | 5,380.0 | 1.35× faster |
| operator.divmod | 1,024 elements | 1,969.0 | 1,456.5 | 1.35× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,700.0 | 1.35× faster |
| integer negative | 1,024 elements, int64 | 448.5 | 330.6 | 1.36× faster |
| integer divmod | 1,024 elements, int64 | 2,009.7 | 1,478.3 | 1.36× faster |
| fromiter | 1,024 elements | 14,146.5 | 10,390.5 | 1.36× faster |
| bitwise not | 1,024 elements | 447.3 | 326.7 | 1.37× faster |
| bitwise invert | 1,024 elements | 447.2 | 326.6 | 1.37× faster |
| integer absolute | 1,024 elements, int64 | 449.6 | 327.7 | 1.37× faster |
| invert | 1,024 elements | 448.2 | 326.3 | 1.37× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,600.0 | 1.38× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 1,600.0 | 1.38× faster |
| Output reuse: logical not | 512 × 3, float64 | 855.0 | 620.0 | 1.38× faster |
| float64 | scalar 3 | 108.5 | 78.5 | 1.38× faster |
| float64 | scalar 1,024 | 108.5 | 78.5 | 1.38× faster |
| integer add | 1,024 elements, int64 | 499.6 | 360.9 | 1.38× faster |
| iterable | 3 elements | 108.0 | 78.0 | 1.38× faster |
| iterable | 1,024 elements | 108.0 | 78.0 | 1.38× faster |
| integer maximum | 1,024 elements, int64 | 548.6 | 395.5 | 1.39× faster |
| right shift | 1,024 elements | 554.4 | 397.9 | 1.39× faster |
| power | 3 elements | 292.6 | 210.0 | 1.39× faster |
| pow | 3 elements | 293.9 | 210.8 | 1.39× faster |
| integer abs | 1,024 elements, int64 | 460.1 | 329.9 | 1.39× faster |
| Output reuse: isfinite | 512 × 3, float64 | 420.0 | 300.0 | 1.40× faster |
| frombuffer.writable | 1,024 elements | 167.0 | 118.5 | 1.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,700.0 | 1.41× faster |
| frombuffer.writable | 3 elements | 168.0 | 119.0 | 1.41× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,600.0 | 1.42× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 330.0 | 1.42× faster |
| subtract | 3 elements | 271.1 | 190.2 | 1.43× faster |
| Array method: reshape | 3 elements | 151.4 | 106.2 | 1.43× faster |
| left shift | 1,024 elements | 542.8 | 379.8 | 1.43× faster |
| divide | 1,024 elements | 523.9 | 366.2 | 1.43× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,865.0 | 11,060.0 | 1.43× faster |
| integer minimum | 1,024 elements, int64 | 545.7 | 380.1 | 1.44× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 1,600.0 | 1.44× faster |
| true divide | 1,024 elements | 525.7 | 365.4 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,750.0 | 2,600.0 | 1.44× faster |
| Output reuse: stack | 512 × 3, float64 | 4,505.0 | 3,120.0 | 1.44× faster |
| Output reuse: logical not | 8 × 3, float64 | 260.0 | 180.0 | 1.44× faster |
| add | 3 elements | 271.4 | 187.4 | 1.45× faster |
| multiply | 3 elements | 271.9 | 187.4 | 1.45× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 16,180.0 | 11,150.0 | 1.45× faster |
| frombuffer | 3 elements | 168.5 | 116.0 | 1.45× faster |
| integer operator.invert | 1,024 elements, int64 | 464.5 | 319.4 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| operator.right shift | 1,024 elements | 566.7 | 388.7 | 1.46× faster |
| frombuffer | 1,024 elements | 168.5 | 115.5 | 1.46× faster |
| isnan | 1,024 elements | 448.0 | 307.0 | 1.46× faster |
| zeros | 1,024 elements | 244.3 | 167.3 | 1.46× faster |
| operator.floordiv | 1,024 elements | 1,454.2 | 993.6 | 1.46× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,250.0 | 1.47× faster |
| Arguments: bincount weights | 512 elements | 1,100.0 | 750.0 | 1.47× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,700.0 | 1.47× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,700.0 | 1.47× faster |
| isinf | 1,024 elements | 450.0 | 305.0 | 1.48× faster |
| integer operator.negative | 1,024 elements, int64 | 470.9 | 319.0 | 1.48× faster |
| Output reuse: divmod | 8 × 3, float64 | 930.0 | 630.0 | 1.48× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,500.0 | 1.48× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 16,175.0 | 10,880.0 | 1.49× faster |
| integer operator.add | 1,024 elements, int64 | 519.7 | 348.9 | 1.49× faster |
| integer operator.absolute | 1,024 elements, int64 | 476.8 | 319.9 | 1.49× faster |
| mod | 3 elements | 298.2 | 199.8 | 1.49× faster |
| remainder | 3 elements | 298.5 | 199.7 | 1.49× faster |
| maximum | 1,024 elements | 514.8 | 344.2 | 1.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 500.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 450.0 | 300.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 450.0 | 300.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| operator.left shift | 1,024 elements | 554.7 | 367.8 | 1.51× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 890.0 | 590.0 | 1.51× faster |
| minimum | 1,024 elements | 519.7 | 344.3 | 1.51× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 310.0 | 1.52× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 350.0 | 230.0 | 1.52× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,020.0 | 670.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 900.0 | 590.0 | 1.53× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,700.0 | 1.53× faster |
| Arguments: fromiter count | 8 Python integers | 520.0 | 340.0 | 1.53× faster |
| Output reuse: square | 8 × 3, float64 | 260.0 | 170.0 | 1.53× faster |
| interp | 1,024 elements | 4,833.0 | 3,160.0 | 1.53× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 1,500.0 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,500.0 | 1.53× faster |
| nvarray | 1,024 elements | 245.1 | 159.5 | 1.54× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,100.0 | 2,650.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 2,000.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 2,000.0 | 1.55× faster |
| Output reuse: log2 | 8 × 3, float64 | 310.0 | 200.0 | 1.55× faster |
| fmin | 1,024 elements | 555.5 | 358.0 | 1.55× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,350.0 | 1.56× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,350.0 | 1.56× faster |
| fmax | 1,024 elements | 556.5 | 357.0 | 1.56× faster |
| integer not equal | 1,024 elements, int64 | 505.4 | 323.8 | 1.56× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,360.0 | 1,510.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| fmin.different | 1,024 elements | 525.5 | 333.0 | 1.58× faster |
| Output reuse: exp | 8 × 3, float64 | 300.0 | 190.0 | 1.58× faster |
| integer less | 1,024 elements, int64 | 492.0 | 311.3 | 1.58× faster |
| nvarray | 3 elements | 138.8 | 87.8 | 1.58× faster |
| zeros | 3 elements | 134.8 | 85.2 | 1.58× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,300.0 | 8,400.0 | 1.58× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,300.0 | 8,400.0 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 950.0 | 600.0 | 1.58× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| Output reuse: radians | 8 × 3, float64 | 270.0 | 170.0 | 1.59× faster |
| Output reuse: trunc | 8 × 3, float64 | 255.0 | 160.0 | 1.59× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| pow | 1,024 elements | 6,885.6 | 4,301.1 | 1.60× faster |
| power | 1,024 elements | 6,885.9 | 4,299.6 | 1.60× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,302.0 | 1,434.8 | 1.60× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,915.0 | 2,440.0 | 1.60× faster |
| concatenate | 3 elements | 437.5 | 272.5 | 1.61× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,300.0 | 1,430.0 | 1.61× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,100.0 | 8,100.0 | 1.62× faster |
| Output reuse: signbit | 512 × 3, float64 | 405.0 | 250.0 | 1.62× faster |
| Output reuse: rint | 512 × 3, float64 | 470.0 | 290.0 | 1.62× faster |
| interp.periodic | 1,024 elements | 26,208.0 | 16,148.5 | 1.62× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,000.0 | 8,000.0 | 1.62× faster |
| integer greater equal | 1,024 elements, int64 | 469.7 | 288.2 | 1.63× faster |
| empty | 3 elements | 134.8 | 82.7 | 1.63× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,845.6 | 2,357.2 | 1.63× faster |
| integer floor divide | 1,024 elements, int64 | 1,682.2 | 1,029.7 | 1.63× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,600.0 | 7,700.0 | 1.64× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 2,200.0 | 1.64× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,990.0 | 1,215.0 | 1.64× faster |
| Arguments: empty like shape | 8 × 3, float64 | 295.0 | 180.0 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,800.0 | 7,800.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| 3D vector subtraction | pre-existing rows | 283.8 | 172.6 | 1.64× faster |
| round.decimals | 1,024 elements | 2,192.5 | 1,331.5 | 1.65× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,800.0 | 1,700.0 | 1.65× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,800.0 | 1,700.0 | 1.65× faster |
| abs | 1,024 elements | 432.5 | 262.2 | 1.65× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,200.0 | 8,000.0 | 1.65× faster |
| Output reuse: expm1 | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| Output reuse: round | 512 × 3, float64 | 900.0 | 545.0 | 1.65× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,150.0 | 1,300.0 | 1.65× faster |
| 3D vector component-wise multiplication | pre-existing rows | 284.0 | 171.7 | 1.65× faster |
| Output reuse: square | 512 × 3, float64 | 480.0 | 290.0 | 1.66× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,600.0 | 8,200.0 | 1.66× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 2,050.0 | 1.66× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,200.0 | 7,950.0 | 1.66× faster |
| negative | 1,024 elements | 435.9 | 262.5 | 1.66× faster |
| absolute | 1,024 elements | 436.0 | 262.5 | 1.66× faster |
| true divide | 3 elements | 267.1 | 160.6 | 1.66× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| sin out | 8 elements | 300.0 | 180.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 210.0 | 1.67× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 500.0 | 300.0 | 1.67× faster |
| 2D vector subtraction | pre-existing rows | 283.6 | 170.1 | 1.67× faster |
| fromiter | 3 elements | 409.5 | 245.5 | 1.67× faster |
| 3D vector addition | pre-existing rows | 285.6 | 171.1 | 1.67× faster |
| integer greater | 1,024 elements, int64 | 478.1 | 286.4 | 1.67× faster |
| integer less equal | 1,024 elements, int64 | 473.1 | 283.2 | 1.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,200.0 | 7,900.0 | 1.67× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,200.0 | 7,900.0 | 1.67× faster |
| integer equal | 1,024 elements, int64 | 479.4 | 286.6 | 1.67× faster |
| vecdot | 1,024 elements | 914.0 | 546.0 | 1.67× faster |
| 2D vector addition | pre-existing rows | 284.1 | 169.7 | 1.67× faster |
| floor divide | 3 elements | 294.2 | 175.7 | 1.67× faster |
| 2D vector component-wise multiplication | pre-existing rows | 284.0 | 169.6 | 1.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,350.0 | 1,400.0 | 1.68× faster |
| sqrt out | 512 elements | 470.0 | 280.0 | 1.68× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,600.0 | 8,100.0 | 1.68× faster |
| Arguments: transpose axes | 8 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| Arguments: transpose axes | 512 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| square | 3 elements | 278.5 | 165.5 | 1.68× faster |
| prod | 1,024 elements | 2,205.5 | 1,310.5 | 1.68× faster |
| sqrt | 1,024 elements | 652.8 | 387.7 | 1.68× faster |
| integer operator.not equal | 1,024 elements, int64 | 512.1 | 304.1 | 1.68× faster |
| Arguments: empty like shape | 512 × 3, float64 | 320.0 | 190.0 | 1.68× faster |
| Output reuse: log | 8 × 3, float64 | 320.0 | 190.0 | 1.68× faster |
| trunc | 1,024 elements | 462.5 | 274.5 | 1.68× faster |
| divide | 3 elements | 271.5 | 160.9 | 1.69× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,600.0 | 1.69× faster |
| floor | 1,024 elements | 450.6 | 266.9 | 1.69× faster |
| squeeze | 1 × 3 | 257.5 | 152.5 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| trunc | 3 elements | 279.5 | 165.0 | 1.69× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,100.0 | 3,000.0 | 1.70× faster |
| Output reuse: arctan | 8 × 3, float64 | 340.0 | 200.0 | 1.70× faster |
| Arguments: take clip | 8 × 3, float64 | 740.0 | 435.0 | 1.70× faster |
| around.decimals | 1,024 elements | 2,202.0 | 1,293.5 | 1.70× faster |
| Output reuse: maximum | 512 × 3, float64 | 920.0 | 540.0 | 1.70× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,000.0 | 7,600.0 | 1.71× faster |
| copysign | 3 elements | 296.5 | 173.0 | 1.71× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,400.0 | 7,800.0 | 1.72× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,150.0 | 1,250.0 | 1.72× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,000.0 | 7,550.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 290.0 | 1.72× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,735.0 | 17,240.0 | 1.72× faster |
| Output reuse: divide | 512 × 3, float64 | 710.0 | 410.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,450.0 | 7,750.0 | 1.74× faster |
| Output reuse: log1p | 8 × 3, float64 | 365.0 | 210.0 | 1.74× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 730.0 | 420.0 | 1.74× faster |
| where(condition): 2d | 8 × 2 | 470.0 | 270.0 | 1.74× faster |
| Array protocol: unpickle | 3 int64 elements | 1,968.7 | 1,129.3 | 1.74× faster |
| array | 3 elements | 237.1 | 136.0 | 1.74× faster |
| add | 1,024 elements | 514.2 | 293.9 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| Output reuse: minimum | 512 × 3, float64 | 945.0 | 540.0 | 1.75× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,020.0 | 9,150.0 | 1.75× faster |
| Output reuse: clip | 512 × 3, float64 | 2,330.0 | 1,330.0 | 1.75× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,300.0 | 1.75× faster |
| atleast 1d | 1,024 elements | 232.5 | 132.5 | 1.75× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,100.0 | 2,900.0 | 1.76× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 510.0 | 290.0 | 1.76× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,400.0 | 1.76× faster |
| Output reuse: sinh | 8 × 3, float64 | 370.0 | 210.0 | 1.76× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 740.0 | 420.0 | 1.76× faster |
| integer operator.greater | 1,024 elements, int64 | 483.3 | 274.0 | 1.76× faster |
| empty | 1,024 elements | 158.6 | 89.9 | 1.76× faster |
| multiply | 1,024 elements | 516.6 | 292.8 | 1.76× faster |
| where(condition): 1d | 8 elements | 300.0 | 170.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,360.0 | 17,190.0 | 1.77× faster |
| Output reuse: amax | 512 × 3, float64 | 9,310.0 | 5,270.0 | 1.77× faster |
| atleast 1d | 3 elements | 233.5 | 132.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 450.0 | 1.78× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 450.0 | 1.78× faster |
| integer operator.less | 1,024 elements, int64 | 488.7 | 274.2 | 1.78× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 740.0 | 415.0 | 1.78× faster |
| logical not | 1,024 elements | 704.5 | 394.8 | 1.78× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,250.0 | 700.0 | 1.79× faster |
| fabs | 3 elements | 276.0 | 154.5 | 1.79× faster |
| subtract | 1,024 elements | 527.0 | 294.5 | 1.79× faster |
| Output reuse: tan | 512 × 3, float64 | 4,600.0 | 2,570.0 | 1.79× faster |
| fmin | 3 elements | 309.0 | 172.5 | 1.79× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,400.0 | 5,800.0 | 1.79× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.0 | 5,800.0 | 1.79× faster |
| Array method: copy | 3 elements | 173.7 | 96.8 | 1.79× faster |
| integer operator.equal | 1,024 elements, int64 | 482.9 | 268.8 | 1.80× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 899.9 | 500.0 | 1.80× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,390.0 | 770.0 | 1.81× faster |
| fmax | 3 elements | 309.0 | 171.0 | 1.81× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,320.0 | 730.0 | 1.81× faster |
| flip | 1,024 elements | 360.0 | 198.5 | 1.81× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,800.0 | 5,950.0 | 1.82× faster |
| ndim | 1,024 elements | 177.0 | 97.5 | 1.82× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,600.0 | 880.0 | 1.82× faster |
| ndim | 3 elements | 177.5 | 97.5 | 1.82× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,700.0 | 1.82× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 310.0 | 170.0 | 1.82× faster |
| var | 3 elements | 5,266.0 | 2,887.0 | 1.82× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 365.0 | 200.0 | 1.83× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 550.0 | 300.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,450.0 | 790.0 | 1.84× faster |
| Output reuse: take | 8 × 3, float64 | 1,065.0 | 580.0 | 1.84× faster |
| size | 1,024 elements | 186.5 | 101.5 | 1.84× faster |
| Array method: flatten | 3 elements | 176.5 | 96.0 | 1.84× faster |
| Output reuse: abs | 512 × 3, float64 | 460.0 | 250.0 | 1.84× faster |
| Output reuse: negative | 512 × 3, float64 | 460.0 | 250.0 | 1.84× faster |
| var | 1,024 elements | 6,317.5 | 3,432.0 | 1.84× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,900.0 | 1.84× faster |
| size | 3 elements | 187.0 | 101.5 | 1.84× faster |
| integer operator.greater equal | 1,024 elements, int64 | 496.8 | 269.6 | 1.84× faster |
| Output reuse: power | 512 × 3, float64 | 10,160.0 | 5,510.0 | 1.84× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,100.0 | 6,000.0 | 1.85× faster |
| Output reuse: floor divide | 8 × 3, float64 | 630.0 | 340.0 | 1.85× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,400.0 | 1.86× faster |
| Output reuse: negative | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 950.0 | 510.0 | 1.86× faster |
| ones | 1,024 elements | 777.7 | 416.9 | 1.87× faster |
| arange | 1,024 elements | 492.8 | 263.8 | 1.87× faster |
| integer floor divide | 3 elements, int64 | 280.6 | 150.2 | 1.87× faster |
| Arguments: searchsorted right | 512 elements | 710.0 | 380.0 | 1.87× faster |
| integer pow | 3 elements, int64 | 268.2 | 143.3 | 1.87× faster |
| diagonal | 1 × 3 | 475.0 | 253.5 | 1.87× faster |
| Arguments: take wrap | 8 × 3, float64 | 750.0 | 400.0 | 1.88× faster |
| Output reuse: amin | 512 × 3, float64 | 9,330.0 | 4,970.0 | 1.88× faster |
| Output reuse: greater equal | 512 × 3, float64 | 790.0 | 420.0 | 1.88× faster |
| flip | 3 elements | 372.5 | 198.0 | 1.88× faster |
| Output reuse: equal | 512 × 3, float64 | 800.0 | 425.0 | 1.88× faster |
| Output reuse: not equal | 512 × 3, float64 | 800.0 | 425.0 | 1.88× faster |
| integer pow | 1,024 elements, int64 | 1,340.5 | 711.7 | 1.88× faster |
| diagonal | 32 × 32 | 480.0 | 254.5 | 1.89× faster |
| Output reuse: log10 | 8 × 3, float64 | 360.0 | 190.0 | 1.89× faster |
| fmin.different | 3 elements | 277.0 | 146.0 | 1.90× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,850.0 | 1,500.0 | 1.90× faster |
| Output reuse: less | 512 × 3, float64 | 800.0 | 420.0 | 1.90× faster |
| Output reuse: less equal | 512 × 3, float64 | 800.0 | 420.0 | 1.90× faster |
| Output reuse: greater | 512 × 3, float64 | 800.0 | 420.0 | 1.90× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,370.0 | 4,390.0 | 1.91× faster |
| sign | 1,024 elements | 977.2 | 511.8 | 1.91× faster |
| integer operator.less equal | 1,024 elements, int64 | 521.5 | 272.9 | 1.91× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 325.0 | 170.0 | 1.91× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,400.0 | 2,300.0 | 1.91× faster |
| expm1 | 3 elements | 278.5 | 145.5 | 1.91× faster |
| square | 1,024 elements | 471.0 | 246.0 | 1.91× faster |
| copysign | 1,024 elements | 745.0 | 389.0 | 1.92× faster |
| isfinite | 1,024 elements | 441.5 | 230.5 | 1.92× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| empty like | 3 elements | 233.0 | 121.5 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,250.0 | 1.92× faster |
| arcsinh | 3 elements | 300.5 | 156.5 | 1.92× faster |
| rad2deg | 3 elements | 241.8 | 125.9 | 1.92× faster |
| integer not equal | 3 elements, int64 | 273.0 | 142.1 | 1.92× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| sqrt out | 8 elements | 250.0 | 130.0 | 1.92× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 130.0 | 1.92× faster |
| degrees | 3 elements | 241.8 | 125.6 | 1.93× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,350.0 | 1.93× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,350.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| Output reuse: sign | 8 × 3, float64 | 270.0 | 140.0 | 1.93× faster |
| not equal | 1,024 elements | 616.4 | 319.4 | 1.93× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,575.0 | 815.0 | 1.93× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,360.0 | 17,260.0 | 1.93× faster |
| sinh | 3 elements | 290.0 | 150.0 | 1.93× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: cos | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| integer greater | 3 elements, int64 | 274.0 | 141.1 | 1.94× faster |
| arcsin | 3 elements | 290.5 | 149.5 | 1.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,800.0 | 1.94× faster |
| divmod | 1,024 elements | 7,973.8 | 4,097.8 | 1.95× faster |
| not equal | 3 elements | 273.2 | 140.1 | 1.95× faster |
| rint | 3 elements | 274.0 | 140.5 | 1.95× faster |
| integer less equal | 3 elements, int64 | 270.1 | 138.4 | 1.95× faster |
| integer greater equal | 3 elements, int64 | 275.8 | 141.3 | 1.95× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 410.0 | 210.0 | 1.95× faster |
| concatenate | 1,024 elements | 906.0 | 464.0 | 1.95× faster |
| radians | 3 elements | 241.2 | 123.5 | 1.95× faster |
| logical xor | 3 elements | 272.8 | 139.5 | 1.96× faster |
| bitwise or | 1,024 elements | 497.8 | 254.5 | 1.96× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,720.0 | 17,200.0 | 1.96× faster |
| arctan2 | 3 elements | 288.4 | 147.0 | 1.96× faster |
| isscalar | 3 elements | 444.5 | 226.5 | 1.96× faster |
| integer equal | 3 elements, int64 | 273.1 | 139.1 | 1.96× faster |
| deg2rad | 3 elements | 242.9 | 123.7 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,600.0 | 2,850.0 | 1.96× faster |
| arctan | 3 elements | 289.0 | 147.0 | 1.97× faster |
| integer power | 3 elements, int64 | 270.3 | 137.3 | 1.97× faster |
| right shift | 3 elements | 266.2 | 135.2 | 1.97× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,750.0 | 1,900.0 | 1.97× faster |
| unique: return counts | 512 elements | 7,640.0 | 3,870.0 | 1.97× faster |
| 3D vector component-wise division | pre-existing rows | 278.5 | 141.0 | 1.98× faster |
| greater | 3 elements | 280.2 | 141.7 | 1.98× faster |
| bitwise and | 3 elements | 265.6 | 134.2 | 1.98× faster |
| left shift | 3 elements | 266.6 | 134.5 | 1.98× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,700.0 | 5,900.0 | 1.98× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,700.0 | 5,900.0 | 1.98× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,450.0 | 2,240.0 | 1.99× faster |
| bitwise xor | 3 elements | 267.4 | 134.4 | 1.99× faster |
| less equal | 3 elements | 277.2 | 139.3 | 1.99× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,350.0 | 5,700.0 | 1.99× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,550.0 | 5,800.0 | 1.99× faster |
| bitwise and | 1,024 elements | 506.4 | 254.2 | 1.99× faster |
| operator.divmod | 3 elements | 598.5 | 300.4 | 1.99× faster |
| bitwise xor | 1,024 elements | 506.1 | 253.5 | 2.00× faster |
| log1p | 3 elements | 291.5 | 146.0 | 2.00× faster |
| Array method: copy | 1,024 elements | 364.8 | 182.7 | 2.00× faster |
| bitwise or | 3 elements | 267.4 | 133.9 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 699.9 | 350.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 799.9 | 400.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,600.0 | 2,800.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,700.0 | 2,850.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 350.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 350.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 4,200.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 500.0 | 250.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 400.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 400.0 | 200.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 400.0 | 200.0 | 2.00× faster |
| in-place floor divide | 3 elements | 600.0 | 300.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 800.0 | 400.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 170.0 | 2.00× faster |
| Output reuse: floor | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: ceil | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: isinf | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: isfinite | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: signbit | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 250.0 | 2.00× faster |
| integer add | 3 elements, int64 | 266.4 | 133.1 | 2.00× faster |
| bincount | 3 elements | 282.5 | 141.0 | 2.00× faster |
| integer remainder | 3 elements, int64 | 274.5 | 136.9 | 2.01× faster |
| unique | 1,024 elements | 12,547.0 | 6,241.2 | 2.01× faster |
| less | 3 elements | 280.3 | 139.4 | 2.01× faster |
| isscalar | 1,024 elements | 453.5 | 225.0 | 2.02× faster |
| signbit | 1,024 elements | 419.5 | 208.0 | 2.02× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,650.0 | 2,800.0 | 2.02× faster |
| integer mod | 3 elements, int64 | 284.0 | 140.6 | 2.02× faster |
| Output reuse: left shift | 8 × 3, int64 | 505.0 | 250.0 | 2.02× faster |
| equal | 3 elements | 280.2 | 138.7 | 2.02× faster |
| floor divide | 1,024 elements | 7,537.6 | 3,726.4 | 2.02× faster |
| integer subtract | 1,024 elements, int64 | 505.1 | 249.5 | 2.02× faster |
| 2D vector component-wise division | pre-existing rows | 281.0 | 138.5 | 2.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,600.0 | 5,700.0 | 2.04× faster |
| logical or | 3 elements | 284.4 | 139.7 | 2.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,350.0 | 4,100.0 | 2.04× faster |
| integer multiply | 3 elements, int64 | 269.3 | 132.2 | 2.04× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,610.0 | 1,770.0 | 2.04× faster |
| exp | 3 elements | 282.0 | 138.0 | 2.04× faster |
| greater equal | 3 elements | 285.5 | 139.7 | 2.04× faster |
| full | 1,024 elements | 746.5 | 365.0 | 2.05× faster |
| Array protocol: pickle | 3 int64 elements | 3,157.1 | 1,543.3 | 2.05× faster |
| nanmax | 1,024 elements, finite/NaN | 1,901.5 | 928.5 | 2.05× faster |
| Output reuse: copysign | 512 × 3, float64 | 985.0 | 480.0 | 2.05× faster |
| Arguments: bincount weights | 8 elements | 390.0 | 190.0 | 2.05× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,830.0 | 6,250.0 | 2.05× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 253.6 | 123.5 | 2.05× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,500.0 | 2.05× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,700.0 | 2.06× faster |
| logical and | 1,024 elements | 1,054.1 | 511.7 | 2.06× faster |
| integer power | 1,024 elements, int64 | 1,340.5 | 650.7 | 2.06× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,800.0 | 3,300.0 | 2.06× faster |
| Output reuse: sin | 8 × 3, float64 | 330.0 | 160.0 | 2.06× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 160.0 | 2.06× faster |
| log10 | 3 elements | 290.0 | 140.5 | 2.06× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 620.0 | 300.0 | 2.07× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,800.0 | 2,800.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| Output reuse: concatenate | 8 × 3, float64 | 580.0 | 280.0 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,350.0 | 2.07× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,385.0 | 1,630.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| Output reuse: positive | 8 × 3, float64 | 270.0 | 130.0 | 2.08× faster |
| Output reuse: isnan | 8 × 3, float64 | 270.0 | 130.0 | 2.08× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 515.3 | 248.1 | 2.08× faster |
| integer subtract | 3 elements, int64 | 274.5 | 132.0 | 2.08× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,200.0 | 4,900.0 | 2.08× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,200.0 | 4,900.0 | 2.08× faster |
| log | 3 elements | 280.0 | 134.5 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,200.0 | 2.08× faster |
| nanmin | 1,024 elements, finite/NaN | 1,943.0 | 929.5 | 2.09× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,100.0 | 2.09× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,520.0 | 2,640.0 | 2.09× faster |
| log2 | 3 elements | 284.5 | 136.0 | 2.09× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 3,100.0 | 2.10× faster |
| Array method: astype | 3 elements | 230.2 | 109.7 | 2.10× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,300.0 | 3,000.0 | 2.10× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| ceil | 3 elements | 245.5 | 116.8 | 2.10× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,300.0 | 4,900.0 | 2.10× faster |
| squeeze | 1 × 16 × 64 | 254.5 | 121.0 | 2.10× faster |
| floor | 3 elements | 245.7 | 116.7 | 2.11× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 519.5 | 246.4 | 2.11× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,700.0 | 4,600.0 | 2.11× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,700.0 | 4,600.0 | 2.11× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,800.0 | 2,750.0 | 2.11× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,060.0 | 1,450.0 | 2.11× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,700.0 | 2,700.0 | 2.11× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,700.0 | 2,700.0 | 2.11× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,350.0 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 950.0 | 450.0 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| signbit | 3 elements | 279.0 | 132.0 | 2.11× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,270.0 | 600.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,700.0 | 2.12× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,325.0 | 3,930.0 | 2.12× faster |
| integer operator.power | 1,024 elements, int64 | 1,349.7 | 635.5 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 800.0 | 2.12× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 850.0 | 400.0 | 2.12× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,500.0 | 4,000.0 | 2.12× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 850.0 | 400.0 | 2.12× faster |
| Array method: flatten | 1,024 elements | 385.1 | 181.2 | 2.13× faster |
| integer less | 3 elements, int64 | 295.1 | 138.8 | 2.13× faster |
| around.decimals | 3 elements | 1,579.0 | 739.0 | 2.14× faster |
| operator.xor | 1,024 elements | 520.1 | 243.3 | 2.14× faster |
| integer divmod | 3 elements, int64 | 637.2 | 297.5 | 2.14× faster |
| hypot | 3 elements | 270.6 | 126.2 | 2.14× faster |
| repeat | 1,024 elements | 1,763.5 | 822.0 | 2.15× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,300.0 | 4,800.0 | 2.15× faster |
| rint | 1,024 elements | 468.0 | 218.0 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,350.0 | 2.15× faster |
| atleast 2d | 3 elements | 409.5 | 190.5 | 2.15× faster |
| Output reuse: exp | 512 × 3, float64 | 3,250.0 | 1,510.0 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,300.0 | 2.15× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 840.0 | 390.0 | 2.15× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 840.0 | 390.0 | 2.15× faster |
| Output reuse: fabs | 8 × 3, float64 | 280.0 | 130.0 | 2.15× faster |
| Output reuse: fmax | 512 × 3, float64 | 840.0 | 390.0 | 2.15× faster |
| atleast 2d | 1,024 elements | 411.5 | 191.0 | 2.15× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 3,800.0 | 2.16× faster |
| integer operator.subtract | 1,024 elements, int64 | 527.5 | 244.1 | 2.16× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,550.0 | 1,180.0 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 650.0 | 300.0 | 2.17× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,200.0 | 2.17× faster |
| integer multiply | 1,024 elements, int64 | 797.6 | 368.0 | 2.17× faster |
| isnan | 3 elements | 287.5 | 132.5 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 4,600.0 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,000.0 | 4,600.0 | 2.17× faster |
| isinf | 3 elements | 280.5 | 129.0 | 2.17× faster |
| logical and | 3 elements | 279.5 | 128.5 | 2.18× faster |
| Output reuse: fmin | 512 × 3, float64 | 850.0 | 390.0 | 2.18× faster |
| tan | 1,024 elements | 3,745.2 | 1,717.5 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,650.0 | 2.18× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,100.0 | 2.18× faster |
| where(condition): 1d | 512 elements | 1,180.0 | 540.0 | 2.19× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| Output reuse: power | 8 × 3, float64 | 570.0 | 260.0 | 2.19× faster |
| less | 1,024 elements | 615.8 | 280.8 | 2.19× faster |
| expm1 | 1,024 elements | 3,008.5 | 1,371.5 | 2.19× faster |
| greater | 1,024 elements | 622.2 | 283.6 | 2.19× faster |
| less equal | 1,024 elements | 617.8 | 281.4 | 2.20× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,565.0 | 5,720.0 | 2.20× faster |
| isfinite | 3 elements | 289.0 | 131.5 | 2.20× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,000.0 | 455.0 | 2.20× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| round.decimals | 3 elements | 1,590.0 | 722.5 | 2.20× faster |
| exp | 1,024 elements | 2,312.0 | 1,050.0 | 2.20× faster |
| equal | 1,024 elements | 619.7 | 281.2 | 2.20× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| operator.floordiv | 3 elements | 287.0 | 129.6 | 2.21× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,000.0 | 450.0 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| greater equal | 1,024 elements | 623.6 | 280.4 | 2.22× faster |
| shape | 3 elements | 173.5 | 78.0 | 2.22× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,070.0 | 930.0 | 2.23× faster |
| normalize | 1,024 elements | 2,013.6 | 903.0 | 2.23× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| linspace: dtype=float64 | 512 samples | 3,510.0 | 1,570.0 | 2.24× faster |
| shape | 1,024 elements | 174.5 | 78.0 | 2.24× faster |
| Array method: max | 1,024 elements | 537.8 | 240.3 | 2.24× faster |
| integer operator.less equal | 3 elements, int64 | 292.4 | 130.2 | 2.25× faster |
| Array method: min | 1,024 elements | 542.9 | 241.3 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| result type | 3 elements | 151.9 | 67.4 | 2.25× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 292.0 | 129.5 | 2.25× faster |
| result type | 1,024 elements | 151.9 | 67.3 | 2.26× faster |
| Output reuse: subtract | 512 × 3, float64 | 655.0 | 290.0 | 2.26× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,220.0 | 2,310.0 | 2.26× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 750.0 | 2.27× faster |
| copy | 1,024 elements | 544.5 | 239.5 | 2.27× faster |
| Output reuse: add | 512 × 3, float64 | 660.0 | 290.0 | 2.28× faster |
| Output reuse: multiply | 512 × 3, float64 | 660.0 | 290.0 | 2.28× faster |
| arccos | 3 elements | 250.4 | 109.9 | 2.28× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 935.0 | 410.0 | 2.28× faster |
| arctan | 1,024 elements | 3,612.5 | 1,583.0 | 2.28× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 800.0 | 350.0 | 2.29× faster |
| Output reuse: hypot | 8 × 3, float64 | 480.0 | 210.0 | 2.29× faster |
| integer operator.multiply | 1,024 elements, int64 | 828.4 | 362.0 | 2.29× faster |
| Output reuse: cos | 512 × 3, float64 | 4,190.0 | 1,830.0 | 2.29× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,750.0 | 1,200.0 | 2.29× faster |
| Arguments: astype dtype | 8 × 3, float64 | 275.0 | 120.0 | 2.29× faster |
| operator.right shift | 3 elements | 281.3 | 122.7 | 2.29× faster |
| operator.left shift | 3 elements | 284.1 | 123.9 | 2.29× faster |
| tan | 3 elements | 249.8 | 108.9 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,700.0 | 2.29× faster |
| operator.xor | 3 elements | 282.7 | 123.2 | 2.29× faster |
| integer operator.less | 3 elements, int64 | 284.6 | 123.8 | 2.30× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,150.0 | 500.0 | 2.30× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,000.0 | 2.30× faster |
| sin | 3 elements | 252.0 | 109.5 | 2.30× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,440.0 | 1,060.0 | 2.30× faster |
| full like | 1,024 elements | 930.5 | 404.0 | 2.30× faster |
| linalg.norm | 1,024 elements | 1,271.8 | 552.0 | 2.30× faster |
| Output reuse: add | 8 × 3, float64 | 415.0 | 180.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| integer operator.bitwise and | 3 elements, int64 | 284.9 | 123.3 | 2.31× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,600.0 | 2.31× faster |
| integer operator.power | 3 elements, int64 | 284.1 | 122.6 | 2.32× faster |
| integer operator.not equal | 3 elements, int64 | 288.4 | 124.3 | 2.32× faster |
| integer operator.greater | 3 elements, int64 | 289.0 | 124.5 | 2.32× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,250.0 | 1,400.0 | 2.32× faster |
| maximum | 3 elements | 273.5 | 117.8 | 2.32× faster |
| integer operator.bitwise or | 3 elements, int64 | 288.9 | 124.1 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,200.0 | 4,800.0 | 2.33× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 700.0 | 300.0 | 2.33× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 2,100.0 | 2.33× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 2,100.0 | 2.33× faster |
| Output reuse: multiply | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| cos | 1,024 elements | 2,867.9 | 1,229.0 | 2.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 299.9 | 2.33× faster |
| cos | 3 elements | 247.3 | 105.9 | 2.34× faster |
| integer operator.greater equal | 3 elements, int64 | 289.3 | 123.8 | 2.34× faster |
| minimum | 3 elements | 274.1 | 117.1 | 2.34× faster |
| unravel index | 1,024 elements | 1,968.0 | 840.0 | 2.34× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,600.0 | 4,950.0 | 2.34× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,800.1 | 2,900.0 | 2.34× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 5,150.0 | 2.35× faster |
| invert | 3 elements | 244.3 | 103.8 | 2.35× faster |
| integer negative | 3 elements, int64 | 247.6 | 105.2 | 2.35× faster |
| arange | 3 elements | 313.1 | 133.0 | 2.35× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 590.0 | 250.0 | 2.36× faster |
| ones like | 1,024 elements | 1,051.5 | 445.5 | 2.36× faster |
| Arguments: tobytes order | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| copy | 3 elements | 351.0 | 148.5 | 2.36× faster |
| bitwise not | 3 elements | 245.2 | 103.7 | 2.36× faster |
| logical not | 3 elements | 245.9 | 103.9 | 2.37× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,500.0 | 1,900.0 | 2.37× faster |
| Arguments: interp period | 512 elements | 11,155.0 | 4,700.0 | 2.37× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 950.0 | 400.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 950.0 | 400.0 | 2.38× faster |
| bitwise invert | 3 elements | 245.8 | 103.4 | 2.38× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,540.0 | 5,270.0 | 2.38× faster |
| sign | 3 elements | 249.4 | 104.8 | 2.38× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 5,200.0 | 2.38× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,300.0 | 1,800.0 | 2.39× faster |
| transpose | 1 × 3 | 285.5 | 119.5 | 2.39× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,350.0 | 1,400.0 | 2.39× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 750.0 | 2.40× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,080.0 | 450.0 | 2.40× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,060.0 | 440.0 | 2.41× faster |
| integer operator.add | 3 elements, int64 | 289.3 | 120.0 | 2.41× faster |
| Output reuse: divide | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| transpose | 16 × 64 | 289.5 | 120.0 | 2.41× faster |
| integer operator.equal | 3 elements, int64 | 298.4 | 123.6 | 2.41× faster |
| positive | 3 elements | 245.8 | 101.8 | 2.41× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,250.0 | 6,300.0 | 2.42× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,090.0 | 450.0 | 2.42× faster |
| Output reuse: round | 8 × 3, float64 | 655.0 | 270.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| unravel index | 3 elements | 522.5 | 215.0 | 2.43× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,800.0 | 6,500.0 | 2.43× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,800.0 | 6,500.0 | 2.43× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,800.0 | 6,500.0 | 2.43× faster |
| integer positive | 3 elements, int64 | 249.9 | 102.8 | 2.43× faster |
| arccos | 1,024 elements | 4,295.6 | 1,766.3 | 2.43× faster |
| integer absolute | 3 elements, int64 | 249.1 | 102.2 | 2.44× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,400.0 | 6,300.0 | 2.44× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,100.0 | 450.0 | 2.44× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,900.0 | 6,500.0 | 2.45× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,300.0 | 3,800.0 | 2.45× faster |
| integer operator.remainder | 3 elements, int64 | 304.5 | 124.1 | 2.45× faster |
| arcsin | 1,024 elements | 4,246.0 | 1,730.0 | 2.45× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| Output reuse: sum | 512 × 3, float64 | 4,100.0 | 1,670.0 | 2.46× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 3,700.0 | 2.46× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,500.0 | 6,300.0 | 2.46× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,500.0 | 6,300.0 | 2.46× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,200.0 | 2,520.0 | 2.46× faster |
| Arguments: index range | 512 × 3, float64 | 17,200.0 | 6,990.0 | 2.46× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| linspace: retstep=True | 512 samples | 3,250.0 | 1,320.0 | 2.46× faster |
| Array method: all | 1,024 elements | 1,185.7 | 481.3 | 2.46× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Output reuse: subtract | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| integer maximum | 3 elements, int64 | 265.2 | 107.3 | 2.47× faster |
| integer abs | 3 elements, int64 | 253.7 | 101.9 | 2.49× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,750.0 | 1,500.0 | 2.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,250.0 | 900.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,250.0 | 1,300.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| indices | 32 × 32 | 2,497.0 | 998.0 | 2.50× faster |
| integer operator.subtract | 3 elements, int64 | 291.0 | 116.2 | 2.50× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,430.0 | 570.0 | 2.51× faster |
| count nonzero | 3 elements | 233.5 | 93.0 | 2.51× faster |
| mod | 1,024 elements | 7,542.5 | 3,001.0 | 2.51× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 680.0 | 270.0 | 2.52× faster |
| Output reuse: remainder | 8 × 3, float64 | 630.0 | 250.0 | 2.52× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,150.0 | 6,400.0 | 2.52× faster |
| integer minimum | 3 elements, int64 | 272.0 | 107.7 | 2.53× faster |
| column stack | 1,024 elements | 2,300.0 | 910.5 | 2.53× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,700.0 | 6,200.0 | 2.53× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| 3D vector absolute value | pre-existing rows | 247.4 | 97.6 | 2.53× faster |
| sqrt | 3 elements | 239.0 | 94.2 | 2.54× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,360.0 | 930.0 | 2.54× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| remainder | 1,024 elements | 7,574.1 | 2,982.6 | 2.54× faster |
| absolute | 3 elements | 248.7 | 97.8 | 2.54× faster |
| integer operator.multiply | 3 elements, int64 | 298.8 | 117.4 | 2.55× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 16,050.0 | 6,300.0 | 2.55× faster |
| abs | 3 elements | 249.2 | 97.7 | 2.55× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 16,100.0 | 6,300.0 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,100.0 | 6,300.0 | 2.56× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,250.0 | 2.56× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,650.0 | 6,100.0 | 2.57× faster |
| take | 1,024 elements | 2,473.5 | 964.0 | 2.57× faster |
| 2D vector absolute value | pre-existing rows | 248.3 | 96.7 | 2.57× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,800.0 | 6,150.0 | 2.57× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 350.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 350.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 350.0 | 2.57× faster |
| integer positive | 1,024 elements, int64 | 482.7 | 187.4 | 2.58× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,750.0 | 6,100.0 | 2.58× faster |
| where | 1,024 elements | 1,148.4 | 443.1 | 2.59× faster |
| linspace: dtype=bool | 512 samples | 4,010.0 | 1,545.0 | 2.60× faster |
| frombuffer.offset | 3 elements | 342.0 | 131.5 | 2.60× faster |
| frombuffer.offset | 1,024 elements | 342.5 | 131.5 | 2.60× faster |
| negative | 3 elements | 248.7 | 95.4 | 2.61× faster |
| nonzero | 3 elements | 411.0 | 157.5 | 2.61× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,620.0 | 2,920.0 | 2.61× faster |
| bool | scalar 1,024 | 201.0 | 77.0 | 2.61× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 650.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 650.0 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,400.0 | 1,300.0 | 2.62× faster |
| isclose | 1,024 elements | 11,269.5 | 4,305.5 | 2.62× faster |
| Output reuse: sin | 512 × 3, float64 | 4,560.0 | 1,740.0 | 2.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,050.0 | 400.0 | 2.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,050.0 | 400.0 | 2.62× faster |
| Output reuse: fmin | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| bool | scalar 3 | 202.5 | 77.0 | 2.63× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,000.0 | 380.0 | 2.63× faster |
| Array protocol: iter | 1,024 int64 elements | 19,508.0 | 7,364.0 | 2.65× faster |
| integer operator.positive | 1,024 elements, int64 | 472.8 | 178.2 | 2.65× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,900.0 | 2,600.0 | 2.65× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 5,650.0 | 2.65× faster |
| Output reuse: minimum | 8 × 3, float64 | 425.0 | 160.0 | 2.66× faster |
| Array method: min | 3 elements | 423.2 | 159.1 | 2.66× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,350.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,000.0 | 750.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 900.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,650.0 | 990.0 | 2.68× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,250.0 | 4,200.0 | 2.68× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,927.0 | 7,429.6 | 2.68× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,170.0 | 2,670.0 | 2.69× faster |
| Output reuse: fmax | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,300.0 | 2.69× faster |
| logical or | 1,024 elements | 1,056.9 | 392.3 | 2.69× faster |
| Arguments: tobytes order | 512 × 3, float64 | 970.0 | 360.0 | 2.69× faster |
| linspace: dtype=int64 | 512 samples | 4,340.0 | 1,610.0 | 2.70× faster |
| logical xor | 1,024 elements | 955.1 | 354.0 | 2.70× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,850.0 | 5,500.0 | 2.70× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,550.0 | 2.71× faster |
| sinh | 1,024 elements | 4,951.5 | 1,824.5 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,550.0 | 1,300.0 | 2.73× faster |
| fliplr | 3 elements | 283.0 | 103.5 | 2.73× faster |
| fliplr | 1,024 elements | 283.0 | 103.5 | 2.73× faster |
| integer operator.negative | 3 elements, int64 | 262.8 | 95.8 | 2.74× faster |
| 2D vector unary plus | pre-existing rows | 259.1 | 94.4 | 2.74× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| integer operator.invert | 3 elements, int64 | 260.7 | 94.7 | 2.75× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,930.0 | 700.0 | 2.76× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,500.0 | 2.76× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,500.0 | 4,525.0 | 2.76× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,050.0 | 4,000.0 | 2.76× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 3D vector unary plus | pre-existing rows | 260.3 | 93.9 | 2.77× faster |
| integer operator.positive | 3 elements, int64 | 261.7 | 94.4 | 2.77× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,450.0 | 2.78× faster |
| reshape | 1,024 elements | 470.5 | 169.5 | 2.78× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,380.0 | 4,090.0 | 2.78× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,300.0 | 2.78× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,300.0 | 2.78× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 750.0 | 2.80× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,000.0 | 2,500.0 | 2.80× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 3,250.0 | 2.80× faster |
| Output reuse: copysign | 8 × 3, float64 | 420.0 | 150.0 | 2.80× faster |
| integer operator.absolute | 3 elements, int64 | 262.2 | 93.6 | 2.80× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,250.0 | 3,300.0 | 2.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,450.0 | 2,300.0 | 2.80× faster |
| Array method: max | 3 elements | 426.4 | 152.0 | 2.81× faster |
| where(condition): 2d | 512 × 2 | 4,265.0 | 1,520.0 | 2.81× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,250.0 | 800.0 | 2.81× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,800.0 | 2.82× faster |
| Arguments: take clip | 512 × 3, float64 | 3,750.0 | 1,330.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,300.0 | 2.83× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,300.0 | 5,050.0 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 850.0 | 300.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 850.0 | 300.0 | 2.83× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,250.0 | 2.84× faster |
| integer true divide | 1,024 elements, int64 | 1,794.0 | 629.5 | 2.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,850.0 | 1,700.0 | 2.85× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| matmul | 1,024 elements | 931.1 | 325.7 | 2.86× faster |
| diag | 32 elements | 1,006.5 | 351.5 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,300.0 | 2,200.0 | 2.86× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,300.0 | 1,500.0 | 2.87× faster |
| Output reuse: maximum | 8 × 3, float64 | 430.0 | 150.0 | 2.87× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,100.0 | 2.87× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 4,900.0 | 2.88× faster |
| integer divide | 1,024 elements, int64 | 1,811.7 | 629.0 | 2.88× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,655.0 | 4,725.0 | 2.89× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 3,700.0 | 2.89× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 259.5 | 89.5 | 2.90× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,520.0 | 1,550.0 | 2.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,200.0 | 2.92× faster |
| Array method: sum | 1,024 elements | 631.8 | 216.6 | 2.92× faster |
| log2 | 1,024 elements | 3,145.5 | 1,078.0 | 2.92× faster |
| Output reuse: var | 512 × 3, float64 | 13,555.0 | 4,640.0 | 2.92× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,300.0 | 2.92× faster |
| squared distance | 1,024 elements | 1,412.3 | 482.8 | 2.93× faster |
| Output reuse: log | 512 × 3, float64 | 4,535.0 | 1,550.0 | 2.93× faster |
| log | 1,024 elements | 3,150.0 | 1,076.0 | 2.93× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| Output reuse: vecdot | 8 × 3, float64 | 820.0 | 280.0 | 2.93× faster |
| Arguments: index range | 8 × 3, float64 | 1,290.0 | 440.0 | 2.93× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,609.5 | 3,943.0 | 2.94× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 590.0 | 200.0 | 2.95× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 553.6 | 187.6 | 2.95× faster |
| Array method: prod | 3 elements | 479.5 | 162.0 | 2.96× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,400.0 | 2,500.0 | 2.96× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,400.0 | 2,500.0 | 2.96× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,812.3 | 611.2 | 2.97× faster |
| array equiv | 3 elements | 1,153.5 | 389.0 | 2.97× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,090.0 | 2,390.0 | 2.97× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,000.0 | 2.97× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,040.0 | 350.0 | 2.97× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 557.5 | 187.6 | 2.97× faster |
| allclose | 1,024 elements | 12,540.5 | 4,219.0 | 2.97× faster |
| array equiv | 1,024 elements | 1,575.0 | 529.5 | 2.97× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,950.0 | 2,000.0 | 2.97× faster |
| log1p | 1,024 elements | 4,875.0 | 1,636.5 | 2.98× faster |
| array equal | 3 elements | 957.5 | 321.0 | 2.98× faster |
| empty like | 1,024 elements | 350.5 | 117.5 | 2.98× faster |
| 2D vector addition | indexed row, tuple as right operand | 558.7 | 187.0 | 2.99× faster |
| 3D vector negation | pre-existing rows | 264.0 | 88.2 | 2.99× faster |
| array equal | 1,024 elements | 1,389.0 | 464.0 | 2.99× faster |
| variable-count repeat | 8 elements, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 200.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 370.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| in-place power | 3 elements | 300.0 | 100.0 | 3.00× faster |
| in-place bitwise and | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place right shift | 3 elements | 600.0 | 200.0 | 3.00× faster |
| Output reuse: equal | 8 × 3, float64 | 420.0 | 140.0 | 3.00× faster |
| divmod | 3 elements | 639.2 | 213.0 | 3.00× faster |
| outer | 1,024 elements | 7,389.0 | 2,457.0 | 3.01× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 558.7 | 185.6 | 3.01× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,040.0 | 1,340.0 | 3.01× faster |
| linspace: endpoint=False | 512 samples | 3,050.0 | 1,010.0 | 3.02× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,950.0 | 2,300.0 | 3.02× faster |
| 2D vector negation | pre-existing rows | 264.2 | 87.3 | 3.03× faster |
| arctan2 | 1,024 elements | 8,692.2 | 2,870.9 | 3.03× faster |
| 2D vector addition | indexed row, tuple as left operand | 558.8 | 184.5 | 3.03× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 561.4 | 185.3 | 3.03× faster |
| Arguments: index tuple | 8 × 3, float64 | 970.0 | 320.0 | 3.03× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,560.0 | 4,470.0 | 3.03× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 569.0 | 187.5 | 3.03× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,670.0 | 4,490.0 | 3.04× faster |
| Arguments: var correction | 512 × 3, float64 | 13,670.0 | 4,490.0 | 3.04× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 579.0 | 189.9 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 2,000.0 | 3.05× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,090.0 | 1,340.0 | 3.05× faster |
| clip | 1,024 elements | 1,981.7 | 648.8 | 3.05× faster |
| Array method: any | 3 elements | 772.5 | 252.5 | 3.06× faster |
| int64 | scalar 3 | 229.5 | 75.0 | 3.06× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,350.0 | 2,400.0 | 3.06× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 980.0 | 320.0 | 3.06× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,360.0 | 770.0 | 3.06× faster |
| Output reuse: not equal | 8 × 3, float64 | 430.0 | 140.0 | 3.07× faster |
| Output reuse: less | 8 × 3, float64 | 430.0 | 140.0 | 3.07× faster |
| Output reuse: less equal | 8 × 3, float64 | 430.0 | 140.0 | 3.07× faster |
| Output reuse: greater | 8 × 3, float64 | 430.0 | 140.0 | 3.07× faster |
| Output reuse: greater equal | 8 × 3, float64 | 430.0 | 140.0 | 3.07× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,420.0 | 785.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,700.0 | 1,200.0 | 3.08× faster |
| diag | 3 elements | 781.0 | 253.0 | 3.09× faster |
| intp | scalar 1,024 | 230.0 | 74.5 | 3.09× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| int64 | scalar 1,024 | 230.5 | 74.5 | 3.09× faster |
| Output reuse: clip | 8 × 3, float64 | 1,300.0 | 420.0 | 3.10× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 582.6 | 188.0 | 3.10× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 551.6 | 177.2 | 3.11× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 588.6 | 188.9 | 3.12× faster |
| intp | scalar 3 | 234.0 | 75.0 | 3.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,500.0 | 800.0 | 3.12× faster |
| Arguments: index tuple | 512 × 3, float64 | 970.0 | 310.0 | 3.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,500.0 | 3.13× faster |
| 3D vector addition | indexed row, tuple as right operand | 589.2 | 187.9 | 3.14× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 440.0 | 140.0 | 3.14× faster |
| Output reuse: std | 512 × 3, float64 | 14,080.0 | 4,480.0 | 3.14× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,700.0 | 540.0 | 3.15× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 820.0 | 260.0 | 3.15× faster |
| sort | 3 elements, non-monotonic | 618.5 | 196.0 | 3.16× faster |
| random.rand | 1,024 elements | 3,879.0 | 1,228.5 | 3.16× faster |
| diff | 1,024 elements | 1,631.0 | 516.5 | 3.16× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 567.5 | 179.7 | 3.16× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,950.0 | 2,200.0 | 3.16× faster |
| matmul | 3 elements | 498.5 | 157.7 | 3.16× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 950.0 | 300.0 | 3.17× faster |
| 3D vector addition | indexed row, tuple as left operand | 591.9 | 186.3 | 3.18× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,385.0 | 750.0 | 3.18× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,200.0 | 3.18× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,725.0 | 1,485.0 | 3.18× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,785.0 | 560.0 | 3.19× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 573.9 | 179.7 | 3.19× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 580.9 | 181.8 | 3.20× faster |
| reshape | 3 elements | 492.5 | 154.0 | 3.20× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 800.0 | 250.0 | 3.20× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,000.0 | 3.20× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,940.0 | 605.0 | 3.21× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,550.0 | 1,100.0 | 3.23× faster |
| Array method: astype | 1,024 elements | 688.2 | 212.9 | 3.23× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,960.0 | 605.0 | 3.24× faster |
| Output reuse: positive | 512 × 3, float64 | 810.0 | 250.0 | 3.24× faster |
| eye | 32 × 32 | 1,121.5 | 345.5 | 3.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 650.0 | 200.0 | 3.25× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,000.0 | 2,150.0 | 3.26× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,600.0 | 490.0 | 3.27× faster |
| isneginf | 1,024 elements | 1,350.5 | 413.0 | 3.27× faster |
| operator.matmul | 1,024 elements | 948.5 | 290.0 | 3.27× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,100.0 | 3.27× faster |
| Arguments: reshape copy | 8 × 3, float64 | 720.0 | 220.0 | 3.27× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 6,200.0 | 3.27× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,180.0 | 4,320.0 | 3.28× faster |
| linalg.det | 32 × 32 | 6,413.5 | 1,952.1 | 3.29× faster |
| vstack | 3 elements | 1,408.0 | 427.5 | 3.29× faster |
| column stack | 3 elements | 1,399.0 | 424.5 | 3.30× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,620.0 | 490.0 | 3.31× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,470.0 | 1,350.0 | 3.31× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 472.0 | 142.5 | 3.31× faster |
| Arguments: std correction | 512 × 3, float64 | 14,350.0 | 4,330.0 | 3.31× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,340.0 | 4,320.0 | 3.32× faster |
| Array protocol: iter | 3 int64 elements | 398.4 | 119.9 | 3.32× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 6,000.0 | 3.33× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,480.0 | 740.0 | 3.35× faster |
| determinant | 32 × 32 | 6,474.7 | 1,928.1 | 3.36× faster |
| diff | 3 elements | 1,329.5 | 395.0 | 3.37× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| eye | 2 × 2 | 836.5 | 246.5 | 3.39× faster |
| cumprod | 1,024 elements | 4,321.3 | 1,273.2 | 3.39× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,700.0 | 500.0 | 3.40× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| Arguments: searchsorted right | 8 elements | 680.0 | 200.0 | 3.40× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,940.0 | 570.0 | 3.40× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,770.0 | 520.0 | 3.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| random.rand | 3 elements | 438.5 | 128.0 | 3.43× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,250.0 | 2,700.0 | 3.43× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 490.0 | 3.43× faster |
| count nonzero | 1,024 elements | 590.5 | 172.0 | 3.43× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 466.8 | 135.9 | 3.43× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,300.0 | 2,700.0 | 3.44× faster |
| random.uniform | 1,024 elements | 4,728.0 | 1,370.5 | 3.45× faster |
| 2D vector subtraction | existing row, tuple as left operand | 471.3 | 136.3 | 3.46× faster |
| 2D vector subtraction | existing row, tuple as right operand | 475.2 | 137.4 | 3.46× faster |
| trace | 32 × 32 | 795.0 | 229.0 | 3.47× faster |
| 2D vector addition | existing row, tuple as right operand | 470.7 | 135.3 | 3.48× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,780.0 | 510.0 | 3.49× faster |
| 2D vector addition | existing row, tuple as left operand | 472.4 | 135.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 399.9 | 3.50× faster |
| Arguments: unique equal nan | 512 elements | 8,025.0 | 2,285.0 | 3.51× faster |
| 3D vector subtraction | existing row, tuple as right operand | 489.3 | 139.2 | 3.52× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,010.0 | 1,140.0 | 3.52× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,270.0 | 1,210.0 | 3.53× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 850.0 | 3.53× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,000.0 | 1,700.0 | 3.53× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,000.0 | 1,700.0 | 3.53× faster |
| stack | 1,024 elements | 1,854.4 | 525.0 | 3.53× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,650.0 | 750.0 | 3.53× faster |
| Output reuse: mean | 512 × 3, float64 | 5,410.0 | 1,530.0 | 3.54× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,345.0 | 380.0 | 3.54× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,800.0 | 3,050.0 | 3.54× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 3D vector subtraction | existing row, tuple as left operand | 489.3 | 138.0 | 3.55× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 450.0 | 3.56× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 450.0 | 3.56× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 450.0 | 3.56× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| sin | 1,024 elements | 4,136.6 | 1,161.7 | 3.56× faster |
| dot | 1,024 elements | 857.5 | 240.7 | 3.56× faster |
| Output reuse: stack | 8 × 3, float64 | 1,640.0 | 460.0 | 3.57× faster |
| 3D vector addition | existing row, tuple as right operand | 487.5 | 136.7 | 3.57× faster |
| inner | 1,024 elements | 991.5 | 278.0 | 3.57× faster |
| meshgrid | two 32-element vectors | 7,181.5 | 2,010.5 | 3.57× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 468.7 | 131.2 | 3.57× faster |
| trace | 1 × 3 | 772.0 | 216.0 | 3.57× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 459.5 | 128.0 | 3.59× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,180.0 | 2,000.0 | 3.59× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 2,700.0 | 3.59× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 494.9 | 137.6 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 900.0 | 250.0 | 3.60× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 497.2 | 138.1 | 3.60× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,850.0 | 3,000.0 | 3.62× faster |
| broadcast arrays | 3 elements | 852.0 | 235.5 | 3.62× faster |
| 3D vector addition | existing row, tuple as left operand | 494.2 | 136.6 | 3.62× faster |
| rollaxis | 16 × 64 | 532.5 | 147.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,450.0 | 400.0 | 3.62× faster |
| distance | 1,024 elements | 1,864.1 | 514.1 | 3.63× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,000.0 | 1,100.0 | 3.64× faster |
| moveaxis | 1 × 3 | 1,725.5 | 474.5 | 3.64× faster |
| Output reuse: prod | 512 × 3, float64 | 3,915.0 | 1,070.0 | 3.66× faster |
| broadcast arrays | 1,024 elements | 860.0 | 235.0 | 3.66× faster |
| positive | 1,024 elements | 678.3 | 185.2 | 3.66× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 2,700.0 | 3.67× faster |
| rollaxis | 1 × 3 | 540.0 | 147.0 | 3.67× faster |
| integer divide | 3 elements, int64 | 593.2 | 161.3 | 3.68× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,830.0 | 2,670.0 | 3.68× faster |
| take | 3 elements | 644.5 | 175.0 | 3.68× faster |
| arcsinh | 1,024 elements | 6,736.5 | 1,824.0 | 3.69× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 468.4 | 126.8 | 3.69× faster |
| Arguments: astype dtype | 512 × 3, float64 | 925.0 | 250.0 | 3.70× faster |
| moveaxis | 16 × 64 | 1,761.5 | 475.5 | 3.70× faster |
| integer true divide | 3 elements, int64 | 592.1 | 159.8 | 3.71× faster |
| all | 1,024 elements | 1,614.9 | 435.7 | 3.71× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 494.0 | 133.1 | 3.71× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 479.5 | 128.9 | 3.72× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,100.0 | 1,100.0 | 3.73× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,790.0 | 1,280.0 | 3.74× faster |
| Output reuse: argmin | 8 × 3, float64 | 655.0 | 175.0 | 3.74× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 750.0 | 200.0 | 3.75× faster |
| integer operator.matmul | 3 elements, int64 | 507.2 | 135.1 | 3.75× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 850.0 | 3.76× faster |
| identity | 32 × 32 | 1,408.0 | 373.5 | 3.77× faster |
| Output reuse: take | 512 × 3, float64 | 3,510.0 | 930.0 | 3.77× faster |
| cross | 1,024 × 3 | 16,884.5 | 4,461.9 | 3.78× faster |
| ravel multi index | 3 elements | 671.0 | 177.0 | 3.79× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,670.0 | 440.0 | 3.80× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,600.0 | 420.0 | 3.81× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,615.0 | 1,470.0 | 3.82× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,155.0 | 300.0 | 3.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 700.0 | 3.86× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,890.0 | 490.0 | 3.86× faster |
| flatnonzero | 3 elements | 811.5 | 210.0 | 3.86× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,160.0 | 300.0 | 3.87× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| Output reuse: argmax | 8 × 3, float64 | 660.0 | 170.0 | 3.88× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,750.0 | 1,220.0 | 3.89× faster |
| squared length | 1,024 elements | 898.7 | 230.0 | 3.91× faster |
| argmax | 1,024 elements | 1,224.5 | 313.0 | 3.91× faster |
| vecdot | 3 elements | 488.0 | 124.0 | 3.94× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,700.0 | 430.0 | 3.95× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,350.0 | 340.0 | 3.97× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,670.0 | 1,670.0 | 3.99× faster |
| degrees | 1,024 elements | 1,241.1 | 310.5 | 4.00× faster |
| rad2deg | 1,024 elements | 1,240.9 | 310.3 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 350.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| in-place bitwise and | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place bitwise or | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place bitwise xor | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| Array protocol: repr | 1,024 int64 elements | 16,088.0 | 4,006.2 | 4.02× faster |
| where | 3 elements | 518.7 | 127.5 | 4.07× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 590.0 | 145.0 | 4.07× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,415.0 | 1,330.0 | 4.07× faster |
| unique: return index | 512 elements | 13,380.0 | 3,275.0 | 4.09× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 820.0 | 200.0 | 4.10× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,215.0 | 540.0 | 4.10× faster |
| isposinf | 1,024 elements | 1,694.0 | 412.5 | 4.11× faster |
| sin out | 512 elements | 2,760.0 | 670.0 | 4.12× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| identity | 2 × 2 | 1,115.0 | 269.5 | 4.14× faster |
| stack | 3 elements | 1,391.0 | 336.1 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 870.0 | 210.0 | 4.14× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,660.0 | 400.0 | 4.15× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,910.0 | 460.0 | 4.15× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,700.0 | 650.0 | 4.15× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,130.0 | 750.0 | 4.17× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,300.0 | 550.0 | 4.18× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,840.0 | 440.0 | 4.18× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,520.0 | 1,320.0 | 4.18× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,305.0 | 550.0 | 4.19× faster |
| broadcast shapes | 1,024 elements | 857.5 | 204.0 | 4.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| broadcast shapes | 3 elements | 858.5 | 203.0 | 4.23× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,750.0 | 3,250.0 | 4.23× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,440.0 | 340.0 | 4.24× faster |
| Arguments: full like shape | 8 × 3, float64 | 890.0 | 210.0 | 4.24× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| cumsum | 1,024 elements | 4,296.5 | 1,006.5 | 4.27× faster |
| searchsorted | 3 elements | 628.0 | 147.0 | 4.27× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,150.0 | 500.0 | 4.30× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 600.0 | 4.33× faster |
| Arguments: ones like shape | 8 × 3, float64 | 910.0 | 210.0 | 4.33× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,050.0 | 700.0 | 4.36× faster |
| around | 1,024 elements | 915.0 | 210.0 | 4.36× faster |
| ptp | 1,024 elements | 1,708.0 | 391.0 | 4.37× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,230.0 | 510.0 | 4.37× faster |
| operator.matmul | 3 elements | 518.5 | 118.5 | 4.38× faster |
| full like | 3 elements | 709.0 | 162.0 | 4.38× faster |
| log10 | 1,024 elements | 4,734.0 | 1,081.5 | 4.38× faster |
| interp.unordered | 3 elements | 710.5 | 162.0 | 4.39× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,600.0 | 3,100.0 | 4.39× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,190.0 | 270.0 | 4.41× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,860.0 | 1,550.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,550.0 | 350.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,905.0 | 430.0 | 4.43× faster |
| ix  | 1,024 elements | 1,514.8 | 340.1 | 4.45× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,170.0 | 6,960.0 | 4.48× faster |
| integer operator.true divide | 3 elements, int64 | 632.5 | 140.8 | 4.49× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 500.0 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,800.0 | 400.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 900.0 | 200.0 | 4.50× faster |
| hstack | 1,024 elements | 1,473.4 | 327.0 | 4.51× faster |
| repeat | 3 elements | 629.0 | 139.5 | 4.51× faster |
| Array method: mean | 1,024 elements | 1,637.5 | 360.5 | 4.54× faster |
| interp | 3 elements | 690.5 | 151.5 | 4.56× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 700.0 | 4.57× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,570.0 | 6,890.0 | 4.58× faster |
| full | 3 elements | 566.5 | 123.5 | 4.59× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,490.0 | 760.0 | 4.59× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 500.0 | 4.60× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,310.0 | 500.0 | 4.62× faster |
| Array method: sum | 3 elements | 415.9 | 89.9 | 4.63× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,520.0 | 760.0 | 4.63× faster |
| Array method: all | 3 elements | 701.1 | 151.1 | 4.64× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,875.0 | 5,990.0 | 4.65× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,570.0 | 550.0 | 4.67× faster |
| expand dims | 1,024 elements | 1,070.5 | 229.0 | 4.67× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,590.0 | 340.0 | 4.68× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,580.0 | 550.0 | 4.69× faster |
| broadcast to | 3 elements | 1,556.5 | 331.5 | 4.70× faster |
| expand dims | 3 elements | 1,074.5 | 228.0 | 4.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| interp.unordered | 1,024 elements | 50,443.5 | 10,690.5 | 4.72× faster |
| broadcast to | 1,024 elements | 1,584.0 | 333.5 | 4.75× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| nansum | 1,024 elements, finite/NaN | 4,557.5 | 958.5 | 4.75× faster |
| ix  | 3 elements | 1,544.0 | 324.7 | 4.76× faster |
| ravel multi index | 1,024 elements | 3,730.5 | 776.5 | 4.80× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,590.0 | 5,940.0 | 4.81× faster |
| round | 1,024 elements | 883.9 | 183.3 | 4.82× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,600.0 | 330.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 350.0 | 4.86× faster |
| Output reuse: nanmax | 512 × 3, float64 | 10,010.0 | 2,060.0 | 4.86× faster |
| vstack | 1,024 elements | 3,457.5 | 706.5 | 4.89× faster |
| argmax | 3 elements | 693.0 | 141.0 | 4.91× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,360.0 | 480.0 | 4.92× faster |
| Output reuse: nanmin | 512 × 3, float64 | 10,030.0 | 2,040.0 | 4.92× faster |
| fabs | 1,024 elements | 1,572.0 | 319.5 | 4.92× faster |
| Array protocol: contains | 1,024 int64 elements | 1,279.0 | 259.9 | 4.92× faster |
| 2D vector cross product | pre-existing rows | 346.6 | 70.2 | 4.94× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,560.0 | 315.0 | 4.95× faster |
| argmin | 3 elements | 698.5 | 141.0 | 4.95× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,800.0 | 4.96× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 14,000.0 | 2,800.0 | 5.00× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 2,800.0 | 5.00× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 2,800.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,190.0 | 5,030.0 | 5.01× faster |
| Array method: any | 1,024 elements | 1,267.5 | 252.5 | 5.02× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,235.0 | 5,020.0 | 5.03× faster |
| nonzero | 1,024 elements | 3,011.5 | 597.5 | 5.04× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,075.0 | 610.0 | 5.04× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,530.0 | 700.0 | 5.04× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,565.0 | 310.0 | 5.05× faster |
| split | 3 elements | 3,884.0 | 759.5 | 5.11× faster |
| inner | 3 elements | 556.5 | 108.5 | 5.13× faster |
| amax | 1,024 elements | 1,002.4 | 194.2 | 5.16× faster |
| array split | 1,024 elements | 4,044.5 | 783.5 | 5.16× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| amin | 1,024 elements | 1,007.1 | 194.7 | 5.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,800.0 | 5.18× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,800.0 | 5.18× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,870.0 | 4,990.0 | 5.18× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 2,700.0 | 5.19× faster |
| split | 1,024 elements | 4,445.0 | 856.0 | 5.19× faster |
| std | 1,024 elements | 6,438.0 | 1,239.5 | 5.19× faster |
| sum | 1,024 elements | 1,128.5 | 217.2 | 5.20× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,600.0 | 500.0 | 5.20× faster |
| Output reuse: amin | 8 × 3, float64 | 1,305.0 | 250.0 | 5.22× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,950.0 | 4,970.0 | 5.22× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,650.0 | 2,800.0 | 5.23× faster |
| array split | 3 elements | 3,417.0 | 652.0 | 5.24× faster |
| flatnonzero | 1,024 elements | 3,420.5 | 651.5 | 5.25× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,670.0 | 5,060.0 | 5.27× faster |
| around | 3 elements | 710.0 | 134.5 | 5.28× faster |
| Output reuse: amax | 8 × 3, float64 | 1,320.0 | 250.0 | 5.28× faster |
| meshgrid | two 3-element vectors | 6,586.0 | 1,247.0 | 5.28× faster |
| array | 1,024 elements | 20,991.5 | 3,962.8 | 5.30× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,000.0 | 5.30× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,620.0 | 1,060.0 | 5.30× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,000.0 | 565.0 | 5.31× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,860.0 | 5,040.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,400.0 | 2,700.0 | 5.33× faster |
| argsort | 3 elements, non-monotonic | 805.5 | 151.0 | 5.33× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,700.0 | 5.37× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,050.0 | 5,020.0 | 5.39× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,000.0 | 5.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,700.0 | 500.0 | 5.40× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,730.0 | 320.0 | 5.41× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,215.0 | 5,000.0 | 5.44× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,700.0 | 2,700.0 | 5.44× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 1,100.0 | 5.45× faster |
| zeros like | 1,024 elements | 935.5 | 170.7 | 5.48× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,200.0 | 400.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,650.0 | 300.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,650.0 | 300.0 | 5.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,650.0 | 300.0 | 5.50× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,530.0 | 460.0 | 5.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,500.0 | 1,000.0 | 5.50× faster |
| zeros like: dtype=int | 512 elements | 950.0 | 170.0 | 5.59× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 15,200.0 | 2,700.0 | 5.63× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,015.0 | 180.0 | 5.64× faster |
| zeros like: dtype=float | 512 elements | 960.0 | 170.0 | 5.65× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,650.0 | 999.9 | 5.65× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| Array method: mean | 3 elements | 1,423.5 | 251.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 950.0 | 5.68× faster |
| argwhere | 1,024 elements | 4,056.4 | 711.4 | 5.70× faster |
| zeros like: dtype=float | 8 elements | 800.0 | 140.0 | 5.71× faster |
| zeros like: dtype=bool | 8 elements | 800.0 | 140.0 | 5.71× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,300.0 | 400.0 | 5.75× faster |
| Output reuse: radians | 512 × 3, float64 | 1,670.0 | 290.0 | 5.76× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,390.0 | 410.0 | 5.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 600.0 | 5.83× faster |
| dot | 3 elements | 428.6 | 72.9 | 5.88× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 900.0 | 5.89× faster |
| 3D vector dot product | pre-existing rows | 429.6 | 72.7 | 5.91× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,550.0 | 600.0 | 5.92× faster |
| deg2rad | 1,024 elements | 1,241.7 | 209.6 | 5.92× faster |
| radians | 1,024 elements | 1,239.7 | 209.1 | 5.93× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,390.0 | 400.0 | 5.98× faster |
| round | 3 elements | 635.7 | 106.0 | 6.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,800.0 | 300.0 | 6.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,700.0 | 450.0 | 6.00× faster |
| in-place mod | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place bitwise or | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place bitwise xor | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place left shift | 3 elements | 600.0 | 100.0 | 6.00× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,140.0 | 190.0 | 6.00× faster |
| 2D vector dot product | pre-existing rows | 431.3 | 71.6 | 6.02× faster |
| Output reuse: logical xor | 8 × 3, float64 | 970.0 | 160.0 | 6.06× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,460.0 | 570.0 | 6.07× faster |
| searchsorted | 1,024 elements | 9,659.5 | 1,586.0 | 6.09× faster |
| argmin | 1,024 elements | 1,233.0 | 201.5 | 6.12× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,695.0 | 440.0 | 6.13× faster |
| zeros like: dtype=int | 8 elements | 800.0 | 130.0 | 6.15× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,725.0 | 440.0 | 6.19× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,435.0 | 3,445.0 | 6.22× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 850.0 | 6.24× faster |
| zeros like: dtype=bool | 512 elements | 880.0 | 140.0 | 6.29× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,010.0 | 160.0 | 6.31× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,110.0 | 175.0 | 6.34× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| Output reuse: sum | 8 × 3, float64 | 1,220.0 | 190.0 | 6.42× faster |
| Arguments: unique options | 512 elements | 21,340.0 | 3,285.0 | 6.50× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 800.0 | 6.50× faster |
| Output reuse: prod | 8 × 3, float64 | 1,170.0 | 180.0 | 6.50× faster |
| random.randint | 1,024 elements | 8,387.5 | 1,281.0 | 6.55× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| Arguments: interp period | 8 elements | 6,190.0 | 930.0 | 6.66× faster |
| ones like | 3 elements | 853.0 | 128.0 | 6.66× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| unique: return index | 8 elements | 2,940.0 | 435.0 | 6.76× faster |
| ptp | 3 elements | 1,459.5 | 215.0 | 6.79× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,860.0 | 420.0 | 6.81× faster |
| outer | 3 elements | 1,213.5 | 177.5 | 6.84× faster |
| diagflat | 32 elements | 2,807.5 | 408.5 | 6.87× faster |
| ones | 3 elements | 597.5 | 86.8 | 6.88× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,860.0 | 270.0 | 6.89× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,600.0 | 230.0 | 6.96× faster |
| random.uniform | 3 elements | 1,191.5 | 171.0 | 6.97× faster |
| cumsum | 3 elements | 934.0 | 134.0 | 6.97× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,861.5 | 1,982.0 | 6.99× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| Output reuse: any | 8 × 3, float64 | 1,260.0 | 180.0 | 7.00× faster |
| Output reuse: isneginf | 8 × 3, float64 | 910.0 | 130.0 | 7.00× faster |
| prod | 3 elements | 938.5 | 134.0 | 7.00× faster |
| mean | 1,024 elements | 1,906.0 | 272.0 | 7.01× faster |
| tile | 1,024 elements | 2,272.0 | 321.0 | 7.08× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,450.0 | 200.0 | 7.25× faster |
| hstack | 3 elements | 1,014.2 | 139.6 | 7.27× faster |
| linspace: dtype=int64 | 8 samples | 3,455.0 | 470.0 | 7.35× faster |
| Output reuse: all | 8 × 3, float64 | 1,250.0 | 170.0 | 7.35× faster |
| clip | 3 elements | 1,248.9 | 169.8 | 7.36× faster |
| 3D vector squared length | pre-existing rows | 456.8 | 61.4 | 7.44× faster |
| any | 3 elements | 1,225.0 | 164.5 | 7.45× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| squared length | 3 elements | 464.8 | 61.8 | 7.52× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,940.0 | 1,720.0 | 7.52× faster |
| isneginf | 3 elements | 933.0 | 123.5 | 7.55× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 700.0 | 7.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 700.0 | 7.57× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,730.0 | 360.0 | 7.58× faster |
| 2D vector squared length | pre-existing rows | 458.8 | 60.5 | 7.58× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,290.0 | 170.0 | 7.59× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,735.0 | 360.0 | 7.60× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,645.0 | 1,660.0 | 7.62× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,300.0 | 1,600.0 | 7.69× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,000.0 | 130.0 | 7.69× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,700.0 | 1,650.0 | 7.70× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,080.0 | 140.0 | 7.71× faster |
| zeros like | 3 elements | 747.4 | 96.6 | 7.74× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,550.0 | 200.0 | 7.75× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,350.0 | 1,550.0 | 7.97× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| linspace: dtype=float64 | 8 samples | 3,010.0 | 375.0 | 8.03× faster |
| diagflat | 3 elements | 2,505.5 | 312.0 | 8.03× faster |
| interp.periodic | 3 elements | 6,325.5 | 787.5 | 8.03× faster |
| cumprod | 3 elements | 844.3 | 103.7 | 8.14× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,230.0 | 150.0 | 8.20× faster |
| amax | 3 elements | 890.2 | 107.1 | 8.31× faster |
| amin | 3 elements | 897.0 | 107.1 | 8.38× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,120.0 | 250.0 | 8.48× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,280.0 | 150.0 | 8.53× faster |
| indices | 2 × 2 | 1,713.5 | 198.5 | 8.63× faster |
| linspace: dtype=bool | 8 samples | 3,250.0 | 370.0 | 8.78× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,150.0 | 130.0 | 8.85× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 400.0 | 9.00× faster |
| roll | 1,024 elements | 4,048.5 | 449.5 | 9.01× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,360.0 | 150.0 | 9.07× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,830.0 | 200.0 | 9.15× faster |
| isposinf | 3 elements | 1,132.0 | 123.5 | 9.17× faster |
| sum | 3 elements | 915.8 | 99.8 | 9.18× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 400.0 | 9.25× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 400.0 | 9.25× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,850.0 | 200.0 | 9.25× faster |
| Output reuse: any | 512 × 3, float64 | 4,370.0 | 470.0 | 9.30× faster |
| linspace: retstep=True | 8 samples | 2,790.0 | 300.0 | 9.30× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,330.0 | 890.0 | 9.36× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 200.0 | 9.50× faster |
| squared distance | 3 elements | 723.2 | 75.4 | 9.59× faster |
| linspace: endpoint=False | 8 samples | 2,600.0 | 270.0 | 9.63× faster |
| linspace | 1,024 elements | 3,427.1 | 353.6 | 9.69× faster |
| 3D vector squared distance | pre-existing rows | 729.1 | 75.2 | 9.70× faster |
| distance | 3 elements | 1,157.3 | 117.6 | 9.84× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 700.0 | 9.86× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| Output reuse: all | 512 × 3, float64 | 4,660.0 | 470.0 | 9.91× faster |
| 2D vector squared distance | pre-existing rows | 718.0 | 72.2 | 9.94× faster |
| 3D vector distance | pre-existing rows | 1,163.8 | 117.0 | 9.95× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,000.0 | 700.0 | 10.00× faster |
| 2D vector distance | pre-existing rows | 1,174.5 | 115.5 | 10.17× faster |
| any | 1,024 elements | 1,682.0 | 163.5 | 10.29× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,405.0 | 1,295.0 | 10.35× faster |
| nansum | 3 elements, finite/NaN | 2,414.0 | 233.0 | 10.36× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,410.0 | 230.0 | 10.48× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,350.0 | 700.0 | 10.50× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,400.0 | 700.0 | 10.57× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,400.0 | 700.0 | 10.57× faster |
| all | 3 elements | 1,117.9 | 105.0 | 10.65× faster |
| 3D vector length (norm) | pre-existing rows | 835.9 | 78.3 | 10.68× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,950.0 | 650.0 | 10.69× faster |
| linalg.norm | 3 elements | 838.6 | 78.3 | 10.71× faster |
| determinant | 3 × 3 | 1,463.4 | 136.6 | 10.71× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,415.0 | 225.0 | 10.73× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 250.0 | 10.80× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,895.0 | 175.0 | 10.83× faster |
| mean | 3 elements | 1,689.0 | 155.0 | 10.90× faster |
| 2D vector length (norm) | pre-existing rows | 838.7 | 76.8 | 10.92× faster |
| random.randint | 3 elements | 2,504.5 | 229.0 | 10.94× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,860.0 | 170.0 | 10.94× faster |
| linalg.det | 3 × 3 | 1,512.4 | 137.2 | 11.02× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,350.0 | 600.0 | 12.25× faster |
| tile | 3 elements | 1,774.5 | 143.0 | 12.41× faster |
| Output reuse: mean | 8 × 3, float64 | 2,360.0 | 190.0 | 12.42× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,765.0 | 2,130.0 | 12.57× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,815.0 | 2,130.0 | 12.59× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 500.0 | 13.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 500.0 | 13.00× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,095.0 | 2,080.0 | 13.03× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,550.0 | 500.0 | 13.10× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,120.0 | 2,070.0 | 13.10× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| Output reuse: var | 8 × 3, float64 | 5,560.0 | 420.0 | 13.24× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,730.0 | 130.0 | 13.31× faster |
| unique: return counts | 8 elements | 5,140.0 | 380.0 | 13.53× faster |
| argwhere | 3 elements | 1,426.6 | 104.6 | 13.64× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,750.0 | 200.0 | 13.75× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 500.0 | 13.80× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 500.0 | 13.80× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,950.0 | 500.0 | 13.90× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,780.0 | 200.0 | 13.90× faster |
| roll | 3 elements | 3,737.5 | 268.5 | 13.92× faster |
| nanmax | 3 elements, finite/NaN | 1,763.0 | 126.0 | 13.99× faster |
| Output reuse: std | 8 × 3, float64 | 5,870.0 | 415.0 | 14.14× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,100.0 | 500.0 | 14.20× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,700.0 | 610.0 | 14.26× faster |
| nanmin | 3 elements, finite/NaN | 1,749.5 | 122.0 | 14.34× faster |
| normalize | 3 elements | 1,317.5 | 91.4 | 14.41× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,800.0 | 400.0 | 14.50× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,605.0 | 520.0 | 14.62× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,900.0 | 400.0 | 14.75× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,070.0 | 140.0 | 14.79× faster |
| 3D vector normalization | pre-existing rows | 1,352.5 | 91.2 | 14.83× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,700.0 | 450.0 | 14.89× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 400.0 | 15.00× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,570.0 | 170.0 | 15.12× faster |
| 2D vector normalization | pre-existing rows | 1,348.3 | 89.1 | 15.13× faster |
| linspace | 3 elements | 2,664.6 | 174.8 | 15.24× faster |
| random.seed | seed value | 1,431.0 | 93.0 | 15.39× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,870.0 | 1,610.0 | 15.45× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,055.0 | 1,610.0 | 15.56× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 400.0 | 15.75× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,400.0 | 400.0 | 16.00× faster |
| Arguments: unique equal nan | 8 elements | 4,960.0 | 310.0 | 16.00× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,505.0 | 1,570.0 | 16.25× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,790.0 | 1,550.0 | 16.64× faster |
| Array protocol: contains | 3 int64 elements | 1,015.8 | 60.0 | 16.93× faster |
| Arguments: unique options | 8 elements | 8,820.0 | 520.0 | 16.96× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,860.0 | 330.0 | 17.76× faster |
| Arguments: var correction | 8 × 3, float64 | 5,655.0 | 310.0 | 18.24× faster |
| Arguments: std correction | 8 × 3, float64 | 5,990.0 | 310.0 | 19.32× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,680.0 | 290.0 | 19.59× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,050.0 | 300.0 | 20.17× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,080.0 | 300.0 | 20.27× faster |
| unique | 3 elements | 3,900.0 | 189.9 | 20.54× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,970.0 | 290.0 | 20.59× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 300.0 | 21.33× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,150.0 | 830.0 | 21.87× faster |
| std | 3 elements | 5,494.5 | 208.5 | 26.35× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,905.0 | 640.0 | 27.98× faster |
| isclose | 3 elements | 8,512.0 | 267.0 | 31.88× faster |
| unique: axis=0, return counts | 512 × 2 | 136,595.0 | 3,810.0 | 35.85× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 189,720.0 | 5,235.0 | 36.24× faster |
| unique: axis=0, return index | 8 × 2 | 14,570.0 | 400.0 | 36.42× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 20,335.0 | 540.0 | 37.66× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 154,390.0 | 3,780.0 | 40.84× faster |
| unique: axis=0, return counts | 8 × 2 | 16,545.0 | 405.0 | 40.85× faster |
| unique: axis=0, return index | 512 × 2 | 145,715.0 | 3,480.0 | 41.87× faster |
| allclose | 3 elements | 9,655.0 | 179.0 | 53.94× faster |
| cross | 3 elements | 10,085.0 | 96.7 | 104.29× faster |
| 3D vector cross product | pre-existing rows | 10,088.0 | 96.5 | 104.54× faster |
| Array protocol: repr | 3 int64 elements | 11,505.5 | 86.2 | 133.47× faster |
| coplanar | 4 points | 12,938.5 | 66.0 | 196.04× faster |
| coplanar | 1,024 points | 836,131.0 | 987.5 | 846.71× faster |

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

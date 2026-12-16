# nvarray full benchmark (arm64, windows)

**2026-12-16 02:13 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1988/1997**
Median nvarray vs NumPy: **2.62× faster** · Average nvarray vs NumPy: **4.23× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Arguments: asarray copy **NumPy wins** | 8 × 3, float64 | 100.0 | 110.0 | 1.10× slower |
| Arguments: array copy **NumPy wins** | 512 × 3, float64 | 100.0 | 110.0 | 1.10× slower |
| Arguments: asarray copy **NumPy wins** | 512 × 3, float64 | 100.0 | 110.0 | 1.10× slower |
| asarray **NumPy wins** | 3 elements | 77.0 | 82.0 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 77.0 | 81.5 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 76.5 | 79.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 76.5 | 79.0 | 1.03× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.8 | 51.9 | 1.00× slower |
| Arguments: array copy | 8 × 3, float64 | 110.0 | 110.0 | same speed |
| Array protocol: len | 3 int64 elements | 51.5 | 51.3 | 1.00× faster |
| Array method: tolist | 3 elements | 100.5 | 98.8 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 198.0 | 193.5 | 1.02× faster |
| Array method: tobytes | 3 elements | 81.4 | 77.4 | 1.05× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,100.0 | 1.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 2,000.0 | 1.10× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 111.5 | 100.0 | 1.11× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 49,704.5 | 44,569.5 | 1.12× faster |
| Array protocol: reversed | 3 int64 elements | 207.6 | 185.8 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 55,856.0 | 49,669.0 | 1.12× faster |
| Array method: tolist.rows | 3 × 3 float64 | 156.0 | 137.5 | 1.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,900.0 | 1.16× faster |
| Array method: transpose | 3 elements | 171.5 | 147.5 | 1.16× faster |
| Array method: transpose | 1,024 elements | 170.5 | 146.5 | 1.16× faster |
| Array method: tolist | 1,024 elements | 11,511.5 | 9,818.6 | 1.17× faster |
| integer remainder | 1,024 elements, int64 | 1,398.6 | 1,174.4 | 1.19× faster |
| integer mod | 1,024 elements, int64 | 1,403.3 | 1,176.5 | 1.19× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 250.0 | 1.20× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,050.0 | 1,700.0 | 1.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| ceil | 1,024 elements | 422.0 | 345.8 | 1.22× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,407.3 | 1,151.9 | 1.22× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,368.6 | 1,117.0 | 1.23× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,700.0 | 1.24× faster |
| Array method: reshape | 1,024 elements | 137.0 | 110.5 | 1.24× faster |
| Output reuse: floor | 512 × 3, float64 | 450.0 | 360.0 | 1.25× faster |
| Array method: ravel | 3 elements | 97.9 | 78.3 | 1.25× faster |
| Array method: prod | 1,024 elements | 1,680.5 | 1,342.5 | 1.25× faster |
| integer negative | 1,024 elements, int64 | 415.9 | 329.1 | 1.26× faster |
| Array method: ravel | 1,024 elements | 99.3 | 78.1 | 1.27× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,760.0 | 4,520.0 | 1.27× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,775.0 | 4,520.0 | 1.28× faster |
| integer add | 1,024 elements, int64 | 474.8 | 370.7 | 1.28× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 2,100.0 | 1.29× faster |
| Output reuse: sqrt | 512 × 3, float64 | 780.0 | 600.0 | 1.30× faster |
| integer operator.negative | 1,024 elements, int64 | 418.0 | 321.2 | 1.30× faster |
| right shift | 1,024 elements | 525.7 | 403.8 | 1.30× faster |
| left shift | 1,024 elements | 507.9 | 389.8 | 1.30× faster |
| fromiter | 1,024 elements | 13,604.5 | 10,437.0 | 1.30× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 315.0 | 240.0 | 1.31× faster |
| Arguments: fromiter count | 512 Python integers | 7,030.0 | 5,355.0 | 1.31× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.0 | 205.0 | 1.32× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 46,825.0 | 35,538.0 | 1.32× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,555.5 | 38,977.5 | 1.32× faster |
| integer abs | 1,024 elements, int64 | 429.1 | 324.1 | 1.32× faster |
| operator.divmod | 1,024 elements | 1,921.1 | 1,447.4 | 1.33× faster |
| pow | 3 elements | 280.6 | 211.3 | 1.33× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,347.3 | 1,013.5 | 1.33× faster |
| power | 3 elements | 280.9 | 211.3 | 1.33× faster |
| integer absolute | 1,024 elements, int64 | 431.6 | 324.4 | 1.33× faster |
| float64 | scalar 1,024 | 104.5 | 78.5 | 1.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 1,200.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 300.0 | 1.33× faster |
| float64 | scalar 3 | 104.0 | 78.0 | 1.33× faster |
| integer operator.add | 1,024 elements, int64 | 474.6 | 355.1 | 1.34× faster |
| isinf | 1,024 elements | 413.5 | 308.5 | 1.34× faster |
| integer divmod | 1,024 elements, int64 | 1,925.3 | 1,434.4 | 1.34× faster |
| divide | 1,024 elements | 495.6 | 368.4 | 1.35× faster |
| true divide | 1,024 elements | 499.0 | 369.8 | 1.35× faster |
| frombuffer.writable | 3 elements | 160.0 | 118.5 | 1.35× faster |
| frombuffer.writable | 1,024 elements | 159.5 | 118.0 | 1.35× faster |
| Output reuse: logical not | 512 × 3, float64 | 840.0 | 620.0 | 1.35× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,514.3 | 1,116.2 | 1.36× faster |
| isnan | 1,024 elements | 416.5 | 307.0 | 1.36× faster |
| integer operator.absolute | 1,024 elements, int64 | 431.1 | 316.9 | 1.36× faster |
| zeros | 1,024 elements | 230.1 | 168.5 | 1.37× faster |
| operator.left shift | 1,024 elements | 507.7 | 371.6 | 1.37× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,600.0 | 1.38× faster |
| Output reuse: trunc | 512 × 3, float64 | 440.0 | 320.0 | 1.38× faster |
| operator.right shift | 1,024 elements | 536.6 | 389.8 | 1.38× faster |
| integer minimum | 1,024 elements, int64 | 519.7 | 376.8 | 1.38× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,705.0 | 11,370.0 | 1.38× faster |
| nvarray | 3 elements | 119.7 | 86.5 | 1.38× faster |
| multiply | 3 elements | 259.0 | 187.1 | 1.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,600.0 | 2,600.0 | 1.38× faster |
| add | 3 elements | 260.1 | 187.7 | 1.39× faster |
| iterable | 3 elements | 107.5 | 77.5 | 1.39× faster |
| remainder | 3 elements | 281.4 | 202.7 | 1.39× faster |
| Output reuse: logical not | 8 × 3, float64 | 250.0 | 180.0 | 1.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,150.0 | 1.39× faster |
| iterable | 1,024 elements | 108.0 | 77.5 | 1.39× faster |
| Arguments: bincount weights | 512 elements | 1,060.0 | 760.0 | 1.39× faster |
| mod | 3 elements | 281.5 | 201.8 | 1.39× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,755.0 | 11,280.0 | 1.40× faster |
| zeros | 3 elements | 119.9 | 85.8 | 1.40× faster |
| subtract | 3 elements | 261.2 | 186.9 | 1.40× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,955.0 | 11,410.0 | 1.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,500.0 | 1.40× faster |
| Arguments: fromiter count | 8 Python integers | 490.0 | 350.0 | 1.40× faster |
| integer floor divide | 1,024 elements, int64 | 1,411.0 | 1,004.9 | 1.40× faster |
| integer maximum | 1,024 elements, int64 | 518.3 | 368.2 | 1.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,700.0 | 1.41× faster |
| operator.floordiv | 1,024 elements | 1,407.8 | 990.2 | 1.42× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,600.0 | 1.42× faster |
| Output reuse: divmod | 8 × 3, float64 | 890.0 | 620.0 | 1.44× faster |
| Array method: reshape | 3 elements | 136.7 | 95.2 | 1.44× faster |
| empty | 3 elements | 120.2 | 83.3 | 1.44× faster |
| nvarray | 1,024 elements | 230.1 | 158.6 | 1.45× faster |
| frombuffer | 1,024 elements | 167.0 | 115.0 | 1.45× faster |
| maximum | 1,024 elements | 498.6 | 343.3 | 1.45× faster |
| fmin | 1,024 elements | 518.0 | 356.5 | 1.45× faster |
| integer not equal | 1,024 elements, int64 | 466.2 | 320.1 | 1.46× faster |
| frombuffer | 3 elements | 167.5 | 115.0 | 1.46× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,050.0 | 1,400.0 | 1.46× faster |
| Output reuse: square | 8 × 3, float64 | 250.0 | 170.0 | 1.47× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 2,100.0 | 1.48× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,500.0 | 1.48× faster |
| fmin.different | 1,024 elements | 493.0 | 332.5 | 1.48× faster |
| Output reuse: ceil | 512 × 3, float64 | 460.0 | 310.0 | 1.48× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,450.0 | 1,650.0 | 1.48× faster |
| fmax | 1,024 elements | 528.5 | 355.0 | 1.49× faster |
| minimum | 1,024 elements | 512.3 | 343.2 | 1.49× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,188.4 | 1,465.6 | 1.49× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 2,000.0 | 1.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 2,600.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 450.0 | 300.0 | 1.50× faster |
| Output reuse: signbit | 512 × 3, float64 | 390.0 | 260.0 | 1.50× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,500.0 | 8,300.0 | 1.51× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,295.0 | 1,520.0 | 1.51× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,700.0 | 8,400.0 | 1.51× faster |
| Arguments: empty like shape | 8 × 3, float64 | 280.0 | 185.0 | 1.51× faster |
| 3D vector subtraction | pre-existing rows | 259.9 | 171.6 | 1.51× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,000.0 | 660.0 | 1.52× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,790.0 | 2,500.0 | 1.52× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,175.0 | 1,430.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| Output reuse: exp | 8 × 3, float64 | 290.0 | 190.0 | 1.53× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,700.0 | 1.53× faster |
| Output reuse: radians | 8 × 3, float64 | 260.0 | 170.0 | 1.53× faster |
| trunc | 3 elements | 258.0 | 168.5 | 1.53× faster |
| 3D vector component-wise multiplication | pre-existing rows | 261.2 | 170.4 | 1.53× faster |
| 3D vector addition | pre-existing rows | 261.6 | 170.5 | 1.53× faster |
| concatenate | 3 elements | 413.5 | 269.5 | 1.53× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,300.0 | 8,000.0 | 1.54× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,000.0 | 1,300.0 | 1.54× faster |
| fromiter | 3 elements | 382.0 | 248.0 | 1.54× faster |
| square | 3 elements | 255.0 | 165.5 | 1.54× faster |
| interp.periodic | 1,024 elements | 25,419.0 | 16,488.5 | 1.54× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D vector addition | pre-existing rows | 260.2 | 168.3 | 1.55× faster |
| integer equal | 1,024 elements, int64 | 436.3 | 282.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,250.0 | 2,100.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,250.0 | 2,100.0 | 1.55× faster |
| 2D vector component-wise multiplication | pre-existing rows | 260.1 | 168.0 | 1.55× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 450.0 | 290.0 | 1.55× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 450.0 | 290.0 | 1.55× faster |
| Output reuse: rint | 512 × 3, float64 | 450.0 | 290.0 | 1.55× faster |
| Output reuse: square | 512 × 3, float64 | 450.0 | 290.0 | 1.55× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,900.0 | 8,299.9 | 1.55× faster |
| around.decimals | 1,024 elements | 2,087.0 | 1,342.0 | 1.56× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,600.0 | 8,100.0 | 1.56× faster |
| sin out | 8 elements | 280.0 | 180.0 | 1.56× faster |
| integer operator.not equal | 1,024 elements, int64 | 471.9 | 303.2 | 1.56× faster |
| divide | 3 elements | 254.2 | 163.1 | 1.56× faster |
| round.decimals | 1,024 elements | 2,100.5 | 1,346.0 | 1.56× faster |
| empty | 1,024 elements | 141.5 | 90.5 | 1.56× faster |
| integer less equal | 1,024 elements, int64 | 440.9 | 281.9 | 1.56× faster |
| floor divide | 3 elements | 281.7 | 179.9 | 1.57× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,000.0 | 8,300.0 | 1.57× faster |
| true divide | 3 elements | 253.9 | 162.1 | 1.57× faster |
| integer greater | 1,024 elements, int64 | 444.2 | 283.4 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,100.0 | 700.0 | 1.57× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 330.0 | 210.0 | 1.57× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 660.0 | 420.0 | 1.57× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 660.0 | 420.0 | 1.57× faster |
| integer greater equal | 1,024 elements, int64 | 442.2 | 281.0 | 1.57× faster |
| floor | 1,024 elements | 424.6 | 269.7 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,050.0 | 1,300.0 | 1.58× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,050.0 | 1,300.0 | 1.58× faster |
| Arguments: empty like shape | 512 × 3, float64 | 300.0 | 190.0 | 1.58× faster |
| integer less | 1,024 elements, int64 | 445.5 | 281.5 | 1.58× faster |
| copysign | 3 elements | 274.0 | 173.0 | 1.58× faster |
| power | 1,024 elements | 6,852.1 | 4,321.6 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| pow | 1,024 elements | 6,850.7 | 4,309.4 | 1.59× faster |
| 2D vector subtraction | pre-existing rows | 269.2 | 168.9 | 1.59× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 670.0 | 420.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 400.0 | 250.0 | 1.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| Output reuse: round | 512 × 3, float64 | 850.0 | 530.0 | 1.60× faster |
| fabs | 3 elements | 254.5 | 158.5 | 1.61× faster |
| sqrt out | 512 elements | 450.0 | 280.0 | 1.61× faster |
| array | 3 elements | 218.9 | 136.1 | 1.61× faster |
| Arguments: take clip | 8 × 3, float64 | 700.0 | 435.0 | 1.61× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,050.0 | 8,100.0 | 1.61× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,050.0 | 8,100.0 | 1.61× faster |
| negative | 1,024 elements | 426.4 | 264.6 | 1.61× faster |
| ndim | 3 elements | 154.0 | 95.5 | 1.61× faster |
| absolute | 1,024 elements | 425.1 | 263.2 | 1.62× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| sqrt | 1,024 elements | 630.9 | 390.3 | 1.62× faster |
| var | 1,024 elements | 5,529.5 | 3,419.0 | 1.62× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 1,700.0 | 1.62× faster |
| ndim | 1,024 elements | 154.5 | 95.5 | 1.62× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,300.0 | 8,200.0 | 1.62× faster |
| prod | 1,024 elements | 2,132.0 | 1,313.0 | 1.62× faster |
| squeeze | 1 × 3 | 248.5 | 153.0 | 1.62× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,600.0 | 1,600.0 | 1.62× faster |
| Output reuse: trunc | 8 × 3, float64 | 260.0 | 160.0 | 1.62× faster |
| trunc | 1,024 elements | 434.5 | 267.0 | 1.63× faster |
| Output reuse: log | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| Output reuse: log2 | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| Output reuse: divide | 512 × 3, float64 | 670.0 | 410.0 | 1.63× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 2,200.0 | 1.64× faster |
| Output reuse: sinh | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Output reuse: maximum | 512 × 3, float64 | 900.0 | 550.0 | 1.64× faster |
| Output reuse: minimum | 512 × 3, float64 | 900.0 | 550.0 | 1.64× faster |
| var | 3 elements | 4,655.5 | 2,838.0 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,800.0 | 7,800.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| integer operator.greater equal | 1,024 elements, int64 | 440.7 | 267.7 | 1.65× faster |
| where(condition): 1d | 8 elements | 280.0 | 170.0 | 1.65× faster |
| integer operator.less equal | 1,024 elements, int64 | 441.7 | 267.7 | 1.65× faster |
| Output reuse: expm1 | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| Output reuse: arctan | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,900.0 | 7,800.0 | 1.65× faster |
| Output reuse: take | 8 × 3, float64 | 1,010.0 | 610.0 | 1.66× faster |
| integer operator.greater | 1,024 elements, int64 | 441.3 | 266.1 | 1.66× faster |
| fmin | 3 elements | 285.0 | 171.5 | 1.66× faster |
| fmax | 3 elements | 284.5 | 171.0 | 1.66× faster |
| Array method: copy | 3 elements | 162.4 | 97.5 | 1.67× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| in-place floor divide | 3 elements | 500.0 | 300.0 | 1.67× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 210.0 | 1.67× faster |
| integer operator.less | 1,024 elements, int64 | 442.4 | 265.2 | 1.67× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,200.0 | 7,900.0 | 1.67× faster |
| Output reuse: clip | 512 × 3, float64 | 2,240.0 | 1,340.0 | 1.67× faster |
| arange | 1,024 elements | 447.8 | 267.8 | 1.67× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,940.9 | 2,353.1 | 1.67× faster |
| abs | 1,024 elements | 440.8 | 263.1 | 1.68× faster |
| Array method: flatten | 3 elements | 164.4 | 98.1 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,550.0 | 1.68× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,350.0 | 1,400.0 | 1.68× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,600.0 | 8,100.0 | 1.68× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,250.0 | 1.68× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 2,500.0 | 1.68× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,530.0 | 910.0 | 1.68× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,295.0 | 770.0 | 1.68× faster |
| Arguments: transpose axes | 8 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| Arguments: transpose axes | 512 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| empty like | 3 elements | 207.0 | 123.0 | 1.68× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,600.0 | 1.69× faster |
| integer operator.equal | 1,024 elements, int64 | 449.4 | 265.8 | 1.69× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,100.0 | 650.0 | 1.69× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,200.0 | 7,800.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| vecdot | 1,024 elements | 882.0 | 519.0 | 1.70× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 850.0 | 500.0 | 1.70× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,360.0 | 800.0 | 1.70× faster |
| logical not | 1,024 elements | 678.9 | 396.4 | 1.71× faster |
| sinh | 3 elements | 257.0 | 150.0 | 1.71× faster |
| sqrt out | 8 elements | 240.0 | 140.0 | 1.71× faster |
| Output reuse: log1p | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,510.0 | 880.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| Output reuse: abs | 512 × 3, float64 | 440.0 | 255.0 | 1.73× faster |
| arctan | 3 elements | 252.0 | 146.0 | 1.73× faster |
| rint | 3 elements | 250.5 | 145.0 | 1.73× faster |
| integer floor divide | 3 elements, int64 | 256.4 | 148.1 | 1.73× faster |
| Arguments: take wrap | 8 × 3, float64 | 710.0 | 410.0 | 1.73× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,940.0 | 1,120.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,500.0 | 1.73× faster |
| atleast 1d | 3 elements | 229.0 | 132.0 | 1.73× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 5,300.0 | 1.74× faster |
| ones | 1,024 elements | 724.6 | 417.2 | 1.74× faster |
| fmin.different | 3 elements | 255.5 | 147.0 | 1.74× faster |
| integer add | 3 elements, int64 | 256.1 | 147.3 | 1.74× faster |
| where(condition): 2d | 8 × 2 | 435.0 | 250.0 | 1.74× faster |
| atleast 1d | 1,024 elements | 228.5 | 131.0 | 1.74× faster |
| Output reuse: equal | 512 × 3, float64 | 760.0 | 435.0 | 1.75× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 900.0 | 515.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,150.0 | 1,800.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,800.0 | 1,600.0 | 1.75× faster |
| integer subtract | 3 elements, int64 | 255.6 | 145.3 | 1.76× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,400.0 | 1.76× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,250.0 | 1.76× faster |
| Array protocol: unpickle | 3 int64 elements | 1,916.7 | 1,088.2 | 1.76× faster |
| arcsin | 3 elements | 259.0 | 147.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| Output reuse: amax | 512 × 3, float64 | 9,305.0 | 5,270.0 | 1.77× faster |
| Output reuse: not equal | 512 × 3, float64 | 760.0 | 430.0 | 1.77× faster |
| Output reuse: greater | 512 × 3, float64 | 760.0 | 430.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| Output reuse: tan | 512 × 3, float64 | 4,570.0 | 2,580.0 | 1.77× faster |
| log1p | 3 elements | 259.5 | 146.5 | 1.77× faster |
| integer multiply | 3 elements, int64 | 257.9 | 145.3 | 1.77× faster |
| Output reuse: greater equal | 512 × 3, float64 | 765.0 | 430.0 | 1.78× faster |
| flip | 1,024 elements | 354.5 | 199.0 | 1.78× faster |
| Arguments: searchsorted right | 512 elements | 660.0 | 370.0 | 1.78× faster |
| square | 1,024 elements | 441.5 | 247.5 | 1.78× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 2,800.0 | 1.79× faster |
| Output reuse: floor | 8 × 3, float64 | 250.0 | 140.0 | 1.79× faster |
| integer subtract | 1,024 elements, int64 | 470.8 | 263.1 | 1.79× faster |
| Output reuse: less | 512 × 3, float64 | 770.0 | 430.0 | 1.79× faster |
| Output reuse: less equal | 512 × 3, float64 | 770.0 | 430.0 | 1.79× faster |
| expm1 | 3 elements | 261.0 | 145.5 | 1.79× faster |
| diagonal | 1 × 3 | 466.5 | 259.5 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 899.9 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| Output reuse: negative | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| exp | 3 elements | 247.5 | 137.5 | 1.80× faster |
| Array method: astype | 3 elements | 203.1 | 112.8 | 1.80× faster |
| 3D vector component-wise division | pre-existing rows | 256.7 | 142.5 | 1.80× faster |
| flip | 3 elements | 355.5 | 197.0 | 1.80× faster |
| left shift | 3 elements | 257.4 | 142.6 | 1.81× faster |
| size | 1,024 elements | 182.0 | 100.5 | 1.81× faster |
| isfinite | 1,024 elements | 421.0 | 232.0 | 1.81× faster |
| add | 1,024 elements | 491.1 | 270.0 | 1.82× faster |
| Output reuse: invert | 512 × 3, int64 | 455.0 | 250.0 | 1.82× faster |
| floor divide | 1,024 elements | 7,536.5 | 4,139.5 | 1.82× faster |
| integer not equal | 3 elements, int64 | 257.1 | 141.2 | 1.82× faster |
| integer power | 3 elements, int64 | 256.4 | 140.6 | 1.82× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,300.0 | 4,550.0 | 1.82× faster |
| copysign | 1,024 elements | 715.5 | 392.0 | 1.83× faster |
| Output reuse: isfinite | 512 × 3, float64 | 420.0 | 230.0 | 1.83× faster |
| log | 3 elements | 251.5 | 137.5 | 1.83× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,950.0 | 8,720.0 | 1.83× faster |
| unique | 1,024 elements | 12,343.0 | 6,737.8 | 1.83× faster |
| full | 1,024 elements | 666.0 | 363.5 | 1.83× faster |
| right shift | 3 elements | 257.9 | 140.7 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: floor divide | 8 × 3, float64 | 605.0 | 330.0 | 1.83× faster |
| 2D vector component-wise division | pre-existing rows | 256.0 | 139.6 | 1.83× faster |
| integer pow | 3 elements, int64 | 256.5 | 139.7 | 1.84× faster |
| Array method: flatten | 1,024 elements | 335.1 | 182.4 | 1.84× faster |
| Array method: copy | 1,024 elements | 335.3 | 182.3 | 1.84× faster |
| operator.divmod | 3 elements | 564.0 | 306.6 | 1.84× faster |
| size | 3 elements | 184.0 | 100.0 | 1.84× faster |
| diagonal | 32 × 32 | 478.5 | 260.0 | 1.84× faster |
| log2 | 3 elements | 255.0 | 138.5 | 1.84× faster |
| subtract | 1,024 elements | 494.4 | 268.5 | 1.84× faster |
| bincount | 3 elements | 274.5 | 149.0 | 1.84× faster |
| integer mod | 3 elements, int64 | 257.5 | 139.7 | 1.84× faster |
| integer remainder | 3 elements, int64 | 257.2 | 139.5 | 1.84× faster |
| integer less | 3 elements, int64 | 257.7 | 139.7 | 1.84× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| Arguments: bincount weights | 8 elements | 360.0 | 195.0 | 1.85× faster |
| integer less equal | 3 elements, int64 | 256.7 | 139.0 | 1.85× faster |
| bitwise or | 1,024 elements | 474.3 | 256.4 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,700.0 | 2,000.0 | 1.85× faster |
| not equal | 1,024 elements | 593.5 | 320.6 | 1.85× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 135.0 | 1.85× faster |
| signbit | 1,024 elements | 389.0 | 210.0 | 1.85× faster |
| unique: return counts | 512 elements | 7,190.0 | 3,880.0 | 1.85× faster |
| integer equal | 3 elements, int64 | 256.2 | 138.0 | 1.86× faster |
| Output reuse: abs | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: sign | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| bitwise and | 1,024 elements | 476.0 | 256.3 | 1.86× faster |
| degrees | 3 elements | 241.2 | 129.8 | 1.86× faster |
| not equal | 3 elements | 265.9 | 143.0 | 1.86× faster |
| Output reuse: sign | 512 × 3, float64 | 990.0 | 530.0 | 1.87× faster |
| Output reuse: log10 | 8 × 3, float64 | 355.0 | 190.0 | 1.87× faster |
| rad2deg | 3 elements | 242.1 | 129.5 | 1.87× faster |
| Output reuse: isnan | 512 × 3, float64 | 430.0 | 230.0 | 1.87× faster |
| Output reuse: isinf | 512 × 3, float64 | 430.0 | 230.0 | 1.87× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 580.0 | 310.0 | 1.87× faster |
| integer greater | 3 elements, int64 | 262.2 | 140.1 | 1.87× faster |
| Output reuse: cos | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: amin | 512 × 3, float64 | 9,330.0 | 4,970.0 | 1.88× faster |
| logical or | 3 elements | 262.4 | 139.5 | 1.88× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 320.0 | 170.0 | 1.88× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 320.0 | 170.0 | 1.88× faster |
| bitwise xor | 1,024 elements | 480.6 | 255.3 | 1.88× faster |
| multiply | 1,024 elements | 502.8 | 267.0 | 1.88× faster |
| log10 | 3 elements | 266.5 | 141.5 | 1.88× faster |
| bitwise and | 3 elements | 257.3 | 136.6 | 1.88× faster |
| logical xor | 3 elements | 261.7 | 138.9 | 1.88× faster |
| integer greater equal | 3 elements, int64 | 261.2 | 138.6 | 1.88× faster |
| nanmax | 1,024 elements, finite/NaN | 1,753.0 | 928.0 | 1.89× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 899.9 | 1.89× faster |
| less equal | 3 elements | 266.1 | 140.7 | 1.89× faster |
| bitwise or | 3 elements | 258.4 | 136.5 | 1.89× faster |
| deg2rad | 3 elements | 240.0 | 126.6 | 1.90× faster |
| bitwise xor | 3 elements | 258.4 | 136.3 | 1.90× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,500.0 | 2,900.0 | 1.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,500.0 | 2,900.0 | 1.90× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,500.0 | 2,900.0 | 1.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,500.0 | 2,900.0 | 1.90× faster |
| radians | 3 elements | 241.8 | 127.4 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| greater | 3 elements | 269.7 | 141.8 | 1.90× faster |
| equal | 3 elements | 264.8 | 139.0 | 1.91× faster |
| arcsinh | 3 elements | 329.0 | 172.5 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| isfinite | 3 elements | 253.0 | 132.5 | 1.91× faster |
| signbit | 3 elements | 252.5 | 132.0 | 1.91× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,450.0 | 1,800.0 | 1.92× faster |
| Arguments: astype dtype | 8 × 3, float64 | 230.0 | 120.0 | 1.92× faster |
| isnan | 3 elements | 254.0 | 132.5 | 1.92× faster |
| Output reuse: power | 512 × 3, float64 | 10,110.0 | 5,270.0 | 1.92× faster |
| arctan2 | 3 elements | 279.4 | 145.6 | 1.92× faster |
| isscalar | 3 elements | 435.5 | 226.5 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: positive | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: ceil | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 130.0 | 1.92× faster |
| divmod | 1,024 elements | 7,921.4 | 4,117.8 | 1.92× faster |
| less | 3 elements | 268.5 | 139.5 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,350.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,350.0 | 1.93× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 790.0 | 410.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| rint | 1,024 elements | 433.5 | 224.5 | 1.93× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 290.0 | 1.93× faster |
| integer operator.subtract | 1,024 elements, int64 | 479.2 | 248.1 | 1.93× faster |
| isinf | 3 elements | 258.0 | 133.5 | 1.93× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 479.6 | 247.9 | 1.93× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| greater equal | 3 elements | 270.0 | 139.1 | 1.94× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 170.0 | 1.94× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 478.8 | 246.1 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,900.0 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,900.0 | 1.95× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,500.0 | 5,900.0 | 1.95× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 400.0 | 205.0 | 1.95× faster |
| arange | 3 elements | 262.8 | 134.6 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,150.0 | 1,100.0 | 1.95× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,150.0 | 1,100.0 | 1.95× faster |
| nanmin | 1,024 elements, finite/NaN | 1,811.5 | 924.0 | 1.96× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,200.0 | 5,200.0 | 1.96× faster |
| operator.xor | 1,024 elements | 480.8 | 245.0 | 1.96× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,600.0 | 5,400.0 | 1.96× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,200.0 | 5,700.0 | 1.96× faster |
| operator.floordiv | 3 elements | 259.7 | 131.9 | 1.97× faster |
| logical and | 1,024 elements | 1,008.7 | 511.8 | 1.97× faster |
| integer operator.add | 3 elements, int64 | 260.5 | 132.0 | 1.97× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,650.0 | 5,900.0 | 1.97× faster |
| Output reuse: copysign | 512 × 3, float64 | 950.0 | 480.0 | 1.98× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,700.0 | 5,400.0 | 1.98× faster |
| integer operator.subtract | 3 elements, int64 | 259.6 | 131.0 | 1.98× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,340.0 | 1,180.0 | 1.98× faster |
| isscalar | 1,024 elements | 447.0 | 224.5 | 1.99× faster |
| squeeze | 1 × 16 × 64 | 239.0 | 120.0 | 1.99× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,185.0 | 4,100.0 | 2.00× faster |
| integer pow | 1,024 elements, int64 | 1,300.7 | 651.3 | 2.00× faster |
| round.decimals | 3 elements | 1,484.5 | 742.5 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 699.9 | 350.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,200.0 | 5,600.0 | 2.00× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,200.0 | 5,100.0 | 2.00× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,600.0 | 4,800.0 | 2.00× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 5,000.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 4,200.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,750.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 250.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 170.0 | 2.00× faster |
| Output reuse: isnan | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: isinf | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: isfinite | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: divide | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: add | 512 × 3, float64 | 620.0 | 310.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 299.9 | 2.00× faster |
| integer divmod | 3 elements, int64 | 583.7 | 291.5 | 2.00× faster |
| integer power | 1,024 elements, int64 | 1,304.0 | 651.1 | 2.00× faster |
| integer operator.multiply | 3 elements, int64 | 259.1 | 129.3 | 2.00× faster |
| logical and | 3 elements | 262.5 | 130.9 | 2.01× faster |
| operator.left shift | 3 elements | 259.7 | 129.2 | 2.01× faster |
| Array protocol: pickle | 3 int64 elements | 3,084.3 | 1,531.4 | 2.01× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,100.0 | 5,000.0 | 2.02× faster |
| around.decimals | 3 elements | 1,480.0 | 732.5 | 2.02× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,600.0 | 1,780.0 | 2.02× faster |
| integer multiply | 1,024 elements, int64 | 772.2 | 380.5 | 2.03× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,700.0 | 3,300.0 | 2.03× faster |
| Array method: max | 1,024 elements | 483.2 | 237.9 | 2.03× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,240.0 | 610.0 | 2.03× faster |
| operator.right shift | 3 elements | 259.5 | 127.6 | 2.03× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,850.0 | 1,400.0 | 2.04× faster |
| Output reuse: power | 8 × 3, float64 | 550.0 | 270.0 | 2.04× faster |
| full like | 1,024 elements | 821.0 | 402.5 | 2.04× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,800.0 | 4,800.0 | 2.04× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,450.0 | 1,200.0 | 2.04× faster |
| hypot | 3 elements | 261.6 | 127.6 | 2.05× faster |
| Array method: min | 1,024 elements | 485.4 | 236.7 | 2.05× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 800.0 | 390.0 | 2.05× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 800.0 | 390.0 | 2.05× faster |
| Output reuse: add | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| Output reuse: subtract | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| linspace: dtype=float64 | 512 samples | 3,245.0 | 1,580.0 | 2.05× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,500.0 | 2.05× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| integer operator.power | 1,024 elements, int64 | 1,306.3 | 633.8 | 2.06× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,360.0 | 1,630.0 | 2.06× faster |
| result type | 3 elements | 143.7 | 69.7 | 2.06× faster |
| Output reuse: sin | 8 × 3, float64 | 330.0 | 160.0 | 2.06× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,200.0 | 3,000.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| Output reuse: subtract | 512 × 3, float64 | 620.0 | 300.0 | 2.07× faster |
| Output reuse: multiply | 512 × 3, float64 | 620.0 | 300.0 | 2.07× faster |
| Output reuse: vecdot | 8 × 3, float64 | 580.0 | 280.0 | 2.07× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,490.0 | 2,650.0 | 2.07× faster |
| result type | 1,024 elements | 143.3 | 69.1 | 2.07× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,600.0 | 2,700.0 | 2.07× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,600.0 | 2,700.0 | 2.07× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,600.0 | 2,700.0 | 2.07× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 2,700.0 | 2.07× faster |
| integer operator.bitwise or | 3 elements, int64 | 262.9 | 126.7 | 2.07× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 4,000.0 | 2.08× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,200.0 | 1,060.0 | 2.08× faster |
| atleast 2d | 1,024 elements | 397.5 | 191.5 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,300.0 | 2.08× faster |
| Output reuse: fmax | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| Output reuse: fmin | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 241.2 | 116.1 | 2.08× faster |
| integer operator.bitwise and | 3 elements, int64 | 262.5 | 126.3 | 2.08× faster |
| atleast 2d | 3 elements | 397.0 | 191.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| integer operator.power | 3 elements, int64 | 258.9 | 124.2 | 2.08× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,970.0 | 945.0 | 2.08× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,800.0 | 6,140.0 | 2.08× faster |
| floor | 3 elements | 245.8 | 117.8 | 2.09× faster |
| concatenate | 1,024 elements | 966.5 | 463.0 | 2.09× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,500.0 | 5,500.0 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,100.0 | 2.09× faster |
| ceil | 3 elements | 245.2 | 117.2 | 2.09× faster |
| normalize | 1,024 elements | 1,897.5 | 906.9 | 2.09× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,400.0 | 3,050.0 | 2.10× faster |
| operator.xor | 3 elements | 262.6 | 125.1 | 2.10× faster |
| integer operator.less equal | 3 elements, int64 | 261.2 | 123.8 | 2.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| copy | 3 elements | 322.0 | 152.5 | 2.11× faster |
| equal | 1,024 elements | 594.6 | 281.4 | 2.11× faster |
| repeat | 1,024 elements | 1,739.5 | 821.5 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,500.0 | 5,890.0 | 2.12× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,950.0 | 1,390.0 | 2.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 850.0 | 400.0 | 2.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 850.0 | 400.0 | 2.12× faster |
| greater | 1,024 elements | 599.0 | 281.8 | 2.13× faster |
| less | 1,024 elements | 596.0 | 280.3 | 2.13× faster |
| integer operator.multiply | 1,024 elements, int64 | 776.5 | 365.0 | 2.13× faster |
| shape | 1,024 elements | 166.0 | 78.0 | 2.13× faster |
| integer operator.remainder | 3 elements, int64 | 259.6 | 121.8 | 2.13× faster |
| less equal | 1,024 elements | 596.7 | 279.8 | 2.13× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| shape | 3 elements | 166.5 | 78.0 | 2.13× faster |
| greater equal | 1,024 elements | 598.4 | 280.2 | 2.14× faster |
| where(condition): 1d | 512 elements | 1,155.0 | 540.0 | 2.14× faster |
| Output reuse: exp | 512 × 3, float64 | 3,220.0 | 1,505.0 | 2.14× faster |
| integer operator.not equal | 3 elements, int64 | 263.2 | 123.0 | 2.14× faster |
| integer operator.less | 3 elements, int64 | 263.0 | 122.9 | 2.14× faster |
| integer operator.equal | 3 elements, int64 | 262.7 | 122.7 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 750.0 | 350.0 | 2.14× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,150.0 | 1,000.0 | 2.15× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,900.0 | 4,600.0 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,400.0 | 3,900.0 | 2.15× faster |
| Output reuse: fabs | 8 × 3, float64 | 280.0 | 130.0 | 2.15× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,250.0 | 2.16× faster |
| tan | 1,024 elements | 3,714.9 | 1,719.4 | 2.16× faster |
| integer operator.greater equal | 3 elements, int64 | 267.3 | 123.7 | 2.16× faster |
| integer operator.greater | 3 elements, int64 | 265.9 | 122.9 | 2.16× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,250.0 | 1,500.0 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| Output reuse: multiply | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| copy | 1,024 elements | 512.0 | 236.0 | 2.17× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,020.0 | 470.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,650.0 | 2.18× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| ones like | 1,024 elements | 972.0 | 445.5 | 2.18× faster |
| exp | 1,024 elements | 2,296.0 | 1,051.5 | 2.18× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 3,750.0 | 2.19× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 1,050.0 | 2.19× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,360.0 | 1,990.0 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,300.0 | 4,700.0 | 2.19× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 570.0 | 260.0 | 2.19× faster |
| expm1 | 1,024 elements | 3,011.0 | 1,369.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 990.0 | 450.0 | 2.20× faster |
| linalg.norm | 1,024 elements | 1,221.9 | 553.5 | 2.21× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,200.0 | 1,900.0 | 2.21× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 995.0 | 450.0 | 2.21× faster |
| arccos | 3 elements | 249.6 | 112.8 | 2.21× faster |
| sin | 3 elements | 249.1 | 112.5 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,300.0 | 6,900.0 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,200.0 | 4,600.0 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 4,500.0 | 2.22× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,350.0 | 6,900.0 | 2.22× faster |
| maximum | 3 elements | 264.1 | 118.4 | 2.23× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,400.0 | 6,900.0 | 2.23× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,350.0 | 6,850.0 | 2.24× faster |
| minimum | 3 elements | 266.0 | 118.6 | 2.24× faster |
| integer positive | 1,024 elements, int64 | 424.7 | 189.1 | 2.25× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,190.0 | 2,310.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,900.0 | 6,600.0 | 2.26× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,200.0 | 5,400.0 | 2.26× faster |
| bool | scalar 1,024 | 177.5 | 78.5 | 2.26× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,150.0 | 6,700.0 | 2.26× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,300.0 | 1,900.0 | 2.26× faster |
| Output reuse: cos | 512 × 3, float64 | 4,165.0 | 1,840.0 | 2.26× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,020.0 | 450.0 | 2.27× faster |
| arctan | 1,024 elements | 3,591.0 | 1,583.0 | 2.27× faster |
| integer positive | 3 elements, int64 | 241.3 | 106.3 | 2.27× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,000.0 | 6,600.0 | 2.27× faster |
| tan | 3 elements | 248.9 | 109.5 | 2.27× faster |
| transpose | 1 × 3 | 275.5 | 121.0 | 2.28× faster |
| Arguments: interp period | 512 elements | 10,760.0 | 4,720.0 | 2.28× faster |
| cos | 3 elements | 246.8 | 108.2 | 2.28× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 700.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 700.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,600.0 | 700.0 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 350.0 | 2.29× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 640.0 | 280.0 | 2.29× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,750.0 | 1,200.0 | 2.29× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,750.0 | 1,200.0 | 2.29× faster |
| transpose | 16 × 64 | 277.5 | 121.0 | 2.29× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Output reuse: fmax | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Output reuse: round | 8 × 3, float64 | 620.0 | 270.0 | 2.30× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 14,700.0 | 6,400.0 | 2.30× faster |
| bitwise not | 1,024 elements | 427.0 | 185.8 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| integer negative | 3 elements, int64 | 240.6 | 104.6 | 2.30× faster |
| Array method: all | 1,024 elements | 1,125.3 | 488.8 | 2.30× faster |
| logical not | 3 elements | 244.0 | 105.8 | 2.31× faster |
| Output reuse: remainder | 8 × 3, float64 | 600.0 | 260.0 | 2.31× faster |
| linspace: retstep=True | 512 samples | 3,050.0 | 1,320.0 | 2.31× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,850.0 | 800.0 | 2.31× faster |
| positive | 3 elements | 244.7 | 105.7 | 2.32× faster |
| bitwise not | 3 elements | 243.1 | 105.0 | 2.32× faster |
| invert | 3 elements | 243.1 | 105.0 | 2.32× faster |
| bool | scalar 3 | 183.0 | 79.0 | 2.32× faster |
| cos | 1,024 elements | 2,853.2 | 1,231.4 | 2.32× faster |
| unravel index | 3 elements | 503.5 | 217.0 | 2.32× faster |
| indices | 32 × 32 | 2,318.0 | 999.0 | 2.32× faster |
| invert | 1,024 elements | 429.7 | 185.1 | 2.32× faster |
| bitwise invert | 3 elements | 243.3 | 104.8 | 2.32× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 699.9 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 699.9 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 700.0 | 300.0 | 2.33× faster |
| in-place bitwise and | 1,024 elements | 700.0 | 300.0 | 2.33× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 301.5 | 129.0 | 2.34× faster |
| integer absolute | 3 elements, int64 | 243.8 | 104.2 | 2.34× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,030.0 | 440.0 | 2.34× faster |
| bitwise invert | 1,024 elements | 433.5 | 185.1 | 2.34× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 4,900.0 | 2.35× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,350.0 | 1,000.0 | 2.35× faster |
| count nonzero | 3 elements | 217.5 | 92.5 | 2.35× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,000.0 | 5,100.0 | 2.35× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,650.0 | 700.0 | 2.36× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| Output reuse: right shift | 512 × 3, int64 | 660.0 | 280.0 | 2.36× faster |
| integer maximum | 3 elements, int64 | 257.1 | 108.9 | 2.36× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,700.0 | 2.36× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,100.0 | 2.36× faster |
| Arguments: tobytes order | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| integer minimum | 3 elements, int64 | 258.4 | 109.1 | 2.37× faster |
| integer operator.positive | 1,024 elements, int64 | 428.3 | 180.8 | 2.37× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,520.0 | 5,280.0 | 2.37× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| Output reuse: left shift | 512 × 3, int64 | 665.0 | 280.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,300.0 | 2.38× faster |
| integer abs | 3 elements, int64 | 244.0 | 102.3 | 2.39× faster |
| sign | 3 elements | 248.1 | 103.9 | 2.39× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,700.0 | 2,800.0 | 2.39× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,250.0 | 2.40× faster |
| linspace: dtype=bool | 512 samples | 3,700.0 | 1,540.0 | 2.40× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,700.0 | 6,500.0 | 2.42× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,700.0 | 6,500.0 | 2.42× faster |
| nonzero | 3 elements | 377.0 | 156.0 | 2.42× faster |
| arccos | 1,024 elements | 4,273.9 | 1,768.3 | 2.42× faster |
| Output reuse: sum | 512 × 3, float64 | 4,040.0 | 1,670.0 | 2.42× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,300.0 | 6,300.0 | 2.43× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,600.0 | 6,400.0 | 2.44× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: fmin | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Array method: max | 3 elements | 371.6 | 152.2 | 2.44× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,300.0 | 6,250.0 | 2.45× faster |
| Arguments: index range | 512 × 3, float64 | 17,115.0 | 6,990.0 | 2.45× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,700.0 | 6,400.0 | 2.45× faster |
| arcsin | 1,024 elements | 4,229.5 | 1,724.0 | 2.45× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,160.0 | 2,510.0 | 2.45× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| integer operator.invert | 1,024 elements, int64 | 425.8 | 173.2 | 2.46× faster |
| Array method: min | 3 elements | 370.5 | 150.6 | 2.46× faster |
| isclose | 1,024 elements | 10,622.5 | 4,310.0 | 2.46× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,300.0 | 6,200.0 | 2.47× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,300.0 | 6,200.0 | 2.47× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,300.0 | 930.0 | 2.47× faster |
| frombuffer.offset | 3 elements | 325.0 | 131.0 | 2.48× faster |
| integer operator.positive | 3 elements, int64 | 241.5 | 97.1 | 2.49× faster |
| integer operator.negative | 3 elements, int64 | 242.9 | 97.6 | 2.49× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 999.9 | 400.0 | 2.50× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| in-place mod | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise or | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place right shift | 3 elements | 500.0 | 200.0 | 2.50× faster |
| 3D vector unary plus | pre-existing rows | 242.4 | 96.8 | 2.50× faster |
| linspace: dtype=int64 | 512 samples | 4,060.0 | 1,620.0 | 2.51× faster |
| fliplr | 1,024 elements | 262.5 | 104.5 | 2.51× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,300.0 | 3,700.0 | 2.51× faster |
| fliplr | 3 elements | 263.0 | 104.5 | 2.52× faster |
| integer operator.invert | 3 elements, int64 | 244.9 | 97.1 | 2.52× faster |
| where | 1,024 elements | 1,115.4 | 441.8 | 2.52× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 3,600.0 | 2.53× faster |
| remainder | 1,024 elements | 7,539.6 | 2,980.9 | 2.53× faster |
| take | 1,024 elements | 2,449.0 | 968.0 | 2.53× faster |
| frombuffer.offset | 1,024 elements | 331.5 | 131.0 | 2.53× faster |
| mod | 1,024 elements | 7,511.2 | 2,966.8 | 2.53× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,900.0 | 750.0 | 2.53× faster |
| sqrt | 3 elements | 239.0 | 94.3 | 2.53× faster |
| absolute | 3 elements | 248.0 | 97.8 | 2.54× faster |
| 3D vector absolute value | pre-existing rows | 249.4 | 98.3 | 2.54× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 370.0 | 145.0 | 2.55× faster |
| negative | 3 elements | 247.6 | 97.0 | 2.55× faster |
| abs | 3 elements | 248.2 | 97.2 | 2.55× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| column stack | 1,024 elements | 2,343.0 | 915.5 | 2.56× faster |
| 2D vector unary plus | pre-existing rows | 246.9 | 96.2 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 350.0 | 2.57× faster |
| logical or | 1,024 elements | 1,010.0 | 392.3 | 2.57× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,700.1 | 2,600.0 | 2.58× faster |
| sum method: out | 8 × 4 × 3, float64 | 980.0 | 380.0 | 2.58× faster |
| 2D vector absolute value | pre-existing rows | 249.0 | 96.4 | 2.58× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,560.0 | 990.0 | 2.59× faster |
| logical xor | 1,024 elements | 920.7 | 355.3 | 2.59× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,740.0 | 4,525.0 | 2.59× faster |
| reshape | 1,024 elements | 444.5 | 171.0 | 2.60× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,500.0 | 2.60× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,000.0 | 2.60× faster |
| integer operator.absolute | 3 elements, int64 | 242.9 | 93.4 | 2.60× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,340.0 | 2,820.0 | 2.60× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,350.0 | 900.0 | 2.61× faster |
| Output reuse: sin | 512 × 3, float64 | 4,520.0 | 1,730.0 | 2.61× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,240.0 | 1,240.0 | 2.61× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,150.0 | 2,725.0 | 2.62× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,200.0 | 2.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,200.0 | 2.62× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 5,600.0 | 2.62× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,050.0 | 2,300.0 | 2.63× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,500.0 | 950.0 | 2.63× faster |
| sinh | 1,024 elements | 4,925.5 | 1,871.0 | 2.63× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,450.0 | 2,450.0 | 2.63× faster |
| intp | scalar 3 | 197.5 | 75.0 | 2.63× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,250.0 | 2.64× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,250.0 | 2.64× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,200.0 | 2.64× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,400.0 | 2.64× faster |
| Output reuse: equal | 8 × 3, float64 | 410.0 | 155.0 | 2.65× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,100.0 | 2,300.0 | 2.65× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 500.4 | 188.3 | 2.66× faster |
| divmod | 3 elements | 588.8 | 221.2 | 2.66× faster |
| array equiv | 3 elements | 1,041.5 | 391.0 | 2.66× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 799.9 | 300.0 | 2.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 799.9 | 300.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,400.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| Output reuse: maximum | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| Output reuse: minimum | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| Output reuse: not equal | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| Output reuse: less | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| Output reuse: less equal | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| Output reuse: greater | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| Output reuse: greater equal | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| int64 | scalar 3 | 200.0 | 75.0 | 2.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 299.9 | 2.67× faster |
| Array method: prod | 3 elements | 441.5 | 165.5 | 2.67× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 5,600.0 | 2.68× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,900.0 | 2,200.0 | 2.68× faster |
| integer divide | 1,024 elements, int64 | 1,686.4 | 628.8 | 2.68× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 506.7 | 188.8 | 2.68× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,450.0 | 2,400.0 | 2.69× faster |
| integer true divide | 1,024 elements, int64 | 1,689.2 | 628.1 | 2.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,050.0 | 4,100.0 | 2.70× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,200.0 | 2,300.0 | 2.70× faster |
| array equal | 1,024 elements | 1,272.0 | 471.0 | 2.70× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 730.0 | 270.0 | 2.70× faster |
| Arguments: tobytes order | 512 × 3, float64 | 975.0 | 360.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 699.9 | 2.71× faster |
| Array method: sum | 1,024 elements | 567.1 | 208.8 | 2.72× faster |
| Array method: any | 3 elements | 728.0 | 268.0 | 2.72× faster |
| intp | scalar 1,024 | 204.5 | 75.0 | 2.73× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,000.0 | 2,200.0 | 2.73× faster |
| diag | 32 elements | 968.5 | 355.0 | 2.73× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 507.2 | 185.8 | 2.73× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,100.0 | 1,500.0 | 2.73× faster |
| array equal | 3 elements | 894.0 | 326.5 | 2.74× faster |
| 2D vector addition | indexed row, tuple as right operand | 510.7 | 186.5 | 2.74× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 800.0 | 2.75× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 514.0 | 186.9 | 2.75× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 3,300.0 | 2.76× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,500.0 | 2.76× faster |
| array equiv | 1,024 elements | 1,468.5 | 532.0 | 2.76× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 925.0 | 335.0 | 2.76× faster |
| allclose | 1,024 elements | 11,716.5 | 4,239.5 | 2.76× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 1,700.0 | 2.76× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 529.1 | 191.1 | 2.77× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,340.0 | 4,090.0 | 2.77× faster |
| linspace: endpoint=False | 512 samples | 2,830.0 | 1,020.0 | 2.77× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,695.4 | 610.3 | 2.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,500.0 | 899.9 | 2.78× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 504.3 | 181.3 | 2.78× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| Output reuse: copysign | 8 × 3, float64 | 390.0 | 140.0 | 2.79× faster |
| 2D vector addition | indexed row, tuple as left operand | 512.4 | 183.9 | 2.79× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,245.0 | 4,750.0 | 2.79× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,000.0 | 2,150.0 | 2.79× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 5,050.0 | 2.79× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,150.0 | 2,200.0 | 2.80× faster |
| unravel index | 1,024 elements | 1,966.0 | 703.0 | 2.80× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,250.0 | 2.80× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,250.0 | 2.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 700.0 | 250.0 | 2.80× faster |
| in-place right shift | 1,024 elements | 700.0 | 250.0 | 2.80× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 560.0 | 200.0 | 2.80× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,450.0 | 2,300.0 | 2.80× faster |
| 3D vector negation | pre-existing rows | 249.6 | 89.0 | 2.80× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,065.0 | 1,090.0 | 2.81× faster |
| int64 | scalar 1,024 | 209.5 | 74.5 | 2.81× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 3,800.0 | 2.82× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,800.0 | 2.82× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,000.0 | 355.0 | 2.82× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 534.3 | 189.5 | 2.82× faster |
| 2D vector negation | pre-existing rows | 249.4 | 88.4 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 506.2 | 179.0 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| where(condition): 2d | 512 × 2 | 4,280.0 | 1,510.0 | 2.83× faster |
| sign | 1,024 elements | 960.2 | 338.5 | 2.84× faster |
| matmul | 1,024 elements | 929.7 | 327.7 | 2.84× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 5,000.0 | 2.84× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 534.8 | 188.3 | 2.84× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,250.0 | 2,200.0 | 2.84× faster |
| 3D vector addition | indexed row, tuple as right operand | 535.6 | 188.3 | 2.84× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,550.0 | 2,300.0 | 2.85× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,700.0 | 2,000.0 | 2.85× faster |
| Arguments: index range | 8 × 3, float64 | 1,255.0 | 440.0 | 2.85× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,850.0 | 2,400.0 | 2.85× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,850.0 | 3,100.0 | 2.85× faster |
| Output reuse: var | 512 × 3, float64 | 13,210.0 | 4,625.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 699.9 | 2.86× faster |
| outer | 1,024 elements | 7,135.5 | 2,490.0 | 2.87× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 430.0 | 150.0 | 2.87× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 540.0 | 187.9 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,750.0 | 2,000.0 | 2.88× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,200.0 | 2.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| Array method: astype | 1,024 elements | 620.1 | 215.2 | 2.88× faster |
| eye | 32 × 32 | 1,017.5 | 353.0 | 2.88× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 261.0 | 90.5 | 2.88× faster |
| diag | 3 elements | 748.0 | 259.0 | 2.89× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 525.2 | 181.5 | 2.89× faster |
| log2 | 1,024 elements | 3,119.5 | 1,076.5 | 2.90× faster |
| log | 1,024 elements | 3,126.0 | 1,078.0 | 2.90× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,800.0 | 2,000.0 | 2.90× faster |
| 3D vector addition | indexed row, tuple as left operand | 538.9 | 185.8 | 2.90× faster |
| reshape | 3 elements | 466.5 | 160.5 | 2.91× faster |
| Output reuse: clip | 8 × 3, float64 | 1,250.0 | 430.0 | 2.91× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,480.0 | 1,540.0 | 2.91× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,501.0 | 3,952.5 | 2.91× faster |
| empty like | 1,024 elements | 351.0 | 120.5 | 2.91× faster |
| Output reuse: log | 512 × 3, float64 | 4,515.0 | 1,550.0 | 2.91× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 535.0 | 183.5 | 2.92× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 2,400.0 | 2.92× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,400.0 | 2.92× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| column stack | 3 elements | 1,260.0 | 428.5 | 2.94× faster |
| eye | 2 × 2 | 730.5 | 248.0 | 2.95× faster |
| clip | 1,024 elements | 1,918.7 | 651.2 | 2.95× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,175.0 | 4,470.0 | 2.95× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,270.0 | 770.0 | 2.95× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,060.0 | 2,390.0 | 2.95× faster |
| Arguments: var correction | 512 × 3, float64 | 13,255.0 | 4,480.0 | 2.96× faster |
| Output reuse: positive | 512 × 3, float64 | 785.0 | 265.0 | 2.96× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,335.0 | 4,500.0 | 2.96× faster |
| sort | 3 elements, non-monotonic | 593.0 | 200.0 | 2.96× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,000.0 | 2.97× faster |
| Arguments: index tuple | 8 × 3, float64 | 920.0 | 310.0 | 2.97× faster |
| log1p | 1,024 elements | 4,857.5 | 1,635.5 | 2.97× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,640.0 | 550.0 | 2.98× faster |
| isneginf | 1,024 elements | 1,262.0 | 421.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 750.0 | 3.00× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,340.0 | 780.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| in-place power | 3 elements | 300.0 | 100.0 | 3.00× faster |
| Output reuse: hypot | 8 × 3, float64 | 450.0 | 150.0 | 3.00× faster |
| squared distance | 1,024 elements | 1,360.0 | 452.0 | 3.01× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,040.0 | 1,340.0 | 3.01× faster |
| 2D vector addition | existing row, tuple as right operand | 413.6 | 137.1 | 3.02× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,510.0 | 500.0 | 3.02× faster |
| arctan2 | 1,024 elements | 8,671.1 | 2,865.4 | 3.03× faster |
| 2D vector subtraction | existing row, tuple as right operand | 416.7 | 137.6 | 3.03× faster |
| trace | 32 × 32 | 710.5 | 234.5 | 3.03× faster |
| Arguments: index tuple | 512 × 3, float64 | 940.0 | 310.0 | 3.03× faster |
| Output reuse: std | 512 × 3, float64 | 13,685.0 | 4,495.0 | 3.04× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,700.0 | 2,200.0 | 3.05× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,050.0 | 1,000.0 | 3.05× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 600.0 | 3.05× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,100.0 | 360.0 | 3.06× faster |
| vstack | 3 elements | 1,324.0 | 432.0 | 3.06× faster |
| Arguments: reshape copy | 8 × 3, float64 | 705.0 | 230.0 | 3.07× faster |
| random.rand | 3 elements | 396.0 | 129.0 | 3.07× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,845.0 | 600.0 | 3.08× faster |
| random.rand | 1,024 elements | 3,795.5 | 1,232.0 | 3.08× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 422.8 | 136.8 | 3.09× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 407.8 | 131.9 | 3.09× faster |
| matmul | 3 elements | 489.9 | 158.3 | 3.09× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,900.0 | 1,900.0 | 3.11× faster |
| 2D vector addition | existing row, tuple as left operand | 421.7 | 135.8 | 3.11× faster |
| 2D vector subtraction | existing row, tuple as left operand | 425.9 | 137.0 | 3.11× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 1,500.0 | 3.13× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,670.0 | 1,490.0 | 3.13× faster |
| vstack | 1,024 elements | 1,998.5 | 637.0 | 3.14× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 424.7 | 135.2 | 3.14× faster |
| Output reuse: left shift | 8 × 3, int64 | 440.0 | 140.0 | 3.14× faster |
| Arguments: take clip | 512 × 3, float64 | 3,710.0 | 1,180.0 | 3.14× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,360.0 | 750.0 | 3.15× faster |
| Arguments: searchsorted right | 8 elements | 630.0 | 200.0 | 3.15× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,000.0 | 1,900.0 | 3.16× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,550.0 | 490.0 | 3.16× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| trace | 1 × 3 | 696.0 | 219.5 | 3.17× faster |
| 3D vector subtraction | existing row, tuple as right operand | 445.1 | 139.7 | 3.19× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,790.0 | 4,320.0 | 3.19× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 800.0 | 250.0 | 3.20× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,420.0 | 1,380.0 | 3.20× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 410.7 | 128.0 | 3.21× faster |
| Arguments: std correction | 512 × 3, float64 | 13,845.0 | 4,310.0 | 3.21× faster |
| 3D vector addition | existing row, tuple as left operand | 444.6 | 138.3 | 3.21× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 899.9 | 3.22× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,960.0 | 4,330.0 | 3.22× faster |
| operator.matmul | 1,024 elements | 934.0 | 289.5 | 3.23× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 446.4 | 138.3 | 3.23× faster |
| diff | 3 elements | 1,254.5 | 388.5 | 3.23× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 444.3 | 136.8 | 3.25× faster |
| 3D vector subtraction | existing row, tuple as left operand | 448.9 | 138.2 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 650.0 | 200.0 | 3.25× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,235.0 | 380.0 | 3.25× faster |
| Output reuse: right shift | 8 × 3, int64 | 455.0 | 140.0 | 3.25× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,270.0 | 390.0 | 3.26× faster |
| 3D vector addition | existing row, tuple as right operand | 452.0 | 138.8 | 3.26× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,865.0 | 570.0 | 3.27× faster |
| determinant | 32 × 32 | 6,355.4 | 1,933.0 | 3.29× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 439.9 | 133.7 | 3.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 850.0 | 3.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,600.0 | 1,700.0 | 3.29× faster |
| linalg.det | 32 × 32 | 6,351.3 | 1,921.7 | 3.31× faster |
| diff | 1,024 elements | 1,547.0 | 467.5 | 3.31× faster |
| integer true divide | 3 elements, int64 | 534.2 | 160.8 | 3.32× faster |
| Arguments: unique equal nan | 512 elements | 7,715.0 | 2,320.0 | 3.33× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 6,100.0 | 3.33× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 999.9 | 300.0 | 3.33× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,000.0 | 3,900.0 | 3.33× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,000.0 | 3,900.0 | 3.33× faster |
| in-place left shift | 3 elements | 500.0 | 150.0 | 3.33× faster |
| cumprod | 1,024 elements | 4,248.6 | 1,272.5 | 3.34× faster |
| random.uniform | 1,024 elements | 4,612.0 | 1,380.5 | 3.34× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,050.0 | 6,000.0 | 3.34× faster |
| integer divide | 3 elements, int64 | 540.4 | 161.3 | 3.35× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,700.0 | 1,700.0 | 3.35× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 433.7 | 128.6 | 3.37× faster |
| count nonzero | 1,024 elements | 578.5 | 171.5 | 3.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,050.0 | 1,200.0 | 3.38× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,350.0 | 400.0 | 3.38× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 440.7 | 130.0 | 3.39× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 1,000.0 | 3.40× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| Output reuse: mean | 512 × 3, float64 | 5,250.0 | 1,540.0 | 3.41× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 700.0 | 3.43× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 490.0 | 3.43× faster |
| positive | 1,024 elements | 649.5 | 188.9 | 3.44× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,755.0 | 510.0 | 3.44× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,760.0 | 510.0 | 3.45× faster |
| meshgrid | two 32-element vectors | 7,012.5 | 2,030.5 | 3.45× faster |
| integer operator.matmul | 3 elements, int64 | 475.1 | 137.0 | 3.47× faster |
| rollaxis | 16 × 64 | 512.0 | 147.5 | 3.47× faster |
| Array protocol: iter | 3 int64 elements | 391.0 | 112.6 | 3.47× faster |
| dot | 1,024 elements | 837.1 | 241.0 | 3.47× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 950.0 | 3.47× faster |
| ravel multi index | 3 elements | 638.0 | 183.0 | 3.49× faster |
| rollaxis | 1 × 3 | 514.5 | 147.5 | 3.49× faster |
| inner | 1,024 elements | 968.0 | 277.5 | 3.49× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,230.0 | 1,210.0 | 3.50× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,650.0 | 1,330.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise xor | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place left shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| identity | 32 × 32 | 1,334.5 | 380.5 | 3.51× faster |
| Arguments: full like shape | 8 × 3, float64 | 810.0 | 230.0 | 3.52× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,950.0 | 1,120.0 | 3.53× faster |
| stack | 1,024 elements | 1,886.1 | 534.6 | 3.53× faster |
| take | 3 elements | 617.5 | 175.0 | 3.53× faster |
| sin | 1,024 elements | 4,113.7 | 1,165.4 | 3.53× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,075.0 | 2,000.0 | 3.54× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 2,600.0 | 3.54× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| vecdot | 3 elements | 448.5 | 126.5 | 3.55× faster |
| all | 1,024 elements | 1,557.4 | 439.1 | 3.55× faster |
| moveaxis | 16 × 64 | 1,693.0 | 476.5 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| Array protocol: iter | 1,024 int64 elements | 19,216.0 | 5,400.0 | 3.56× faster |
| Arguments: astype dtype | 512 × 3, float64 | 890.0 | 250.0 | 3.56× faster |
| Output reuse: prod | 512 × 3, float64 | 3,855.0 | 1,080.0 | 3.57× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 860.0 | 240.0 | 3.58× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,617.0 | 5,470.8 | 3.59× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,400.0 | 2,900.0 | 3.59× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,950.0 | 1,100.0 | 3.59× faster |
| Output reuse: stack | 8 × 3, float64 | 1,580.0 | 440.0 | 3.59× faster |
| broadcast arrays | 3 elements | 841.5 | 234.0 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 900.0 | 250.0 | 3.60× faster |
| broadcast arrays | 1,024 elements | 844.5 | 233.0 | 3.62× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,450.0 | 400.0 | 3.62× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,450.0 | 400.0 | 3.62× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 870.0 | 240.0 | 3.62× faster |
| cross | 1,024 × 3 | 16,352.0 | 4,506.7 | 3.63× faster |
| Output reuse: take | 512 × 3, float64 | 3,450.0 | 950.0 | 3.63× faster |
| distance | 1,024 elements | 1,806.6 | 496.6 | 3.64× faster |
| Output reuse: argmax | 8 × 3, float64 | 640.0 | 175.0 | 3.66× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 770.0 | 210.0 | 3.67× faster |
| flatnonzero | 3 elements | 768.5 | 209.5 | 3.67× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,810.0 | 2,670.0 | 3.67× faster |
| arcsinh | 1,024 elements | 6,709.5 | 1,825.5 | 3.68× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 2,500.0 | 3.68× faster |
| full like | 3 elements | 622.0 | 169.0 | 3.68× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 810.0 | 220.0 | 3.68× faster |
| squared length | 1,024 elements | 852.2 | 231.3 | 3.68× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 590.0 | 160.0 | 3.69× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,600.0 | 700.0 | 3.71× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 2,600.0 | 3.73× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,120.0 | 300.0 | 3.73× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,120.0 | 300.0 | 3.73× faster |
| identity | 2 × 2 | 1,034.5 | 276.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,650.0 | 440.0 | 3.75× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,520.0 | 1,470.0 | 3.76× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 1,300.0 | 3.77× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 1,300.0 | 3.77× faster |
| Arguments: ones like shape | 8 × 3, float64 | 830.0 | 220.0 | 3.77× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 900.0 | 3.78× faster |
| integer operator.true divide | 3 elements, int64 | 538.7 | 141.9 | 3.80× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,640.0 | 430.0 | 3.81× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,410.0 | 1,680.0 | 3.82× faster |
| full | 3 elements | 485.0 | 127.0 | 3.82× faster |
| Output reuse: argmin | 8 × 3, float64 | 650.0 | 170.0 | 3.82× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,570.0 | 410.0 | 3.83× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,950.0 | 2,850.0 | 3.84× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,690.0 | 1,220.0 | 3.84× faster |
| rad2deg | 1,024 elements | 1,210.8 | 314.7 | 3.85× faster |
| argmax | 1,024 elements | 1,211.0 | 314.0 | 3.86× faster |
| degrees | 1,024 elements | 1,218.3 | 315.6 | 3.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,100.0 | 799.9 | 3.88× faster |
| stack | 3 elements | 1,327.7 | 341.2 | 3.89× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,290.0 | 330.0 | 3.91× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,370.0 | 350.0 | 3.91× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,880.0 | 480.0 | 3.92× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.0 | 540.0 | 3.93× faster |
| ptp | 1,024 elements | 1,552.0 | 395.0 | 3.93× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,140.0 | 290.0 | 3.93× faster |
| interp.unordered | 3 elements | 641.0 | 163.0 | 3.93× faster |
| isposinf | 1,024 elements | 1,644.5 | 417.0 | 3.94× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 2,500.0 | 3.96× faster |
| broadcast shapes | 1,024 elements | 818.0 | 206.5 | 3.96× faster |
| Array protocol: repr | 1,024 int64 elements | 16,007.0 | 4,017.6 | 3.98× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,195.0 | 550.0 | 3.99× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 750.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 900.0 | 4.00× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 900.0 | 4.00× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,800.0 | 450.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 800.0 | 200.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| searchsorted | 3 elements | 588.0 | 147.0 | 4.00× faster |
| where | 3 elements | 509.9 | 126.7 | 4.02× faster |
| unique: return index | 512 elements | 13,240.0 | 3,280.0 | 4.04× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,370.0 | 1,330.0 | 4.04× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,620.0 | 400.0 | 4.05× faster |
| sin out | 512 elements | 2,720.0 | 670.0 | 4.06× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,050.0 | 750.0 | 4.07× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,850.0 | 700.0 | 4.07× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,490.0 | 1,340.0 | 4.10× faster |
| repeat | 3 elements | 576.0 | 140.5 | 4.10× faster |
| broadcast shapes | 3 elements | 850.0 | 207.0 | 4.11× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,850.0 | 450.0 | 4.11× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,650.0 | 400.0 | 4.12× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,780.0 | 430.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,765.0 | 1,150.0 | 4.14× faster |
| around | 1,024 elements | 883.5 | 213.0 | 4.15× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,700.0 | 3,300.0 | 4.15× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| Array method: all | 3 elements | 638.2 | 153.0 | 4.17× faster |
| operator.matmul | 3 elements | 493.5 | 118.0 | 4.18× faster |
| Array method: sum | 3 elements | 379.1 | 90.5 | 4.19× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,760.0 | 420.0 | 4.19× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.0 | 510.0 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| cumsum | 1,024 elements | 4,246.0 | 1,007.0 | 4.22× faster |
| moveaxis | 1 × 3 | 1,976.5 | 468.0 | 4.22× faster |
| interp | 3 elements | 657.0 | 155.5 | 4.23× faster |
| hypot | 1,024 elements | 3,041.9 | 717.4 | 4.24× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 800.0 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 850.0 | 200.0 | 4.25× faster |
| Array method: mean | 1,024 elements | 1,572.0 | 369.5 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| Array protocol: contains | 1,024 int64 elements | 1,115.9 | 259.4 | 4.30× faster |
| ix  | 1,024 elements | 1,462.6 | 339.4 | 4.31× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 600.0 | 4.33× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,295.0 | 760.0 | 4.34× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,050.0 | 700.0 | 4.36× faster |
| interp.unordered | 1,024 elements | 46,637.0 | 10,685.0 | 4.36× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| log10 | 1,024 elements | 4,707.0 | 1,074.0 | 4.38× faster |
| round | 1,024 elements | 810.5 | 184.4 | 4.40× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,350.0 | 760.0 | 4.41× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,205.0 | 500.0 | 4.41× faster |
| broadcast to | 1,024 elements | 1,486.0 | 336.0 | 4.42× faster |
| 2D vector cross product | pre-existing rows | 315.4 | 71.3 | 4.42× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,825.0 | 1,540.0 | 4.43× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,075.0 | 7,000.0 | 4.44× faster |
| hstack | 1,024 elements | 1,424.7 | 320.9 | 4.44× faster |
| expand dims | 1,024 elements | 1,029.0 | 231.0 | 4.45× faster |
| broadcast to | 3 elements | 1,480.0 | 332.0 | 4.46× faster |
| ix  | 3 elements | 1,461.9 | 326.5 | 4.48× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,350.0 | 300.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,350.0 | 300.0 | 4.50× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 3,000.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,250.0 | 500.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 400.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| Array method: any | 1,024 elements | 1,213.5 | 269.0 | 4.51× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,415.0 | 6,960.0 | 4.51× faster |
| expand dims | 3 elements | 1,038.5 | 230.0 | 4.52× faster |
| nansum | 1,024 elements, finite/NaN | 4,381.5 | 962.5 | 4.55× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 699.9 | 4.57× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,510.0 | 330.0 | 4.58× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,210.0 | 480.0 | 4.60× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,810.0 | 6,020.0 | 4.62× faster |
| Output reuse: logical and | 8 × 3, float64 | 930.0 | 200.0 | 4.65× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| argmin | 3 elements | 679.0 | 145.5 | 4.67× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,570.0 | 550.0 | 4.67× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,450.0 | 310.0 | 4.68× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,450.0 | 310.0 | 4.68× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,575.0 | 550.0 | 4.68× faster |
| ravel multi index | 1,024 elements | 3,680.0 | 779.5 | 4.72× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,560.0 | 330.0 | 4.73× faster |
| inner | 3 elements | 520.5 | 110.0 | 4.73× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,900.0 | 610.0 | 4.75× faster |
| fabs | 1,024 elements | 1,529.0 | 321.5 | 4.76× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,870.0 | 2,070.0 | 4.77× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,475.0 | 5,970.0 | 4.77× faster |
| std | 1,024 elements | 5,931.0 | 1,238.5 | 4.79× faster |
| argmax | 3 elements | 677.5 | 141.0 | 4.80× faster |
| Output reuse: stack | 512 × 3, float64 | 4,440.0 | 920.0 | 4.83× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,900.0 | 2,050.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| array split | 1,024 elements | 3,836.5 | 791.5 | 4.85× faster |
| split | 1,024 elements | 4,255.5 | 877.5 | 4.85× faster |
| around | 3 elements | 675.5 | 138.5 | 4.88× faster |
| array split | 3 elements | 3,311.5 | 676.0 | 4.90× faster |
| amin | 1,024 elements | 970.6 | 197.2 | 4.92× faster |
| split | 3 elements | 3,683.5 | 742.0 | 4.96× faster |
| sum | 1,024 elements | 1,086.5 | 218.7 | 4.97× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,935.0 | 590.0 | 4.97× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 600.0 | 5.00× faster |
| zeros like: dtype=bool | 8 elements | 750.0 | 150.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,500.0 | 1,100.0 | 5.00× faster |
| amax | 1,024 elements | 974.5 | 194.9 | 5.00× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,235.0 | 5,030.0 | 5.02× faster |
| argsort | 3 elements, non-monotonic | 778.0 | 155.0 | 5.02× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,255.0 | 5,020.0 | 5.03× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,670.0 | 330.0 | 5.06× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,385.0 | 470.0 | 5.07× faster |
| zeros like | 1,024 elements | 868.7 | 170.8 | 5.09× faster |
| nonzero | 1,024 elements | 2,957.0 | 580.5 | 5.09× faster |
| meshgrid | two 3-element vectors | 6,376.0 | 1,250.5 | 5.10× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,700.0 | 5.15× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,700.0 | 5.15× faster |
| flatnonzero | 1,024 elements | 3,353.0 | 650.5 | 5.15× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,860.0 | 360.0 | 5.17× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,800.0 | 4,980.0 | 5.18× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,880.0 | 4,970.0 | 5.21× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,525.0 | 1,060.0 | 5.21× faster |
| zeros like: dtype=int | 512 elements | 890.0 | 170.0 | 5.24× faster |
| zeros like: dtype=float | 512 elements | 890.0 | 170.0 | 5.24× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,150.0 | 600.0 | 5.25× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 600.0 | 5.25× faster |
| Output reuse: amax | 8 × 3, float64 | 1,315.0 | 250.0 | 5.26× faster |
| Output reuse: amin | 8 × 3, float64 | 1,320.0 | 250.0 | 5.28× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 2,650.0 | 5.28× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,750.0 | 5,060.0 | 5.29× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,000.0 | 5.30× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,755.0 | 5,040.0 | 5.31× faster |
| array | 1,024 elements | 20,973.0 | 3,949.2 | 5.31× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,600.0 | 300.0 | 5.33× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,600.0 | 5.35× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,290.0 | 615.0 | 5.35× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,915.0 | 5,030.0 | 5.35× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,500.0 | 840.0 | 5.36× faster |
| dot | 3 elements | 392.2 | 73.2 | 5.36× faster |
| Array method: mean | 3 elements | 1,326.5 | 247.5 | 5.36× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,700.0 | 5.37× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,700.0 | 5.37× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,150.0 | 400.0 | 5.38× faster |
| 3D vector dot product | pre-existing rows | 394.1 | 72.9 | 5.41× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,600.0 | 2,700.0 | 5.41× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,100.0 | 5,010.0 | 5.41× faster |
| Output reuse: radians | 512 × 3, float64 | 1,650.0 | 305.0 | 5.41× faster |
| interp | 1,024 elements | 4,787.0 | 881.0 | 5.43× faster |
| zeros like: dtype=int | 8 elements | 740.0 | 135.0 | 5.48× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,300.0 | 2,600.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 550.0 | 100.0 | 5.50× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,250.0 | 950.0 | 5.53× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,400.0 | 2,600.0 | 5.54× faster |
| Output reuse: logical xor | 8 × 3, float64 | 915.0 | 165.0 | 5.55× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 900.0 | 5.56× faster |
| 2D vector dot product | pre-existing rows | 398.3 | 71.6 | 5.56× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,560.0 | 460.0 | 5.57× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,600.0 | 5.58× faster |
| zeros like: dtype=bool | 512 elements | 810.0 | 145.0 | 5.59× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,600.0 | 1,000.0 | 5.60× faster |
| bincount | 1,024 elements | 1,552.0 | 277.0 | 5.60× faster |
| argwhere | 1,024 elements | 4,002.8 | 712.1 | 5.62× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,700.0 | 2,600.0 | 5.65× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 900.0 | 5.67× faster |
| radians | 1,024 elements | 1,209.5 | 213.0 | 5.68× faster |
| zeros like: dtype=float | 8 elements | 740.0 | 130.0 | 5.69× faster |
| deg2rad | 1,024 elements | 1,212.8 | 213.0 | 5.69× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,310.0 | 230.0 | 5.70× faster |
| round | 3 elements | 607.4 | 106.0 | 5.73× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,450.0 | 600.0 | 5.75× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,300.0 | 400.0 | 5.75× faster |
| Output reuse: logical or | 8 × 3, float64 | 920.0 | 160.0 | 5.75× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,285.0 | 395.0 | 5.78× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,605.0 | 450.0 | 5.79× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 550.0 | 5.82× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 600.0 | 5.83× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 15,200.0 | 2,600.0 | 5.85× faster |
| argmin | 1,024 elements | 1,208.5 | 206.5 | 5.85× faster |
| ones like | 3 elements | 753.0 | 128.5 | 5.86× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 900.0 | 5.89× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 900.0 | 5.89× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,250.0 | 550.0 | 5.91× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,100.0 | 185.0 | 5.95× faster |
| Output reuse: prod | 8 × 3, float64 | 1,165.0 | 195.0 | 5.97× faster |
| in-place bitwise xor | 3 elements | 599.9 | 100.0 | 6.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,800.0 | 300.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 1,000.0 | 6.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 550.0 | 6.00× faster |
| searchsorted | 1,024 elements | 9,525.5 | 1,587.0 | 6.00× faster |
| ones | 3 elements | 527.7 | 87.3 | 6.04× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,050.0 | 500.0 | 6.10× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,930.0 | 3,430.0 | 6.10× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,470.0 | 240.0 | 6.13× faster |
| diagflat | 32 elements | 2,519.0 | 410.0 | 6.14× faster |
| unique: return index | 8 elements | 2,705.0 | 440.0 | 6.15× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,050.0 | 170.0 | 6.18× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| ptp | 3 elements | 1,330.0 | 214.0 | 6.21× faster |
| Arguments: interp period | 8 elements | 5,855.0 | 940.0 | 6.23× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,780.0 | 285.0 | 6.25× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,500.0 | 400.0 | 6.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 400.0 | 6.25× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 400.0 | 6.25× faster |
| Output reuse: sum | 8 × 3, float64 | 1,190.0 | 190.0 | 6.26× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,700.0 | 430.0 | 6.28× faster |
| Output reuse: isneginf | 8 × 3, float64 | 850.0 | 135.0 | 6.30× faster |
| Arguments: unique options | 512 elements | 20,820.0 | 3,290.0 | 6.33× faster |
| Output reuse: any | 8 × 3, float64 | 1,215.0 | 190.0 | 6.39× faster |
| random.randint | 1,024 elements | 8,221.5 | 1,284.5 | 6.40× faster |
| cumsum | 3 elements | 871.0 | 136.0 | 6.40× faster |
| mean | 1,024 elements | 1,813.0 | 279.0 | 6.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 500.0 | 6.60× faster |
| isneginf | 3 elements | 862.5 | 130.5 | 6.61× faster |
| random.uniform | 3 elements | 1,118.0 | 169.0 | 6.62× faster |
| outer | 3 elements | 1,190.0 | 179.0 | 6.65× faster |
| prod | 3 elements | 913.5 | 136.5 | 6.69× faster |
| 3D vector squared length | pre-existing rows | 422.8 | 62.6 | 6.75× faster |
| squared length | 3 elements | 425.2 | 62.8 | 6.77× faster |
| linspace: dtype=int64 | 8 samples | 3,205.0 | 470.0 | 6.82× faster |
| Arguments: index memoryview | 8 × 3, float64 | 960.0 | 140.0 | 6.86× faster |
| 2D vector squared length | pre-existing rows | 423.1 | 61.7 | 6.86× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,610.0 | 380.0 | 6.87× faster |
| clip | 3 elements | 1,169.9 | 170.1 | 6.88× faster |
| Output reuse: any | 512 × 3, float64 | 4,310.0 | 625.0 | 6.90× faster |
| hstack | 3 elements | 965.2 | 139.5 | 6.92× faster |
| tile | 1,024 elements | 2,172.5 | 313.5 | 6.93× faster |
| interp.periodic | 3 elements | 5,639.5 | 806.0 | 7.00× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,900.0 | 1,700.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,940.0 | 420.0 | 7.00× faster |
| any | 3 elements | 1,186.5 | 169.0 | 7.02× faster |
| diagflat | 3 elements | 2,213.0 | 315.0 | 7.03× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,605.0 | 370.0 | 7.04× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,620.0 | 230.0 | 7.04× faster |
| Output reuse: all | 8 × 3, float64 | 1,200.0 | 170.0 | 7.06× faster |
| zeros like | 3 elements | 683.0 | 96.7 | 7.06× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 14,073.5 | 1,986.5 | 7.08× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,140.0 | 160.0 | 7.12× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,220.0 | 170.0 | 7.18× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 700.0 | 7.29× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,020.0 | 140.0 | 7.29× faster |
| linspace: dtype=float64 | 8 samples | 2,780.0 | 380.0 | 7.32× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,490.0 | 1,670.0 | 7.48× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,780.0 | 1,705.0 | 7.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,450.0 | 1,650.0 | 7.55× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 700.0 | 7.57× faster |
| cumprod | 3 elements | 811.7 | 104.7 | 7.75× faster |
| amax | 3 elements | 845.4 | 108.6 | 7.78× faster |
| amin | 3 elements | 848.4 | 108.6 | 7.81× faster |
| indices | 2 × 2 | 1,542.0 | 196.5 | 7.85× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,050.0 | 1,500.0 | 8.03× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,100.0 | 260.0 | 8.08× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,215.0 | 150.0 | 8.10× faster |
| linspace: dtype=bool | 8 samples | 3,000.0 | 370.0 | 8.11× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 130.0 | 8.15× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 300.0 | 8.33× faster |
| isposinf | 3 elements | 1,054.5 | 126.0 | 8.37× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,300.0 | 155.0 | 8.39× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,740.0 | 205.0 | 8.49× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,400.0 | 400.0 | 8.50× faster |
| roll | 1,024 elements | 3,911.0 | 453.0 | 8.63× faster |
| sum | 3 elements | 883.4 | 101.6 | 8.69× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,740.0 | 200.0 | 8.70× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 750.0 | 8.80× faster |
| 3D vector squared distance | pre-existing rows | 664.1 | 75.1 | 8.84× faster |
| linspace: endpoint=False | 8 samples | 2,395.0 | 270.0 | 8.87× faster |
| squared distance | 3 elements | 668.8 | 75.2 | 8.89× faster |
| linspace: retstep=True | 8 samples | 2,590.0 | 290.0 | 8.93× faster |
| linspace | 1,024 elements | 3,164.8 | 353.4 | 8.96× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 400.0 | 9.00× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,330.0 | 370.0 | 9.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| 2D vector squared distance | pre-existing rows | 662.8 | 72.1 | 9.19× faster |
| 3D vector distance | pre-existing rows | 1,081.8 | 116.7 | 9.27× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 700.0 | 9.29× faster |
| distance | 3 elements | 1,081.5 | 116.2 | 9.31× faster |
| 2D vector distance | pre-existing rows | 1,079.7 | 115.3 | 9.36× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 400.0 | 9.50× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,190.0 | 230.0 | 9.52× faster |
| any | 1,024 elements | 1,626.5 | 170.5 | 9.54× faster |
| nansum | 3 elements, finite/NaN | 2,203.0 | 230.5 | 9.56× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,200.0 | 230.0 | 9.57× faster |
| all | 3 elements | 1,055.5 | 109.2 | 9.67× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,915.0 | 810.0 | 9.77× faster |
| Output reuse: all | 512 × 3, float64 | 4,610.0 | 470.0 | 9.81× faster |
| mean | 3 elements | 1,589.5 | 161.5 | 9.84× faster |
| linalg.norm | 3 elements | 778.2 | 78.7 | 9.89× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,950.0 | 700.0 | 9.93× faster |
| 3D vector length (norm) | pre-existing rows | 785.5 | 78.7 | 9.98× faster |
| random.randint | 3 elements | 2,348.5 | 231.0 | 10.17× faster |
| 2D vector length (norm) | pre-existing rows | 787.5 | 76.7 | 10.27× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,380.0 | 1,300.0 | 10.29× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,750.0 | 170.0 | 10.29× faster |
| determinant | 3 × 3 | 1,408.7 | 136.7 | 10.31× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,870.0 | 180.0 | 10.39× faster |
| linalg.det | 3 × 3 | 1,433.9 | 137.5 | 10.43× faster |
| Output reuse: mean | 8 × 3, float64 | 2,220.0 | 210.0 | 10.57× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 650.0 | 10.62× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,500.0 | 499.9 | 11.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 600.0 | 11.50× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 600.0 | 11.50× faster |
| tile | 3 elements | 1,663.0 | 142.0 | 11.71× faster |
| unique: return counts | 8 elements | 4,735.0 | 400.0 | 11.84× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,560.0 | 130.0 | 12.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,100.0 | 500.0 | 12.20× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,100.0 | 500.0 | 12.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,100.0 | 500.0 | 12.20× faster |
| Output reuse: var | 8 × 3, float64 | 5,150.0 | 420.0 | 12.26× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,640.0 | 210.0 | 12.57× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,300.0 | 500.0 | 12.60× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,750.0 | 2,120.0 | 12.62× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,785.0 | 2,120.0 | 12.63× faster |
| argwhere | 3 elements | 1,369.3 | 106.8 | 12.82× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,450.0 | 500.0 | 12.90× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,100.0 | 2,100.0 | 12.90× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 500.0 | 13.00× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,175.0 | 2,090.0 | 13.00× faster |
| normalize | 3 elements | 1,199.1 | 92.0 | 13.03× faster |
| nanmax | 3 elements, finite/NaN | 1,639.0 | 125.0 | 13.11× faster |
| Output reuse: std | 8 × 3, float64 | 5,540.0 | 420.0 | 13.19× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,600.0 | 500.0 | 13.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| roll | 3 elements | 3,548.0 | 268.0 | 13.24× faster |
| 3D vector normalization | pre-existing rows | 1,226.4 | 91.8 | 13.36× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,230.0 | 610.0 | 13.49× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,915.0 | 140.0 | 13.68× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,500.0 | 400.0 | 13.75× faster |
| nanmin | 3 elements, finite/NaN | 1,664.0 | 120.5 | 13.81× faster |
| 2D vector normalization | pre-existing rows | 1,241.8 | 89.9 | 13.81× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,515.0 | 180.0 | 13.97× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,270.0 | 520.0 | 13.98× faster |
| linspace | 3 elements | 2,436.6 | 173.7 | 14.03× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,800.0 | 400.0 | 14.50× faster |
| Array protocol: contains | 3 int64 elements | 881.3 | 59.1 | 14.91× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,650.0 | 1,980.0 | 14.97× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 400.0 | 15.00× faster |
| Arguments: unique equal nan | 8 elements | 4,700.0 | 310.0 | 15.16× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,100.0 | 400.0 | 15.25× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,100.0 | 400.0 | 15.25× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,890.0 | 1,610.0 | 15.46× faster |
| random.seed | seed value | 1,425.0 | 92.0 | 15.49× faster |
| Arguments: unique options | 8 elements | 8,240.0 | 530.0 | 15.55× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,295.0 | 1,940.0 | 15.62× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,100.0 | 1,600.0 | 15.69× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 350.0 | 16.00× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,555.0 | 1,580.0 | 16.17× faster |
| Arguments: var correction | 8 × 3, float64 | 5,270.0 | 320.0 | 16.47× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,740.0 | 1,560.0 | 16.50× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,445.0 | 330.0 | 16.50× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,225.0 | 1,990.0 | 16.70× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,580.0 | 1,960.0 | 17.13× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,285.0 | 300.0 | 17.62× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,660.0 | 310.0 | 18.26× faster |
| Arguments: std correction | 8 × 3, float64 | 5,600.0 | 300.0 | 18.67× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,610.0 | 295.0 | 19.02× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,150.0 | 300.0 | 20.50× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,040.0 | 840.0 | 21.48× faster |
| std | 3 elements | 4,951.0 | 207.5 | 23.86× faster |
| unique | 3 elements | 4,900.0 | 192.0 | 25.52× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,280.0 | 660.0 | 26.18× faster |
| isclose | 3 elements | 8,050.0 | 272.0 | 29.60× faster |
| unique: axis=0, return index | 8 × 2 | 13,870.0 | 410.0 | 33.83× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,335.0 | 550.0 | 35.15× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 187,330.0 | 5,245.0 | 35.72× faster |
| unique: axis=0, return counts | 512 × 2 | 135,940.0 | 3,790.0 | 35.87× faster |
| unique: axis=0, return counts | 8 × 2 | 15,835.0 | 435.0 | 36.40× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 152,895.0 | 3,795.0 | 40.29× faster |
| unique: axis=0, return index | 512 × 2 | 144,955.0 | 3,470.0 | 41.77× faster |
| allclose | 3 elements | 9,135.5 | 195.5 | 46.73× faster |
| 3D vector cross product | pre-existing rows | 9,775.5 | 98.3 | 99.45× faster |
| cross | 3 elements | 9,901.0 | 98.1 | 100.93× faster |
| Array protocol: repr | 3 int64 elements | 11,416.0 | 86.2 | 132.44× faster |
| coplanar | 4 points | 12,240.5 | 66.5 | 184.07× faster |
| coplanar | 1,024 points | 745,044.5 | 988.5 | 753.71× faster |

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

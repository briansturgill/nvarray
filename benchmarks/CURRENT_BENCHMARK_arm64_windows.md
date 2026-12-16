# nvarray full benchmark (arm64, windows)

**2026-12-16 03:14 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **2.67× faster** · Average nvarray vs NumPy: **4.33× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 76.5 | 82.0 | 1.07× slower |
| asarray **NumPy wins** | 3 elements | 77.0 | 82.0 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 76.5 | 80.5 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 77.0 | 80.5 | 1.05× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.4 | 51.6 | 1.00× slower |
| Array protocol: len | 3 int64 elements | 51.4 | 51.4 | same speed |
| Array method: tobytes | 1,024 elements | 197.2 | 194.1 | 1.02× faster |
| Array method: tolist | 3 elements | 100.2 | 98.4 | 1.02× faster |
| Array method: tobytes | 3 elements | 81.2 | 77.5 | 1.05× faster |
| Array method: reshape | 1,024 elements | 138.0 | 130.4 | 1.06× faster |
| Arguments: array copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Arguments: array copy | 8 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 55,711.0 | 49,629.5 | 1.12× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 112.0 | 99.5 | 1.13× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,465.5 | 44,763.5 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 155.5 | 136.0 | 1.14× faster |
| Array method: tolist | 1,024 elements | 11,739.5 | 10,166.5 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,418.9 | 1,228.5 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 214.0 | 185.0 | 1.16× faster |
| Array method: reshape | 3 elements | 138.0 | 116.4 | 1.19× faster |
| Array method: transpose | 1,024 elements | 177.0 | 148.5 | 1.19× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Array method: transpose | 3 elements | 183.5 | 149.0 | 1.23× faster |
| Array method: ravel | 1,024 elements | 98.6 | 78.9 | 1.25× faster |
| Array method: ravel | 3 elements | 98.9 | 78.8 | 1.26× faster |
| power | 3 elements | 269.3 | 212.8 | 1.27× faster |
| integer absolute | 1,024 elements, int64 | 414.9 | 326.5 | 1.27× faster |
| pow | 3 elements | 269.9 | 212.2 | 1.27× faster |
| add | 3 elements | 251.7 | 197.5 | 1.27× faster |
| right shift | 1,024 elements | 517.2 | 405.3 | 1.28× faster |
| integer abs | 1,024 elements, int64 | 417.7 | 326.4 | 1.28× faster |
| subtract | 3 elements | 248.6 | 193.9 | 1.28× faster |
| true divide | 1,024 elements | 479.4 | 369.0 | 1.30× faster |
| left shift | 1,024 elements | 504.8 | 388.4 | 1.30× faster |
| Output reuse: degrees | 8 × 3, float64 | 260.0 | 200.0 | 1.30× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,617.0 | 1,242.1 | 1.30× faster |
| Output reuse: sqrt | 512 × 3, float64 | 770.0 | 590.0 | 1.31× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,263.5 | 39,217.5 | 1.31× faster |
| divide | 1,024 elements | 482.7 | 368.2 | 1.31× faster |
| multiply | 3 elements | 249.9 | 190.1 | 1.31× faster |
| remainder | 3 elements | 271.4 | 205.8 | 1.32× faster |
| float64 | scalar 3 | 104.0 | 78.5 | 1.32× faster |
| float64 | scalar 1,024 | 104.0 | 78.5 | 1.32× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 46,955.0 | 35,385.5 | 1.33× faster |
| mod | 3 elements | 270.3 | 203.5 | 1.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 1,200.0 | 1.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,200.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 300.0 | 1.33× faster |
| operator.divmod | 1,024 elements | 1,936.1 | 1,446.7 | 1.34× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,352.1 | 1,010.2 | 1.34× faster |
| frombuffer.writable | 1,024 elements | 161.5 | 120.5 | 1.34× faster |
| integer divmod | 1,024 elements, int64 | 1,909.8 | 1,424.1 | 1.34× faster |
| frombuffer.writable | 3 elements | 161.0 | 120.0 | 1.34× faster |
| isinf | 1,024 elements | 419.5 | 311.5 | 1.35× faster |
| integer operator.absolute | 1,024 elements, int64 | 429.7 | 317.9 | 1.35× faster |
| Output reuse: logical not | 512 × 3, float64 | 840.0 | 620.0 | 1.35× faster |
| operator.right shift | 1,024 elements | 529.3 | 390.6 | 1.36× faster |
| isnan | 1,024 elements | 421.0 | 309.5 | 1.36× faster |
| zeros | 1,024 elements | 230.1 | 169.0 | 1.36× faster |
| nvarray | 3 elements | 119.9 | 88.0 | 1.36× faster |
| integer minimum | 1,024 elements, int64 | 507.0 | 371.0 | 1.37× faster |
| integer maximum | 1,024 elements, int64 | 506.0 | 370.2 | 1.37× faster |
| operator.left shift | 1,024 elements | 513.3 | 374.5 | 1.37× faster |
| zeros | 3 elements | 119.7 | 86.8 | 1.38× faster |
| iterable | 3 elements | 108.0 | 78.0 | 1.38× faster |
| iterable | 1,024 elements | 108.0 | 78.0 | 1.38× faster |
| integer floor divide | 1,024 elements, int64 | 1,392.6 | 1,005.1 | 1.39× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,820.0 | 4,150.0 | 1.40× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,825.0 | 4,150.0 | 1.40× faster |
| Arguments: bincount weights | 512 elements | 1,060.0 | 755.0 | 1.40× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,890.0 | 11,270.0 | 1.41× faster |
| maximum | 1,024 elements | 487.0 | 345.4 | 1.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,700.0 | 1.41× faster |
| Output reuse: divmod | 8 × 3, float64 | 890.0 | 630.0 | 1.41× faster |
| minimum | 1,024 elements | 489.0 | 345.6 | 1.41× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 1,200.0 | 1.42× faster |
| Output reuse: trunc | 512 × 3, float64 | 440.0 | 310.0 | 1.42× faster |
| frombuffer | 3 elements | 165.5 | 116.5 | 1.42× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,715.0 | 11,050.0 | 1.42× faster |
| operator.floordiv | 1,024 elements | 1,410.7 | 989.3 | 1.43× faster |
| empty | 3 elements | 120.6 | 84.5 | 1.43× faster |
| integer not equal | 1,024 elements, int64 | 456.1 | 317.7 | 1.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| frombuffer | 1,024 elements | 168.0 | 116.5 | 1.44× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,670.0 | 10,850.0 | 1.44× faster |
| Output reuse: logical not | 8 × 3, float64 | 260.0 | 180.0 | 1.44× faster |
| nvarray | 1,024 elements | 231.5 | 160.1 | 1.45× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 970.0 | 670.0 | 1.45× faster |
| fmax | 1,024 elements | 529.0 | 361.5 | 1.46× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,500.0 | 1.47× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,700.0 | 1.47× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,700.0 | 1.47× faster |
| Output reuse: square | 8 × 3, float64 | 250.0 | 170.0 | 1.47× faster |
| fmin | 1,024 elements | 530.0 | 359.0 | 1.48× faster |
| trunc | 3 elements | 261.5 | 176.0 | 1.49× faster |
| 3D vector addition | pre-existing rows | 263.3 | 176.9 | 1.49× faster |
| divide | 3 elements | 244.3 | 164.1 | 1.49× faster |
| fmin.different | 1,024 elements | 499.0 | 335.0 | 1.49× faster |
| true divide | 3 elements | 245.8 | 164.5 | 1.49× faster |
| 2D vector addition | pre-existing rows | 262.1 | 175.1 | 1.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 2,600.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 270.0 | 180.0 | 1.50× faster |
| floor divide | 3 elements | 272.2 | 181.2 | 1.50× faster |
| 3D vector component-wise multiplication | pre-existing rows | 261.0 | 173.6 | 1.50× faster |
| 3D vector subtraction | pre-existing rows | 262.7 | 174.7 | 1.50× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,170.0 | 1,440.0 | 1.51× faster |
| Array method: all | 1,024 elements | 1,148.0 | 757.5 | 1.52× faster |
| 2D vector component-wise multiplication | pre-existing rows | 261.5 | 171.5 | 1.52× faster |
| 2D vector subtraction | pre-existing rows | 262.4 | 172.0 | 1.53× faster |
| integer less | 1,024 elements, int64 | 428.2 | 280.5 | 1.53× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,600.0 | 1,700.0 | 1.53× faster |
| integer equal | 1,024 elements, int64 | 430.5 | 280.9 | 1.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,500.0 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,500.0 | 1.53× faster |
| interp.periodic | 1,024 elements | 25,342.5 | 16,471.0 | 1.54× faster |
| square | 3 elements | 258.5 | 168.0 | 1.54× faster |
| negative | 1,024 elements | 406.3 | 264.0 | 1.54× faster |
| integer less equal | 1,024 elements, int64 | 433.6 | 280.8 | 1.54× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 450.0 | 290.0 | 1.55× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 450.0 | 290.0 | 1.55× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 450.0 | 290.0 | 1.55× faster |
| Output reuse: square | 512 × 3, float64 | 450.0 | 290.0 | 1.55× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,254.8 | 1,451.3 | 1.55× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,730.0 | 2,400.0 | 1.55× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,600.0 | 8,100.0 | 1.56× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,600.0 | 8,100.0 | 1.56× faster |
| sin out | 8 elements | 280.0 | 180.0 | 1.56× faster |
| integer greater equal | 1,024 elements, int64 | 435.8 | 280.1 | 1.56× faster |
| pow | 1,024 elements | 6,816.0 | 4,374.7 | 1.56× faster |
| Output reuse: radians | 8 × 3, float64 | 265.0 | 170.0 | 1.56× faster |
| empty | 1,024 elements | 141.6 | 90.8 | 1.56× faster |
| ndim | 1,024 elements | 152.0 | 97.0 | 1.57× faster |
| Output reuse: exp | 8 × 3, float64 | 290.0 | 185.0 | 1.57× faster |
| sqrt | 1,024 elements | 612.0 | 390.4 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,100.0 | 700.0 | 1.57× faster |
| array | 3 elements | 220.8 | 140.2 | 1.57× faster |
| integer greater | 1,024 elements, int64 | 442.1 | 280.5 | 1.58× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 670.0 | 425.0 | 1.58× faster |
| ndim | 3 elements | 153.0 | 97.0 | 1.58× faster |
| absolute | 1,024 elements | 418.8 | 265.4 | 1.58× faster |
| power | 1,024 elements | 6,824.5 | 4,312.7 | 1.58× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 665.0 | 420.0 | 1.58× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 665.0 | 420.0 | 1.58× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| abs | 1,024 elements | 420.4 | 264.6 | 1.59× faster |
| squeeze | 1 × 3 | 247.5 | 155.5 | 1.59× faster |
| copysign | 3 elements | 282.0 | 177.0 | 1.59× faster |
| integer operator.not equal | 1,024 elements, int64 | 481.4 | 301.8 | 1.60× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,879.6 | 2,430.0 | 1.60× faster |
| integer add | 3 elements, int64 | 247.7 | 155.0 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 250.0 | 1.60× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| Output reuse: arctan | 8 × 3, float64 | 320.0 | 200.0 | 1.60× faster |
| Output reuse: signbit | 512 × 3, float64 | 400.0 | 250.0 | 1.60× faster |
| flip | 1,024 elements | 336.5 | 210.0 | 1.60× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,200.0 | 7,600.0 | 1.61× faster |
| Output reuse: rint | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| round.decimals | 1,024 elements | 2,174.0 | 1,352.0 | 1.61× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| around.decimals | 1,024 elements | 2,131.5 | 1,318.5 | 1.62× faster |
| fabs | 3 elements | 260.5 | 161.0 | 1.62× faster |
| Output reuse: minimum | 512 × 3, float64 | 890.0 | 550.0 | 1.62× faster |
| var | 1,024 elements | 5,535.0 | 3,418.5 | 1.62× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,800.0 | 1,110.0 | 1.62× faster |
| Output reuse: round | 512 × 3, float64 | 860.0 | 530.0 | 1.62× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,500.0 | 7,700.0 | 1.62× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 800.0 | 1.62× faster |
| Output reuse: trunc | 8 × 3, float64 | 260.0 | 160.0 | 1.62× faster |
| var | 3 elements | 4,623.5 | 2,843.5 | 1.63× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,850.0 | 7,900.0 | 1.63× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,350.0 | 1.63× faster |
| Output reuse: log | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| Output reuse: log2 | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,900.0 | 7,900.0 | 1.63× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 2,200.0 | 1.64× faster |
| Arguments: transpose axes | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,800.0 | 1,700.0 | 1.65× faster |
| where(condition): 1d | 8 elements | 280.0 | 170.0 | 1.65× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,800.0 | 1,700.0 | 1.65× faster |
| fmin | 3 elements | 287.5 | 174.0 | 1.65× faster |
| Arguments: fromiter count | 8 Python integers | 480.0 | 290.0 | 1.66× faster |
| arange | 1,024 elements | 441.0 | 266.1 | 1.66× faster |
| trunc | 1,024 elements | 454.0 | 273.0 | 1.66× faster |
| fmax | 3 elements | 292.0 | 175.5 | 1.66× faster |
| Array method: copy | 3 elements | 163.4 | 98.1 | 1.67× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| sqrt out | 512 elements | 450.0 | 270.0 | 1.67× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,300.0 | 780.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| in-place floor divide | 3 elements | 500.0 | 300.0 | 1.67× faster |
| Arguments: empty like shape | 512 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| Output reuse: maximum | 512 × 3, float64 | 900.0 | 540.0 | 1.67× faster |
| empty like | 3 elements | 208.0 | 124.5 | 1.67× faster |
| integer floor divide | 3 elements, int64 | 247.7 | 148.2 | 1.67× faster |
| degrees | 3 elements | 231.3 | 138.2 | 1.67× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,340.0 | 800.0 | 1.68× faster |
| Output reuse: divide | 512 × 3, float64 | 670.0 | 400.0 | 1.68× faster |
| Output reuse: clip | 512 × 3, float64 | 2,250.0 | 1,340.0 | 1.68× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,250.0 | 1.68× faster |
| logical not | 1,024 elements | 671.7 | 399.5 | 1.68× faster |
| integer subtract | 3 elements, int64 | 247.1 | 146.9 | 1.68× faster |
| vecdot | 1,024 elements | 882.0 | 524.0 | 1.68× faster |
| rint | 3 elements | 250.0 | 148.5 | 1.68× faster |
| flip | 3 elements | 346.0 | 205.5 | 1.68× faster |
| Output reuse: expm1 | 8 × 3, float64 | 320.0 | 190.0 | 1.68× faster |
| Output reuse: floor | 512 × 3, float64 | 455.0 | 270.0 | 1.69× faster |
| Array method: flatten | 3 elements | 166.7 | 98.6 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| integer operator.greater equal | 1,024 elements, int64 | 450.2 | 265.8 | 1.69× faster |
| integer multiply | 3 elements, int64 | 247.7 | 146.1 | 1.70× faster |
| integer operator.greater | 1,024 elements, int64 | 450.3 | 265.3 | 1.70× faster |
| sinh | 3 elements | 264.0 | 155.5 | 1.70× faster |
| Output reuse: ceil | 512 × 3, float64 | 450.0 | 265.0 | 1.70× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,900.0 | 1,700.0 | 1.71× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,700.0 | 1.71× faster |
| integer operator.less | 1,024 elements, int64 | 455.4 | 266.9 | 1.71× faster |
| ones | 1,024 elements | 713.9 | 417.5 | 1.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 350.0 | 1.71× faster |
| Output reuse: sinh | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| rad2deg | 3 elements | 228.6 | 133.3 | 1.71× faster |
| atleast 1d | 3 elements | 226.0 | 131.5 | 1.72× faster |
| integer operator.less equal | 1,024 elements, int64 | 455.3 | 264.8 | 1.72× faster |
| integer operator.equal | 1,024 elements, int64 | 455.2 | 264.7 | 1.72× faster |
| where(condition): 2d | 8 × 2 | 430.0 | 250.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,400.0 | 1.72× faster |
| expm1 | 3 elements | 258.0 | 149.5 | 1.73× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,500.0 | 1.73× faster |
| atleast 1d | 1,024 elements | 227.5 | 131.5 | 1.73× faster |
| Output reuse: abs | 512 × 3, float64 | 450.0 | 260.0 | 1.73× faster |
| log10 | 3 elements | 256.5 | 148.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,500.0 | 1.73× faster |
| fmin.different | 3 elements | 258.5 | 149.0 | 1.73× faster |
| arcsinh | 3 elements | 275.0 | 158.5 | 1.74× faster |
| integer subtract | 1,024 elements, int64 | 461.3 | 265.6 | 1.74× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 330.0 | 190.0 | 1.74× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,530.0 | 880.0 | 1.74× faster |
| square | 1,024 elements | 437.0 | 251.0 | 1.74× faster |
| fromiter | 3 elements | 397.0 | 228.0 | 1.74× faster |
| left shift | 3 elements | 250.4 | 143.8 | 1.74× faster |
| arctan | 3 elements | 263.0 | 151.0 | 1.74× faster |
| log1p | 3 elements | 264.0 | 151.5 | 1.74× faster |
| arcsin | 3 elements | 262.5 | 150.5 | 1.74× faster |
| size | 1,024 elements | 180.0 | 103.0 | 1.75× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 400.0 | 1.75× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 200.0 | 1.75× faster |
| size | 3 elements | 183.0 | 104.5 | 1.75× faster |
| add | 1,024 elements | 484.1 | 275.4 | 1.76× faster |
| integer remainder | 3 elements, int64 | 248.9 | 141.5 | 1.76× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,700.0 | 7,200.0 | 1.76× faster |
| Output reuse: amax | 512 × 3, float64 | 9,300.0 | 5,270.0 | 1.76× faster |
| Array protocol: unpickle | 3 int64 elements | 1,948.5 | 1,104.1 | 1.76× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,900.0 | 7,300.0 | 1.77× faster |
| Arguments: searchsorted right | 512 elements | 655.0 | 370.0 | 1.77× faster |
| right shift | 3 elements | 249.9 | 141.1 | 1.77× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,300.0 | 7,500.0 | 1.77× faster |
| integer power | 3 elements, int64 | 248.0 | 139.8 | 1.77× faster |
| integer mod | 3 elements, int64 | 249.6 | 140.7 | 1.77× faster |
| Output reuse: tan | 512 × 3, float64 | 4,560.0 | 2,570.0 | 1.77× faster |
| radians | 3 elements | 229.7 | 129.3 | 1.78× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 450.0 | 1.78× faster |
| deg2rad | 3 elements | 229.9 | 129.3 | 1.78× faster |
| subtract | 1,024 elements | 480.5 | 269.7 | 1.78× faster |
| isfinite | 1,024 elements | 421.0 | 236.0 | 1.78× faster |
| diagonal | 1 × 3 | 455.0 | 255.0 | 1.78× faster |
| multiply | 1,024 elements | 479.1 | 268.3 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 2,800.0 | 1.79× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,400.0 | 7,500.0 | 1.79× faster |
| 3D vector component-wise division | pre-existing rows | 258.1 | 144.4 | 1.79× faster |
| integer pow | 3 elements, int64 | 249.5 | 139.5 | 1.79× faster |
| logical xor | 3 elements | 250.7 | 140.0 | 1.79× faster |
| bitwise and | 1,024 elements | 461.6 | 257.7 | 1.79× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| Output reuse: log1p | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| Output reuse: negative | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| log2 | 3 elements | 257.5 | 143.0 | 1.80× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,550.0 | 1.81× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 560.0 | 310.0 | 1.81× faster |
| integer equal | 3 elements, int64 | 247.8 | 137.1 | 1.81× faster |
| copysign | 1,024 elements | 714.0 | 395.0 | 1.81× faster |
| Array method: astype | 3 elements | 203.4 | 112.4 | 1.81× faster |
| logical or | 3 elements | 254.4 | 140.5 | 1.81× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,775.0 | 8,710.0 | 1.81× faster |
| bitwise or | 1,024 elements | 472.2 | 260.4 | 1.81× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 780.0 | 430.0 | 1.81× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,700.0 | 7,000.0 | 1.81× faster |
| integer less | 3 elements, int64 | 248.4 | 136.9 | 1.81× faster |
| Array method: prod | 1,024 elements | 1,688.5 | 930.0 | 1.82× faster |
| bitwise xor | 1,024 elements | 469.7 | 258.4 | 1.82× faster |
| integer less equal | 3 elements, int64 | 249.5 | 137.1 | 1.82× faster |
| 2D vector component-wise division | pre-existing rows | 258.8 | 142.2 | 1.82× faster |
| Output reuse: greater | 512 × 3, float64 | 765.0 | 420.0 | 1.82× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 310.0 | 170.0 | 1.82× faster |
| Array method: copy | 1,024 elements | 335.2 | 183.7 | 1.82× faster |
| integer greater | 3 elements, int64 | 250.3 | 137.1 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,150.0 | 1.83× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 2,300.0 | 1.83× faster |
| full | 1,024 elements | 663.0 | 363.0 | 1.83× faster |
| floor divide | 1,024 elements | 7,512.7 | 4,111.8 | 1.83× faster |
| integer not equal | 3 elements, int64 | 250.7 | 137.2 | 1.83× faster |
| bitwise and | 3 elements | 249.8 | 136.7 | 1.83× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 550.0 | 300.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: equal | 512 × 3, float64 | 770.0 | 420.0 | 1.83× faster |
| Output reuse: less | 512 × 3, float64 | 770.0 | 420.0 | 1.83× faster |
| bincount | 3 elements | 271.0 | 147.5 | 1.84× faster |
| Array method: flatten | 1,024 elements | 337.5 | 183.6 | 1.84× faster |
| diagonal | 32 × 32 | 471.0 | 256.0 | 1.84× faster |
| Output reuse: invert | 512 × 3, int64 | 460.0 | 250.0 | 1.84× faster |
| operator.divmod | 3 elements | 565.1 | 306.5 | 1.84× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,200.0 | 7,150.0 | 1.85× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,200.0 | 7,150.0 | 1.85× faster |
| Output reuse: sqrt | 8 × 3, float64 | 240.0 | 130.0 | 1.85× faster |
| bitwise or | 3 elements | 252.5 | 136.6 | 1.85× faster |
| Output reuse: floor divide | 8 × 3, float64 | 610.0 | 330.0 | 1.85× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,850.0 | 6,950.0 | 1.85× faster |
| integer greater equal | 3 elements, int64 | 253.9 | 137.3 | 1.85× faster |
| not equal | 3 elements | 255.8 | 138.1 | 1.85× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,520.0 | 820.0 | 1.85× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 350.0 | 1.86× faster |
| Output reuse: not equal | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| Output reuse: less equal | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| Output reuse: greater equal | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| bitwise xor | 3 elements | 253.5 | 136.1 | 1.86× faster |
| less | 3 elements | 256.5 | 137.6 | 1.86× faster |
| not equal | 1,024 elements | 591.2 | 316.8 | 1.87× faster |
| isinf | 3 elements | 258.5 | 138.5 | 1.87× faster |
| Output reuse: amin | 512 × 3, float64 | 9,290.0 | 4,970.0 | 1.87× faster |
| greater equal | 3 elements | 258.3 | 138.0 | 1.87× faster |
| less equal | 3 elements | 258.5 | 138.0 | 1.87× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 750.0 | 400.0 | 1.88× faster |
| equal | 3 elements | 258.8 | 137.9 | 1.88× faster |
| greater | 3 elements | 258.0 | 137.3 | 1.88× faster |
| signbit | 3 elements | 255.0 | 135.5 | 1.88× faster |
| unique: return counts | 512 elements | 7,265.0 | 3,860.0 | 1.88× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 320.0 | 170.0 | 1.88× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 330.0 | 175.0 | 1.89× faster |
| arctan2 | 3 elements | 272.1 | 144.1 | 1.89× faster |
| integer divmod | 3 elements, int64 | 553.3 | 292.7 | 1.89× faster |
| log | 3 elements | 260.0 | 137.5 | 1.89× faster |
| signbit | 1,024 elements | 400.0 | 211.5 | 1.89× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,335.0 | 4,400.0 | 1.89× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 910.0 | 480.0 | 1.90× faster |
| Output reuse: concatenate | 8 × 3, float64 | 550.0 | 290.0 | 1.90× faster |
| isfinite | 3 elements | 262.0 | 138.0 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,700.0 | 5,100.0 | 1.90× faster |
| integer operator.subtract | 1,024 elements, int64 | 476.0 | 249.6 | 1.91× faster |
| exp | 3 elements | 271.0 | 142.0 | 1.91× faster |
| logical and | 3 elements | 253.3 | 132.7 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| Output reuse: isfinite | 512 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| nanmax | 1,024 elements, finite/NaN | 1,776.0 | 926.0 | 1.92× faster |
| sqrt out | 8 elements | 240.0 | 125.0 | 1.92× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 476.7 | 248.1 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: floor | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: ceil | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: power | 512 × 3, float64 | 10,120.0 | 5,260.0 | 1.92× faster |
| arange | 3 elements | 258.4 | 134.2 | 1.93× faster |
| divmod | 1,024 elements | 7,891.7 | 4,098.2 | 1.93× faster |
| Output reuse: sign | 8 × 3, float64 | 260.0 | 135.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 478.0 | 247.5 | 1.93× faster |
| Output reuse: isinf | 512 × 3, float64 | 425.0 | 220.0 | 1.93× faster |
| Output reuse: cos | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: vecdot | 8 × 3, float64 | 580.0 | 300.0 | 1.93× faster |
| isnan | 3 elements | 261.0 | 135.0 | 1.93× faster |
| integer operator.add | 3 elements, int64 | 265.6 | 137.3 | 1.93× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 170.0 | 1.94× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,300.0 | 5,300.0 | 1.94× faster |
| Output reuse: log10 | 8 × 3, float64 | 350.0 | 180.0 | 1.94× faster |
| Arguments: bincount weights | 8 elements | 370.0 | 190.0 | 1.95× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 4,300.0 | 1.95× faster |
| hypot | 3 elements | 251.9 | 128.9 | 1.95× faster |
| Output reuse: isnan | 512 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,400.0 | 4,800.0 | 1.96× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,350.0 | 1,200.0 | 1.96× faster |
| logical and | 1,024 elements | 1,006.1 | 513.5 | 1.96× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,800.0 | 5,000.0 | 1.96× faster |
| nanmin | 1,024 elements, finite/NaN | 1,822.0 | 929.5 | 1.96× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,000.0 | 5,100.0 | 1.96× faster |
| operator.xor | 1,024 elements | 483.5 | 246.3 | 1.96× faster |
| rint | 1,024 elements | 435.0 | 221.5 | 1.96× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 1,400.0 | 1.96× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,250.0 | 4,700.0 | 1.97× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,450.0 | 5,300.0 | 1.97× faster |
| integer multiply | 1,024 elements, int64 | 757.7 | 383.4 | 1.98× faster |
| unique | 1,024 elements | 12,352.0 | 6,248.1 | 1.98× faster |
| operator.floordiv | 3 elements | 261.8 | 132.3 | 1.98× faster |
| Output reuse: copysign | 512 × 3, float64 | 950.0 | 480.0 | 1.98× faster |
| integer power | 1,024 elements, int64 | 1,287.7 | 650.5 | 1.98× faster |
| integer pow | 1,024 elements, int64 | 1,289.4 | 650.6 | 1.98× faster |
| isscalar | 3 elements | 443.0 | 222.5 | 1.99× faster |
| integer operator.multiply | 3 elements, int64 | 261.8 | 131.1 | 2.00× faster |
| isscalar | 1,024 elements | 440.5 | 220.5 | 2.00× faster |
| integer operator.subtract | 3 elements, int64 | 263.4 | 131.8 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,000.0 | 3,000.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,600.0 | 2,800.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,350.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,000.0 | 5,000.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| in-place power | 3 elements | 300.0 | 150.0 | 2.00× faster |
| Arguments: astype dtype | 8 × 3, float64 | 240.0 | 120.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Array protocol: pickle | 3 int64 elements | 3,153.0 | 1,574.6 | 2.00× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,245.0 | 620.0 | 2.01× faster |
| squeeze | 1 × 16 × 64 | 241.5 | 120.0 | 2.01× faster |
| full like | 1,024 elements | 815.5 | 405.0 | 2.01× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,450.0 | 2,700.0 | 2.02× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,520.0 | 1,740.0 | 2.02× faster |
| result type | 3 elements | 144.1 | 70.9 | 2.03× faster |
| result type | 1,024 elements | 144.2 | 70.9 | 2.03× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,500.0 | 2,700.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,500.0 | 2,700.0 | 2.04× faster |
| Array method: max | 1,024 elements | 486.6 | 238.7 | 2.04× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,450.0 | 1,200.0 | 2.04× faster |
| round.decimals | 3 elements | 1,492.5 | 730.0 | 2.04× faster |
| around.decimals | 3 elements | 1,502.5 | 734.5 | 2.05× faster |
| operator.left shift | 3 elements | 263.8 | 128.9 | 2.05× faster |
| integer operator.power | 1,024 elements, int64 | 1,300.5 | 635.1 | 2.05× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 800.0 | 390.0 | 2.05× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 800.0 | 390.0 | 2.05× faster |
| Output reuse: fmax | 512 × 3, float64 | 800.0 | 390.0 | 2.05× faster |
| arccos | 3 elements | 238.4 | 116.2 | 2.05× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 240.3 | 117.0 | 2.05× faster |
| Output reuse: arccos | 8 × 3, float64 | 330.0 | 160.0 | 2.06× faster |
| Output reuse: sign | 512 × 3, float64 | 990.0 | 480.0 | 2.06× faster |
| atleast 2d | 3 elements | 402.5 | 195.0 | 2.06× faster |
| Output reuse: sin | 8 × 3, float64 | 320.0 | 155.0 | 2.06× faster |
| atleast 2d | 1,024 elements | 398.5 | 193.0 | 2.06× faster |
| integer operator.bitwise and | 3 elements, int64 | 262.3 | 127.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,350.0 | 1,620.0 | 2.07× faster |
| Array method: min | 1,024 elements | 494.4 | 238.7 | 2.07× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,185.0 | 3,950.0 | 2.07× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 560.0 | 270.0 | 2.07× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,950.0 | 940.0 | 2.07× faster |
| operator.right shift | 3 elements | 263.9 | 127.2 | 2.07× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 4,000.0 | 2.08× faster |
| linspace: dtype=float64 | 512 samples | 3,280.0 | 1,580.0 | 2.08× faster |
| integer operator.remainder | 3 elements, int64 | 262.0 | 126.2 | 2.08× faster |
| normalize | 1,024 elements | 1,884.3 | 907.6 | 2.08× faster |
| Output reuse: power | 8 × 3, float64 | 540.0 | 260.0 | 2.08× faster |
| Output reuse: fmin | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,490.0 | 2,640.0 | 2.08× faster |
| integer operator.bitwise or | 3 elements, int64 | 263.4 | 126.5 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| Output reuse: isinf | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,800.0 | 6,130.0 | 2.09× faster |
| shape | 1,024 elements | 165.0 | 79.0 | 2.09× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,900.0 | 3,300.0 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,400.0 | 2.09× faster |
| where(condition): 1d | 512 elements | 1,130.0 | 540.0 | 2.09× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,050.0 | 2.10× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,050.0 | 2.10× faster |
| integer operator.power | 3 elements, int64 | 261.1 | 124.5 | 2.10× faster |
| greater | 1,024 elements | 587.1 | 279.9 | 2.10× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,000.0 | 2.10× faster |
| copy | 1,024 elements | 504.0 | 240.0 | 2.10× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 610.0 | 290.0 | 2.10× faster |
| integer operator.multiply | 1,024 elements, int64 | 773.3 | 367.2 | 2.11× faster |
| equal | 1,024 elements | 590.2 | 280.2 | 2.11× faster |
| Arguments: full like shape | 512 × 3, float64 | 990.0 | 470.0 | 2.11× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 980.0 | 465.0 | 2.11× faster |
| shape | 3 elements | 165.5 | 78.5 | 2.11× faster |
| operator.xor | 3 elements | 265.3 | 125.8 | 2.11× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,600.0 | 5,500.0 | 2.11× faster |
| repeat | 1,024 elements | 1,741.5 | 825.5 | 2.11× faster |
| less equal | 1,024 elements | 589.3 | 279.2 | 2.11× faster |
| ones like | 1,024 elements | 943.5 | 447.0 | 2.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| Output reuse: divide | 8 × 3, float64 | 380.0 | 180.0 | 2.11× faster |
| less | 1,024 elements | 592.3 | 279.9 | 2.12× faster |
| minimum | 3 elements | 254.7 | 120.3 | 2.12× faster |
| maximum | 3 elements | 254.5 | 120.2 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate | 3 elements | 440.5 | 208.0 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 800.0 | 2.12× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 850.0 | 400.0 | 2.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 850.0 | 400.0 | 2.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 850.0 | 400.0 | 2.12× faster |
| greater equal | 1,024 elements | 594.4 | 279.7 | 2.13× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,600.0 | 3,100.0 | 2.13× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,505.0 | 5,870.0 | 2.13× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,815.0 | 1,320.0 | 2.13× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| Output reuse: add | 512 × 3, float64 | 620.0 | 290.0 | 2.14× faster |
| Output reuse: multiply | 512 × 3, float64 | 620.0 | 290.0 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 1,400.0 | 2.14× faster |
| tan | 3 elements | 238.4 | 111.0 | 2.15× faster |
| copy | 3 elements | 326.0 | 151.5 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| Output reuse: fabs | 8 × 3, float64 | 280.0 | 130.0 | 2.15× faster |
| tan | 1,024 elements | 3,714.6 | 1,721.5 | 2.16× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 3,800.0 | 2.16× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 300.0 | 2.17× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| Output reuse: isfinite | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| cos | 3 elements | 235.3 | 108.6 | 2.17× faster |
| Output reuse: subtract | 512 × 3, float64 | 630.0 | 290.0 | 2.17× faster |
| Output reuse: exp | 512 × 3, float64 | 3,260.0 | 1,500.0 | 2.17× faster |
| integer operator.not equal | 3 elements, int64 | 266.0 | 122.3 | 2.17× faster |
| integer operator.less equal | 3 elements, int64 | 265.6 | 122.1 | 2.18× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 370.0 | 170.0 | 2.18× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,499.9 | 3,900.0 | 2.18× faster |
| linalg.norm | 1,024 elements | 1,205.8 | 552.6 | 2.18× faster |
| integer positive | 3 elements, int64 | 232.3 | 106.4 | 2.18× faster |
| integer operator.greater | 3 elements, int64 | 265.5 | 121.6 | 2.18× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,600.0 | 2.19× faster |
| all | 1,024 elements | 1,562.0 | 713.6 | 2.19× faster |
| integer operator.equal | 3 elements, int64 | 266.0 | 121.4 | 2.19× faster |
| sin | 3 elements | 247.9 | 113.0 | 2.19× faster |
| integer positive | 1,024 elements, int64 | 415.0 | 188.9 | 2.20× faster |
| integer negative | 1,024 elements, int64 | 407.8 | 185.5 | 2.20× faster |
| expm1 | 1,024 elements | 3,016.5 | 1,371.5 | 2.20× faster |
| integer operator.greater equal | 3 elements, int64 | 268.8 | 122.2 | 2.20× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 990.0 | 450.0 | 2.20× faster |
| bitwise invert | 3 elements | 232.7 | 105.5 | 2.21× faster |
| positive | 3 elements | 232.6 | 105.4 | 2.21× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,370.0 | 1,980.0 | 2.21× faster |
| integer add | 1,024 elements, int64 | 475.1 | 215.2 | 2.21× faster |
| concatenate | 1,024 elements | 855.5 | 387.5 | 2.21× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,200.0 | 2.21× faster |
| Output reuse: isnan | 8 × 3, float64 | 265.0 | 120.0 | 2.21× faster |
| exp | 1,024 elements | 2,331.5 | 1,055.5 | 2.21× faster |
| integer operator.less | 3 elements, int64 | 268.1 | 121.3 | 2.21× faster |
| sign | 3 elements | 236.0 | 106.6 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,350.0 | 2.22× faster |
| integer negative | 3 elements, int64 | 232.9 | 104.8 | 2.22× faster |
| logical not | 3 elements | 237.0 | 106.6 | 2.22× faster |
| integer absolute | 3 elements, int64 | 230.0 | 103.4 | 2.22× faster |
| bitwise not | 3 elements | 235.2 | 105.7 | 2.23× faster |
| invert | 3 elements | 234.3 | 105.1 | 2.23× faster |
| floor | 1,024 elements | 413.3 | 185.2 | 2.23× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,250.0 | 2.24× faster |
| invert | 1,024 elements | 416.0 | 185.7 | 2.24× faster |
| integer abs | 3 elements, int64 | 232.2 | 103.3 | 2.25× faster |
| transpose | 1 × 3 | 276.5 | 123.0 | 2.25× faster |
| arctan | 1,024 elements | 3,587.0 | 1,595.5 | 2.25× faster |
| bitwise not | 1,024 elements | 420.2 | 186.9 | 2.25× faster |
| bitwise invert | 1,024 elements | 422.1 | 187.7 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 899.9 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 899.9 | 400.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 800.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 800.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| integer maximum | 3 elements, int64 | 249.7 | 110.8 | 2.25× faster |
| count nonzero | 3 elements | 217.5 | 96.5 | 2.25× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,190.0 | 2,300.0 | 2.26× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,020.0 | 450.0 | 2.27× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,020.0 | 450.0 | 2.27× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,350.0 | 2,800.0 | 2.27× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,950.0 | 1,300.0 | 2.27× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,100.0 | 2.27× faster |
| Arguments: tobytes order | 8 × 3, float64 | 250.0 | 110.0 | 2.27× faster |
| integer minimum | 3 elements, int64 | 251.4 | 110.5 | 2.28× faster |
| reshape | 1,024 elements | 447.0 | 196.0 | 2.28× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 350.0 | 2.29× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 350.0 | 2.29× faster |
| Output reuse: cos | 512 × 3, float64 | 4,185.0 | 1,830.0 | 2.29× faster |
| transpose | 16 × 64 | 282.0 | 123.0 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,700.0 | 2.29× faster |
| Output reuse: add | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Output reuse: subtract | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Output reuse: multiply | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| linspace: retstep=True | 512 samples | 3,030.0 | 1,320.0 | 2.30× faster |
| Output reuse: round | 8 × 3, float64 | 620.0 | 270.0 | 2.30× faster |
| Arguments: interp period | 512 elements | 10,910.0 | 4,750.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| cos | 1,024 elements | 2,833.9 | 1,231.2 | 2.30× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,300.0 | 2.31× faster |
| bool | scalar 3 | 178.5 | 77.0 | 2.32× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,250.0 | 1,400.0 | 2.32× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 301.0 | 129.5 | 2.32× faster |
| bool | scalar 1,024 | 178.0 | 76.5 | 2.33× faster |
| indices | 32 × 32 | 2,325.0 | 998.0 | 2.33× faster |
| integer operator.add | 1,024 elements, int64 | 477.0 | 204.7 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 699.9 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,600.0 | 2,400.0 | 2.33× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 2,400.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 700.0 | 300.0 | 2.33× faster |
| unravel index | 3 elements | 508.0 | 217.5 | 2.34× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 5,250.0 | 2.34× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| integer operator.positive | 1,024 elements, int64 | 425.9 | 180.8 | 2.36× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,700.0 | 2.36× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,400.0 | 2,700.0 | 2.37× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,600.0 | 4,050.0 | 2.37× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,475.0 | 5,260.0 | 2.37× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 5,100.0 | 2.37× faster |
| sqrt | 3 elements | 226.8 | 95.5 | 2.37× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 950.0 | 400.0 | 2.38× faster |
| integer operator.negative | 1,024 elements, int64 | 428.7 | 180.2 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,000.0 | 4,200.0 | 2.38× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 2,300.0 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 2,300.0 | 2.39× faster |
| prod | 1,024 elements | 2,159.5 | 903.0 | 2.39× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 4,800.0 | 2.40× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,600.0 | 4,000.0 | 2.40× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| Output reuse: remainder | 8 × 3, float64 | 600.0 | 250.0 | 2.40× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,650.0 | 6,100.0 | 2.40× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,850.0 | 4,100.0 | 2.40× faster |
| absolute | 3 elements | 240.2 | 99.9 | 2.40× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,150.0 | 6,300.0 | 2.40× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,150.0 | 6,300.0 | 2.40× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,100.0 | 2.41× faster |
| abs | 3 elements | 241.0 | 99.9 | 2.41× faster |
| arccos | 1,024 elements | 4,271.1 | 1,769.8 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,350.0 | 4,700.0 | 2.41× faster |
| ceil | 1,024 elements | 443.2 | 183.4 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D vector absolute value | pre-existing rows | 238.3 | 98.5 | 2.42× faster |
| 3D vector absolute value | pre-existing rows | 240.3 | 99.3 | 2.42× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,250.0 | 6,300.0 | 2.42× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,250.0 | 6,300.0 | 2.42× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 950.0 | 2.42× faster |
| Output reuse: fmax | 8 × 3, float64 | 400.0 | 165.0 | 2.42× faster |
| arcsin | 1,024 elements | 4,218.5 | 1,738.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,050.0 | 4,550.0 | 2.43× faster |
| linspace: dtype=bool | 512 samples | 3,740.0 | 1,540.0 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,950.0 | 4,500.0 | 2.43× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,265.0 | 930.0 | 2.44× faster |
| negative | 3 elements | 236.4 | 97.0 | 2.44× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| column stack | 1,024 elements | 2,252.0 | 923.0 | 2.44× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| Output reuse: left shift | 512 × 3, int64 | 660.0 | 270.0 | 2.44× faster |
| Output reuse: right shift | 512 × 3, int64 | 660.0 | 270.0 | 2.44× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 14,800.0 | 6,050.0 | 2.45× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 14,800.0 | 6,050.0 | 2.45× faster |
| Arguments: index range | 512 × 3, float64 | 17,135.0 | 7,000.0 | 2.45× faster |
| where | 1,024 elements | 1,095.8 | 447.6 | 2.45× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,160.0 | 2,510.0 | 2.45× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| isclose | 1,024 elements | 10,587.5 | 4,311.0 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,300.0 | 4,600.0 | 2.46× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,950.0 | 1,200.0 | 2.46× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,900.0 | 6,050.0 | 2.46× faster |
| Output reuse: sum | 512 × 3, float64 | 4,115.0 | 1,670.0 | 2.46× faster |
| nonzero | 3 elements | 391.0 | 158.5 | 2.47× faster |
| fliplr | 1,024 elements | 264.5 | 107.0 | 2.47× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,400.0 | 3,800.0 | 2.47× faster |
| integer operator.invert | 3 elements, int64 | 245.5 | 98.7 | 2.49× faster |
| integer operator.invert | 1,024 elements, int64 | 435.1 | 174.7 | 2.49× faster |
| integer operator.negative | 3 elements, int64 | 246.7 | 98.9 | 2.49× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,365.0 | 2,950.0 | 2.50× faster |
| reshape | 3 elements | 449.5 | 180.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 999.9 | 400.0 | 2.50× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 500.0 | 200.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| in-place mod | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise or | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Output reuse: fmin | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| mod | 1,024 elements | 7,533.1 | 2,993.1 | 2.52× faster |
| integer operator.absolute | 3 elements, int64 | 242.8 | 96.4 | 2.52× faster |
| 3D vector unary plus | pre-existing rows | 244.0 | 96.8 | 2.52× faster |
| Array method: min | 3 elements | 379.7 | 150.6 | 2.52× faster |
| 2D vector unary plus | pre-existing rows | 244.2 | 96.8 | 2.52× faster |
| take | 1,024 elements | 2,460.5 | 973.5 | 2.53× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 3,600.0 | 2.53× faster |
| frombuffer.offset | 1,024 elements | 334.0 | 132.0 | 2.53× faster |
| floor | 3 elements | 232.9 | 92.0 | 2.53× faster |
| ceil | 3 elements | 233.6 | 92.2 | 2.53× faster |
| fliplr | 3 elements | 270.0 | 106.5 | 2.54× faster |
| remainder | 1,024 elements | 7,526.7 | 2,968.3 | 2.54× faster |
| integer operator.positive | 3 elements, int64 | 246.7 | 97.2 | 2.54× faster |
| frombuffer.offset | 3 elements | 335.0 | 131.5 | 2.55× faster |
| Array method: max | 3 elements | 384.1 | 150.6 | 2.55× faster |
| sum method: out | 8 × 4 × 3, float64 | 970.0 | 380.0 | 2.55× faster |
| logical or | 1,024 elements | 1,001.9 | 392.1 | 2.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,530.0 | 990.0 | 2.56× faster |
| logical xor | 1,024 elements | 908.6 | 355.2 | 2.56× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,500.0 | 2.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 2,500.0 | 2.56× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,850.0 | 1,500.0 | 2.57× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 850.0 | 2.59× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,240.0 | 1,250.0 | 2.59× faster |
| int64 | scalar 1,024 | 198.5 | 76.5 | 2.59× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 250.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 250.0 | 2.60× faster |
| Output reuse: maximum | 8 × 3, float64 | 390.0 | 150.0 | 2.60× faster |
| linspace: dtype=int64 | 512 samples | 4,060.0 | 1,560.0 | 2.60× faster |
| sign | 1,024 elements | 946.5 | 362.6 | 2.61× faster |
| int64 | scalar 3 | 200.0 | 76.5 | 2.61× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,300.0 | 2.62× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,830.0 | 4,520.0 | 2.62× faster |
| Output reuse: sin | 512 × 3, float64 | 4,530.0 | 1,730.0 | 2.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,200.0 | 2.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,200.0 | 2.62× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 799.9 | 2.63× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 5,700.0 | 2.63× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,400.0 | 2.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,400.0 | 2.64× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,350.0 | 2,400.0 | 2.65× faster |
| integer mod | 1,024 elements, int64 | 1,391.5 | 525.0 | 2.65× faster |
| Arguments: reshape copy | 512 × 3, float64 | 955.0 | 360.0 | 2.65× faster |
| 2D vector addition | indexed row, tuple as right operand | 514.6 | 193.8 | 2.66× faster |
| empty like | 1,024 elements | 324.0 | 122.0 | 2.66× faster |
| variable-count repeat | 8 elements, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,400.0 | 2.67× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 2,250.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| Output reuse: minimum | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 899.9 | 2.67× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 514.8 | 193.0 | 2.67× faster |
| integer divide | 1,024 elements, int64 | 1,681.4 | 630.3 | 2.67× faster |
| integer true divide | 1,024 elements, int64 | 1,682.4 | 630.4 | 2.67× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 509.6 | 190.7 | 2.67× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 5,500.0 | 2.67× faster |
| Array method: prod | 3 elements | 444.0 | 166.0 | 2.67× faster |
| intp | scalar 1,024 | 201.5 | 75.0 | 2.69× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,150.0 | 2,660.0 | 2.69× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 565.0 | 210.0 | 2.69× faster |
| integer remainder | 1,024 elements, int64 | 1,394.0 | 516.6 | 2.70× faster |
| sinh | 1,024 elements | 4,936.0 | 1,828.5 | 2.70× faster |
| intp | scalar 3 | 201.5 | 74.5 | 2.70× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,100.0 | 2.71× faster |
| Arguments: tobytes order | 512 × 3, float64 | 975.0 | 360.0 | 2.71× faster |
| 2D vector addition | indexed row, tuple as left operand | 516.4 | 190.5 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| Output reuse: copysign | 8 × 3, float64 | 380.0 | 140.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 699.9 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 699.9 | 2.71× faster |
| array equiv | 1,024 elements | 1,455.5 | 535.5 | 2.72× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 531.7 | 195.4 | 2.72× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,450.0 | 900.0 | 2.72× faster |
| diag | 32 elements | 964.0 | 353.5 | 2.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,000.0 | 2,200.0 | 2.73× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,200.0 | 2.73× faster |
| divmod | 3 elements | 588.4 | 215.5 | 2.73× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 515.0 | 188.5 | 2.73× faster |
| array equiv | 3 elements | 1,073.5 | 392.5 | 2.74× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 520.0 | 189.8 | 2.74× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,070.0 | 1,120.0 | 2.74× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,050.0 | 2,200.0 | 2.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| in-place left shift | 3 elements | 550.0 | 200.0 | 2.75× faster |
| Array method: sum | 1,024 elements | 572.0 | 207.7 | 2.75× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,400.7 | 508.3 | 2.76× faster |
| 3D vector negation | pre-existing rows | 247.8 | 89.9 | 2.76× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 3,300.0 | 2.76× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,500.0 | 2.76× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,689.3 | 612.0 | 2.76× faster |
| matmul | 1,024 elements | 897.1 | 324.8 | 2.76× faster |
| 3D vector addition | indexed row, tuple as right operand | 538.6 | 195.0 | 2.76× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,050.0 | 4,000.0 | 2.76× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 529.3 | 191.6 | 2.76× faster |
| Arguments: index range | 8 × 3, float64 | 1,245.0 | 450.0 | 2.77× faster |
| array equal | 1,024 elements | 1,311.0 | 473.5 | 2.77× faster |
| array equal | 3 elements | 911.0 | 329.0 | 2.77× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,100.0 | 2,200.0 | 2.77× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,950.0 | 2,500.0 | 2.78× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 514.5 | 184.7 | 2.79× faster |
| Output reuse: less equal | 8 × 3, float64 | 390.0 | 140.0 | 2.79× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 920.0 | 330.0 | 2.79× faster |
| allclose | 1,024 elements | 11,791.0 | 4,220.5 | 2.79× faster |
| linspace: endpoint=False | 512 samples | 2,850.0 | 1,020.0 | 2.79× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,150.0 | 2,200.0 | 2.80× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 539.2 | 192.8 | 2.80× faster |
| Array method: any | 3 elements | 731.5 | 261.5 | 2.80× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,330.0 | 4,050.0 | 2.80× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 250.0 | 2.80× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,250.0 | 3,300.0 | 2.80× faster |
| 3D vector addition | indexed row, tuple as left operand | 538.4 | 191.9 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 14,900.0 | 5,300.0 | 2.81× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 5,050.0 | 2.81× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 508.4 | 180.6 | 2.82× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,800.0 | 2.82× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,070.0 | 380.0 | 2.82× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,200.0 | 2,200.0 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,500.0 | 5,500.0 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,500.0 | 5,500.0 | 2.82× faster |
| unravel index | 1,024 elements | 1,965.0 | 696.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,700.0 | 2.82× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 540.4 | 191.3 | 2.82× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,650.0 | 2,000.0 | 2.83× faster |
| sort | 3 elements, non-monotonic | 579.5 | 205.0 | 2.83× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,550.0 | 5,500.0 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,300.0 | 5,400.0 | 2.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 850.0 | 300.0 | 2.83× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 850.0 | 300.0 | 2.83× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,800.1 | 2,400.0 | 2.83× faster |
| 2D vector negation | pre-existing rows | 253.1 | 89.1 | 2.84× faster |
| Output reuse: var | 512 × 3, float64 | 13,160.0 | 4,630.0 | 2.84× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,670.0 | 1,640.0 | 2.85× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,100.0 | 5,300.0 | 2.85× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,700.0 | 2,000.0 | 2.85× faster |
| diag | 3 elements | 734.5 | 257.5 | 2.85× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,000.0 | 2,100.0 | 2.86× faster |
| Output reuse: equal | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Output reuse: not equal | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Output reuse: less | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Output reuse: greater | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Output reuse: greater equal | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| log2 | 1,024 elements | 3,116.5 | 1,087.0 | 2.87× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,200.0 | 5,300.0 | 2.87× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,250.0 | 4,620.0 | 2.87× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,100.0 | 2.87× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,355.0 | 820.0 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 4,900.0 | 2.88× faster |
| Output reuse: clip | 8 × 3, float64 | 1,240.0 | 430.0 | 2.88× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,296.0 | 3,914.5 | 2.89× faster |
| 2D vector subtraction | existing row, tuple as right operand | 420.4 | 145.4 | 2.89× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 3,700.0 | 2.89× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,950.0 | 2,400.0 | 2.90× faster |
| log | 1,024 elements | 3,135.5 | 1,082.0 | 2.90× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,000.0 | 3,100.0 | 2.90× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,100.0 | 5,200.0 | 2.90× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,240.0 | 770.0 | 2.91× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,480.0 | 1,540.0 | 2.91× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,200.0 | 2.92× faster |
| Arguments: reshape copy | 8 × 3, float64 | 700.0 | 240.0 | 2.92× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 543.4 | 186.2 | 2.92× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 533.5 | 182.8 | 2.92× faster |
| outer | 1,024 elements | 7,209.5 | 2,468.0 | 2.92× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,310.0 | 790.0 | 2.92× faster |
| Array method: astype | 1,024 elements | 630.4 | 215.2 | 2.93× faster |
| Output reuse: left shift | 8 × 3, int64 | 440.0 | 150.0 | 2.93× faster |
| Output reuse: log | 512 × 3, float64 | 4,520.0 | 1,540.0 | 2.94× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,600.0 | 2.94× faster |
| squared distance | 1,024 elements | 1,341.6 | 456.0 | 2.94× faster |
| clip | 1,024 elements | 1,914.3 | 649.8 | 2.95× faster |
| vstack | 1,024 elements | 1,888.5 | 641.0 | 2.95× faster |
| log1p | 1,024 elements | 4,858.5 | 1,648.5 | 2.95× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 265.5 | 90.0 | 2.95× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,500.0 | 2,200.0 | 2.95× faster |
| where(condition): 2d | 512 × 2 | 4,500.0 | 1,520.0 | 2.96× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,325.0 | 4,490.0 | 2.97× faster |
| Arguments: index tuple | 512 × 3, float64 | 920.0 | 310.0 | 2.97× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,070.0 | 2,380.0 | 2.97× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,285.0 | 4,470.0 | 2.97× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,550.0 | 2,200.0 | 2.98× faster |
| Arguments: var correction | 512 × 3, float64 | 13,340.0 | 4,480.0 | 2.98× faster |
| 2D vector addition | existing row, tuple as right operand | 425.5 | 142.8 | 2.98× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 418.1 | 140.3 | 2.98× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,825.0 | 610.0 | 2.99× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 417.8 | 139.6 | 2.99× faster |
| variable-count repeat | 8 elements, int64, contiguous | 899.9 | 300.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 610.0 | 3.00× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 750.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 100.0 | 3.00× faster |
| eye | 32 × 32 | 1,036.5 | 345.5 | 3.00× faster |
| random.rand | 3 elements | 400.0 | 133.0 | 3.01× faster |
| arctan2 | 1,024 elements | 8,657.8 | 2,877.5 | 3.01× faster |
| matmul | 3 elements | 467.7 | 155.4 | 3.01× faster |
| 2D vector addition | existing row, tuple as left operand | 420.3 | 139.0 | 3.02× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,750.0 | 1,900.0 | 3.03× faster |
| column stack | 3 elements | 1,313.5 | 433.5 | 3.03× faster |
| 2D vector subtraction | existing row, tuple as left operand | 423.9 | 139.8 | 3.03× faster |
| Arguments: index tuple | 8 × 3, float64 | 940.0 | 310.0 | 3.03× faster |
| Arguments: take clip | 8 × 3, float64 | 700.0 | 230.0 | 3.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,350.0 | 1,100.0 | 3.05× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,050.0 | 1,000.0 | 3.05× faster |
| Output reuse: std | 512 × 3, float64 | 13,705.0 | 4,490.0 | 3.05× faster |
| 3D vector addition | existing row, tuple as right operand | 439.8 | 144.0 | 3.05× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,500.0 | 490.0 | 3.06× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 430.0 | 140.0 | 3.07× faster |
| random.rand | 1,024 elements | 3,776.5 | 1,226.5 | 3.08× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 1,100.0 | 3.09× faster |
| eye | 2 × 2 | 752.5 | 243.0 | 3.10× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,000.0 | 3.10× faster |
| isneginf | 1,024 elements | 1,293.0 | 417.0 | 3.10× faster |
| trace | 32 × 32 | 727.5 | 234.0 | 3.11× faster |
| 3D vector subtraction | existing row, tuple as right operand | 448.9 | 144.3 | 3.11× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,280.0 | 410.0 | 3.12× faster |
| 3D vector subtraction | existing row, tuple as left operand | 442.4 | 141.7 | 3.12× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 422.0 | 135.0 | 3.13× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,550.0 | 495.0 | 3.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 1,500.0 | 3.13× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 444.9 | 141.9 | 3.14× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,450.0 | 1,100.0 | 3.14× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,670.0 | 530.0 | 3.15× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,350.0 | 745.0 | 3.15× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,230.0 | 1,340.0 | 3.16× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,000.0 | 1,900.0 | 3.16× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 790.0 | 250.0 | 3.16× faster |
| 3D vector addition | existing row, tuple as left operand | 443.5 | 140.1 | 3.17× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,850.0 | 900.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 950.0 | 300.0 | 3.17× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,190.0 | 690.0 | 3.17× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 448.9 | 141.1 | 3.18× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,100.0 | 3.18× faster |
| vstack | 3 elements | 1,379.5 | 433.0 | 3.19× faster |
| diff | 3 elements | 1,268.0 | 397.5 | 3.19× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 250.0 | 3.20× faster |
| Arguments: searchsorted right | 8 elements | 640.0 | 200.0 | 3.20× faster |
| Output reuse: positive | 512 × 3, float64 | 800.0 | 250.0 | 3.20× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,870.0 | 4,330.0 | 3.20× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,250.0 | 390.0 | 3.21× faster |
| Arguments: fromiter count | 512 Python integers | 7,020.0 | 2,190.0 | 3.21× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,870.0 | 4,320.0 | 3.21× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 438.4 | 136.4 | 3.21× faster |
| Output reuse: hypot | 8 × 3, float64 | 450.0 | 140.0 | 3.21× faster |
| operator.matmul | 1,024 elements | 928.0 | 288.5 | 3.22× faster |
| Arguments: std correction | 512 × 3, float64 | 13,900.0 | 4,320.0 | 3.22× faster |
| trace | 1 × 3 | 707.0 | 219.5 | 3.22× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,550.0 | 1,100.0 | 3.23× faster |
| Arguments: take wrap | 8 × 3, float64 | 710.0 | 220.0 | 3.23× faster |
| diff | 1,024 elements | 1,551.5 | 480.0 | 3.23× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 650.0 | 200.0 | 3.25× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,200.0 | 6,200.0 | 3.26× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,200.0 | 1,900.0 | 3.26× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 422.8 | 129.4 | 3.27× faster |
| integer divide | 3 elements, int64 | 530.6 | 162.2 | 3.27× faster |
| integer true divide | 3 elements, int64 | 532.3 | 162.2 | 3.28× faster |
| linalg.det | 32 × 32 | 6,455.2 | 1,965.0 | 3.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 850.0 | 3.29× faster |
| count nonzero | 1,024 elements | 584.0 | 177.0 | 3.30× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,500.0 | 1,360.0 | 3.31× faster |
| fromiter | 1,024 elements | 13,612.5 | 4,105.5 | 3.32× faster |
| determinant | 32 × 32 | 6,459.0 | 1,941.6 | 3.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 999.9 | 300.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 450.0 | 3.33× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 6,000.0 | 3.33× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| Output reuse: right shift | 8 × 3, int64 | 450.0 | 135.0 | 3.33× faster |
| positive | 1,024 elements | 630.1 | 189.0 | 3.33× faster |
| cumprod | 1,024 elements | 4,245.4 | 1,272.8 | 3.34× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 439.3 | 131.2 | 3.35× faster |
| rollaxis | 16 × 64 | 512.0 | 152.5 | 3.36× faster |
| stack | 1,024 elements | 1,816.7 | 540.6 | 3.36× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| dot | 1,024 elements | 810.6 | 240.0 | 3.38× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,850.0 | 3,800.0 | 3.38× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,930.0 | 570.0 | 3.39× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,730.0 | 510.0 | 3.39× faster |
| rollaxis | 1 × 3 | 514.0 | 151.5 | 3.39× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,000.0 | 3.40× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| inner | 1,024 elements | 949.0 | 279.0 | 3.40× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,660.0 | 1,370.0 | 3.40× faster |
| take | 3 elements | 624.5 | 183.5 | 3.40× faster |
| Arguments: unique equal nan | 512 elements | 7,695.0 | 2,260.0 | 3.40× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,740.0 | 510.0 | 3.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,675.0 | 490.0 | 3.42× faster |
| broadcast arrays | 1,024 elements | 823.5 | 240.5 | 3.42× faster |
| vecdot | 3 elements | 438.5 | 128.0 | 3.43× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 700.0 | 3.43× faster |
| broadcast arrays | 3 elements | 827.5 | 240.5 | 3.44× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| Output reuse: mean | 512 × 3, float64 | 5,240.0 | 1,520.0 | 3.45× faster |
| ravel multi index | 3 elements | 633.5 | 183.5 | 3.45× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,605.0 | 1,330.0 | 3.46× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 446.8 | 128.9 | 3.47× faster |
| Array protocol: iter | 3 int64 elements | 389.6 | 112.3 | 3.47× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 950.0 | 3.47× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,965.0 | 1,140.0 | 3.48× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,150.0 | 900.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,600.0 | 1,600.0 | 3.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,850.0 | 1,100.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise and | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise xor | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place left shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place right shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| integer operator.matmul | 3 elements, int64 | 469.2 | 134.0 | 3.50× faster |
| meshgrid | two 32-element vectors | 7,015.0 | 1,998.5 | 3.51× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,250.0 | 1,210.0 | 3.51× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,065.0 | 2,010.0 | 3.51× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,400.0 | 3,800.0 | 3.53× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 2,600.0 | 3.54× faster |
| Arguments: astype dtype | 512 × 3, float64 | 885.0 | 250.0 | 3.54× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 450.0 | 3.56× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| Output reuse: argmin | 8 × 3, float64 | 640.0 | 180.0 | 3.56× faster |
| Output reuse: prod | 512 × 3, float64 | 3,840.0 | 1,080.0 | 3.56× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 899.9 | 3.56× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,700.0 | 1,600.0 | 3.56× faster |
| moveaxis | 1 × 3 | 1,709.0 | 478.0 | 3.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,000.0 | 3.60× faster |
| Array protocol: iter | 1,024 int64 elements | 19,385.0 | 5,376.3 | 3.61× faster |
| moveaxis | 16 × 64 | 1,746.5 | 481.5 | 3.63× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,125.0 | 310.0 | 3.63× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 1,350.0 | 3.63× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,550.0 | 2,900.0 | 3.64× faster |
| distance | 1,024 elements | 1,813.9 | 498.6 | 3.64× faster |
| argmax | 1,024 elements | 1,207.0 | 330.0 | 3.66× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 860.0 | 235.0 | 3.66× faster |
| where | 3 elements | 490.5 | 133.9 | 3.66× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,750.0 | 750.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| arcsinh | 1,024 elements | 6,726.5 | 1,833.5 | 3.67× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,650.0 | 2,900.0 | 3.67× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 2,500.0 | 3.68× faster |
| flatnonzero | 3 elements | 775.0 | 210.5 | 3.68× faster |
| Arguments: full like shape | 8 × 3, float64 | 810.0 | 220.0 | 3.68× faster |
| ix  | 1,024 elements | 1,457.9 | 395.6 | 3.69× faster |
| Output reuse: argmax | 8 × 3, float64 | 645.0 | 175.0 | 3.69× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,810.0 | 2,660.0 | 3.69× faster |
| identity | 32 × 32 | 1,370.5 | 371.5 | 3.69× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,550.0 | 420.0 | 3.69× faster |
| cross | 1,024 × 3 | 16,545.0 | 4,464.9 | 3.71× faster |
| squared length | 1,024 elements | 852.8 | 229.9 | 3.71× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,650.0 | 2,600.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,300.0 | 350.0 | 3.71× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,640.0 | 440.0 | 3.73× faster |
| full like | 3 elements | 630.0 | 168.5 | 3.74× faster |
| Output reuse: stack | 8 × 3, float64 | 1,610.0 | 430.0 | 3.74× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 750.0 | 200.0 | 3.75× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,290.0 | 610.0 | 3.75× faster |
| Arguments: take clip | 512 × 3, float64 | 3,690.0 | 980.0 | 3.77× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,130.0 | 300.0 | 3.77× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 810.0 | 215.0 | 3.77× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,620.0 | 430.0 | 3.77× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 1,300.0 | 3.77× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 450.0 | 3.78× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| rad2deg | 1,024 elements | 1,195.9 | 316.5 | 3.78× faster |
| degrees | 1,024 elements | 1,194.8 | 316.2 | 3.78× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 870.0 | 230.0 | 3.78× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,360.0 | 1,680.0 | 3.79× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,203.0 | 5,590.2 | 3.79× faster |
| integer operator.true divide | 3 elements, int64 | 544.6 | 143.5 | 3.80× faster |
| full | 3 elements | 482.0 | 127.0 | 3.80× faster |
| ix  | 3 elements | 1,459.9 | 384.1 | 3.80× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,570.0 | 1,460.0 | 3.82× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,880.0 | 490.0 | 3.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 700.0 | 3.86× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 700.0 | 3.86× faster |
| searchsorted | 3 elements | 586.5 | 152.0 | 3.86× faster |
| interp.unordered | 3 elements | 643.5 | 166.5 | 3.86× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 580.0 | 150.0 | 3.87× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 900.0 | 3.89× faster |
| broadcast shapes | 3 elements | 805.5 | 207.0 | 3.89× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,800.0 | 460.0 | 3.91× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,295.0 | 330.0 | 3.92× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,750.0 | 700.0 | 3.93× faster |
| identity | 2 × 2 | 1,059.0 | 269.5 | 3.93× faster |
| broadcast shapes | 1,024 elements | 814.0 | 207.0 | 3.93× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,150.0 | 800.0 | 3.94× faster |
| Arguments: ones like shape | 8 × 3, float64 | 830.0 | 210.0 | 3.95× faster |
| Array protocol: repr | 1,024 int64 elements | 15,820.0 | 3,998.4 | 3.96× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 2,500.0 | 3.96× faster |
| stack | 3 elements | 1,354.4 | 342.0 | 3.96× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,100.0 | 530.0 | 3.96× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,610.0 | 405.0 | 3.98× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,190.0 | 550.0 | 3.98× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,000.0 | 250.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| isposinf | 1,024 elements | 1,686.0 | 421.5 | 4.00× faster |
| unique: return index | 512 elements | 13,130.0 | 3,275.0 | 4.01× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,765.0 | 440.0 | 4.01× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,360.0 | 1,330.0 | 4.03× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,850.0 | 700.0 | 4.07× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,650.0 | 650.0 | 4.08× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 780.0 | 190.0 | 4.11× faster |
| ptp | 1,024 elements | 1,612.5 | 392.5 | 4.11× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,850.0 | 450.0 | 4.11× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,110.0 | 270.0 | 4.11× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.0 | 520.0 | 4.12× faster |
| Array method: mean | 1,024 elements | 1,566.0 | 380.5 | 4.12× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 850.0 | 4.12× faster |
| sin out | 512 elements | 2,720.0 | 660.0 | 4.12× faster |
| repeat | 3 elements | 598.0 | 145.0 | 4.12× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| operator.matmul | 3 elements | 492.0 | 119.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| around | 1,024 elements | 894.0 | 214.0 | 4.18× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,800.0 | 3,300.0 | 4.18× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,760.0 | 420.0 | 4.19× faster |
| Array method: all | 3 elements | 642.9 | 153.1 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| interp | 3 elements | 661.5 | 157.5 | 4.20× faster |
| Array method: sum | 3 elements | 379.3 | 90.3 | 4.20× faster |
| hypot | 1,024 elements | 3,027.3 | 720.7 | 4.20× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,360.0 | 320.0 | 4.25× faster |
| cumsum | 1,024 elements | 4,292.0 | 1,009.5 | 4.25× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| interp.unordered | 1,024 elements | 48,524.0 | 11,242.0 | 4.32× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,055.0 | 7,140.0 | 4.35× faster |
| hstack | 1,024 elements | 1,422.1 | 326.7 | 4.35× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 3,100.0 | 4.35× faster |
| log10 | 1,024 elements | 4,714.5 | 1,080.0 | 4.37× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| expand dims | 1,024 elements | 1,029.0 | 235.0 | 4.38× faster |
| broadcast to | 3 elements | 1,487.5 | 339.0 | 4.39× faster |
| broadcast to | 1,024 elements | 1,491.5 | 339.5 | 4.39× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 750.0 | 4.40× faster |
| Array protocol: contains | 1,024 int64 elements | 1,142.4 | 259.4 | 4.40× faster |
| round | 1,024 elements | 813.4 | 184.3 | 4.41× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,455.0 | 7,120.0 | 4.42× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,830.0 | 1,540.0 | 4.44× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,220.0 | 500.0 | 4.44× faster |
| 2D vector cross product | pre-existing rows | 314.3 | 70.6 | 4.45× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,205.0 | 495.0 | 4.45× faster |
| expand dims | 3 elements | 1,047.0 | 234.5 | 4.46× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,845.0 | 6,200.0 | 4.49× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 600.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,250.0 | 500.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 900.0 | 200.0 | 4.50× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| nansum | 1,024 elements, finite/NaN | 4,415.5 | 971.5 | 4.55× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,500.0 | 1,200.0 | 4.58× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,500.0 | 1,200.0 | 4.58× faster |
| argmax | 3 elements | 668.0 | 145.0 | 4.61× faster |
| fabs | 1,024 elements | 1,532.5 | 332.5 | 4.61× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,555.0 | 6,160.0 | 4.64× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,530.0 | 330.0 | 4.64× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,200.0 | 900.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,540.0 | 330.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,570.0 | 550.0 | 4.67× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,570.0 | 550.0 | 4.67× faster |
| argmin | 3 elements | 667.0 | 142.5 | 4.68× faster |
| Array method: any | 1,024 elements | 1,218.5 | 259.0 | 4.70× faster |
| ravel multi index | 1,024 elements | 3,682.0 | 782.0 | 4.71× faster |
| meshgrid | two 3-element vectors | 6,321.5 | 1,333.5 | 4.74× faster |
| inner | 3 elements | 514.5 | 108.5 | 4.74× faster |
| std | 1,024 elements | 5,915.0 | 1,243.0 | 4.76× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,380.0 | 710.0 | 4.76× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,360.0 | 705.0 | 4.77× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,910.0 | 610.0 | 4.77× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,900.0 | 2,070.0 | 4.78× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 500.0 | 4.80× faster |
| array split | 1,024 elements | 3,818.5 | 792.0 | 4.82× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| Output reuse: stack | 512 × 3, float64 | 4,455.0 | 920.0 | 4.84× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 350.0 | 4.86× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,915.0 | 2,040.0 | 4.86× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,460.0 | 300.0 | 4.87× faster |
| split | 1,024 elements | 4,246.0 | 869.5 | 4.88× faster |
| around | 3 elements | 675.5 | 138.0 | 4.89× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,715.0 | 960.0 | 4.91× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,360.0 | 480.0 | 4.92× faster |
| amax | 1,024 elements | 968.0 | 196.6 | 4.92× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,480.0 | 300.0 | 4.93× faster |
| sum | 1,024 elements | 1,076.4 | 217.9 | 4.94× faster |
| amin | 1,024 elements | 971.5 | 195.8 | 4.96× faster |
| zeros like | 1,024 elements | 862.1 | 173.7 | 4.96× faster |
| array split | 3 elements | 3,284.5 | 659.5 | 4.98× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,175.0 | 5,050.0 | 4.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,500.0 | 900.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 700.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place right shift | 3 elements | 500.0 | 100.0 | 5.00× faster |
| split | 3 elements | 3,730.0 | 746.0 | 5.00× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,200.0 | 5,030.0 | 5.01× faster |
| nonzero | 1,024 elements | 2,962.5 | 586.5 | 5.05× faster |
| flatnonzero | 1,024 elements | 3,364.5 | 665.0 | 5.06× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,670.0 | 330.0 | 5.06× faster |
| zeros like: dtype=bool | 8 elements | 760.0 | 150.0 | 5.07× faster |
| argsort | 3 elements, non-monotonic | 783.0 | 154.5 | 5.07× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,850.0 | 360.0 | 5.14× faster |
| Output reuse: amax | 8 × 3, float64 | 1,285.0 | 250.0 | 5.14× faster |
| Array method: mean | 3 elements | 1,329.5 | 258.5 | 5.14× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 600.0 | 5.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,550.0 | 300.0 | 5.17× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,800.0 | 4,990.0 | 5.17× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,850.0 | 4,980.0 | 5.19× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| Output reuse: amin | 8 × 3, float64 | 1,300.0 | 250.0 | 5.20× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,535.0 | 1,060.0 | 5.22× faster |
| zeros like: dtype=float | 512 elements | 890.0 | 170.0 | 5.24× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,525.0 | 5,065.0 | 5.24× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,935.0 | 560.0 | 5.24× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,650.0 | 5.25× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,650.0 | 5.25× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,250.0 | 1,000.0 | 5.25× faster |
| array | 1,024 elements | 21,037.5 | 3,996.9 | 5.26× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,700.0 | 5,060.0 | 5.28× faster |
| zeros like: dtype=int | 512 elements | 900.0 | 170.0 | 5.29× faster |
| dot | 3 elements | 382.0 | 72.1 | 5.30× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,000.0 | 5.30× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,800.0 | 2,600.0 | 5.31× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,800.0 | 2,600.0 | 5.31× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,600.0 | 5.35× faster |
| zeros like: dtype=float | 8 elements | 750.0 | 140.0 | 5.36× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,500.0 | 840.0 | 5.36× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,700.0 | 5.37× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,700.0 | 5.37× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,700.0 | 5.37× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,910.0 | 5,010.0 | 5.37× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,150.0 | 400.0 | 5.38× faster |
| 3D vector dot product | pre-existing rows | 385.9 | 71.7 | 5.38× faster |
| zeros like: dtype=int | 8 elements | 755.0 | 140.0 | 5.39× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,100.0 | 2,600.0 | 5.42× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,170.0 | 5,000.0 | 5.43× faster |
| interp | 1,024 elements | 4,807.0 | 882.5 | 5.45× faster |
| 2D vector dot product | pre-existing rows | 384.8 | 70.6 | 5.45× faster |
| zeros like: dtype=bool | 512 elements | 820.0 | 150.0 | 5.47× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,500.0 | 1,000.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,750.0 | 500.0 | 5.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 600.0 | 5.50× faster |
| bincount | 1,024 elements | 1,547.0 | 281.0 | 5.51× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,260.0 | 410.0 | 5.51× faster |
| Output reuse: logical and | 8 × 3, float64 | 940.0 | 170.0 | 5.53× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 2,600.0 | 5.54× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 2,600.0 | 5.54× faster |
| argwhere | 1,024 elements | 3,963.9 | 715.5 | 5.54× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,230.0 | 400.0 | 5.58× faster |
| deg2rad | 1,024 elements | 1,196.9 | 214.5 | 5.58× faster |
| round | 3 elements | 605.8 | 108.4 | 5.59× faster |
| radians | 1,024 elements | 1,198.1 | 213.8 | 5.60× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,310.0 | 590.0 | 5.61× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,700.0 | 2,600.0 | 5.65× faster |
| Output reuse: radians | 512 × 3, float64 | 1,640.0 | 290.0 | 5.66× faster |
| ones like | 3 elements | 749.5 | 132.5 | 5.66× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 900.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| Output reuse: logical xor | 8 × 3, float64 | 915.0 | 160.0 | 5.72× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,150.0 | 900.0 | 5.72× faster |
| argmin | 1,024 elements | 1,191.0 | 207.5 | 5.74× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,450.0 | 600.0 | 5.75× faster |
| Output reuse: logical or | 8 × 3, float64 | 920.0 | 160.0 | 5.75× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,440.0 | 250.0 | 5.76× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 900.0 | 5.78× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,550.0 | 440.0 | 5.80× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 550.0 | 5.82× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,570.0 | 440.0 | 5.84× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 1,000.0 | 5.90× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,300.0 | 220.0 | 5.91× faster |
| searchsorted | 1,024 elements | 9,391.0 | 1,585.0 | 5.92× faster |
| unique: return index | 8 elements | 2,735.0 | 460.0 | 5.95× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,600.0 | 600.0 | 6.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 600.0 | 100.0 | 6.00× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,080.0 | 180.0 | 6.00× faster |
| Arguments: interp period | 8 elements | 5,900.0 | 980.0 | 6.02× faster |
| Output reuse: prod | 8 × 3, float64 | 1,145.0 | 190.0 | 6.03× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 8,020.0 | 1,330.0 | 6.03× faster |
| ones | 3 elements | 537.7 | 88.7 | 6.06× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,885.0 | 3,420.0 | 6.11× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,040.0 | 170.0 | 6.12× faster |
| Arguments: unique options | 512 elements | 20,375.0 | 3,295.0 | 6.18× faster |
| diagflat | 32 elements | 2,544.0 | 410.5 | 6.20× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,500.0 | 400.0 | 6.25× faster |
| Output reuse: sum | 8 × 3, float64 | 1,195.0 | 190.0 | 6.29× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,710.0 | 430.0 | 6.30× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| random.randint | 1,024 elements | 8,142.0 | 1,285.5 | 6.33× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,790.0 | 280.0 | 6.39× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| ptp | 3 elements | 1,377.5 | 214.0 | 6.44× faster |
| isneginf | 3 elements | 840.5 | 130.0 | 6.47× faster |
| mean | 1,024 elements | 1,858.0 | 286.5 | 6.49× faster |
| outer | 3 elements | 1,228.0 | 186.5 | 6.58× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 500.0 | 6.60× faster |
| random.uniform | 3 elements | 1,175.0 | 177.0 | 6.64× faster |
| cumsum | 3 elements | 906.5 | 136.0 | 6.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 300.0 | 6.67× faster |
| Output reuse: take | 8 × 3, float64 | 1,010.0 | 150.0 | 6.73× faster |
| 3D vector squared length | pre-existing rows | 418.9 | 62.2 | 6.73× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| tile | 1,024 elements | 2,172.0 | 321.0 | 6.77× faster |
| hstack | 3 elements | 966.3 | 142.7 | 6.77× faster |
| prod | 3 elements | 908.0 | 133.5 | 6.80× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,558.0 | 1,980.5 | 6.85× faster |
| squared length | 3 elements | 426.8 | 62.3 | 6.85× faster |
| Arguments: index memoryview | 8 × 3, float64 | 960.0 | 140.0 | 6.86× faster |
| clip | 3 elements | 1,165.5 | 169.1 | 6.89× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,590.0 | 375.0 | 6.91× faster |
| zeros like | 3 elements | 686.8 | 98.5 | 6.97× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,935.0 | 420.0 | 6.99× faster |
| 2D vector squared length | pre-existing rows | 423.4 | 60.5 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 300.0 | 7.00× faster |
| interp.periodic | 3 elements | 5,637.0 | 799.0 | 7.06× faster |
| Output reuse: all | 8 × 3, float64 | 1,200.0 | 170.0 | 7.06× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,570.0 | 360.0 | 7.14× faster |
| diagflat | 3 elements | 2,231.5 | 312.0 | 7.15× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,110.0 | 155.0 | 7.16× faster |
| Output reuse: isneginf | 8 × 3, float64 | 860.0 | 120.0 | 7.17× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,220.0 | 170.0 | 7.18× faster |
| Output reuse: any | 8 × 3, float64 | 1,220.0 | 170.0 | 7.18× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 500.0 | 7.20× faster |
| any | 3 elements | 1,179.5 | 163.0 | 7.24× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 700.0 | 7.29× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,020.0 | 140.0 | 7.29× faster |
| linspace: dtype=int64 | 8 samples | 3,210.0 | 440.0 | 7.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 500.0 | 7.40× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 700.0 | 7.43× faster |
| cumprod | 3 elements | 796.3 | 107.1 | 7.44× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,740.0 | 1,710.0 | 7.45× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,950.0 | 1,600.0 | 7.47× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,405.0 | 1,660.0 | 7.47× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,515.0 | 1,660.0 | 7.54× faster |
| linspace: dtype=float64 | 8 samples | 2,810.0 | 370.0 | 7.59× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,620.0 | 210.0 | 7.71× faster |
| indices | 2 × 2 | 1,538.0 | 196.0 | 7.85× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,900.0 | 1,500.0 | 7.93× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,200.0 | 150.0 | 8.00× faster |
| amin | 3 elements | 854.3 | 106.7 | 8.01× faster |
| amax | 3 elements | 862.3 | 107.6 | 8.01× faster |
| linspace: dtype=bool | 8 samples | 3,020.0 | 375.0 | 8.05× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,300.0 | 160.0 | 8.12× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,100.0 | 255.0 | 8.24× faster |
| isposinf | 3 elements | 1,105.5 | 134.0 | 8.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 300.0 | 8.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 300.0 | 8.33× faster |
| Output reuse: take | 512 × 3, float64 | 3,440.0 | 410.0 | 8.39× faster |
| linspace: endpoint=False | 8 samples | 2,390.0 | 280.0 | 8.54× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,720.0 | 200.0 | 8.60× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 300.0 | 8.67× faster |
| roll | 1,024 elements | 3,893.0 | 449.0 | 8.67× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,740.0 | 200.0 | 8.70× faster |
| sum | 3 elements | 874.0 | 100.3 | 8.71× faster |
| linspace: retstep=True | 8 samples | 2,580.0 | 295.0 | 8.75× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,500.0 | 400.0 | 8.75× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 300.0 | 8.83× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 120.0 | 8.83× faster |
| 3D vector squared distance | pre-existing rows | 670.0 | 75.6 | 8.86× faster |
| squared distance | 3 elements | 671.1 | 75.5 | 8.89× faster |
| linspace | 1,024 elements | 3,168.6 | 355.3 | 8.92× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 400.0 | 9.00× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,340.0 | 370.0 | 9.03× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| Output reuse: any | 512 × 3, float64 | 4,320.0 | 470.0 | 9.19× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,860.0 | 850.0 | 9.25× faster |
| 2D vector squared distance | pre-existing rows | 668.9 | 72.2 | 9.26× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 700.0 | 9.29× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 700.0 | 9.29× faster |
| distance | 3 elements | 1,089.2 | 115.9 | 9.40× faster |
| 3D vector distance | pre-existing rows | 1,088.4 | 115.7 | 9.41× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 200.0 | 9.50× faster |
| 2D vector distance | pre-existing rows | 1,086.4 | 114.2 | 9.51× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,195.0 | 230.0 | 9.54× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,210.0 | 230.0 | 9.61× faster |
| all | 3 elements | 1,051.4 | 109.1 | 9.64× faster |
| nansum | 3 elements, finite/NaN | 2,278.5 | 233.0 | 9.78× faster |
| linalg.norm | 3 elements | 770.3 | 78.7 | 9.79× faster |
| 3D vector length (norm) | pre-existing rows | 769.5 | 78.6 | 9.79× faster |
| Output reuse: all | 512 × 3, float64 | 4,645.0 | 470.0 | 9.88× faster |
| any | 1,024 elements | 1,630.0 | 163.5 | 9.97× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,755.0 | 175.0 | 10.03× faster |
| mean | 3 elements | 1,626.5 | 162.0 | 10.04× faster |
| 2D vector length (norm) | pre-existing rows | 774.9 | 77.1 | 10.05× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,820.0 | 180.0 | 10.11× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,100.0 | 700.0 | 10.14× faster |
| determinant | 3 × 3 | 1,395.7 | 136.4 | 10.23× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,385.0 | 1,300.0 | 10.30× faster |
| random.randint | 3 elements | 2,403.5 | 231.0 | 10.40× faster |
| linalg.det | 3 × 3 | 1,424.3 | 136.4 | 10.44× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 650.0 | 10.62× faster |
| sin | 1,024 elements | 12,981.5 | 1,163.9 | 11.15× faster |
| tile | 3 elements | 1,657.0 | 145.5 | 11.39× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,950.0 | 600.0 | 11.58× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 600.0 | 11.67× faster |
| Output reuse: mean | 8 × 3, float64 | 2,230.0 | 190.0 | 11.74× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,530.0 | 130.0 | 11.77× faster |
| unique: return counts | 8 elements | 4,835.0 | 410.0 | 11.79× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,400.0 | 450.0 | 12.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,100.0 | 500.0 | 12.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,100.0 | 500.0 | 12.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,100.0 | 500.0 | 12.20× faster |
| argwhere | 3 elements | 1,341.5 | 109.0 | 12.31× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,200.0 | 500.0 | 12.40× faster |
| Output reuse: var | 8 × 3, float64 | 5,240.0 | 420.0 | 12.48× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 200.0 | 12.50× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,650.0 | 2,130.0 | 12.51× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,820.0 | 2,130.0 | 12.59× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,320.0 | 650.0 | 12.80× faster |
| normalize | 3 elements | 1,201.3 | 93.8 | 12.81× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,020.0 | 2,090.0 | 12.93× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,030.0 | 2,085.0 | 12.96× faster |
| Output reuse: std | 8 × 3, float64 | 5,575.0 | 430.0 | 12.97× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,500.0 | 500.0 | 13.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,500.0 | 500.0 | 13.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 500.0 | 13.00× faster |
| roll | 3 elements | 3,523.5 | 270.0 | 13.05× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,550.0 | 500.0 | 13.10× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,900.0 | 145.0 | 13.10× faster |
| nanmax | 3 elements, finite/NaN | 1,633.5 | 124.0 | 13.17× faster |
| 3D vector normalization | pre-existing rows | 1,235.9 | 93.5 | 13.22× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,655.0 | 200.0 | 13.28× faster |
| 2D vector normalization | pre-existing rows | 1,225.5 | 91.1 | 13.45× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,400.0 | 400.0 | 13.50× faster |
| nanmin | 3 elements, finite/NaN | 1,698.0 | 123.0 | 13.80× faster |
| linspace | 3 elements | 2,433.1 | 176.2 | 13.81× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,250.0 | 450.0 | 13.89× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 400.0 | 14.00× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,380.0 | 520.0 | 14.19× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,850.0 | 400.0 | 14.62× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,635.0 | 2,015.0 | 14.71× faster |
| Array protocol: contains | 3 int64 elements | 882.9 | 59.8 | 14.76× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 400.0 | 15.00× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,895.0 | 1,650.0 | 15.09× faster |
| Arguments: unique options | 8 elements | 8,300.0 | 550.0 | 15.09× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,510.0 | 165.0 | 15.21× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,100.0 | 400.0 | 15.25× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 400.0 | 15.25× faster |
| random.seed | seed value | 1,426.0 | 93.5 | 15.25× faster |
| Arguments: unique equal nan | 8 elements | 4,750.0 | 310.0 | 15.32× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,105.0 | 1,620.0 | 15.50× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,295.0 | 1,940.0 | 15.62× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,525.0 | 1,580.0 | 16.16× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,705.0 | 1,570.0 | 16.37× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,225.0 | 2,000.0 | 16.61× faster |
| random.uniform | 1,024 elements | 23,390.0 | 1,378.0 | 16.97× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,450.0 | 320.0 | 17.03× faster |
| Arguments: var correction | 8 × 3, float64 | 5,310.0 | 310.0 | 17.13× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,620.0 | 1,960.0 | 17.15× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,330.0 | 300.0 | 17.77× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,700.0 | 310.0 | 18.39× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,650.0 | 290.0 | 19.48× faster |
| Arguments: std correction | 8 × 3, float64 | 5,650.0 | 290.0 | 19.48× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,030.0 | 830.0 | 21.72× faster |
| std | 3 elements | 5,042.0 | 213.0 | 23.67× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,190.0 | 680.0 | 25.28× faster |
| unique | 3 elements | 5,000.0 | 196.1 | 25.50× faster |
| isclose | 3 elements | 8,200.5 | 274.5 | 29.87× faster |
| unique: axis=0, return counts | 8 × 2 | 16,045.0 | 470.0 | 34.14× faster |
| unique: axis=0, return index | 8 × 2 | 14,085.0 | 410.0 | 34.35× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,780.0 | 560.0 | 35.32× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 185,835.0 | 5,250.0 | 35.40× faster |
| unique: axis=0, return counts | 512 × 2 | 136,135.0 | 3,820.0 | 35.64× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 152,900.0 | 3,780.0 | 40.45× faster |
| unique: axis=0, return index | 512 × 2 | 144,940.0 | 3,490.0 | 41.53× faster |
| allclose | 3 elements | 9,073.5 | 192.5 | 47.14× faster |
| 3D vector cross product | pre-existing rows | 9,767.5 | 98.7 | 98.96× faster |
| cross | 3 elements | 9,820.5 | 99.0 | 99.20× faster |
| Array protocol: repr | 3 int64 elements | 11,191.5 | 86.1 | 129.98× faster |
| coplanar | 4 points | 12,288.5 | 68.5 | 179.39× faster |
| coplanar | 1,024 points | 743,119.0 | 990.5 | 750.25× faster |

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

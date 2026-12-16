# nvarray full benchmark (arm64, windows)

**2026-12-16 01:57 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1989/1997**
Median nvarray vs NumPy: **2.62× faster** · Average nvarray vs NumPy: **4.24× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 77.0 | 82.5 | 1.07× slower |
| asarray **NumPy wins** | 1,024 elements | 77.0 | 82.0 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 76.5 | 79.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 76.5 | 79.0 | 1.03× slower |
| Array protocol: len | 1,024 int64 elements | 51.4 | 51.4 | same speed |
| Arguments: array copy | 8 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: array copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Array protocol: len | 3 int64 elements | 51.5 | 51.3 | 1.00× faster |
| Array method: tolist | 3 elements | 100.0 | 98.5 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 198.5 | 193.5 | 1.03× faster |
| Array method: tobytes | 3 elements | 81.1 | 77.2 | 1.05× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,100.0 | 1.09× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 111.5 | 100.5 | 1.11× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,951.0 | 45,514.0 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 56,226.5 | 49,648.5 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 157.0 | 138.0 | 1.14× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,150.0 | 1,000.0 | 1.15× faster |
| Array method: transpose | 3 elements | 174.0 | 150.5 | 1.16× faster |
| Array protocol: reversed | 3 int64 elements | 213.4 | 183.9 | 1.16× faster |
| Array method: transpose | 1,024 elements | 175.0 | 150.0 | 1.17× faster |
| Array method: tolist | 1,024 elements | 11,422.5 | 9,731.1 | 1.17× faster |
| integer remainder | 1,024 elements, int64 | 1,392.5 | 1,173.5 | 1.19× faster |
| integer mod | 1,024 elements, int64 | 1,394.8 | 1,171.4 | 1.19× faster |
| ceil | 1,024 elements | 408.2 | 342.5 | 1.19× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,406.1 | 1,153.8 | 1.22× faster |
| Arguments: asarray copy | 8 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,440.3 | 1,170.4 | 1.23× faster |
| integer negative | 1,024 elements, int64 | 404.8 | 328.3 | 1.23× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 1,700.0 | 1.24× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,700.0 | 1.24× faster |
| Output reuse: floor | 512 × 3, float64 | 445.0 | 360.0 | 1.24× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,850.0 | 1.24× faster |
| Array method: reshape | 1,024 elements | 136.9 | 109.7 | 1.25× faster |
| Array method: ravel | 3 elements | 97.9 | 78.3 | 1.25× faster |
| Array method: ravel | 1,024 elements | 98.3 | 78.2 | 1.26× faster |
| Arguments: astype copy | 512 × 3, float64 | 120.0 | 95.0 | 1.26× faster |
| Array method: prod | 1,024 elements | 1,688.5 | 1,333.0 | 1.27× faster |
| power | 3 elements | 268.5 | 211.4 | 1.27× faster |
| pow | 3 elements | 268.7 | 210.7 | 1.28× faster |
| integer abs | 1,024 elements, int64 | 413.7 | 324.0 | 1.28× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,800.0 | 1.28× faster |
| right shift | 1,024 elements | 516.0 | 403.4 | 1.28× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,785.0 | 4,520.0 | 1.28× faster |
| left shift | 1,024 elements | 495.3 | 385.9 | 1.28× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,810.0 | 4,520.0 | 1.29× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 2,100.0 | 1.29× faster |
| integer absolute | 1,024 elements, int64 | 418.0 | 324.6 | 1.29× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,443.0 | 39,892.0 | 1.29× faster |
| integer add | 1,024 elements, int64 | 465.8 | 361.0 | 1.29× faster |
| fromiter | 1,024 elements | 13,614.0 | 10,398.0 | 1.31× faster |
| divide | 1,024 elements | 481.6 | 367.7 | 1.31× faster |
| integer operator.negative | 1,024 elements, int64 | 419.0 | 319.5 | 1.31× faster |
| Arguments: fromiter count | 512 Python integers | 7,025.0 | 5,350.0 | 1.31× faster |
| subtract | 3 elements | 249.1 | 189.7 | 1.31× faster |
| true divide | 1,024 elements | 483.1 | 367.7 | 1.31× faster |
| add | 3 elements | 248.2 | 188.9 | 1.31× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 47,043.5 | 35,663.0 | 1.32× faster |
| multiply | 3 elements | 250.1 | 189.5 | 1.32× faster |
| Output reuse: sqrt | 512 × 3, float64 | 780.0 | 590.0 | 1.32× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,340.0 | 1,012.0 | 1.32× faster |
| float64 | scalar 3 | 104.5 | 78.5 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| float64 | scalar 1,024 | 105.0 | 78.5 | 1.34× faster |
| operator.divmod | 1,024 elements | 1,931.1 | 1,443.1 | 1.34× faster |
| integer divmod | 1,024 elements, int64 | 1,915.3 | 1,429.1 | 1.34× faster |
| mod | 3 elements | 268.8 | 200.1 | 1.34× faster |
| remainder | 3 elements | 269.3 | 200.4 | 1.34× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.0 | 200.0 | 1.35× faster |
| Output reuse: logical not | 8 × 3, float64 | 250.0 | 185.0 | 1.35× faster |
| zeros | 3 elements | 119.5 | 88.4 | 1.35× faster |
| zeros | 1,024 elements | 229.4 | 169.4 | 1.35× faster |
| integer operator.absolute | 1,024 elements, int64 | 429.3 | 317.0 | 1.35× faster |
| Output reuse: logical not | 512 × 3, float64 | 835.0 | 615.0 | 1.36× faster |
| operator.right shift | 1,024 elements | 529.3 | 387.7 | 1.37× faster |
| integer maximum | 1,024 elements, int64 | 503.4 | 368.6 | 1.37× faster |
| integer minimum | 1,024 elements, int64 | 504.0 | 369.0 | 1.37× faster |
| frombuffer.writable | 1,024 elements | 162.0 | 118.5 | 1.37× faster |
| operator.left shift | 1,024 elements | 507.8 | 371.1 | 1.37× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,600.0 | 1.38× faster |
| integer floor divide | 1,024 elements, int64 | 1,392.2 | 1,010.8 | 1.38× faster |
| isinf | 1,024 elements | 424.0 | 307.5 | 1.38× faster |
| frombuffer.writable | 3 elements | 163.0 | 118.0 | 1.38× faster |
| isnan | 1,024 elements | 426.5 | 308.0 | 1.38× faster |
| nvarray | 3 elements | 119.7 | 86.4 | 1.39× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 320.0 | 230.0 | 1.39× faster |
| iterable | 3 elements | 108.0 | 77.5 | 1.39× faster |
| iterable | 1,024 elements | 108.0 | 77.5 | 1.39× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,865.0 | 11,360.0 | 1.40× faster |
| integer operator.add | 1,024 elements, int64 | 478.7 | 341.4 | 1.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,650.0 | 2,600.0 | 1.40× faster |
| Output reuse: trunc | 512 × 3, float64 | 450.0 | 320.0 | 1.41× faster |
| minimum | 1,024 elements | 485.0 | 344.4 | 1.41× faster |
| maximum | 1,024 elements | 485.9 | 344.6 | 1.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,700.0 | 1.41× faster |
| Arguments: fromiter count | 8 Python integers | 480.0 | 340.0 | 1.41× faster |
| Arguments: bincount weights | 512 elements | 1,060.0 | 750.0 | 1.41× faster |
| frombuffer | 1,024 elements | 165.5 | 117.0 | 1.41× faster |
| operator.floordiv | 1,024 elements | 1,411.0 | 995.4 | 1.42× faster |
| Output reuse: divmod | 8 × 3, float64 | 880.0 | 620.0 | 1.42× faster |
| integer not equal | 1,024 elements, int64 | 451.9 | 317.3 | 1.42× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,667.3 | 1,169.2 | 1.43× faster |
| Output reuse: stack | 512 × 3, float64 | 4,450.0 | 3,120.0 | 1.43× faster |
| empty | 3 elements | 120.5 | 84.4 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 2,100.0 | 1.43× faster |
| frombuffer | 3 elements | 167.5 | 117.0 | 1.43× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,690.0 | 10,950.0 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,300.0 | 1.43× faster |
| Array method: reshape | 3 elements | 137.0 | 95.4 | 1.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,750.0 | 2,600.0 | 1.44× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,710.0 | 10,880.0 | 1.44× faster |
| fmax | 1,024 elements | 519.5 | 359.0 | 1.45× faster |
| nvarray | 1,024 elements | 229.1 | 158.3 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| Output reuse: square | 512 × 3, float64 | 440.0 | 300.0 | 1.47× faster |
| Output reuse: square | 8 × 3, float64 | 250.0 | 170.0 | 1.47× faster |
| fmin | 1,024 elements | 528.5 | 358.5 | 1.47× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 990.0 | 670.0 | 1.48× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 1,150.0 | 1.48× faster |
| trunc | 3 elements | 250.5 | 167.5 | 1.50× faster |
| fmin.different | 1,024 elements | 493.0 | 329.5 | 1.50× faster |
| true divide | 3 elements | 242.8 | 162.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 2,000.0 | 1.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 450.0 | 300.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 2,600.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 450.0 | 300.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| floor divide | 3 elements | 270.0 | 180.0 | 1.50× faster |
| in-place power | 3 elements | 300.0 | 200.0 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 270.0 | 180.0 | 1.50× faster |
| Output reuse: ceil | 512 × 3, float64 | 450.0 | 300.0 | 1.50× faster |
| divide | 3 elements | 242.4 | 161.1 | 1.50× faster |
| integer less equal | 1,024 elements, int64 | 426.5 | 282.8 | 1.51× faster |
| Output reuse: trunc | 8 × 3, float64 | 250.0 | 165.0 | 1.52× faster |
| integer less | 1,024 elements, int64 | 425.3 | 280.5 | 1.52× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,290.0 | 1,510.0 | 1.52× faster |
| 3D vector subtraction | pre-existing rows | 260.7 | 171.4 | 1.52× faster |
| integer greater equal | 1,024 elements, int64 | 429.9 | 282.5 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| integer equal | 1,024 elements, int64 | 428.1 | 280.7 | 1.53× faster |
| integer greater | 1,024 elements, int64 | 427.3 | 280.0 | 1.53× faster |
| sin out | 8 elements | 290.0 | 190.0 | 1.53× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,175.0 | 1,425.0 | 1.53× faster |
| empty | 1,024 elements | 141.8 | 92.9 | 1.53× faster |
| concatenate | 3 elements | 416.0 | 272.5 | 1.53× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,600.0 | 1,700.0 | 1.53× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,700.0 | 1.53× faster |
| floor | 1,024 elements | 408.1 | 266.6 | 1.53× faster |
| interp.periodic | 1,024 elements | 25,297.0 | 16,499.0 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,500.0 | 1.53× faster |
| square | 3 elements | 253.0 | 165.0 | 1.53× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 445.0 | 290.0 | 1.53× faster |
| fromiter | 3 elements | 379.5 | 247.0 | 1.54× faster |
| 2D vector subtraction | pre-existing rows | 260.4 | 168.9 | 1.54× faster |
| around.decimals | 1,024 elements | 2,044.0 | 1,325.5 | 1.54× faster |
| Output reuse: radians | 8 × 3, float64 | 270.0 | 175.0 | 1.54× faster |
| integer operator.not equal | 1,024 elements, int64 | 468.0 | 302.4 | 1.55× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,850.0 | 8,300.0 | 1.55× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,700.0 | 8,200.0 | 1.55× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,705.0 | 2,390.0 | 1.55× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 450.0 | 290.0 | 1.55× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 450.0 | 290.0 | 1.55× faster |
| negative | 1,024 elements | 409.0 | 263.5 | 1.55× faster |
| 3D vector component-wise multiplication | pre-existing rows | 264.3 | 170.2 | 1.55× faster |
| 3D vector addition | pre-existing rows | 265.4 | 170.1 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 2,050.0 | 1.56× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,288.5 | 1,464.8 | 1.56× faster |
| sqrt | 1,024 elements | 610.0 | 390.3 | 1.56× faster |
| ndim | 1,024 elements | 152.5 | 97.5 | 1.56× faster |
| ndim | 3 elements | 152.0 | 97.0 | 1.57× faster |
| round.decimals | 1,024 elements | 2,101.0 | 1,340.5 | 1.57× faster |
| absolute | 1,024 elements | 411.2 | 262.1 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 660.0 | 420.0 | 1.57× faster |
| 2D vector addition | pre-existing rows | 264.1 | 168.0 | 1.57× faster |
| abs | 1,024 elements | 412.6 | 262.2 | 1.57× faster |
| 2D vector component-wise multiplication | pre-existing rows | 264.0 | 167.6 | 1.58× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,100.0 | 8,300.0 | 1.58× faster |
| Output reuse: exp | 8 × 3, float64 | 300.0 | 190.0 | 1.58× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,500.0 | 7,900.0 | 1.58× faster |
| power | 1,024 elements | 6,825.2 | 4,311.9 | 1.58× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,000.0 | 8,200.0 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,700.0 | 8,000.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| where(condition): 1d | 8 elements | 270.0 | 170.0 | 1.59× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| copysign | 3 elements | 273.5 | 171.5 | 1.59× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 670.0 | 420.0 | 1.60× faster |
| pow | 1,024 elements | 6,888.7 | 4,311.7 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| Output reuse: expm1 | 8 × 3, float64 | 320.0 | 200.0 | 1.60× faster |
| Output reuse: signbit | 512 × 3, float64 | 400.0 | 250.0 | 1.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 499.9 | 1.60× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,888.2 | 2,428.6 | 1.60× faster |
| array | 3 elements | 220.2 | 137.3 | 1.60× faster |
| vecdot | 1,024 elements | 886.0 | 552.0 | 1.61× faster |
| Output reuse: rint | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| add | 1,024 elements | 477.9 | 295.4 | 1.62× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,300.0 | 8,200.0 | 1.62× faster |
| fmin | 3 elements | 280.0 | 172.5 | 1.62× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,600.0 | 1,600.0 | 1.62× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 400.0 | 1.62× faster |
| subtract | 1,024 elements | 475.5 | 292.6 | 1.63× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,500.0 | 8,300.0 | 1.63× faster |
| fabs | 3 elements | 255.5 | 157.0 | 1.63× faster |
| var | 1,024 elements | 5,490.0 | 3,373.0 | 1.63× faster |
| Arguments: take clip | 8 × 3, float64 | 700.0 | 430.0 | 1.63× faster |
| multiply | 1,024 elements | 476.8 | 292.6 | 1.63× faster |
| Output reuse: log | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| Output reuse: log2 | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 670.0 | 410.0 | 1.63× faster |
| Output reuse: round | 512 × 3, float64 | 850.0 | 520.0 | 1.63× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,650.0 | 1.64× faster |
| Arguments: transpose axes | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| squeeze | 1 × 3 | 250.5 | 153.0 | 1.64× faster |
| prod | 1,024 elements | 2,148.0 | 1,309.5 | 1.64× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,280.0 | 780.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,400.0 | 1.64× faster |
| sqrt out | 512 elements | 460.0 | 280.0 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,150.0 | 8,000.0 | 1.64× faster |
| fmax | 3 elements | 282.0 | 171.5 | 1.64× faster |
| Output reuse: maximum | 512 × 3, float64 | 890.0 | 540.0 | 1.65× faster |
| Output reuse: arctan | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| empty like | 3 elements | 205.0 | 124.0 | 1.65× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,820.0 | 1,100.0 | 1.65× faster |
| trunc | 1,024 elements | 441.0 | 266.5 | 1.65× faster |
| var | 3 elements | 4,627.0 | 2,795.5 | 1.66× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,750.0 | 8,300.0 | 1.66× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,950.0 | 7,800.0 | 1.66× faster |
| integer operator.greater | 1,024 elements, int64 | 442.7 | 266.4 | 1.66× faster |
| integer operator.equal | 1,024 elements, int64 | 442.9 | 266.4 | 1.66× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 499.9 | 300.0 | 1.67× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,000.0 | 7,800.0 | 1.67× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| in-place floor divide | 3 elements | 500.0 | 300.0 | 1.67× faster |
| Arguments: empty like shape | 512 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 210.0 | 1.67× faster |
| Output reuse: minimum | 512 × 3, float64 | 900.0 | 540.0 | 1.67× faster |
| integer operator.greater equal | 1,024 elements, int64 | 442.8 | 265.5 | 1.67× faster |
| integer operator.less equal | 1,024 elements, int64 | 443.2 | 265.4 | 1.67× faster |
| integer operator.less | 1,024 elements, int64 | 441.4 | 264.1 | 1.67× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,400.0 | 8,000.0 | 1.68× faster |
| arcsinh | 3 elements | 261.5 | 156.0 | 1.68× faster |
| arange | 1,024 elements | 444.8 | 265.3 | 1.68× faster |
| logical not | 1,024 elements | 663.7 | 395.6 | 1.68× faster |
| Output reuse: divide | 512 × 3, float64 | 680.0 | 405.0 | 1.68× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,355.0 | 805.0 | 1.68× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,050.0 | 3,000.0 | 1.68× faster |
| integer floor divide | 3 elements, int64 | 247.0 | 146.6 | 1.68× faster |
| atleast 1d | 3 elements | 227.5 | 135.0 | 1.69× faster |
| Array method: copy | 3 elements | 163.3 | 96.9 | 1.69× faster |
| rad2deg | 3 elements | 225.3 | 133.6 | 1.69× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,500.0 | 8,000.0 | 1.69× faster |
| Output reuse: take | 8 × 3, float64 | 980.0 | 580.0 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| Output reuse: clip | 512 × 3, float64 | 2,260.0 | 1,335.0 | 1.69× faster |
| atleast 1d | 1,024 elements | 229.0 | 135.0 | 1.70× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 340.0 | 200.0 | 1.70× faster |
| ones | 1,024 elements | 710.5 | 417.8 | 1.70× faster |
| rint | 3 elements | 247.5 | 145.5 | 1.70× faster |
| degrees | 3 elements | 227.3 | 133.6 | 1.70× faster |
| Array method: flatten | 3 elements | 164.5 | 96.6 | 1.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 2,100.0 | 1.71× faster |
| left shift | 3 elements | 246.9 | 143.9 | 1.72× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,510.0 | 880.0 | 1.72× faster |
| where(condition): 2d | 8 × 2 | 430.0 | 250.0 | 1.72× faster |
| radians | 3 elements | 228.1 | 132.5 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,500.0 | 1.73× faster |
| arctan | 3 elements | 256.5 | 148.5 | 1.73× faster |
| sinh | 3 elements | 261.0 | 151.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,500.0 | 1.73× faster |
| deg2rad | 3 elements | 227.6 | 131.3 | 1.73× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,950.0 | 1,700.0 | 1.74× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,950.0 | 1,700.0 | 1.74× faster |
| Arguments: searchsorted right | 512 elements | 660.0 | 380.0 | 1.74× faster |
| flip | 3 elements | 350.0 | 201.0 | 1.74× faster |
| diagonal | 1 × 3 | 454.0 | 259.5 | 1.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 699.9 | 400.0 | 1.75× faster |
| Array protocol: unpickle | 3 int64 elements | 1,958.9 | 1,119.4 | 1.75× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 400.0 | 1.75× faster |
| integer power | 3 elements, int64 | 245.4 | 140.2 | 1.75× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 5,250.0 | 1.75× faster |
| integer pow | 3 elements, int64 | 246.3 | 140.4 | 1.75× faster |
| right shift | 3 elements | 247.3 | 140.8 | 1.76× faster |
| square | 1,024 elements | 436.5 | 248.0 | 1.76× faster |
| Output reuse: amax | 512 × 3, float64 | 9,260.0 | 5,260.0 | 1.76× faster |
| Output reuse: sinh | 8 × 3, float64 | 370.0 | 210.0 | 1.76× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 900.0 | 510.0 | 1.76× faster |
| log2 | 3 elements | 246.0 | 139.0 | 1.77× faster |
| arcsin | 3 elements | 265.0 | 149.5 | 1.77× faster |
| flip | 1,024 elements | 355.5 | 200.5 | 1.77× faster |
| expm1 | 3 elements | 258.0 | 145.5 | 1.77× faster |
| size | 3 elements | 184.5 | 104.0 | 1.77× faster |
| diagonal | 32 × 32 | 462.5 | 260.0 | 1.78× faster |
| Output reuse: tan | 512 × 3, float64 | 4,580.0 | 2,570.0 | 1.78× faster |
| 3D vector component-wise division | pre-existing rows | 255.8 | 143.4 | 1.78× faster |
| log1p | 3 elements | 268.5 | 150.5 | 1.78× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 2,800.0 | 1.79× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 750.0 | 420.0 | 1.79× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,630.0 | 8,730.0 | 1.79× faster |
| size | 1,024 elements | 184.5 | 103.0 | 1.79× faster |
| floor divide | 1,024 elements | 7,496.3 | 4,181.7 | 1.79× faster |
| integer remainder | 3 elements, int64 | 247.3 | 137.7 | 1.80× faster |
| integer mod | 3 elements, int64 | 247.2 | 137.6 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| Output reuse: log10 | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| Output reuse: log1p | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| Output reuse: negative | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| fmin.different | 3 elements | 256.5 | 142.5 | 1.80× faster |
| logical xor | 3 elements | 249.0 | 138.3 | 1.80× faster |
| integer less equal | 3 elements, int64 | 247.7 | 137.5 | 1.80× faster |
| bitwise or | 1,024 elements | 464.1 | 257.3 | 1.80× faster |
| bitwise and | 1,024 elements | 463.6 | 256.7 | 1.81× faster |
| integer equal | 3 elements, int64 | 248.1 | 137.3 | 1.81× faster |
| full | 1,024 elements | 654.5 | 362.0 | 1.81× faster |
| Output reuse: less equal | 512 × 3, float64 | 760.0 | 420.0 | 1.81× faster |
| integer not equal | 3 elements, int64 | 248.3 | 137.0 | 1.81× faster |
| bitwise and | 3 elements | 247.8 | 136.7 | 1.81× faster |
| integer less | 3 elements, int64 | 248.6 | 137.1 | 1.81× faster |
| bitwise or | 3 elements | 248.8 | 137.2 | 1.81× faster |
| integer greater equal | 3 elements, int64 | 249.4 | 137.3 | 1.82× faster |
| Output reuse: floor divide | 8 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| integer greater | 3 elements, int64 | 250.5 | 137.7 | 1.82× faster |
| logical or | 3 elements | 252.2 | 138.5 | 1.82× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,550.0 | 1,400.0 | 1.82× faster |
| copysign | 1,024 elements | 710.0 | 389.5 | 1.82× faster |
| 2D vector component-wise division | pre-existing rows | 256.5 | 140.6 | 1.82× faster |
| log10 | 3 elements | 261.0 | 143.0 | 1.83× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 2,300.0 | 1.83× faster |
| isfinite | 1,024 elements | 426.5 | 233.5 | 1.83× faster |
| bitwise xor | 1,024 elements | 466.4 | 255.3 | 1.83× faster |
| bincount | 3 elements | 269.5 | 147.5 | 1.83× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 320.0 | 175.0 | 1.83× faster |
| bitwise xor | 3 elements | 248.7 | 136.0 | 1.83× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| Arguments: take wrap | 8 × 3, float64 | 715.0 | 390.0 | 1.83× faster |
| Output reuse: not equal | 512 × 3, float64 | 770.0 | 420.0 | 1.83× faster |
| Output reuse: greater | 512 × 3, float64 | 770.0 | 420.0 | 1.83× faster |
| Output reuse: greater equal | 512 × 3, float64 | 770.0 | 420.0 | 1.83× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,250.0 | 1.84× faster |
| Output reuse: abs | 512 × 3, float64 | 460.0 | 250.0 | 1.84× faster |
| integer add | 3 elements, int64 | 247.5 | 134.5 | 1.84× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,500.0 | 5,700.0 | 1.84× faster |
| arctan2 | 3 elements | 267.5 | 144.9 | 1.85× faster |
| not equal | 1,024 elements | 584.0 | 316.2 | 1.85× faster |
| integer subtract | 1,024 elements, int64 | 464.2 | 251.3 | 1.85× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.0 | 5,300.0 | 1.85× faster |
| Arguments: bincount weights | 8 elements | 370.0 | 200.0 | 1.85× faster |
| Array method: astype | 3 elements | 202.6 | 109.5 | 1.85× faster |
| not equal | 3 elements | 256.1 | 138.4 | 1.85× faster |
| Output reuse: ceil | 8 × 3, float64 | 250.0 | 135.0 | 1.85× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 135.0 | 1.85× faster |
| exp | 3 elements | 256.5 | 138.5 | 1.85× faster |
| equal | 3 elements | 256.0 | 138.2 | 1.85× faster |
| less | 3 elements | 256.3 | 138.3 | 1.85× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,400.0 | 1.86× faster |
| Output reuse: sign | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: equal | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| Output reuse: less | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| greater | 3 elements | 257.3 | 138.4 | 1.86× faster |
| signbit | 1,024 elements | 394.5 | 212.0 | 1.86× faster |
| integer subtract | 3 elements, int64 | 248.3 | 133.4 | 1.86× faster |
| less equal | 3 elements | 257.1 | 138.1 | 1.86× faster |
| greater equal | 3 elements | 257.5 | 138.0 | 1.87× faster |
| log | 3 elements | 257.5 | 138.0 | 1.87× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,500.0 | 1.87× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 560.0 | 300.0 | 1.87× faster |
| unique: return counts | 512 elements | 7,210.0 | 3,860.0 | 1.87× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,400.0 | 6,100.0 | 1.87× faster |
| Output reuse: isinf | 512 × 3, float64 | 430.0 | 230.0 | 1.87× faster |
| Output reuse: amin | 512 × 3, float64 | 9,300.0 | 4,970.0 | 1.87× faster |
| signbit | 3 elements | 254.0 | 135.5 | 1.87× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,200.0 | 1.88× faster |
| Array method: copy | 1,024 elements | 340.7 | 181.7 | 1.88× faster |
| operator.divmod | 3 elements | 563.7 | 300.6 | 1.88× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,520.0 | 810.0 | 1.88× faster |
| Output reuse: invert | 512 × 3, int64 | 460.0 | 245.0 | 1.88× faster |
| concatenate | 1,024 elements | 885.0 | 471.0 | 1.88× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,100.0 | 5,900.0 | 1.88× faster |
| integer multiply | 3 elements, int64 | 247.8 | 131.6 | 1.88× faster |
| divmod | 1,024 elements | 7,849.6 | 4,167.8 | 1.88× faster |
| isscalar | 3 elements | 438.0 | 232.5 | 1.88× faster |
| integer divmod | 3 elements, int64 | 539.3 | 285.9 | 1.89× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 5,300.0 | 1.89× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,290.0 | 4,390.0 | 1.89× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,200.0 | 5,900.0 | 1.90× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,500.0 | 5,000.0 | 1.90× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,650.0 | 5,600.0 | 1.90× faster |
| Output reuse: sign | 512 × 3, float64 | 990.0 | 520.0 | 1.90× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,100.0 | 5,300.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,050.0 | 550.0 | 1.91× faster |
| Output reuse: isnan | 512 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| Output reuse: isfinite | 512 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,150.0 | 600.0 | 1.92× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| Arguments: astype dtype | 8 × 3, float64 | 230.0 | 120.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: floor | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: power | 512 × 3, float64 | 10,140.0 | 5,270.0 | 1.92× faster |
| isscalar | 1,024 elements | 443.5 | 230.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,400.0 | 2,800.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 405.0 | 210.0 | 1.93× faster |
| nanmin | 1,024 elements, finite/NaN | 1,786.0 | 926.0 | 1.93× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 473.0 | 244.9 | 1.93× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 170.0 | 1.94× faster |
| nanmax | 1,024 elements, finite/NaN | 1,793.0 | 923.5 | 1.94× faster |
| operator.xor | 1,024 elements | 473.8 | 243.9 | 1.94× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,200.0 | 5,250.0 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,800.0 | 1.94× faster |
| logical and | 1,024 elements | 996.0 | 512.0 | 1.95× faster |
| logical and | 3 elements | 254.1 | 130.6 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,850.0 | 1.95× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 475.7 | 244.4 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,900.0 | 1.95× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,700.0 | 6,000.0 | 1.95× faster |
| isnan | 3 elements | 258.5 | 132.5 | 1.95× faster |
| isinf | 3 elements | 259.5 | 133.0 | 1.95× faster |
| Array method: flatten | 1,024 elements | 356.1 | 181.9 | 1.96× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,350.0 | 1,200.0 | 1.96× faster |
| isfinite | 3 elements | 259.5 | 132.5 | 1.96× faster |
| floor | 3 elements | 229.6 | 117.2 | 1.96× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,600.0 | 4,900.0 | 1.96× faster |
| Output reuse: negative | 8 × 3, float64 | 255.0 | 130.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 1,400.0 | 1.96× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.0 | 290.0 | 1.97× faster |
| arange | 3 elements | 260.9 | 132.5 | 1.97× faster |
| integer power | 1,024 elements, int64 | 1,286.2 | 652.7 | 1.97× faster |
| integer pow | 1,024 elements, int64 | 1,286.8 | 652.8 | 1.97× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,350.0 | 1,190.0 | 1.97× faster |
| ceil | 3 elements | 228.1 | 115.3 | 1.98× faster |
| hypot | 3 elements | 252.3 | 127.4 | 1.98× faster |
| unique | 1,024 elements | 12,377.0 | 6,241.9 | 1.98× faster |
| operator.floordiv | 3 elements | 260.4 | 130.9 | 1.99× faster |
| atleast 2d | 1,024 elements | 391.0 | 196.0 | 1.99× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 999.9 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,550.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,400.0 | 2,700.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| sqrt out | 8 elements | 240.0 | 120.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 320.0 | 160.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: cos | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: invert | 8 × 3, int64 | 260.0 | 130.0 | 2.00× faster |
| full like | 1,024 elements | 806.0 | 401.5 | 2.01× faster |
| integer operator.subtract | 1,024 elements, int64 | 475.0 | 236.4 | 2.01× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,050.0 | 5,000.0 | 2.01× faster |
| Output reuse: copysign | 512 × 3, float64 | 965.0 | 480.0 | 2.01× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,450.0 | 1,715.0 | 2.01× faster |
| rint | 1,024 elements | 444.0 | 220.5 | 2.01× faster |
| operator.left shift | 3 elements | 258.9 | 128.4 | 2.02× faster |
| Array protocol: pickle | 3 int64 elements | 3,209.9 | 1,588.9 | 2.02× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 4,800.0 | 2.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 4,150.0 | 2.02× faster |
| atleast 2d | 3 elements | 397.0 | 196.0 | 2.03× faster |
| copy | 1,024 elements | 493.0 | 243.0 | 2.03× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,240.0 | 610.0 | 2.03× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,100.0 | 3,000.0 | 2.03× faster |
| squeeze | 1 × 16 × 64 | 241.0 | 118.5 | 2.03× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,500.0 | 2,700.0 | 2.04× faster |
| Output reuse: isnan | 8 × 3, float64 | 265.0 | 130.0 | 2.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,500.0 | 5,600.0 | 2.05× faster |
| round.decimals | 3 elements | 1,484.5 | 721.5 | 2.06× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| Array method: max | 1,024 elements | 488.9 | 237.2 | 2.06× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,100.0 | 4,900.0 | 2.06× faster |
| operator.right shift | 3 elements | 259.8 | 126.0 | 2.06× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 4,750.0 | 2.06× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,930.0 | 935.0 | 2.06× faster |
| integer operator.power | 1,024 elements, int64 | 1,309.7 | 634.0 | 2.07× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,190.0 | 1,060.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| less | 1,024 elements | 579.0 | 280.0 | 2.07× faster |
| operator.xor | 3 elements | 260.1 | 125.7 | 2.07× faster |
| linspace: dtype=float64 | 512 samples | 3,250.0 | 1,570.0 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| Output reuse: vecdot | 8 × 3, float64 | 580.0 | 280.0 | 2.07× faster |
| greater | 1,024 elements | 582.4 | 281.0 | 2.07× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,170.0 | 3,940.0 | 2.07× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,360.0 | 1,620.0 | 2.07× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 4,000.0 | 2.08× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 2,650.0 | 2.08× faster |
| integer multiply | 1,024 elements, int64 | 764.2 | 368.2 | 2.08× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,400.0 | 2,600.0 | 2.08× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,300.0 | 2.08× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| Output reuse: fmax | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| less equal | 1,024 elements | 580.2 | 279.2 | 2.08× faster |
| Array method: min | 1,024 elements | 492.3 | 236.9 | 2.08× faster |
| greater equal | 1,024 elements | 581.0 | 279.4 | 2.08× faster |
| Output reuse: signbit | 8 × 3, float64 | 260.0 | 125.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| Output reuse: isinf | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,500.0 | 2,640.0 | 2.08× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,785.0 | 6,130.0 | 2.09× faster |
| normalize | 1,024 elements | 1,881.1 | 901.4 | 2.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,550.0 | 1,700.0 | 2.09× faster |
| integer operator.bitwise or | 3 elements, int64 | 260.3 | 124.6 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,400.0 | 2.09× faster |
| sin | 3 elements | 235.0 | 112.3 | 2.09× faster |
| equal | 1,024 elements | 583.2 | 278.6 | 2.09× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,700.0 | 3,200.0 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,050.0 | 2.10× faster |
| integer operator.bitwise and | 3 elements, int64 | 262.0 | 125.0 | 2.10× faster |
| Output reuse: multiply | 512 × 3, float64 | 630.0 | 300.0 | 2.10× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 242.8 | 115.6 | 2.10× faster |
| Output reuse: fmin | 512 × 3, float64 | 820.0 | 390.0 | 2.10× faster |
| copy | 3 elements | 324.0 | 154.0 | 2.10× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 950.0 | 2.11× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 900.0 | 2.11× faster |
| Output reuse: divide | 8 × 3, float64 | 380.0 | 180.0 | 2.11× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 2,650.0 | 2.11× faster |
| repeat | 1,024 elements | 1,737.5 | 822.0 | 2.11× faster |
| Output reuse: power | 8 × 3, float64 | 550.0 | 260.0 | 2.12× faster |
| ones like | 1,024 elements | 947.0 | 447.5 | 2.12× faster |
| result type | 1,024 elements | 143.1 | 67.6 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| result type | 3 elements | 143.3 | 67.5 | 2.12× faster |
| arccos | 3 elements | 237.0 | 111.6 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 800.0 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 800.0 | 2.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 850.0 | 400.0 | 2.12× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 160.0 | 2.12× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,520.0 | 5,870.0 | 2.13× faster |
| minimum | 3 elements | 253.2 | 118.7 | 2.13× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,400.0 | 3,000.0 | 2.13× faster |
| Output reuse: sin | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,350.0 | 1,100.0 | 2.14× faster |
| integer operator.power | 3 elements, int64 | 259.9 | 121.6 | 2.14× faster |
| maximum | 3 elements | 254.0 | 118.8 | 2.14× faster |
| Output reuse: exp | 512 × 3, float64 | 3,230.0 | 1,510.0 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,150.0 | 3,800.0 | 2.14× faster |
| expm1 | 1,024 elements | 2,949.0 | 1,373.5 | 2.15× faster |
| shape | 3 elements | 167.5 | 78.0 | 2.15× faster |
| shape | 1,024 elements | 167.5 | 78.0 | 2.15× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,860.0 | 1,330.0 | 2.15× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 530.0 | 2.15× faster |
| integer operator.remainder | 3 elements, int64 | 260.4 | 121.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,300.0 | 2.15× faster |
| Output reuse: fabs | 8 × 3, float64 | 280.0 | 130.0 | 2.15× faster |
| integer operator.less | 3 elements, int64 | 261.6 | 121.4 | 2.15× faster |
| integer operator.equal | 3 elements, int64 | 261.7 | 121.4 | 2.16× faster |
| integer operator.less equal | 3 elements, int64 | 262.4 | 121.7 | 2.16× faster |
| integer operator.not equal | 3 elements, int64 | 263.0 | 121.9 | 2.16× faster |
| tan | 3 elements | 233.8 | 108.3 | 2.16× faster |
| logical not | 3 elements | 229.5 | 106.2 | 2.16× faster |
| cos | 3 elements | 229.8 | 106.3 | 2.16× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 300.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 300.0 | 2.17× faster |
| Output reuse: isfinite | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,950.0 | 899.9 | 2.17× faster |
| Output reuse: add | 512 × 3, float64 | 630.0 | 290.0 | 2.17× faster |
| Output reuse: subtract | 512 × 3, float64 | 630.0 | 290.0 | 2.17× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,000.0 | 460.0 | 2.17× faster |
| exp | 1,024 elements | 2,291.0 | 1,052.0 | 2.18× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,500.0 | 3,900.0 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,650.0 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,650.0 | 2.18× faster |
| linalg.norm | 1,024 elements | 1,204.6 | 551.9 | 2.18× faster |
| tan | 1,024 elements | 3,764.3 | 1,720.2 | 2.19× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 985.0 | 450.0 | 2.19× faster |
| around.decimals | 3 elements | 1,443.5 | 658.5 | 2.19× faster |
| Output reuse: multiply | 8 × 3, float64 | 395.0 | 180.0 | 2.19× faster |
| integer operator.greater equal | 3 elements, int64 | 267.0 | 121.4 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 550.0 | 250.0 | 2.20× faster |
| integer positive | 1,024 elements, int64 | 410.8 | 186.5 | 2.20× faster |
| integer operator.greater | 3 elements, int64 | 267.0 | 121.2 | 2.20× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,400.0 | 2,900.0 | 2.21× faster |
| integer operator.multiply | 1,024 elements, int64 | 777.6 | 352.3 | 2.21× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,200.0 | 2.21× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,380.0 | 1,980.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| integer negative | 3 elements, int64 | 229.5 | 103.5 | 2.22× faster |
| integer absolute | 3 elements, int64 | 227.1 | 102.2 | 2.22× faster |
| integer positive | 3 elements, int64 | 229.8 | 102.9 | 2.23× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,250.0 | 2.24× faster |
| invert | 3 elements | 231.0 | 103.1 | 2.24× faster |
| integer operator.subtract | 3 elements, int64 | 260.7 | 116.3 | 2.24× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,010.0 | 450.0 | 2.24× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,010.0 | 450.0 | 2.24× faster |
| positive | 3 elements | 230.6 | 102.7 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 899.9 | 400.0 | 2.25× faster |
| integer abs | 3 elements, int64 | 230.4 | 102.4 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| sign | 3 elements | 235.0 | 104.4 | 2.25× faster |
| bitwise not | 1,024 elements | 413.4 | 183.6 | 2.25× faster |
| bitwise not | 3 elements | 232.5 | 103.0 | 2.26× faster |
| arctan | 1,024 elements | 3,575.5 | 1,583.5 | 2.26× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,200.0 | 2,300.0 | 2.26× faster |
| integer maximum | 3 elements, int64 | 246.3 | 108.9 | 2.26× faster |
| integer minimum | 3 elements, int64 | 246.2 | 108.8 | 2.26× faster |
| linspace: retstep=True | 512 samples | 3,010.0 | 1,330.0 | 2.26× faster |
| bitwise invert | 3 elements | 233.2 | 103.0 | 2.26× faster |
| invert | 1,024 elements | 416.0 | 183.5 | 2.27× faster |
| Arguments: interp period | 512 elements | 10,780.0 | 4,750.0 | 2.27× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,100.0 | 2.27× faster |
| integer operator.add | 3 elements, int64 | 264.7 | 116.4 | 2.27× faster |
| Output reuse: cos | 512 × 3, float64 | 4,170.0 | 1,830.0 | 2.28× faster |
| integer operator.multiply | 3 elements, int64 | 263.8 | 115.6 | 2.28× faster |
| bitwise invert | 1,024 elements | 419.3 | 183.6 | 2.28× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 700.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 350.0 | 2.29× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 350.0 | 2.29× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 350.0 | 2.29× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 350.0 | 2.29× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Output reuse: add | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Output reuse: subtract | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,400.0 | 1,900.0 | 2.32× faster |
| unravel index | 3 elements | 500.5 | 215.5 | 2.32× faster |
| indices | 32 × 32 | 2,319.5 | 998.5 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,350.0 | 6,600.0 | 2.33× faster |
| cos | 1,024 elements | 2,860.0 | 1,229.3 | 2.33× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,025.0 | 440.0 | 2.33× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,400.0 | 6,600.1 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,400.0 | 6,600.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 700.0 | 300.0 | 2.33× faster |
| in-place bitwise and | 1,024 elements | 700.0 | 300.0 | 2.33× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 630.0 | 270.0 | 2.33× faster |
| transpose | 16 × 64 | 280.5 | 120.0 | 2.34× faster |
| bool | scalar 1,024 | 178.0 | 76.0 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,000.0 | 6,400.0 | 2.34× faster |
| Array method: all | 1,024 elements | 1,126.9 | 480.6 | 2.34× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,200.0 | 5,200.0 | 2.35× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 304.0 | 129.5 | 2.35× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,500.0 | 6,600.0 | 2.35× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,350.0 | 1,000.0 | 2.35× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| transpose | 1 × 3 | 283.0 | 120.0 | 2.36× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,700.0 | 2.36× faster |
| Arguments: tobytes order | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| integer operator.positive | 1,024 elements, int64 | 425.2 | 179.8 | 2.36× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 14,900.0 | 6,300.0 | 2.37× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 5,100.0 | 2.37× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,525.0 | 5,270.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,000.0 | 6,300.0 | 2.38× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,050.0 | 2.38× faster |
| count nonzero | 3 elements | 221.5 | 93.0 | 2.38× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,300.0 | 2.38× faster |
| Output reuse: right shift | 512 × 3, int64 | 670.0 | 280.0 | 2.39× faster |
| sqrt | 3 elements | 228.6 | 95.5 | 2.39× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 4,800.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 250.0 | 2.40× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 600.0 | 250.0 | 2.40× faster |
| Output reuse: remainder | 8 × 3, float64 | 600.0 | 250.0 | 2.40× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,400.0 | 999.9 | 2.40× faster |
| abs | 3 elements | 233.5 | 97.2 | 2.40× faster |
| linspace: dtype=bool | 512 samples | 3,700.0 | 1,540.0 | 2.40× faster |
| absolute | 3 elements | 234.3 | 97.5 | 2.40× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,250.0 | 1,350.0 | 2.41× faster |
| column stack | 1,024 elements | 2,209.5 | 916.5 | 2.41× faster |
| 3D vector absolute value | pre-existing rows | 235.1 | 97.5 | 2.41× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,050.0 | 850.0 | 2.41× faster |
| bool | scalar 3 | 184.5 | 76.5 | 2.41× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,000.0 | 6,200.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,300.0 | 2.42× faster |
| Output reuse: round | 8 × 3, float64 | 630.0 | 260.0 | 2.42× faster |
| Output reuse: sum | 512 × 3, float64 | 4,050.0 | 1,670.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D vector absolute value | pre-existing rows | 234.6 | 96.3 | 2.44× faster |
| Output reuse: maximum | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: fmax | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: fmin | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,950.0 | 799.9 | 2.44× faster |
| arcsin | 1,024 elements | 4,217.0 | 1,726.0 | 2.44× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 450.0 | 2.44× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 450.0 | 2.44× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 450.0 | 2.44× faster |
| Arguments: index range | 512 × 3, float64 | 17,170.0 | 7,020.0 | 2.45× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,175.0 | 2,520.0 | 2.45× faster |
| isclose | 1,024 elements | 10,555.5 | 4,304.5 | 2.45× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,400.0 | 2,600.0 | 2.46× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,290.0 | 930.0 | 2.46× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,500.0 | 2.47× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 370.0 | 150.0 | 2.47× faster |
| where | 1,024 elements | 1,102.1 | 446.7 | 2.47× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,800.0 | 6,400.0 | 2.47× faster |
| negative | 3 elements | 234.8 | 95.1 | 2.47× faster |
| Array method: min | 3 elements | 378.0 | 152.5 | 2.48× faster |
| frombuffer.offset | 3 elements | 331.0 | 133.5 | 2.48× faster |
| Output reuse: left shift | 512 × 3, int64 | 670.0 | 270.0 | 2.48× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,245.0 | 2,915.0 | 2.49× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,700.0 | 6,300.0 | 2.49× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,700.0 | 6,300.0 | 2.49× faster |
| remainder | 1,024 elements | 7,484.7 | 3,000.2 | 2.49× faster |
| integer operator.invert | 1,024 elements, int64 | 431.6 | 172.9 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 750.0 | 300.0 | 2.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| linspace: dtype=int64 | 512 samples | 4,050.0 | 1,620.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 500.0 | 200.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| in-place right shift | 3 elements | 500.0 | 200.0 | 2.50× faster |
| mod | 1,024 elements | 7,490.3 | 2,993.2 | 2.50× faster |
| Array method: max | 3 elements | 382.2 | 152.5 | 2.51× faster |
| integer operator.positive | 3 elements, int64 | 240.2 | 95.8 | 2.51× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,300.0 | 6,100.0 | 2.51× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,300.0 | 6,100.0 | 2.51× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,300.0 | 6,100.0 | 2.51× faster |
| fliplr | 3 elements | 261.0 | 104.0 | 2.51× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,300.0 | 3,700.0 | 2.51× faster |
| frombuffer.offset | 1,024 elements | 334.5 | 133.0 | 2.52× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,850.0 | 6,300.0 | 2.52× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,400.0 | 6,100.0 | 2.52× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 3,600.0 | 2.53× faster |
| integer operator.negative | 3 elements, int64 | 242.4 | 95.8 | 2.53× faster |
| take | 1,024 elements | 2,442.0 | 964.0 | 2.53× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,540.0 | 1,000.0 | 2.54× faster |
| arccos | 1,024 elements | 4,494.4 | 1,767.7 | 2.54× faster |
| logical or | 1,024 elements | 997.5 | 391.7 | 2.55× faster |
| nonzero | 3 elements | 401.0 | 157.0 | 2.55× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 2,500.0 | 2.56× faster |
| logical xor | 1,024 elements | 906.2 | 352.8 | 2.57× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,070.0 | 1,195.0 | 2.57× faster |
| integer operator.invert | 3 elements, int64 | 245.9 | 95.7 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 350.0 | 2.57× faster |
| 2D vector unary plus | pre-existing rows | 245.6 | 95.5 | 2.57× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 850.0 | 2.59× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 850.0 | 2.59× faster |
| 3D vector unary plus | pre-existing rows | 248.3 | 95.6 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 250.0 | 2.60× faster |
| Output reuse: minimum | 8 × 3, float64 | 390.0 | 150.0 | 2.60× faster |
| integer operator.absolute | 3 elements, int64 | 244.2 | 93.9 | 2.60× faster |
| divmod | 3 elements | 563.0 | 215.4 | 2.61× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,550.0 | 2,500.0 | 2.62× faster |
| sum method: out | 8 × 4 × 3, float64 | 970.0 | 370.0 | 2.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,200.0 | 2.62× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,200.0 | 2.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,200.0 | 2.62× faster |
| fliplr | 1,024 elements | 273.5 | 104.0 | 2.63× faster |
| Output reuse: sin | 512 × 3, float64 | 4,550.0 | 1,730.0 | 2.63× faster |
| array equiv | 3 elements | 1,070.5 | 402.5 | 2.66× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 799.9 | 300.0 | 2.67× faster |
| variable-count repeat | 8 elements, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,400.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 900.0 | 2.67× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| reshape | 1,024 elements | 448.0 | 168.0 | 2.67× faster |
| intp | scalar 3 | 200.0 | 75.0 | 2.67× faster |
| integer divide | 1,024 elements, int64 | 1,680.6 | 629.6 | 2.67× faster |
| integer true divide | 1,024 elements, int64 | 1,680.7 | 629.6 | 2.67× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 5,500.0 | 2.67× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 503.7 | 188.4 | 2.67× faster |
| intp | scalar 1,024 | 202.0 | 75.5 | 2.68× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 5,600.0 | 2.68× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,135.0 | 4,530.0 | 2.68× faster |
| diag | 32 elements | 952.5 | 355.5 | 2.68× faster |
| int64 | scalar 1,024 | 201.0 | 75.0 | 2.68× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,900.0 | 2,200.0 | 2.68× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 504.4 | 188.0 | 2.68× faster |
| Array method: prod | 3 elements | 441.5 | 164.5 | 2.68× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,160.0 | 2,665.0 | 2.69× faster |
| sinh | 1,024 elements | 4,914.5 | 1,828.5 | 2.69× faster |
| Output reuse: copysign | 8 × 3, float64 | 390.0 | 145.0 | 2.69× faster |
| int64 | scalar 3 | 202.0 | 75.0 | 2.69× faster |
| Arguments: tobytes order | 512 × 3, float64 | 970.0 | 360.0 | 2.69× faster |
| 2D vector addition | indexed row, tuple as right operand | 506.1 | 187.8 | 2.69× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 505.7 | 187.2 | 2.70× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,100.0 | 2.71× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 4,100.0 | 2.71× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,200.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| Arguments: index range | 8 × 3, float64 | 1,240.0 | 455.0 | 2.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,200.0 | 2.73× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 2,200.0 | 2.73× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,550.0 | 2,400.0 | 2.73× faster |
| Array method: sum | 1,024 elements | 570.4 | 208.8 | 2.73× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,100.0 | 1,500.0 | 2.73× faster |
| Arguments: reshape copy | 512 × 3, float64 | 960.0 | 350.0 | 2.74× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,500.0 | 2.76× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,800.0 | 2,100.0 | 2.76× faster |
| array equal | 3 elements | 884.0 | 320.0 | 2.76× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 514.5 | 186.2 | 2.76× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,150.0 | 1,500.0 | 2.77× faster |
| 2D vector addition | indexed row, tuple as left operand | 513.0 | 185.3 | 2.77× faster |
| linspace: endpoint=False | 512 samples | 2,825.0 | 1,020.0 | 2.77× faster |
| matmul | 1,024 elements | 898.6 | 324.2 | 2.77× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 2,200.0 | 2.77× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,355.0 | 4,090.0 | 2.78× faster |
| allclose | 1,024 elements | 11,720.0 | 4,220.5 | 2.78× faster |
| sign | 1,024 elements | 939.9 | 338.2 | 2.78× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 5,100.0 | 2.78× faster |
| Output reuse: greater | 8 × 3, float64 | 390.0 | 140.0 | 2.79× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,300.0 | 2.79× faster |
| squared distance | 1,024 elements | 1,327.0 | 475.3 | 2.79× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,709.0 | 612.0 | 2.79× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 533.6 | 190.8 | 2.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 250.0 | 2.80× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 250.0 | 2.80× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 560.0 | 200.0 | 2.80× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 507.7 | 180.6 | 2.81× faster |
| unravel index | 1,024 elements | 1,950.0 | 693.5 | 2.81× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 534.9 | 190.2 | 2.81× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,800.0 | 2.82× faster |
| 3D vector negation | pre-existing rows | 250.3 | 88.8 | 2.82× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 505.0 | 178.9 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,700.0 | 2.82× faster |
| 3D vector addition | indexed row, tuple as right operand | 533.9 | 188.8 | 2.83× faster |
| array equal | 1,024 elements | 1,312.5 | 464.0 | 2.83× faster |
| Array method: any | 3 elements | 738.5 | 261.0 | 2.83× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 533.7 | 188.6 | 2.83× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 535.0 | 189.0 | 2.83× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,250.0 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 850.0 | 300.0 | 2.83× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 850.0 | 300.0 | 2.83× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 850.0 | 300.0 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 850.0 | 300.0 | 2.83× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,950.0 | 2,450.0 | 2.84× faster |
| Output reuse: var | 512 × 3, float64 | 13,110.0 | 4,620.0 | 2.84× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,800.0 | 3,100.0 | 2.84× faster |
| 3D vector addition | indexed row, tuple as left operand | 533.3 | 187.7 | 2.84× faster |
| Arguments: index tuple | 8 × 3, float64 | 910.0 | 320.0 | 2.84× faster |
| 2D vector negation | pre-existing rows | 250.1 | 87.9 | 2.85× faster |
| array equiv | 1,024 elements | 1,541.5 | 541.0 | 2.85× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,000.0 | 350.0 | 2.86× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,050.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 4,900.0 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 350.0 | 2.86× faster |
| Output reuse: not equal | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Output reuse: less | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Output reuse: less equal | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| empty like | 1,024 elements | 344.5 | 120.5 | 2.86× faster |
| Output reuse: clip | 8 × 3, float64 | 1,230.0 | 430.0 | 2.86× faster |
| where(condition): 2d | 512 × 2 | 4,320.0 | 1,510.0 | 2.86× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,625.0 | 4,755.0 | 2.87× faster |
| diag | 3 elements | 745.5 | 259.5 | 2.87× faster |
| eye | 32 × 32 | 1,017.0 | 354.0 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,400.0 | 2.88× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 920.0 | 320.0 | 2.88× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 528.5 | 183.3 | 2.88× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,314.0 | 3,915.0 | 2.89× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 3,700.0 | 2.89× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,800.0 | 2,000.0 | 2.90× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,500.0 | 1,550.0 | 2.90× faster |
| log | 1,024 elements | 3,140.5 | 1,080.5 | 2.91× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,200.0 | 2.91× faster |
| sort | 3 elements, non-monotonic | 583.5 | 200.5 | 2.91× faster |
| outer | 1,024 elements | 7,185.5 | 2,464.0 | 2.92× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 528.8 | 181.2 | 2.92× faster |
| reshape | 3 elements | 448.0 | 153.5 | 2.92× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,080.0 | 370.0 | 2.92× faster |
| Output reuse: log | 512 × 3, float64 | 4,530.0 | 1,550.0 | 2.92× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| Output reuse: equal | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| Output reuse: greater equal | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,450.0 | 2,200.0 | 2.93× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,230.0 | 760.0 | 2.93× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 266.0 | 90.5 | 2.94× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,145.0 | 4,460.0 | 2.95× faster |
| Arguments: var correction | 512 × 3, float64 | 13,240.0 | 4,490.0 | 2.95× faster |
| log1p | 1,024 elements | 4,842.5 | 1,641.5 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,200.0 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,200.0 | 2.95× faster |
| column stack | 3 elements | 1,246.0 | 421.5 | 2.96× faster |
| Array method: astype | 1,024 elements | 628.5 | 212.6 | 2.96× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,310.0 | 780.0 | 2.96× faster |
| Output reuse: cumprod | 512 × 3, float64 | 3,975.0 | 1,340.0 | 2.97× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,810.0 | 610.0 | 2.97× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,330.0 | 4,490.0 | 2.97× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,070.0 | 2,380.0 | 2.97× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,950.0 | 2,000.0 | 2.97× faster |
| eye | 2 × 2 | 728.5 | 244.5 | 2.98× faster |
| clip | 1,024 elements | 1,934.7 | 648.5 | 2.98× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,820.0 | 610.0 | 2.98× faster |
| log2 | 1,024 elements | 3,212.0 | 1,076.5 | 2.98× faster |
| vstack | 1,024 elements | 1,928.0 | 645.0 | 2.99× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,495.0 | 500.0 | 2.99× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,000.0 | 1,335.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 899.9 | 300.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 200.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 200.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 500.0 | 3.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,000.0 | 3,000.0 | 3.00× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,150.0 | 1,050.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| Arguments: index tuple | 512 × 3, float64 | 930.0 | 310.0 | 3.00× faster |
| Output reuse: hypot | 8 × 3, float64 | 450.0 | 150.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 499.9 | 3.00× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,610.0 | 535.0 | 3.01× faster |
| 2D vector subtraction | existing row, tuple as right operand | 413.1 | 136.7 | 3.02× faster |
| matmul | 3 elements | 465.2 | 153.9 | 3.02× faster |
| random.rand | 3 elements | 396.0 | 131.0 | 3.02× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 740.0 | 3.04× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 2,300.0 | 3.04× faster |
| arctan2 | 1,024 elements | 8,749.6 | 2,869.5 | 3.05× faster |
| Output reuse: std | 512 × 3, float64 | 13,700.0 | 4,480.0 | 3.06× faster |
| diff | 1,024 elements | 1,534.5 | 501.0 | 3.06× faster |
| 2D vector addition | existing row, tuple as right operand | 415.6 | 135.6 | 3.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.0 | 1,500.0 | 3.07× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 430.0 | 140.0 | 3.07× faster |
| random.rand | 1,024 elements | 3,800.0 | 1,233.5 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D vector subtraction | existing row, tuple as left operand | 423.0 | 136.6 | 3.10× faster |
| isneginf | 1,024 elements | 1,295.5 | 418.0 | 3.10× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,550.0 | 500.0 | 3.10× faster |
| trace | 32 × 32 | 721.5 | 232.5 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,900.0 | 1,900.0 | 3.11× faster |
| vstack | 3 elements | 1,339.5 | 431.0 | 3.11× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 428.1 | 137.6 | 3.11× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 425.3 | 136.6 | 3.11× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,340.0 | 750.0 | 3.12× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D vector addition | existing row, tuple as left operand | 425.5 | 135.4 | 3.14× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 350.0 | 3.14× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,540.0 | 490.0 | 3.14× faster |
| Arguments: take clip | 512 × 3, float64 | 3,690.0 | 1,170.0 | 3.15× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,000.0 | 1,900.0 | 3.16× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,675.0 | 1,480.0 | 3.16× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 790.0 | 250.0 | 3.16× faster |
| variable-count repeat | 8 elements, float64, reversed | 950.0 | 300.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 441.7 | 139.1 | 3.18× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,240.0 | 390.0 | 3.18× faster |
| Output reuse: positive | 512 × 3, float64 | 795.0 | 250.0 | 3.18× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,000.0 | 2,200.0 | 3.18× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 2,200.0 | 3.18× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 2,200.0 | 3.18× faster |
| Arguments: reshape copy | 8 × 3, float64 | 700.0 | 220.0 | 3.18× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 440.6 | 138.3 | 3.19× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 420.4 | 131.8 | 3.19× faster |
| 3D vector subtraction | existing row, tuple as right operand | 443.2 | 138.8 | 3.19× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,775.0 | 4,310.0 | 3.20× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 409.9 | 128.1 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 250.0 | 3.20× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 750.0 | 3.20× faster |
| Arguments: searchsorted right | 8 elements | 640.0 | 200.0 | 3.20× faster |
| trace | 1 × 3 | 700.0 | 218.5 | 3.20× faster |
| Output reuse: left shift | 8 × 3, int64 | 450.0 | 140.0 | 3.21× faster |
| Output reuse: right shift | 8 × 3, int64 | 450.0 | 140.0 | 3.21× faster |
| Arguments: std correction | 512 × 3, float64 | 13,900.0 | 4,320.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,970.0 | 4,330.0 | 3.23× faster |
| diff | 3 elements | 1,268.0 | 392.5 | 3.23× faster |
| linalg.det | 32 × 32 | 6,336.1 | 1,958.9 | 3.23× faster |
| 3D vector subtraction | existing row, tuple as left operand | 447.5 | 138.2 | 3.24× faster |
| operator.matmul | 1,024 elements | 928.5 | 286.0 | 3.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 400.0 | 3.25× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,390.0 | 1,350.0 | 3.25× faster |
| determinant | 32 × 32 | 6,340.8 | 1,949.0 | 3.25× faster |
| integer divide | 3 elements, int64 | 523.7 | 160.9 | 3.25× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,270.0 | 390.0 | 3.26× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 6,200.0 | 3.27× faster |
| integer true divide | 3 elements, int64 | 527.3 | 160.8 | 3.28× faster |
| 3D vector addition | existing row, tuple as right operand | 450.2 | 137.2 | 3.28× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 438.1 | 133.2 | 3.29× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 19,900.0 | 6,050.0 | 3.29× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 429.5 | 130.0 | 3.30× faster |
| 3D vector addition | existing row, tuple as left operand | 454.0 | 137.1 | 3.31× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 430.6 | 130.0 | 3.31× faster |
| random.uniform | 1,024 elements | 4,575.0 | 1,380.5 | 3.31× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,300.0 | 4,000.0 | 3.33× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,300.0 | 4,000.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 450.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 450.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 450.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| cumprod | 1,024 elements | 4,245.1 | 1,272.2 | 3.34× faster |
| Output reuse: stack | 8 × 3, float64 | 1,570.0 | 470.0 | 3.34× faster |
| count nonzero | 1,024 elements | 582.0 | 173.5 | 3.35× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,885.0 | 560.0 | 3.37× faster |
| positive | 1,024 elements | 629.2 | 186.8 | 3.37× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,450.0 | 3,100.0 | 3.37× faster |
| Arguments: unique equal nan | 512 elements | 7,675.0 | 2,270.0 | 3.38× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| dot | 1,024 elements | 814.6 | 240.2 | 3.39× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,730.0 | 510.0 | 3.39× faster |
| broadcast arrays | 3 elements | 825.5 | 243.0 | 3.40× faster |
| ravel multi index | 3 elements | 606.5 | 178.5 | 3.40× faster |
| Output reuse: mean | 512 × 3, float64 | 5,200.0 | 1,530.0 | 3.40× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,000.0 | 3.40× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,800.0 | 1,700.0 | 3.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| broadcast arrays | 1,024 elements | 827.5 | 242.0 | 3.42× faster |
| integer operator.matmul | 3 elements, int64 | 462.5 | 135.0 | 3.43× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 490.0 | 3.43× faster |
| meshgrid | two 32-element vectors | 6,945.0 | 2,019.5 | 3.44× faster |
| inner | 1,024 elements | 947.5 | 275.5 | 3.44× faster |
| Array protocol: iter | 3 int64 elements | 386.3 | 112.3 | 3.44× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| stack | 1,024 elements | 1,872.9 | 542.4 | 3.45× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,765.0 | 510.0 | 3.46× faster |
| rollaxis | 1 × 3 | 510.5 | 147.5 | 3.46× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,850.0 | 1,400.0 | 3.46× faster |
| rollaxis | 16 × 64 | 511.0 | 147.5 | 3.46× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise xor | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place left shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place right shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| distance | 1,024 elements | 1,799.1 | 513.6 | 3.50× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,250.0 | 1,210.0 | 3.51× faster |
| moveaxis | 1 × 3 | 1,695.5 | 482.5 | 3.51× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,940.0 | 1,120.0 | 3.52× faster |
| sin | 1,024 elements | 4,096.4 | 1,164.1 | 3.52× faster |
| take | 3 elements | 619.5 | 176.0 | 3.52× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 850.0 | 3.53× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 850.0 | 3.53× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 2,600.0 | 3.54× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 2,600.0 | 3.54× faster |
| Arguments: astype dtype | 512 × 3, float64 | 885.0 | 250.0 | 3.54× faster |
| identity | 32 × 32 | 1,344.5 | 379.5 | 3.54× faster |
| all | 1,024 elements | 1,557.6 | 439.6 | 3.54× faster |
| Output reuse: prod | 512 × 3, float64 | 3,810.0 | 1,075.0 | 3.54× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,050.0 | 1,985.0 | 3.55× faster |
| Output reuse: argmin | 8 × 3, float64 | 640.0 | 180.0 | 3.56× faster |
| Array protocol: iter | 1,024 int64 elements | 19,262.0 | 5,383.0 | 3.58× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 860.0 | 240.0 | 3.58× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 860.0 | 240.0 | 3.58× faster |
| flatnonzero | 3 elements | 753.5 | 210.0 | 3.59× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,650.0 | 5,467.9 | 3.59× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 900.0 | 250.0 | 3.60× faster |
| vecdot | 3 elements | 443.5 | 123.0 | 3.61× faster |
| Output reuse: argmax | 8 × 3, float64 | 650.0 | 180.0 | 3.61× faster |
| moveaxis | 16 × 64 | 1,715.5 | 474.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,350.0 | 2,850.0 | 3.63× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 850.0 | 3.65× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 850.0 | 3.65× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,750.0 | 750.0 | 3.67× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,100.0 | 300.0 | 3.67× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,100.0 | 300.0 | 3.67× faster |
| arcsinh | 1,024 elements | 6,708.0 | 1,827.5 | 3.67× faster |
| cross | 1,024 × 3 | 16,701.0 | 4,547.6 | 3.67× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,820.0 | 2,670.0 | 3.68× faster |
| squared length | 1,024 elements | 850.2 | 231.1 | 3.68× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,950.0 | 800.0 | 3.69× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,900.0 | 1,600.0 | 3.69× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,600.0 | 700.0 | 3.71× faster |
| Arguments: full like shape | 8 × 3, float64 | 820.0 | 220.0 | 3.73× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 2,600.0 | 3.73× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,850.0 | 1,300.0 | 3.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 750.0 | 3.73× faster |
| where | 3 elements | 493.7 | 132.0 | 3.74× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 750.0 | 200.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 750.0 | 200.0 | 3.75× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,650.0 | 440.0 | 3.75× faster |
| Output reuse: take | 512 × 3, float64 | 3,450.0 | 920.0 | 3.75× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,620.0 | 430.0 | 3.77× faster |
| rad2deg | 1,024 elements | 1,196.4 | 317.3 | 3.77× faster |
| integer operator.true divide | 3 elements, int64 | 537.6 | 142.5 | 3.77× faster |
| degrees | 1,024 elements | 1,196.3 | 317.0 | 3.77× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| full like | 3 elements | 621.5 | 164.5 | 3.78× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,285.0 | 340.0 | 3.78× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,380.0 | 1,680.0 | 3.80× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,520.0 | 1,450.0 | 3.81× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 800.0 | 210.0 | 3.81× faster |
| identity | 2 × 2 | 1,033.5 | 271.0 | 3.81× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,660.0 | 1,220.0 | 3.82× faster |
| full | 3 elements | 479.5 | 125.5 | 3.82× faster |
| argmax | 1,024 elements | 1,190.5 | 311.5 | 3.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,450.0 | 900.0 | 3.83× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,580.0 | 410.0 | 3.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| Arguments: ones like shape | 8 × 3, float64 | 830.0 | 215.0 | 3.86× faster |
| stack | 3 elements | 1,328.8 | 343.4 | 3.87× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,865.0 | 480.0 | 3.89× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 900.0 | 3.89× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 900.0 | 3.89× faster |
| interp.unordered | 3 elements | 630.0 | 162.0 | 3.89× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 780.0 | 200.0 | 3.90× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,800.0 | 460.0 | 3.91× faster |
| broadcast shapes | 1,024 elements | 811.5 | 207.0 | 3.92× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,340.0 | 340.0 | 3.94× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 2,500.0 | 3.96× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,110.0 | 280.0 | 3.96× faster |
| Array protocol: repr | 1,024 int64 elements | 15,886.0 | 4,006.8 | 3.96× faster |
| isposinf | 1,024 elements | 1,653.0 | 415.5 | 3.98× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,110.0 | 530.0 | 3.98× faster |
| searchsorted | 3 elements | 585.5 | 147.0 | 3.98× faster |
| broadcast shapes | 3 elements | 829.5 | 207.5 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 750.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 350.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 350.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,800.0 | 450.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 800.0 | 200.0 | 4.00× faster |
| ptp | 1,024 elements | 1,547.5 | 386.5 | 4.00× faster |
| unique: return index | 512 elements | 13,120.0 | 3,260.0 | 4.02× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,610.0 | 400.0 | 4.03× faster |
| interp.unordered | 1,024 elements | 45,042.5 | 11,188.5 | 4.03× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,180.0 | 540.0 | 4.04× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,340.0 | 1,320.0 | 4.05× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,250.0 | 800.0 | 4.06× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,250.0 | 800.0 | 4.06× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,755.0 | 430.0 | 4.08× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,430.0 | 1,320.0 | 4.11× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,730.0 | 1,145.0 | 4.13× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 750.0 | 4.13× faster |
| sin out | 512 elements | 2,730.0 | 660.0 | 4.14× faster |
| around | 1,024 elements | 884.0 | 213.5 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,450.0 | 350.0 | 4.14× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 580.0 | 140.0 | 4.14× faster |
| repeat | 3 elements | 583.0 | 140.5 | 4.15× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,700.0 | 3,300.0 | 4.15× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| Array method: all | 3 elements | 637.6 | 152.9 | 4.17× faster |
| Array method: sum | 3 elements | 378.7 | 90.7 | 4.18× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,755.0 | 420.0 | 4.18× faster |
| cumsum | 1,024 elements | 4,235.0 | 1,010.0 | 4.19× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| hypot | 1,024 elements | 3,030.7 | 718.9 | 4.22× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,110.0 | 500.0 | 4.22× faster |
| operator.matmul | 3 elements | 496.5 | 117.5 | 4.23× faster |
| interp | 3 elements | 647.5 | 153.0 | 4.23× faster |
| Array method: mean | 1,024 elements | 1,546.5 | 365.0 | 4.24× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,550.0 | 600.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 850.0 | 200.0 | 4.25× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 850.0 | 200.0 | 4.25× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| ix  | 1,024 elements | 1,457.3 | 339.5 | 4.29× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,150.0 | 500.0 | 4.30× faster |
| Array protocol: contains | 1,024 int64 elements | 1,121.1 | 260.3 | 4.31× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,450.0 | 3,100.0 | 4.34× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,170.0 | 500.0 | 4.34× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,050.0 | 700.0 | 4.36× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,335.0 | 765.0 | 4.36× faster |
| log10 | 1,024 elements | 4,696.0 | 1,076.5 | 4.36× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 400.0 | 4.38× faster |
| hstack | 1,024 elements | 1,410.1 | 321.6 | 4.38× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,335.0 | 760.0 | 4.39× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 500.0 | 4.40× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,650.0 | 600.0 | 4.42× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,550.0 | 350.0 | 4.43× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,830.0 | 1,540.0 | 4.44× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,550.0 | 800.0 | 4.44× faster |
| round | 1,024 elements | 815.8 | 183.4 | 4.45× faster |
| 2D vector cross product | pre-existing rows | 314.1 | 70.6 | 4.45× faster |
| expand dims | 1,024 elements | 1,034.0 | 232.0 | 4.46× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,070.0 | 6,970.0 | 4.46× faster |
| broadcast to | 3 elements | 1,508.5 | 338.0 | 4.46× faster |
| expand dims | 3 elements | 1,036.0 | 231.0 | 4.48× faster |
| broadcast to | 1,024 elements | 1,511.0 | 336.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,350.0 | 300.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 900.0 | 200.0 | 4.50× faster |
| ix  | 3 elements | 1,469.6 | 325.9 | 4.51× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 550.0 | 4.55× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 500.0 | 4.60× faster |
| nansum | 1,024 elements, finite/NaN | 4,406.0 | 957.5 | 4.60× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,210.0 | 480.0 | 4.60× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,730.0 | 6,890.0 | 4.61× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,890.0 | 620.0 | 4.66× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,540.0 | 330.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,925.0 | 5,980.0 | 4.67× faster |
| argmin | 3 elements | 661.0 | 141.5 | 4.67× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,570.0 | 550.0 | 4.67× faster |
| std | 1,024 elements | 5,865.0 | 1,253.5 | 4.68× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,580.0 | 550.0 | 4.69× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,460.0 | 310.0 | 4.71× faster |
| fabs | 1,024 elements | 1,521.0 | 322.0 | 4.72× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,560.0 | 330.0 | 4.73× faster |
| ravel multi index | 1,024 elements | 3,669.5 | 776.0 | 4.73× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,470.0 | 310.0 | 4.74× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,890.0 | 2,070.0 | 4.78× faster |
| argmax | 3 elements | 669.0 | 140.0 | 4.78× faster |
| Array method: any | 1,024 elements | 1,229.5 | 255.5 | 4.81× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,545.0 | 5,910.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,880.0 | 2,040.0 | 4.84× faster |
| Output reuse: amax | 8 × 3, float64 | 1,260.0 | 260.0 | 4.85× faster |
| inner | 3 elements | 513.5 | 105.5 | 4.87× faster |
| array split | 1,024 elements | 3,869.5 | 791.0 | 4.89× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,400.0 | 1,100.0 | 4.91× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,400.0 | 1,100.0 | 4.91× faster |
| sum | 1,024 elements | 1,085.7 | 219.0 | 4.96× faster |
| split | 1,024 elements | 4,314.0 | 867.0 | 4.98× faster |
| array split | 3 elements | 3,267.5 | 656.5 | 4.98× faster |
| split | 3 elements | 3,685.5 | 738.0 | 4.99× faster |
| meshgrid | two 3-element vectors | 6,297.0 | 1,260.0 | 5.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,500.0 | 500.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| in-place mod | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place left shift | 3 elements | 500.0 | 100.0 | 5.00× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,210.0 | 5,030.0 | 5.01× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,350.0 | 5,030.0 | 5.04× faster |
| nonzero | 1,024 elements | 2,960.0 | 587.0 | 5.04× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,850.0 | 565.0 | 5.04× faster |
| amax | 1,024 elements | 983.6 | 194.6 | 5.05× faster |
| amin | 1,024 elements | 982.2 | 193.8 | 5.07× faster |
| zeros like | 1,024 elements | 858.1 | 169.1 | 5.07× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,800.0 | 2,700.0 | 5.11× faster |
| Array method: mean | 3 elements | 1,313.0 | 256.5 | 5.12× faster |
| Output reuse: amin | 8 × 3, float64 | 1,280.0 | 250.0 | 5.12× faster |
| around | 3 elements | 693.0 | 135.0 | 5.13× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,850.0 | 360.0 | 5.14× faster |
| argsort | 3 elements, non-monotonic | 791.5 | 154.0 | 5.14× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,700.0 | 5.15× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,370.0 | 460.0 | 5.15× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,650.0 | 320.0 | 5.16× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| zeros like: dtype=int | 512 elements | 880.0 | 170.0 | 5.18× faster |
| zeros like: dtype=float | 512 elements | 880.0 | 170.0 | 5.18× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,830.0 | 4,985.0 | 5.18× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 2,700.0 | 5.19× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 2,700.0 | 5.19× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,000.0 | 5.20× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,600.0 | 500.0 | 5.20× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,520.0 | 1,060.0 | 5.21× faster |
| flatnonzero | 1,024 elements | 3,358.0 | 644.5 | 5.21× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,950.0 | 4,980.0 | 5.21× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,650.0 | 5.25× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,100.0 | 400.0 | 5.25× faster |
| dot | 3 elements | 383.3 | 73.0 | 5.25× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,550.0 | 5,050.0 | 5.26× faster |
| 3D vector dot product | pre-existing rows | 385.8 | 73.0 | 5.28× faster |
| zeros like: dtype=bool | 8 elements | 740.0 | 140.0 | 5.29× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,720.0 | 5,045.0 | 5.30× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,100.0 | 2,650.0 | 5.32× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 600.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,600.0 | 300.0 | 5.33× faster |
| array | 1,024 elements | 20,981.5 | 3,932.0 | 5.34× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,920.0 | 5,020.0 | 5.36× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,510.0 | 840.0 | 5.37× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,700.0 | 5.37× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,700.0 | 5.37× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,700.0 | 5.37× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.1 | 2,700.0 | 5.37× faster |
| 2D vector dot product | pre-existing rows | 384.6 | 71.6 | 5.37× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,180.0 | 5,010.0 | 5.43× faster |
| interp | 1,024 elements | 4,779.5 | 878.5 | 5.44× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,320.0 | 610.0 | 5.44× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 1,100.0 | 5.45× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,300.0 | 2,600.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 399.9 | 5.50× faster |
| deg2rad | 1,024 elements | 1,194.2 | 217.0 | 5.50× faster |
| radians | 1,024 elements | 1,191.9 | 216.3 | 5.51× faster |
| zeros like: dtype=bool | 512 elements | 800.0 | 145.0 | 5.52× faster |
| Output reuse: radians | 512 × 3, float64 | 1,660.0 | 300.0 | 5.53× faster |
| argwhere | 1,024 elements | 3,937.8 | 710.9 | 5.54× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,700.0 | 2,650.0 | 5.55× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 899.9 | 5.56× faster |
| Output reuse: logical and | 8 × 3, float64 | 950.0 | 170.0 | 5.59× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 250.0 | 5.60× faster |
| zeros like: dtype=float | 8 elements | 730.0 | 130.0 | 5.62× faster |
| bincount | 1,024 elements | 1,544.5 | 275.0 | 5.62× faster |
| round | 3 elements | 599.4 | 106.5 | 5.63× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,650.0 | 1,000.0 | 5.65× faster |
| zeros like: dtype=int | 8 elements | 735.0 | 130.0 | 5.65× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 899.9 | 5.67× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,275.0 | 400.0 | 5.69× faster |
| Output reuse: logical xor | 8 × 3, float64 | 915.0 | 160.0 | 5.72× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,150.0 | 900.0 | 5.72× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,520.0 | 440.0 | 5.73× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,240.0 | 390.0 | 5.74× faster |
| Output reuse: logical or | 8 × 3, float64 | 920.0 | 160.0 | 5.75× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,565.0 | 440.0 | 5.83× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,250.0 | 900.0 | 5.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 600.0 | 5.83× faster |
| argmin | 1,024 elements | 1,190.5 | 203.5 | 5.85× faster |
| ones like | 3 elements | 774.5 | 131.5 | 5.89× faster |
| Output reuse: prod | 8 × 3, float64 | 1,130.0 | 190.0 | 5.95× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,310.0 | 220.0 | 5.95× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,075.0 | 180.0 | 5.97× faster |
| ones | 3 elements | 529.3 | 88.5 | 5.98× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 600.0 | 100.0 | 6.00× faster |
| diagflat | 32 elements | 2,509.5 | 417.5 | 6.01× faster |
| Output reuse: sum | 8 × 3, float64 | 1,175.0 | 195.0 | 6.03× faster |
| Arguments: interp period | 8 elements | 5,805.0 | 960.0 | 6.05× faster |
| unique: return index | 8 elements | 2,730.0 | 450.0 | 6.07× faster |
| searchsorted | 1,024 elements | 9,603.5 | 1,581.5 | 6.07× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,040.0 | 170.0 | 6.12× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,105.0 | 3,420.0 | 6.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| ptp | 3 elements | 1,334.5 | 214.0 | 6.24× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 400.0 | 6.25× faster |
| random.uniform | 3 elements | 1,061.5 | 169.5 | 6.26× faster |
| Arguments: unique options | 512 elements | 20,695.0 | 3,290.0 | 6.29× faster |
| cumsum | 3 elements | 853.5 | 135.5 | 6.30× faster |
| random.randint | 1,024 elements | 8,079.5 | 1,282.0 | 6.30× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 300.0 | 6.33× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,470.0 | 230.0 | 6.39× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,790.0 | 280.0 | 6.39× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| outer | 3 elements | 1,180.5 | 182.5 | 6.47× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,250.0 | 500.0 | 6.50× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,730.0 | 420.0 | 6.50× faster |
| prod | 3 elements | 886.0 | 135.5 | 6.54× faster |
| Output reuse: all | 8 × 3, float64 | 1,190.0 | 180.0 | 6.61× faster |
| squared length | 3 elements | 418.8 | 63.2 | 6.63× faster |
| mean | 1,024 elements | 1,796.0 | 271.0 | 6.63× faster |
| 3D vector squared length | pre-existing rows | 420.0 | 63.2 | 6.65× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| tile | 1,024 elements | 2,175.0 | 318.5 | 6.83× faster |
| linspace: dtype=int64 | 8 samples | 3,210.0 | 470.0 | 6.83× faster |
| isneginf | 3 elements | 878.5 | 128.5 | 6.84× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,450.0 | 500.0 | 6.90× faster |
| zeros like | 3 elements | 676.2 | 97.8 | 6.91× faster |
| hstack | 3 elements | 974.5 | 139.8 | 6.97× faster |
| 2D vector squared length | pre-existing rows | 422.3 | 60.5 | 6.98× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| Output reuse: any | 8 × 3, float64 | 1,190.0 | 170.0 | 7.00× faster |
| any | 3 elements | 1,167.0 | 166.5 | 7.01× faster |
| diagflat | 3 elements | 2,227.5 | 317.0 | 7.03× faster |
| Output reuse: isneginf | 8 × 3, float64 | 845.0 | 120.0 | 7.04× faster |
| clip | 3 elements | 1,174.0 | 166.6 | 7.05× faster |
| interp.periodic | 3 elements | 5,607.0 | 794.5 | 7.06× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,200.0 | 170.0 | 7.06× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,560.0 | 360.0 | 7.11× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 14,170.0 | 1,977.5 | 7.17× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,910.0 | 405.0 | 7.19× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,600.0 | 360.0 | 7.22× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 700.0 | 7.29× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,100.0 | 150.0 | 7.33× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,030.0 | 140.0 | 7.36× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,800.0 | 1,600.0 | 7.38× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 700.0 | 7.43× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,900.0 | 1,600.0 | 7.44× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| Arguments: index memoryview | 8 × 3, float64 | 975.0 | 130.0 | 7.50× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,460.0 | 1,660.0 | 7.51× faster |
| linspace: dtype=float64 | 8 samples | 2,780.0 | 370.0 | 7.51× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,660.0 | 220.0 | 7.55× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,460.0 | 1,650.0 | 7.55× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,860.0 | 1,700.0 | 7.56× faster |
| cumprod | 3 elements | 812.9 | 106.1 | 7.66× faster |
| indices | 2 × 2 | 1,523.0 | 198.0 | 7.69× faster |
| amin | 3 elements | 844.1 | 109.0 | 7.74× faster |
| amax | 3 elements | 849.9 | 109.5 | 7.76× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,200.0 | 150.0 | 8.00× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,300.0 | 160.0 | 8.12× faster |
| linspace: dtype=bool | 8 samples | 2,970.0 | 360.0 | 8.25× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 300.0 | 8.33× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,110.0 | 250.0 | 8.44× faster |
| roll | 1,024 elements | 3,913.0 | 463.0 | 8.45× faster |
| isposinf | 3 elements | 1,075.0 | 126.5 | 8.50× faster |
| linspace: retstep=True | 8 samples | 2,580.0 | 300.0 | 8.60× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,730.0 | 200.0 | 8.65× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,730.0 | 200.0 | 8.65× faster |
| sum | 3 elements | 874.0 | 100.8 | 8.67× faster |
| 3D vector squared distance | pre-existing rows | 667.8 | 76.2 | 8.76× faster |
| squared distance | 3 elements | 663.0 | 75.1 | 8.83× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 120.0 | 8.83× faster |
| linspace | 1,024 elements | 3,131.2 | 352.8 | 8.88× faster |
| linspace: endpoint=False | 8 samples | 2,400.0 | 270.0 | 8.89× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 400.0 | 9.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| 2D vector squared distance | pre-existing rows | 667.0 | 72.9 | 9.15× faster |
| Output reuse: any | 512 × 3, float64 | 4,305.0 | 470.0 | 9.16× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 400.0 | 9.25× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 700.0 | 9.29× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,350.0 | 360.0 | 9.31× faster |
| distance | 3 elements | 1,073.6 | 113.8 | 9.43× faster |
| 3D vector distance | pre-existing rows | 1,079.5 | 114.0 | 9.47× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,180.0 | 230.0 | 9.48× faster |
| 2D vector distance | pre-existing rows | 1,078.4 | 112.5 | 9.59× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,210.0 | 230.0 | 9.61× faster |
| any | 1,024 elements | 1,613.0 | 166.5 | 9.69× faster |
| all | 3 elements | 1,062.3 | 109.4 | 9.71× faster |
| Output reuse: all | 512 × 3, float64 | 4,600.0 | 470.0 | 9.79× faster |
| nansum | 3 elements, finite/NaN | 2,287.5 | 233.5 | 9.80× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| linalg.norm | 3 elements | 770.4 | 78.0 | 9.88× faster |
| 3D vector length (norm) | pre-existing rows | 772.3 | 78.1 | 9.89× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,925.0 | 800.0 | 9.91× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,730.0 | 170.0 | 10.18× faster |
| 2D vector length (norm) | pre-existing rows | 775.8 | 76.1 | 10.19× faster |
| determinant | 3 × 3 | 1,396.1 | 136.8 | 10.21× faster |
| mean | 3 elements | 1,561.5 | 153.0 | 10.21× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,335.0 | 1,300.0 | 10.26× faster |
| random.randint | 3 elements | 2,365.0 | 230.5 | 10.26× faster |
| linalg.det | 3 × 3 | 1,436.1 | 137.1 | 10.47× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,805.0 | 170.0 | 10.62× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,000.0 | 650.0 | 10.77× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,530.0 | 135.0 | 11.33× faster |
| tile | 3 elements | 1,651.5 | 145.0 | 11.39× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 600.0 | 11.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 600.0 | 11.50× faster |
| Output reuse: mean | 8 × 3, float64 | 2,200.0 | 190.0 | 11.58× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,400.0 | 550.0 | 11.64× faster |
| unique: return counts | 8 elements | 4,750.0 | 390.0 | 12.18× faster |
| Output reuse: var | 8 × 3, float64 | 5,210.0 | 420.0 | 12.40× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,670.0 | 2,130.0 | 12.52× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,720.0 | 2,110.0 | 12.66× faster |
| argwhere | 3 elements | 1,332.5 | 104.4 | 12.76× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 500.0 | 12.80× faster |
| normalize | 3 elements | 1,193.4 | 92.8 | 12.86× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,315.0 | 640.0 | 12.99× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 500.0 | 13.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,500.0 | 500.0 | 13.00× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,180.0 | 2,090.0 | 13.00× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,610.0 | 200.0 | 13.05× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,185.0 | 2,080.0 | 13.07× faster |
| Output reuse: std | 8 × 3, float64 | 5,500.0 | 420.0 | 13.10× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,550.0 | 500.0 | 13.10× faster |
| 3D vector normalization | pre-existing rows | 1,221.2 | 92.8 | 13.16× faster |
| nanmax | 3 elements, finite/NaN | 1,604.5 | 121.5 | 13.21× faster |
| roll | 3 elements | 3,522.0 | 266.5 | 13.22× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,350.0 | 400.0 | 13.38× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,890.0 | 140.0 | 13.50× faster |
| nanmin | 3 elements, finite/NaN | 1,651.0 | 122.0 | 13.53× faster |
| 2D vector normalization | pre-existing rows | 1,228.6 | 90.4 | 13.59× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,215.0 | 530.0 | 13.61× faster |
| linspace | 3 elements | 2,421.5 | 176.5 | 13.72× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,500.0 | 400.0 | 13.75× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 500.0 | 13.80× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,000.0 | 500.0 | 14.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 500.0 | 14.00× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,800.0 | 400.0 | 14.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,800.0 | 400.0 | 14.50× faster |
| Array protocol: contains | 3 int64 elements | 875.7 | 59.7 | 14.67× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,500.0 | 170.0 | 14.71× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 400.0 | 14.75× faster |
| Arguments: unique options | 8 elements | 8,205.0 | 550.0 | 14.92× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,625.0 | 1,980.0 | 14.96× faster |
| Arguments: unique equal nan | 8 elements | 4,600.0 | 305.0 | 15.08× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,050.0 | 400.0 | 15.12× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,150.0 | 400.0 | 15.37× faster |
| random.seed | seed value | 1,434.5 | 93.0 | 15.42× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,915.0 | 1,610.0 | 15.48× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,110.0 | 1,610.0 | 15.60× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,410.0 | 1,940.0 | 15.68× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,625.0 | 1,575.0 | 16.27× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,775.0 | 1,560.0 | 16.52× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,415.0 | 1,990.0 | 16.79× faster |
| Arguments: var correction | 8 × 3, float64 | 5,260.0 | 310.0 | 16.97× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,430.0 | 320.0 | 16.97× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 350.0 | 17.14× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,615.0 | 1,950.0 | 17.24× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,260.0 | 300.0 | 17.53× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,660.0 | 300.0 | 18.87× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,590.0 | 290.0 | 19.28× faster |
| Arguments: std correction | 8 × 3, float64 | 5,610.0 | 290.0 | 19.34× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,015.0 | 830.0 | 21.70× faster |
| std | 3 elements | 4,926.0 | 219.5 | 22.44× faster |
| unique | 3 elements | 4,500.0 | 191.8 | 23.46× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,130.0 | 680.0 | 25.19× faster |
| isclose | 3 elements | 8,028.0 | 267.5 | 30.01× faster |
| unique: axis=0, return index | 8 × 2 | 14,095.0 | 410.0 | 34.38× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,525.0 | 560.0 | 34.87× faster |
| unique: axis=0, return counts | 8 × 2 | 15,950.0 | 455.0 | 35.05× faster |
| unique: axis=0, return counts | 512 × 2 | 135,915.0 | 3,860.0 | 35.21× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 186,650.0 | 5,230.0 | 35.69× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 153,505.0 | 3,800.0 | 40.40× faster |
| unique: axis=0, return index | 512 × 2 | 145,155.0 | 3,530.0 | 41.12× faster |
| allclose | 3 elements | 8,940.0 | 179.5 | 49.81× faster |
| 3D vector cross product | pre-existing rows | 9,712.0 | 96.8 | 100.33× faster |
| cross | 3 elements | 9,742.5 | 96.8 | 100.65× faster |
| Array protocol: repr | 3 int64 elements | 11,300.0 | 86.3 | 130.94× faster |
| coplanar | 4 points | 12,266.0 | 66.0 | 185.85× faster |
| coplanar | 1,024 points | 742,837.0 | 986.5 | 753.00× faster |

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

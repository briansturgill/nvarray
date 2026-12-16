# nvarray full benchmark (arm64, windows)

**2026-12-16 02:48 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1989/1997**
Median nvarray vs NumPy: **2.67× faster** · Average nvarray vs NumPy: **4.28× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 77.0 | 83.0 | 1.08× slower |
| asarray **NumPy wins** | 1,024 elements | 77.0 | 82.5 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 76.5 | 80.0 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 77.0 | 80.0 | 1.04× slower |
| Array protocol: len | 3 int64 elements | 51.2 | 51.2 | same speed |
| Array protocol: len | 1,024 int64 elements | 51.2 | 51.2 | same speed |
| Arguments: array copy | 8 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: array copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Array method: tobytes | 1,024 elements | 197.6 | 193.9 | 1.02× faster |
| Array method: tolist | 3 elements | 100.4 | 98.5 | 1.02× faster |
| Array method: tobytes | 3 elements | 81.1 | 78.2 | 1.04× faster |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 95.0 | 1.05× faster |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 49,740.0 | 44,409.5 | 1.12× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 111.5 | 99.0 | 1.13× faster |
| Array method: transpose | 1,024 elements | 168.0 | 148.5 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 55,432.0 | 48,661.0 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 213.1 | 186.2 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 156.5 | 136.5 | 1.15× faster |
| Array method: tolist | 1,024 elements | 11,439.0 | 9,815.0 | 1.17× faster |
| Array method: transpose | 3 elements | 175.5 | 150.5 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,376.9 | 1,172.8 | 1.17× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 1,700.0 | 1.24× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,700.0 | 1.24× faster |
| Array method: reshape | 1,024 elements | 137.0 | 110.6 | 1.24× faster |
| Array method: ravel | 1,024 elements | 97.7 | 78.4 | 1.25× faster |
| integer add | 1,024 elements, int64 | 465.1 | 369.7 | 1.26× faster |
| integer negative | 1,024 elements, int64 | 412.3 | 327.1 | 1.26× faster |
| Array method: ravel | 3 elements | 98.6 | 78.2 | 1.26× faster |
| right shift | 1,024 elements | 515.5 | 404.6 | 1.27× faster |
| power | 3 elements | 271.4 | 212.5 | 1.28× faster |
| pow | 3 elements | 271.8 | 212.8 | 1.28× faster |
| integer absolute | 1,024 elements, int64 | 416.7 | 325.2 | 1.28× faster |
| integer abs | 1,024 elements, int64 | 417.1 | 325.4 | 1.28× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 50,898.0 | 39,107.0 | 1.30× faster |
| left shift | 1,024 elements | 503.6 | 386.9 | 1.30× faster |
| subtract | 3 elements | 252.0 | 191.7 | 1.31× faster |
| float64 | scalar 1,024 | 103.5 | 78.5 | 1.32× faster |
| Output reuse: sqrt | 512 × 3, float64 | 780.0 | 590.0 | 1.32× faster |
| multiply | 3 elements | 249.4 | 188.6 | 1.32× faster |
| integer operator.negative | 1,024 elements, int64 | 425.1 | 320.6 | 1.33× faster |
| operator.divmod | 1,024 elements | 1,927.3 | 1,448.4 | 1.33× faster |
| float64 | scalar 3 | 104.5 | 78.5 | 1.33× faster |
| frombuffer.writable | 3 elements | 158.5 | 119.0 | 1.33× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,345.3 | 1,009.6 | 1.33× faster |
| true divide | 1,024 elements | 492.1 | 369.3 | 1.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 1,200.0 | 1.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,200.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 300.0 | 1.33× faster |
| add | 3 elements | 252.6 | 189.4 | 1.33× faster |
| divide | 1,024 elements | 492.6 | 369.1 | 1.33× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 46,887.0 | 35,040.0 | 1.34× faster |
| integer divmod | 1,024 elements, int64 | 1,914.2 | 1,426.6 | 1.34× faster |
| isinf | 1,024 elements | 416.0 | 310.0 | 1.34× faster |
| mod | 3 elements | 273.9 | 204.0 | 1.34× faster |
| remainder | 3 elements | 273.6 | 203.6 | 1.34× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 310.0 | 230.0 | 1.35× faster |
| frombuffer.writable | 1,024 elements | 160.5 | 119.0 | 1.35× faster |
| Output reuse: logical not | 512 × 3, float64 | 830.0 | 615.0 | 1.35× faster |
| integer operator.add | 1,024 elements, int64 | 478.9 | 353.2 | 1.36× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,588.8 | 1,170.6 | 1.36× faster |
| zeros | 1,024 elements | 230.2 | 169.0 | 1.36× faster |
| integer minimum | 1,024 elements, int64 | 505.4 | 370.7 | 1.36× faster |
| integer operator.absolute | 1,024 elements, int64 | 431.0 | 315.9 | 1.36× faster |
| isnan | 1,024 elements | 427.0 | 312.5 | 1.37× faster |
| nvarray | 3 elements | 119.6 | 87.4 | 1.37× faster |
| Output reuse: degrees | 8 × 3, float64 | 260.0 | 190.0 | 1.37× faster |
| integer maximum | 1,024 elements, int64 | 508.4 | 371.3 | 1.37× faster |
| operator.left shift | 1,024 elements | 511.7 | 371.0 | 1.38× faster |
| integer floor divide | 1,024 elements, int64 | 1,396.7 | 1,011.7 | 1.38× faster |
| Output reuse: logical not | 8 × 3, float64 | 250.0 | 180.0 | 1.39× faster |
| zeros | 3 elements | 119.3 | 85.7 | 1.39× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,820.0 | 4,180.0 | 1.39× faster |
| Arguments: bincount weights | 512 elements | 1,060.0 | 760.0 | 1.39× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,830.0 | 4,150.0 | 1.40× faster |
| iterable | 3 elements | 110.0 | 78.0 | 1.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,700.0 | 1.41× faster |
| operator.floordiv | 1,024 elements | 1,408.4 | 995.3 | 1.42× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,700.0 | 11,050.0 | 1.42× faster |
| minimum | 1,024 elements | 488.8 | 343.5 | 1.42× faster |
| iterable | 1,024 elements | 110.5 | 77.5 | 1.43× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,885.0 | 11,140.0 | 1.43× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 1,400.0 | 1.43× faster |
| maximum | 1,024 elements | 491.2 | 343.3 | 1.43× faster |
| integer not equal | 1,024 elements, int64 | 455.8 | 318.0 | 1.43× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,740.0 | 10,960.0 | 1.44× faster |
| Output reuse: divmod | 8 × 3, float64 | 905.0 | 630.0 | 1.44× faster |
| frombuffer | 3 elements | 167.0 | 116.0 | 1.44× faster |
| frombuffer | 1,024 elements | 167.0 | 116.0 | 1.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| Array method: reshape | 3 elements | 137.1 | 95.2 | 1.44× faster |
| empty | 3 elements | 120.3 | 83.3 | 1.44× faster |
| Arguments: empty like shape | 8 × 3, float64 | 260.0 | 180.0 | 1.44× faster |
| Output reuse: trunc | 512 × 3, float64 | 450.0 | 310.0 | 1.45× faster |
| fmax | 1,024 elements | 520.0 | 357.0 | 1.46× faster |
| nvarray | 1,024 elements | 231.0 | 158.5 | 1.46× faster |
| fmin | 1,024 elements | 522.5 | 358.5 | 1.46× faster |
| operator.right shift | 1,024 elements | 569.5 | 388.3 | 1.47× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,500.0 | 1.47× faster |
| Output reuse: square | 512 × 3, float64 | 440.0 | 300.0 | 1.47× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,700.0 | 1.47× faster |
| Output reuse: square | 8 × 3, float64 | 250.0 | 170.0 | 1.47× faster |
| fmin.different | 1,024 elements | 490.0 | 332.0 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 2,100.0 | 1.48× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 990.0 | 670.0 | 1.48× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 1,150.0 | 1.48× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,222.1 | 1,488.1 | 1.49× faster |
| divide | 3 elements | 244.9 | 164.0 | 1.49× faster |
| trunc | 3 elements | 252.0 | 168.5 | 1.50× faster |
| true divide | 3 elements | 245.8 | 164.2 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 2,600.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 450.0 | 300.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| floor divide | 3 elements | 273.0 | 182.0 | 1.50× faster |
| 3D vector subtraction | pre-existing rows | 261.4 | 173.4 | 1.51× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,400.0 | 8,200.0 | 1.51× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 440.0 | 290.0 | 1.52× faster |
| integer less equal | 1,024 elements, int64 | 427.0 | 281.4 | 1.52× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,450.0 | 8,200.0 | 1.52× faster |
| 3D vector component-wise multiplication | pre-existing rows | 261.1 | 171.9 | 1.52× faster |
| integer equal | 1,024 elements, int64 | 429.6 | 282.4 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| integer less | 1,024 elements, int64 | 429.9 | 282.0 | 1.52× faster |
| Output reuse: exp | 8 × 3, float64 | 290.0 | 190.0 | 1.53× faster |
| 3D vector addition | pre-existing rows | 262.2 | 171.5 | 1.53× faster |
| 2D vector subtraction | pre-existing rows | 262.1 | 171.4 | 1.53× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,600.0 | 1,700.0 | 1.53× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,700.0 | 1.53× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,740.0 | 2,440.0 | 1.53× faster |
| 2D vector component-wise multiplication | pre-existing rows | 260.7 | 169.9 | 1.53× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 445.0 | 290.0 | 1.53× faster |
| integer greater equal | 1,024 elements, int64 | 430.7 | 280.6 | 1.53× faster |
| 2D vector addition | pre-existing rows | 260.9 | 169.6 | 1.54× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,200.0 | 1,430.0 | 1.54× faster |
| integer greater | 1,024 elements, int64 | 432.5 | 281.1 | 1.54× faster |
| interp.periodic | 1,024 elements | 25,284.0 | 16,422.0 | 1.54× faster |
| Output reuse: rint | 512 × 3, float64 | 450.0 | 290.0 | 1.55× faster |
| empty | 1,024 elements | 142.2 | 91.6 | 1.55× faster |
| Output reuse: signbit | 512 × 3, float64 | 390.0 | 250.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 2,050.0 | 1.56× faster |
| Output reuse: trunc | 8 × 3, float64 | 250.0 | 160.0 | 1.56× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,700.0 | 8,100.0 | 1.57× faster |
| integer operator.not equal | 1,024 elements, int64 | 474.0 | 302.1 | 1.57× faster |
| absolute | 1,024 elements | 413.0 | 263.1 | 1.57× faster |
| around.decimals | 1,024 elements | 2,105.5 | 1,341.0 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 660.0 | 420.0 | 1.57× faster |
| square | 3 elements | 258.0 | 164.0 | 1.57× faster |
| fabs | 3 elements | 251.0 | 159.5 | 1.57× faster |
| sqrt | 1,024 elements | 616.6 | 390.7 | 1.58× faster |
| array | 3 elements | 219.3 | 138.6 | 1.58× faster |
| negative | 1,024 elements | 416.2 | 262.4 | 1.59× faster |
| pow | 1,024 elements | 6,828.9 | 4,304.7 | 1.59× faster |
| power | 1,024 elements | 6,832.3 | 4,305.3 | 1.59× faster |
| abs | 1,024 elements | 417.8 | 263.1 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 445.0 | 280.0 | 1.59× faster |
| copysign | 3 elements | 275.0 | 172.5 | 1.59× faster |
| concatenate | 3 elements | 436.5 | 273.5 | 1.60× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,300.0 | 7,700.0 | 1.60× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,800.0 | 8,000.0 | 1.60× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,800.0 | 8,000.0 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 225.0 | 1.60× faster |
| round.decimals | 1,024 elements | 2,153.5 | 1,345.5 | 1.60× faster |
| ndim | 1,024 elements | 154.5 | 96.5 | 1.60× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,000.0 | 8,100.0 | 1.60× faster |
| Output reuse: log2 | 8 × 3, float64 | 305.0 | 190.0 | 1.61× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,400.0 | 1.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,300.0 | 1.61× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,300.0 | 1.61× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,200.0 | 8,200.0 | 1.61× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 660.0 | 410.0 | 1.61× faster |
| sin out | 8 elements | 290.0 | 180.0 | 1.61× faster |
| Arguments: empty like shape | 512 × 3, float64 | 290.0 | 180.0 | 1.61× faster |
| var | 3 elements | 4,552.0 | 2,821.5 | 1.61× faster |
| var | 1,024 elements | 5,463.0 | 3,384.0 | 1.61× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,800.0 | 7,900.0 | 1.62× faster |
| Output reuse: round | 512 × 3, float64 | 860.0 | 530.0 | 1.62× faster |
| ndim | 3 elements | 155.0 | 95.5 | 1.62× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,500.0 | 7,700.0 | 1.62× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 400.0 | 1.62× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 800.0 | 1.62× faster |
| Output reuse: radians | 8 × 3, float64 | 260.0 | 160.0 | 1.62× faster |
| Arguments: take clip | 8 × 3, float64 | 700.0 | 430.0 | 1.63× faster |
| Output reuse: log | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 670.0 | 410.0 | 1.63× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 2,200.0 | 1.64× faster |
| Arguments: transpose axes | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Output reuse: maximum | 512 × 3, float64 | 900.0 | 550.0 | 1.64× faster |
| squeeze | 1 × 3 | 247.5 | 151.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| trunc | 1,024 elements | 440.5 | 267.5 | 1.65× faster |
| where(condition): 1d | 8 elements | 280.0 | 170.0 | 1.65× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,839.9 | 2,329.2 | 1.65× faster |
| Output reuse: arctan | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| integer floor divide | 3 elements, int64 | 248.3 | 149.9 | 1.66× faster |
| fmax | 3 elements | 284.5 | 171.5 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| sqrt out | 512 elements | 450.0 | 270.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| in-place floor divide | 3 elements | 500.0 | 300.0 | 1.67× faster |
| Arguments: searchsorted right | 512 elements | 650.0 | 390.0 | 1.67× faster |
| Output reuse: floor | 512 × 3, float64 | 450.0 | 270.0 | 1.67× faster |
| Output reuse: minimum | 512 × 3, float64 | 900.0 | 540.0 | 1.67× faster |
| integer operator.greater | 1,024 elements, int64 | 442.5 | 264.7 | 1.67× faster |
| integer operator.equal | 1,024 elements, int64 | 444.2 | 265.7 | 1.67× faster |
| arange | 1,024 elements | 446.6 | 267.0 | 1.67× faster |
| fromiter | 3 elements | 380.0 | 227.0 | 1.67× faster |
| integer operator.less equal | 1,024 elements, int64 | 443.2 | 264.7 | 1.67× faster |
| empty like | 3 elements | 206.0 | 123.0 | 1.67× faster |
| Output reuse: divide | 512 × 3, float64 | 670.0 | 400.0 | 1.68× faster |
| integer operator.less | 1,024 elements, int64 | 445.3 | 265.3 | 1.68× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,310.0 | 780.0 | 1.68× faster |
| integer add | 3 elements, int64 | 248.4 | 147.9 | 1.68× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,250.0 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,250.0 | 1.68× faster |
| Output reuse: expm1 | 8 × 3, float64 | 320.0 | 190.0 | 1.68× faster |
| Array method: copy | 3 elements | 163.8 | 97.1 | 1.69× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,500.0 | 7,400.0 | 1.69× faster |
| Arguments: fromiter count | 8 Python integers | 490.0 | 290.0 | 1.69× faster |
| Output reuse: clip | 512 × 3, float64 | 2,250.0 | 1,330.0 | 1.69× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,100.0 | 650.0 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| Array method: flatten | 3 elements | 163.5 | 96.5 | 1.69× faster |
| fmin | 3 elements | 289.0 | 170.5 | 1.70× faster |
| integer subtract | 3 elements, int64 | 248.3 | 146.3 | 1.70× faster |
| arcsin | 3 elements | 256.5 | 151.0 | 1.70× faster |
| logical not | 1,024 elements | 671.8 | 395.0 | 1.70× faster |
| Array protocol: unpickle | 3 int64 elements | 1,932.1 | 1,132.5 | 1.71× faster |
| vecdot | 1,024 elements | 887.0 | 519.5 | 1.71× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,350.0 | 790.0 | 1.71× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,650.0 | 7,400.0 | 1.71× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,900.0 | 1,110.0 | 1.71× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| Output reuse: sinh | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| integer operator.greater equal | 1,024 elements, int64 | 455.8 | 264.8 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| sinh | 3 elements | 261.0 | 151.5 | 1.72× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,100.0 | 7,600.0 | 1.72× faster |
| Output reuse: arcsin | 8 × 3, float64 | 345.0 | 200.0 | 1.72× faster |
| integer multiply | 3 elements, int64 | 249.5 | 144.6 | 1.73× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,500.0 | 1.73× faster |
| atleast 1d | 3 elements | 227.5 | 131.5 | 1.73× faster |
| ones | 1,024 elements | 722.7 | 417.6 | 1.73× faster |
| Output reuse: ceil | 512 × 3, float64 | 450.0 | 260.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,500.0 | 1.73× faster |
| left shift | 3 elements | 247.4 | 142.7 | 1.73× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,950.0 | 1,700.0 | 1.74× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 5,300.0 | 1.74× faster |
| rint | 3 elements | 251.0 | 144.0 | 1.74× faster |
| atleast 1d | 1,024 elements | 228.5 | 131.0 | 1.74× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,535.0 | 880.0 | 1.74× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,100.0 | 7,500.0 | 1.75× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| arctan | 3 elements | 261.5 | 149.0 | 1.76× faster |
| arcsinh | 3 elements | 277.5 | 158.0 | 1.76× faster |
| right shift | 3 elements | 247.6 | 140.8 | 1.76× faster |
| isfinite | 1,024 elements | 415.5 | 236.0 | 1.76× faster |
| Output reuse: amax | 512 × 3, float64 | 9,295.0 | 5,270.0 | 1.76× faster |
| logical xor | 3 elements | 249.9 | 141.6 | 1.76× faster |
| exp | 3 elements | 245.5 | 139.0 | 1.77× faster |
| integer equal | 3 elements, int64 | 250.2 | 141.6 | 1.77× faster |
| log1p | 3 elements | 262.5 | 148.5 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,150.0 | 650.0 | 1.77× faster |
| flip | 3 elements | 351.0 | 198.0 | 1.77× faster |
| integer subtract | 1,024 elements, int64 | 468.3 | 263.9 | 1.77× faster |
| integer less equal | 3 elements, int64 | 249.2 | 140.4 | 1.77× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 450.0 | 1.78× faster |
| fmin.different | 3 elements | 257.0 | 144.5 | 1.78× faster |
| rad2deg | 3 elements | 228.3 | 128.3 | 1.78× faster |
| integer remainder | 3 elements, int64 | 248.5 | 139.6 | 1.78× faster |
| Output reuse: tan | 512 × 3, float64 | 4,580.0 | 2,570.0 | 1.78× faster |
| integer power | 3 elements, int64 | 247.1 | 138.6 | 1.78× faster |
| integer less | 3 elements, int64 | 249.5 | 139.9 | 1.78× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 910.0 | 510.0 | 1.78× faster |
| flip | 1,024 elements | 353.0 | 197.5 | 1.79× faster |
| square | 1,024 elements | 441.5 | 247.0 | 1.79× faster |
| 3D vector component-wise division | pre-existing rows | 256.6 | 143.4 | 1.79× faster |
| integer pow | 3 elements, int64 | 247.9 | 138.5 | 1.79× faster |
| integer mod | 3 elements, int64 | 249.5 | 139.1 | 1.79× faster |
| integer not equal | 3 elements, int64 | 249.7 | 139.1 | 1.80× faster |
| deg2rad | 3 elements | 225.4 | 125.4 | 1.80× faster |
| logical or | 3 elements | 253.3 | 140.9 | 1.80× faster |
| degrees | 3 elements | 230.6 | 128.2 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| where(condition): 2d | 8 × 2 | 450.0 | 250.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| add | 1,024 elements | 484.2 | 269.0 | 1.80× faster |
| equal | 3 elements | 256.5 | 142.5 | 1.80× faster |
| Arguments: take wrap | 8 × 3, float64 | 720.0 | 400.0 | 1.80× faster |
| Arguments: bincount weights | 8 elements | 360.0 | 200.0 | 1.80× faster |
| Output reuse: negative | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| copysign | 1,024 elements | 703.0 | 390.5 | 1.80× faster |
| bitwise and | 3 elements | 248.3 | 137.8 | 1.80× faster |
| bincount | 3 elements | 269.5 | 149.5 | 1.80× faster |
| size | 1,024 elements | 180.5 | 100.0 | 1.80× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,550.0 | 1.81× faster |
| multiply | 1,024 elements | 482.9 | 267.1 | 1.81× faster |
| Output reuse: greater | 512 × 3, float64 | 760.0 | 420.0 | 1.81× faster |
| diagonal | 1 × 3 | 471.5 | 260.0 | 1.81× faster |
| expm1 | 3 elements | 263.0 | 145.0 | 1.81× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 780.0 | 430.0 | 1.81× faster |
| bitwise or | 3 elements | 248.6 | 137.0 | 1.81× faster |
| bitwise and | 1,024 elements | 464.4 | 255.7 | 1.82× faster |
| bitwise xor | 3 elements | 249.2 | 137.2 | 1.82× faster |
| integer greater | 3 elements, int64 | 252.5 | 139.0 | 1.82× faster |
| Array method: prod | 1,024 elements | 1,690.0 | 930.0 | 1.82× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,960.0 | 8,780.0 | 1.82× faster |
| bitwise xor | 1,024 elements | 465.2 | 255.9 | 1.82× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,650.0 | 1.82× faster |
| Output reuse: floor divide | 8 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| size | 3 elements | 183.0 | 100.5 | 1.82× faster |
| subtract | 1,024 elements | 490.4 | 269.3 | 1.82× faster |
| bitwise or | 1,024 elements | 465.9 | 255.5 | 1.82× faster |
| floor divide | 1,024 elements | 7,501.1 | 4,111.1 | 1.82× faster |
| 2D vector component-wise division | pre-existing rows | 257.1 | 140.7 | 1.83× faster |
| concatenate | 1,024 elements | 850.0 | 464.5 | 1.83× faster |
| integer greater equal | 3 elements, int64 | 251.7 | 137.3 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: equal | 512 × 3, float64 | 770.0 | 420.0 | 1.83× faster |
| Output reuse: not equal | 512 × 3, float64 | 770.0 | 420.0 | 1.83× faster |
| Output reuse: greater equal | 512 × 3, float64 | 770.0 | 420.0 | 1.83× faster |
| radians | 3 elements | 229.8 | 125.2 | 1.84× faster |
| Output reuse: abs | 512 × 3, float64 | 460.0 | 250.0 | 1.84× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,355.0 | 4,540.0 | 1.84× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 350.0 | 190.0 | 1.84× faster |
| Output reuse: log10 | 8 × 3, float64 | 350.0 | 190.0 | 1.84× faster |
| log10 | 3 elements | 262.5 | 142.5 | 1.84× faster |
| less equal | 3 elements | 257.0 | 139.5 | 1.84× faster |
| Output reuse: less | 512 × 3, float64 | 775.0 | 420.0 | 1.85× faster |
| log | 3 elements | 255.0 | 138.0 | 1.85× faster |
| less | 3 elements | 259.5 | 140.4 | 1.85× faster |
| Array method: copy | 1,024 elements | 336.7 | 182.0 | 1.85× faster |
| Output reuse: log1p | 8 × 3, float64 | 370.0 | 200.0 | 1.85× faster |
| Array method: astype | 3 elements | 203.0 | 109.7 | 1.85× faster |
| full | 1,024 elements | 671.0 | 362.5 | 1.85× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,350.0 | 1.85× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,500.0 | 810.0 | 1.85× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,400.0 | 1.86× faster |
| Output reuse: less equal | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| not equal | 3 elements | 257.3 | 138.5 | 1.86× faster |
| arctan2 | 3 elements | 268.4 | 144.0 | 1.86× faster |
| Output reuse: amin | 512 × 3, float64 | 9,290.0 | 4,970.0 | 1.87× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 2,300.0 | 1.87× faster |
| greater | 3 elements | 260.8 | 139.4 | 1.87× faster |
| signbit | 3 elements | 249.0 | 133.0 | 1.87× faster |
| diagonal | 32 × 32 | 487.0 | 260.0 | 1.87× faster |
| greater equal | 3 elements | 261.8 | 139.7 | 1.87× faster |
| not equal | 1,024 elements | 594.7 | 316.5 | 1.88× faster |
| unique: return counts | 512 elements | 7,240.0 | 3,850.0 | 1.88× faster |
| signbit | 1,024 elements | 397.0 | 210.5 | 1.89× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,100.0 | 2,700.0 | 1.89× faster |
| nanmax | 1,024 elements, finite/NaN | 1,752.0 | 927.5 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 950.0 | 500.0 | 1.90× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.0 | 300.0 | 1.90× faster |
| logical and | 3 elements | 253.0 | 133.1 | 1.90× faster |
| arange | 3 elements | 256.5 | 134.5 | 1.91× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 4,400.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| log2 | 3 elements | 262.5 | 137.5 | 1.91× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 325.0 | 170.0 | 1.91× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| Output reuse: invert | 512 × 3, int64 | 460.0 | 240.0 | 1.92× faster |
| operator.divmod | 3 elements | 593.1 | 309.4 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: abs | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: positive | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: floor | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: power | 512 × 3, float64 | 10,120.0 | 5,260.0 | 1.92× faster |
| integer operator.subtract | 1,024 elements, int64 | 477.0 | 247.9 | 1.92× faster |
| divmod | 1,024 elements | 7,900.8 | 4,105.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,350.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,400.0 | 2,800.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| isscalar | 1,024 elements | 432.0 | 224.0 | 1.93× faster |
| Output reuse: isfinite | 512 × 3, float64 | 425.0 | 220.0 | 1.93× faster |
| Output reuse: cos | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| nanmin | 1,024 elements, finite/NaN | 1,790.0 | 924.5 | 1.94× faster |
| integer divmod | 3 elements, int64 | 559.1 | 288.7 | 1.94× faster |
| isscalar | 3 elements | 443.5 | 228.5 | 1.94× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 330.0 | 170.0 | 1.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,800.0 | 1.94× faster |
| isfinite | 3 elements | 260.0 | 133.5 | 1.95× faster |
| logical and | 1,024 elements | 1,004.0 | 514.5 | 1.95× faster |
| operator.floordiv | 3 elements | 259.6 | 133.0 | 1.95× faster |
| Array method: flatten | 1,024 elements | 355.5 | 182.0 | 1.95× faster |
| Output reuse: isnan | 512 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| Output reuse: isinf | 512 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| isnan | 3 elements | 265.0 | 135.5 | 1.96× faster |
| operator.xor | 1,024 elements | 477.4 | 244.1 | 1.96× faster |
| Arguments: astype dtype | 8 × 3, float64 | 235.0 | 120.0 | 1.96× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 480.1 | 244.8 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,500.0 | 2,800.0 | 1.96× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 481.3 | 244.7 | 1.97× faster |
| isinf | 3 elements | 263.0 | 133.5 | 1.97× faster |
| rint | 1,024 elements | 433.5 | 220.0 | 1.97× faster |
| unique | 1,024 elements | 12,314.0 | 6,241.0 | 1.97× faster |
| hypot | 3 elements | 252.1 | 127.3 | 1.98× faster |
| integer operator.add | 3 elements, int64 | 258.8 | 130.0 | 1.99× faster |
| integer pow | 1,024 elements, int64 | 1,293.6 | 648.6 | 1.99× faster |
| integer power | 1,024 elements, int64 | 1,294.7 | 648.5 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 999.9 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,600.0 | 2,800.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,000.0 | 5,000.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 450.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 450.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 500.0 | 250.0 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 250.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| sqrt out | 8 elements | 240.0 | 120.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| in-place power | 3 elements | 300.0 | 150.0 | 2.00× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 800.0 | 400.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 410.0 | 205.0 | 2.00× faster |
| Output reuse: ceil | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: sign | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: vecdot | 8 × 3, float64 | 580.0 | 290.0 | 2.00× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 280.0 | 2.00× faster |
| Output reuse: copysign | 512 × 3, float64 | 960.0 | 480.0 | 2.00× faster |
| integer multiply | 1,024 elements, int64 | 762.1 | 380.6 | 2.00× faster |
| integer operator.subtract | 3 elements, int64 | 258.6 | 128.7 | 2.01× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,500.0 | 5,200.0 | 2.02× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,100.0 | 5,000.0 | 2.02× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,900.0 | 4,900.0 | 2.02× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,500.0 | 4,700.0 | 2.02× faster |
| operator.left shift | 3 elements | 258.8 | 128.0 | 2.02× faster |
| full like | 1,024 elements | 812.0 | 401.5 | 2.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 4,100.0 | 2.02× faster |
| integer operator.multiply | 3 elements, int64 | 259.4 | 128.1 | 2.02× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,570.0 | 1,760.0 | 2.03× faster |
| squeeze | 1 × 16 × 64 | 240.5 | 118.5 | 2.03× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,240.0 | 610.0 | 2.03× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,850.0 | 1,400.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,500.0 | 2,700.0 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,600.0 | 5,200.0 | 2.04× faster |
| round.decimals | 3 elements | 1,464.5 | 718.0 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 4,900.0 | 2.04× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,450.0 | 4,600.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,800.0 | 2.06× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,700.0 | 2.06× faster |
| integer operator.power | 1,024 elements, int64 | 1,305.2 | 633.7 | 2.06× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 160.0 | 2.06× faster |
| Output reuse: arccos | 8 × 3, float64 | 330.0 | 160.0 | 2.06× faster |
| Output reuse: sign | 512 × 3, float64 | 990.0 | 480.0 | 2.06× faster |
| operator.right shift | 3 elements | 259.5 | 125.8 | 2.06× faster |
| copy | 3 elements | 314.0 | 152.0 | 2.07× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,200.0 | 3,000.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| Output reuse: sin | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| around.decimals | 3 elements | 1,495.5 | 723.5 | 2.07× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,945.0 | 940.0 | 2.07× faster |
| integer operator.bitwise or | 3 elements, int64 | 261.6 | 126.3 | 2.07× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| integer operator.bitwise and | 3 elements, int64 | 261.3 | 126.1 | 2.07× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,600.0 | 2,700.0 | 2.07× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,360.0 | 1,620.0 | 2.07× faster |
| normalize | 1,024 elements | 1,878.1 | 905.3 | 2.07× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 2,650.0 | 2.08× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 2,650.0 | 2.08× faster |
| Output reuse: power | 8 × 3, float64 | 540.0 | 260.0 | 2.08× faster |
| Output reuse: fmin | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| Array protocol: pickle | 3 int64 elements | 3,161.2 | 1,521.4 | 2.08× faster |
| operator.xor | 3 elements | 261.1 | 125.6 | 2.08× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,490.0 | 2,640.0 | 2.08× faster |
| equal | 1,024 elements | 586.5 | 281.8 | 2.08× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,190.0 | 3,935.0 | 2.08× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 245.2 | 117.8 | 2.08× faster |
| less | 1,024 elements | 587.8 | 282.3 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| linspace: dtype=float64 | 512 samples | 3,250.0 | 1,560.0 | 2.08× faster |
| Output reuse: isnan | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,790.0 | 6,125.0 | 2.09× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,500.0 | 5,500.0 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| atleast 2d | 1,024 elements | 400.5 | 191.5 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,400.0 | 2.09× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,700.0 | 3,200.0 | 2.09× faster |
| atleast 2d | 3 elements | 400.0 | 191.0 | 2.09× faster |
| result type | 3 elements | 143.5 | 68.4 | 2.10× faster |
| copy | 1,024 elements | 499.5 | 238.0 | 2.10× faster |
| less equal | 1,024 elements | 590.2 | 281.2 | 2.10× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 820.0 | 390.0 | 2.10× faster |
| Output reuse: fmax | 512 × 3, float64 | 820.0 | 390.0 | 2.10× faster |
| Array method: min | 1,024 elements | 499.0 | 237.1 | 2.10× faster |
| ones like | 1,024 elements | 939.0 | 445.5 | 2.11× faster |
| result type | 1,024 elements | 143.8 | 68.2 | 2.11× faster |
| repeat | 1,024 elements | 1,735.0 | 822.0 | 2.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,800.0 | 2.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| greater equal | 1,024 elements | 591.3 | 280.0 | 2.11× faster |
| greater | 1,024 elements | 591.8 | 280.0 | 2.11× faster |
| arccos | 3 elements | 238.2 | 112.7 | 2.11× faster |
| integer operator.remainder | 3 elements, int64 | 261.3 | 123.5 | 2.12× faster |
| Array method: max | 1,024 elements | 498.2 | 235.4 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| integer operator.multiply | 1,024 elements, int64 | 773.8 | 364.8 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 800.0 | 2.12× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,500.0 | 4,000.0 | 2.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 850.0 | 400.0 | 2.12× faster |
| shape | 1,024 elements | 166.0 | 78.0 | 2.13× faster |
| integer operator.power | 3 elements, int64 | 260.1 | 122.2 | 2.13× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,510.0 | 5,875.0 | 2.13× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 4,600.0 | 2.13× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| sin | 3 elements | 237.3 | 111.2 | 2.13× faster |
| shape | 3 elements | 166.5 | 78.0 | 2.13× faster |
| integer operator.equal | 3 elements, int64 | 263.0 | 123.1 | 2.14× faster |
| integer operator.greater | 3 elements, int64 | 263.6 | 123.2 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| Output reuse: exp | 512 × 3, float64 | 3,230.0 | 1,505.0 | 2.15× faster |
| maximum | 3 elements | 253.0 | 117.7 | 2.15× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 990.0 | 460.0 | 2.15× faster |
| tan | 1,024 elements | 3,703.0 | 1,719.8 | 2.15× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,950.0 | 1,370.0 | 2.15× faster |
| integer operator.less equal | 3 elements, int64 | 262.5 | 121.9 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,300.0 | 2.15× faster |
| Output reuse: subtract | 512 × 3, float64 | 625.0 | 290.0 | 2.16× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 4,500.0 | 2.16× faster |
| integer operator.less | 3 elements, int64 | 263.6 | 122.2 | 2.16× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 3,800.0 | 2.16× faster |
| minimum | 3 elements | 254.4 | 117.8 | 2.16× faster |
| integer operator.not equal | 3 elements, int64 | 263.8 | 122.0 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 650.0 | 300.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 650.0 | 300.0 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 3,000.0 | 2.17× faster |
| Output reuse: isinf | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| Output reuse: isfinite | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,200.0 | 4,700.0 | 2.17× faster |
| Output reuse: add | 512 × 3, float64 | 630.0 | 290.0 | 2.17× faster |
| Output reuse: multiply | 512 × 3, float64 | 630.0 | 290.0 | 2.17× faster |
| cos | 3 elements | 232.9 | 107.2 | 2.17× faster |
| integer operator.greater equal | 3 elements, int64 | 264.9 | 121.7 | 2.18× faster |
| exp | 1,024 elements | 2,297.5 | 1,054.5 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,650.0 | 2.18× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,100.0 | 2.18× faster |
| expm1 | 1,024 elements | 3,001.5 | 1,374.5 | 2.18× faster |
| tan | 3 elements | 236.5 | 108.2 | 2.19× faster |
| where(condition): 1d | 512 elements | 1,160.0 | 530.0 | 2.19× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 985.0 | 450.0 | 2.19× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 550.0 | 250.0 | 2.20× faster |
| linalg.norm | 1,024 elements | 1,211.5 | 550.5 | 2.20× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,360.0 | 1,980.0 | 2.20× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,200.0 | 2.21× faster |
| ceil | 1,024 elements | 408.7 | 185.0 | 2.21× faster |
| bitwise not | 3 elements | 229.8 | 103.9 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,550.0 | 700.0 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,200.0 | 4,600.0 | 2.22× faster |
| invert | 3 elements | 231.5 | 104.4 | 2.22× faster |
| logical not | 3 elements | 231.8 | 104.4 | 2.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,000.0 | 450.0 | 2.22× faster |
| positive | 3 elements | 231.0 | 103.8 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,500.0 | 5,150.0 | 2.23× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,700.0 | 2.24× faster |
| Output reuse: multiply | 8 × 3, float64 | 380.0 | 170.0 | 2.24× faster |
| Output reuse: divide | 8 × 3, float64 | 380.0 | 170.0 | 2.24× faster |
| bitwise invert | 3 elements | 232.2 | 103.8 | 2.24× faster |
| Output reuse: fabs | 8 × 3, float64 | 280.0 | 125.0 | 2.24× faster |
| integer positive | 1,024 elements, int64 | 419.5 | 187.2 | 2.24× faster |
| floor | 1,024 elements | 409.6 | 182.5 | 2.24× faster |
| integer absolute | 3 elements, int64 | 229.9 | 102.4 | 2.25× faster |
| integer negative | 3 elements, int64 | 232.7 | 103.6 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 899.9 | 400.0 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 800.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| integer abs | 3 elements, int64 | 230.9 | 102.4 | 2.25× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,190.0 | 2,300.0 | 2.26× faster |
| sign | 3 elements | 236.7 | 104.8 | 2.26× faster |
| Arguments: interp period | 512 elements | 10,680.0 | 4,720.0 | 2.26× faster |
| integer positive | 3 elements, int64 | 234.0 | 103.4 | 2.26× faster |
| arctan | 1,024 elements | 3,587.0 | 1,584.5 | 2.26× faster |
| bool | scalar 1,024 | 180.0 | 79.5 | 2.26× faster |
| bitwise not | 1,024 elements | 415.9 | 183.6 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,100.0 | 4,900.0 | 2.27× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,020.0 | 450.0 | 2.27× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,020.0 | 450.0 | 2.27× faster |
| bitwise invert | 1,024 elements | 416.4 | 183.7 | 2.27× faster |
| invert | 1,024 elements | 417.4 | 183.7 | 2.27× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,600.0 | 5,100.0 | 2.27× faster |
| Output reuse: cos | 512 × 3, float64 | 4,170.0 | 1,830.0 | 2.28× faster |
| integer maximum | 3 elements, int64 | 248.2 | 108.9 | 2.28× faster |
| integer minimum | 3 elements, int64 | 248.8 | 109.1 | 2.28× faster |
| linspace: retstep=True | 512 samples | 3,015.0 | 1,320.0 | 2.28× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 350.0 | 2.29× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 350.0 | 2.29× faster |
| indices | 32 × 32 | 2,300.5 | 1,004.5 | 2.29× faster |
| bool | scalar 3 | 181.0 | 79.0 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,000.0 | 4,800.0 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,700.0 | 2.29× faster |
| Output reuse: add | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Output reuse: subtract | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 620.0 | 270.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| transpose | 16 × 64 | 279.5 | 121.5 | 2.30× faster |
| cos | 1,024 elements | 2,835.7 | 1,229.5 | 2.31× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,700.0 | 6,350.0 | 2.31× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,300.0 | 6,600.0 | 2.32× faster |
| Arguments: tobytes order | 8 × 3, float64 | 255.0 | 110.0 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,200.0 | 6,550.0 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,200.0 | 6,550.0 | 2.32× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 5,300.0 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,250.0 | 6,550.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 699.9 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 14,700.0 | 6,300.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 700.0 | 300.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 300.0 | 2.33× faster |
| transpose | 1 × 3 | 283.5 | 121.5 | 2.33× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 4,900.0 | 2.35× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 850.0 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 14,600.0 | 6,200.0 | 2.35× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| prod | 1,024 elements | 2,131.5 | 904.0 | 2.36× faster |
| count nonzero | 3 elements | 217.0 | 92.0 | 2.36× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,700.0 | 2.36× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,050.0 | 5,100.0 | 2.36× faster |
| Array method: all | 1,024 elements | 1,139.4 | 480.4 | 2.37× faster |
| linspace: dtype=bool | 512 samples | 3,700.0 | 1,560.0 | 2.37× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,520.0 | 5,265.0 | 2.38× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 307.0 | 129.0 | 2.38× faster |
| integer operator.positive | 1,024 elements, int64 | 427.5 | 179.4 | 2.38× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,300.0 | 2.38× faster |
| Output reuse: round | 8 × 3, float64 | 620.0 | 260.0 | 2.38× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,700.0 | 2,800.0 | 2.39× faster |
| absolute | 3 elements | 236.0 | 98.5 | 2.40× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,250.0 | 2.40× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| Output reuse: remainder | 8 × 3, float64 | 600.0 | 250.0 | 2.40× faster |
| abs | 3 elements | 236.5 | 98.5 | 2.40× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,900.0 | 6,200.0 | 2.40× faster |
| 3D vector absolute value | pre-existing rows | 236.4 | 98.2 | 2.41× faster |
| 2D vector absolute value | pre-existing rows | 235.4 | 97.6 | 2.41× faster |
| Output reuse: sum | 512 × 3, float64 | 4,050.0 | 1,670.0 | 2.43× faster |
| sqrt | 3 elements | 230.3 | 94.9 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| arcsin | 1,024 elements | 4,211.0 | 1,732.0 | 2.43× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,100.0 | 6,200.0 | 2.44× faster |
| Output reuse: fmax | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: fmin | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| where | 1,024 elements | 1,101.1 | 450.8 | 2.44× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 900.0 | 2.44× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,160.0 | 2,520.0 | 2.44× faster |
| Output reuse: left shift | 512 × 3, int64 | 660.0 | 270.0 | 2.44× faster |
| Output reuse: right shift | 512 × 3, int64 | 660.0 | 270.0 | 2.44× faster |
| Arguments: index range | 512 × 3, float64 | 17,125.0 | 7,000.0 | 2.45× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,270.0 | 2,970.0 | 2.45× faster |
| unravel index | 3 elements | 528.5 | 215.5 | 2.45× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| nonzero | 3 elements | 393.5 | 160.0 | 2.46× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,500.0 | 6,300.0 | 2.46× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 650.0 | 2.46× faster |
| column stack | 1,024 elements | 2,246.0 | 911.5 | 2.46× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 370.0 | 150.0 | 2.47× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 395.0 | 160.0 | 2.47× faster |
| isclose | 1,024 elements | 10,640.5 | 4,310.0 | 2.47× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,300.0 | 930.0 | 2.47× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,100.0 | 6,100.0 | 2.48× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,600.0 | 6,300.0 | 2.48× faster |
| Array method: min | 3 elements | 372.3 | 150.0 | 2.48× faster |
| negative | 3 elements | 236.6 | 94.9 | 2.49× faster |
| 2D vector unary plus | pre-existing rows | 243.0 | 97.2 | 2.50× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 750.0 | 300.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise or | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| integer operator.negative | 3 elements, int64 | 241.4 | 96.5 | 2.50× faster |
| frombuffer.offset | 1,024 elements | 330.5 | 132.0 | 2.50× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,300.0 | 6,100.0 | 2.51× faster |
| remainder | 1,024 elements | 7,479.1 | 2,981.0 | 2.51× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,300.0 | 3,700.0 | 2.51× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,600.0 | 6,200.0 | 2.52× faster |
| 3D vector unary plus | pre-existing rows | 245.0 | 97.2 | 2.52× faster |
| integer operator.invert | 1,024 elements, int64 | 434.2 | 172.2 | 2.52× faster |
| fliplr | 1,024 elements | 270.0 | 107.0 | 2.52× faster |
| integer operator.invert | 3 elements, int64 | 247.3 | 98.0 | 2.52× faster |
| mod | 1,024 elements | 7,524.4 | 2,980.1 | 2.52× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,900.0 | 5,900.0 | 2.53× faster |
| frombuffer.offset | 3 elements | 333.5 | 132.0 | 2.53× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 3,600.0 | 2.53× faster |
| floor | 3 elements | 232.0 | 91.5 | 2.54× faster |
| ceil | 3 elements | 232.5 | 91.6 | 2.54× faster |
| fliplr | 3 elements | 271.0 | 106.5 | 2.54× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,050.0 | 5,900.0 | 2.55× faster |
| Array method: max | 3 elements | 382.7 | 150.0 | 2.55× faster |
| integer operator.positive | 3 elements, int64 | 245.2 | 96.1 | 2.55× faster |
| sum method: out | 8 × 4 × 3, float64 | 970.0 | 380.0 | 2.55× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| logical or | 1,024 elements | 1,004.9 | 392.7 | 2.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,050.0 | 800.0 | 2.56× faster |
| take | 1,024 elements | 2,475.5 | 966.0 | 2.56× faster |
| linspace: dtype=int64 | 512 samples | 4,055.0 | 1,580.0 | 2.57× faster |
| logical xor | 1,024 elements | 912.4 | 354.9 | 2.57× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,050.0 | 2.57× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 350.0 | 2.57× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 900.0 | 350.0 | 2.57× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,700.0 | 2,600.0 | 2.58× faster |
| arccos | 1,024 elements | 4,558.2 | 1,767.3 | 2.58× faster |
| integer operator.absolute | 3 elements, int64 | 243.9 | 94.5 | 2.58× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 1,350.0 | 2.59× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,225.0 | 1,240.0 | 2.60× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,580.0 | 990.0 | 2.61× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,800.0 | 2.61× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 1,800.0 | 2.61× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,450.0 | 2.61× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,810.0 | 4,520.0 | 2.61× faster |
| array equiv | 3 elements | 1,025.0 | 392.0 | 2.61× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,300.0 | 2.62× faster |
| Output reuse: sin | 512 × 3, float64 | 4,530.0 | 1,730.0 | 2.62× faster |
| reshape | 1,024 elements | 454.5 | 172.5 | 2.63× faster |
| intp | scalar 3 | 198.0 | 75.0 | 2.64× faster |
| divmod | 3 elements | 572.7 | 216.8 | 2.64× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 5,600.0 | 2.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,400.0 | 2.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,400.0 | 2.64× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 504.9 | 190.7 | 2.65× faster |
| int64 | scalar 3 | 197.5 | 74.5 | 2.65× faster |
| int64 | scalar 1,024 | 198.0 | 74.5 | 2.66× faster |
| integer true divide | 1,024 elements, int64 | 1,673.5 | 628.7 | 2.66× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 799.9 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 799.9 | 300.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 2,400.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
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
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 900.0 | 2.67× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| Output reuse: maximum | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| Output reuse: minimum | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| integer divide | 1,024 elements, int64 | 1,679.5 | 628.7 | 2.67× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,150.0 | 2.67× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 5,600.0 | 2.68× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,900.0 | 2,200.0 | 2.68× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,450.0 | 2,400.0 | 2.69× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,150.0 | 2,660.0 | 2.69× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,300.0 | 2.69× faster |
| diag | 32 elements | 959.5 | 356.0 | 2.70× faster |
| sinh | 1,024 elements | 4,938.5 | 1,830.0 | 2.70× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,350.0 | 2,350.0 | 2.70× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,950.0 | 2,200.0 | 2.70× faster |
| array equal | 3 elements | 875.5 | 323.5 | 2.71× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 509.4 | 188.2 | 2.71× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 4,100.0 | 2.71× faster |
| Array method: prod | 3 elements | 439.0 | 162.0 | 2.71× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 506.1 | 186.7 | 2.71× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D vector addition | indexed row, tuple as right operand | 509.0 | 187.3 | 2.72× faster |
| Arguments: tobytes order | 512 × 3, float64 | 980.0 | 360.0 | 2.72× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,000.0 | 2,200.0 | 2.73× faster |
| Output reuse: equal | 8 × 3, float64 | 410.0 | 150.0 | 2.73× faster |
| integer remainder | 1,024 elements, int64 | 1,398.5 | 510.1 | 2.74× faster |
| empty like | 1,024 elements | 330.5 | 120.5 | 2.74× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 5,100.0 | 2.75× faster |
| integer mod | 1,024 elements, int64 | 1,397.9 | 509.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,050.0 | 2,200.0 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 528.0 | 191.6 | 2.76× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 3,300.0 | 2.76× faster |
| 3D vector negation | pre-existing rows | 245.6 | 89.0 | 2.76× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 502.2 | 181.9 | 2.76× faster |
| array equiv | 1,024 elements | 1,473.0 | 533.5 | 2.76× faster |
| matmul | 1,024 elements | 902.1 | 326.7 | 2.76× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 515.3 | 186.5 | 2.76× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,100.0 | 2,200.0 | 2.77× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,693.1 | 610.0 | 2.78× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,340.0 | 4,080.0 | 2.78× faster |
| intp | scalar 1,024 | 208.5 | 75.0 | 2.78× faster |
| 2D vector addition | indexed row, tuple as left operand | 517.1 | 185.8 | 2.78× faster |
| Array method: sum | 1,024 elements | 576.9 | 207.2 | 2.78× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,850.0 | 2,100.0 | 2.79× faster |
| Output reuse: copysign | 8 × 3, float64 | 390.0 | 140.0 | 2.79× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,300.0 | 2.79× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,000.0 | 2,150.0 | 2.79× faster |
| linspace: endpoint=False | 512 samples | 2,820.0 | 1,010.0 | 2.79× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,250.0 | 5,100.0 | 2.79× faster |
| unravel index | 1,024 elements | 1,951.0 | 698.0 | 2.80× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 500.5 | 179.0 | 2.80× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 1,500.0 | 2.80× faster |
| Arguments: index range | 8 × 3, float64 | 1,260.0 | 450.0 | 2.80× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 529.2 | 189.0 | 2.80× faster |
| sign | 1,024 elements | 946.9 | 338.1 | 2.80× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 532.3 | 189.7 | 2.81× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,060.0 | 1,090.0 | 2.81× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,900.0 | 2,100.0 | 2.81× faster |
| allclose | 1,024 elements | 11,873.5 | 4,220.5 | 2.81× faster |
| array equal | 1,024 elements | 1,305.0 | 463.5 | 2.82× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,800.0 | 2.82× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,070.0 | 380.0 | 2.82× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,500.0 | 1,950.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,700.0 | 2.82× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,408.6 | 498.2 | 2.83× faster |
| Output reuse: var | 512 × 3, float64 | 13,065.0 | 4,620.0 | 2.83× faster |
| 2D vector negation | pre-existing rows | 249.5 | 88.1 | 2.83× faster |
| variable-count repeat | 8 elements, float64, contiguous | 850.0 | 300.0 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,250.0 | 1,500.0 | 2.83× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 850.0 | 300.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 850.0 | 300.0 | 2.83× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 850.0 | 300.0 | 2.83× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 850.0 | 300.0 | 2.83× faster |
| 3D vector addition | indexed row, tuple as right operand | 534.3 | 188.5 | 2.83× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,550.0 | 1,250.0 | 2.84× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,700.0 | 2,350.0 | 2.85× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,000.0 | 350.0 | 2.86× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 350.0 | 2.86× faster |
| Output reuse: less equal | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Output reuse: greater equal | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 538.7 | 188.2 | 2.86× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 730.0 | 255.0 | 2.86× faster |
| Arguments: reshape copy | 512 × 3, float64 | 990.0 | 345.0 | 2.87× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,100.0 | 2.87× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,100.0 | 2.87× faster |
| eye | 32 × 32 | 1,021.0 | 355.5 | 2.87× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,750.0 | 2,350.0 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,450.0 | 1,200.0 | 2.88× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,300.0 | 800.0 | 2.88× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,360.0 | 820.0 | 2.88× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,250.0 | 2.88× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,414.0 | 3,959.0 | 2.88× faster |
| Output reuse: clip | 8 × 3, float64 | 1,240.0 | 430.0 | 2.88× faster |
| log2 | 1,024 elements | 3,113.0 | 1,079.5 | 2.88× faster |
| 3D vector addition | indexed row, tuple as left operand | 540.9 | 187.5 | 2.88× faster |
| Array method: any | 3 elements | 734.0 | 254.0 | 2.89× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,295.0 | 4,600.0 | 2.89× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,800.0 | 2,350.0 | 2.89× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 533.5 | 184.3 | 2.89× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 580.0 | 200.0 | 2.90× faster |
| diag | 3 elements | 741.0 | 255.5 | 2.90× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 261.5 | 90.0 | 2.91× faster |
| log | 1,024 elements | 3,137.0 | 1,079.5 | 2.91× faster |
| Arguments: index tuple | 8 × 3, float64 | 930.0 | 320.0 | 2.91× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,490.0 | 1,540.0 | 2.92× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 3,700.0 | 2.92× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| Output reuse: not equal | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| Output reuse: less | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| Output reuse: greater | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| Output reuse: log | 512 × 3, float64 | 4,520.0 | 1,540.0 | 2.94× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 532.9 | 181.3 | 2.94× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,245.0 | 4,500.0 | 2.94× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,600.0 | 1,900.0 | 2.95× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,600.0 | 1,900.0 | 2.95× faster |
| Arguments: var correction | 512 × 3, float64 | 13,220.0 | 4,480.0 | 2.95× faster |
| squared distance | 1,024 elements | 1,335.0 | 452.3 | 2.95× faster |
| eye | 2 × 2 | 733.5 | 248.5 | 2.95× faster |
| log1p | 1,024 elements | 4,850.5 | 1,642.5 | 2.95× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,145.0 | 4,450.0 | 2.95× faster |
| vstack | 1,024 elements | 1,882.5 | 637.0 | 2.96× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 1,150.0 | 2.96× faster |
| Array method: astype | 1,024 elements | 628.6 | 212.4 | 2.96× faster |
| where(condition): 2d | 512 × 2 | 4,500.0 | 1,520.0 | 2.96× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 760.0 | 2.96× faster |
| Output reuse: cumprod | 512 × 3, float64 | 3,970.0 | 1,340.0 | 2.96× faster |
| reshape | 3 elements | 455.0 | 153.5 | 2.96× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,060.0 | 2,380.0 | 2.97× faster |
| Arguments: index tuple | 512 × 3, float64 | 920.0 | 310.0 | 2.97× faster |
| outer | 1,024 elements | 7,326.0 | 2,467.5 | 2.97× faster |
| matmul | 3 elements | 467.3 | 157.2 | 2.97× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,550.0 | 2,200.0 | 2.98× faster |
| sort | 3 elements, non-monotonic | 594.0 | 199.5 | 2.98× faster |
| clip | 1,024 elements | 1,933.1 | 649.0 | 2.98× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 940.0 | 315.0 | 2.98× faster |
| random.rand | 3 elements | 390.0 | 130.5 | 2.99× faster |
| column stack | 3 elements | 1,265.5 | 423.0 | 2.99× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,810.0 | 605.0 | 2.99× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 411.4 | 137.3 | 3.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 500.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 800.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| Arguments: searchsorted right | 8 elements | 630.0 | 210.0 | 3.00× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 420.0 | 140.0 | 3.00× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,065.0 | 1,350.0 | 3.01× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,600.0 | 530.0 | 3.02× faster |
| arctan2 | 1,024 elements | 8,659.1 | 2,862.2 | 3.03× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,515.0 | 500.0 | 3.03× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 415.8 | 137.2 | 3.03× faster |
| 2D vector addition | existing row, tuple as right operand | 411.9 | 135.5 | 3.04× faster |
| 2D vector addition | existing row, tuple as left operand | 414.8 | 136.4 | 3.04× faster |
| Output reuse: std | 512 × 3, float64 | 13,665.0 | 4,490.0 | 3.04× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 600.0 | 3.05× faster |
| isneginf | 1,024 elements | 1,272.0 | 416.5 | 3.05× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,260.0 | 740.0 | 3.05× faster |
| 2D vector subtraction | existing row, tuple as left operand | 422.0 | 137.6 | 3.07× faster |
| random.rand | 1,024 elements | 3,814.0 | 1,237.5 | 3.08× faster |
| 2D vector subtraction | existing row, tuple as right operand | 424.3 | 137.4 | 3.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,000.0 | 3.10× faster |
| vstack | 3 elements | 1,343.5 | 432.0 | 3.11× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| trace | 32 × 32 | 725.0 | 233.0 | 3.11× faster |
| 3D vector subtraction | existing row, tuple as right operand | 436.4 | 139.4 | 3.13× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 415.9 | 132.8 | 3.13× faster |
| Arguments: take clip | 512 × 3, float64 | 3,700.0 | 1,180.0 | 3.14× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,600.0 | 2,100.0 | 3.14× faster |
| Output reuse: right shift | 8 × 3, int64 | 440.0 | 140.0 | 3.14× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,260.0 | 400.0 | 3.15× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,670.0 | 1,480.0 | 3.16× faster |
| Output reuse: positive | 512 × 3, float64 | 790.0 | 250.0 | 3.16× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,340.0 | 740.0 | 3.16× faster |
| 3D vector subtraction | existing row, tuple as left operand | 441.2 | 139.4 | 3.16× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 3D vector addition | existing row, tuple as left operand | 436.8 | 137.8 | 3.17× faster |
| 3D vector addition | existing row, tuple as right operand | 437.6 | 137.9 | 3.17× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,695.0 | 4,310.0 | 3.18× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 441.6 | 138.9 | 3.18× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,240.0 | 390.0 | 3.18× faster |
| Arguments: reshape copy | 8 × 3, float64 | 700.0 | 220.0 | 3.18× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,780.0 | 4,330.0 | 3.18× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,560.0 | 490.0 | 3.18× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 800.0 | 250.0 | 3.20× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 445.8 | 139.0 | 3.21× faster |
| Arguments: std correction | 512 × 3, float64 | 13,835.0 | 4,310.0 | 3.21× faster |
| Arguments: fromiter count | 512 Python integers | 7,030.0 | 2,190.0 | 3.21× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 412.1 | 128.3 | 3.21× faster |
| Output reuse: hypot | 8 × 3, float64 | 450.0 | 140.0 | 3.21× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,150.0 | 3.22× faster |
| trace | 1 × 3 | 701.5 | 217.5 | 3.23× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,230.0 | 690.0 | 3.23× faster |
| operator.matmul | 1,024 elements | 932.0 | 288.0 | 3.24× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,300.0 | 400.0 | 3.25× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,420.0 | 1,360.0 | 3.25× faster |
| integer divide | 3 elements, int64 | 524.6 | 161.0 | 3.26× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 439.6 | 134.7 | 3.26× faster |
| diff | 1,024 elements | 1,550.0 | 473.5 | 3.27× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,900.0 | 1,800.0 | 3.28× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,860.0 | 565.0 | 3.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 850.0 | 3.29× faster |
| linalg.det | 32 × 32 | 6,447.1 | 1,956.1 | 3.30× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,000.0 | 3.30× faster |
| diff | 3 elements | 1,288.0 | 390.0 | 3.30× faster |
| integer true divide | 3 elements, int64 | 528.6 | 160.0 | 3.30× faster |
| fromiter | 1,024 elements | 13,600.0 | 4,105.0 | 3.31× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 432.8 | 130.6 | 3.31× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 19,900.0 | 6,000.0 | 3.32× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,600.0 | 6,200.0 | 3.32× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,000.0 | 3,900.0 | 3.33× faster |
| determinant | 32 × 32 | 6,479.5 | 1,943.7 | 3.33× faster |
| random.uniform | 1,024 elements | 4,604.0 | 1,378.5 | 3.34× faster |
| cumprod | 1,024 elements | 4,257.1 | 1,272.3 | 3.35× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,740.0 | 520.0 | 3.35× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,350.0 | 1,000.0 | 3.35× faster |
| Arguments: unique equal nan | 512 elements | 7,645.0 | 2,270.0 | 3.37× faster |
| positive | 1,024 elements | 630.8 | 187.1 | 3.37× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,720.0 | 510.0 | 3.37× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| dot | 1,024 elements | 811.9 | 239.8 | 3.39× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 441.0 | 130.2 | 3.39× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,900.0 | 3,800.0 | 3.39× faster |
| stack | 1,024 elements | 1,833.0 | 539.5 | 3.40× faster |
| Array protocol: iter | 3 int64 elements | 389.8 | 114.7 | 3.40× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 1,000.0 | 3.40× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| Output reuse: mean | 512 × 3, float64 | 5,220.0 | 1,530.0 | 3.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| count nonzero | 1,024 elements | 590.0 | 172.0 | 3.43× faster |
| rollaxis | 1 × 3 | 510.5 | 148.5 | 3.44× faster |
| inner | 1,024 elements | 952.0 | 276.5 | 3.44× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,800.0 | 1,100.0 | 3.45× faster |
| Output reuse: left shift | 8 × 3, int64 | 450.0 | 130.0 | 3.46× faster |
| rollaxis | 16 × 64 | 513.0 | 148.0 | 3.47× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,600.0 | 750.0 | 3.47× faster |
| meshgrid | two 32-element vectors | 6,996.5 | 2,017.0 | 3.47× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,930.0 | 1,130.0 | 3.48× faster |
| take | 3 elements | 627.5 | 180.0 | 3.49× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,220.0 | 1,210.0 | 3.49× faster |
| identity | 32 × 32 | 1,350.5 | 387.0 | 3.49× faster |
| ravel multi index | 3 elements | 640.5 | 183.5 | 3.49× faster |
| broadcast arrays | 1,024 elements | 828.0 | 237.0 | 3.49× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,150.0 | 900.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,600.0 | 1,600.0 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,600.0 | 1,600.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise and | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise xor | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place left shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| Output reuse: argmax | 8 × 3, float64 | 630.0 | 180.0 | 3.50× faster |
| broadcast arrays | 3 elements | 826.0 | 236.0 | 3.50× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,685.0 | 480.0 | 3.51× faster |
| integer operator.matmul | 3 elements, int64 | 471.1 | 134.0 | 3.52× faster |
| Arguments: astype dtype | 512 × 3, float64 | 880.0 | 250.0 | 3.52× faster |
| sin | 1,024 elements | 4,098.2 | 1,162.3 | 3.53× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,040.0 | 1,990.0 | 3.54× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 2,600.0 | 3.54× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 2,600.0 | 3.54× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,850.0 | 800.0 | 3.56× faster |
| Output reuse: prod | 512 × 3, float64 | 3,850.0 | 1,080.0 | 3.56× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,605.0 | 5,479.8 | 3.58× faster |
| vecdot | 3 elements | 439.0 | 122.5 | 3.58× faster |
| Array protocol: iter | 1,024 int64 elements | 19,211.0 | 5,358.3 | 3.59× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,400.0 | 2,900.0 | 3.59× faster |
| all | 1,024 elements | 1,565.6 | 436.3 | 3.59× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,000.0 | 3.60× faster |
| moveaxis | 1 × 3 | 1,716.0 | 473.5 | 3.62× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,450.0 | 400.0 | 3.62× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,450.0 | 400.0 | 3.62× faster |
| flatnonzero | 3 elements | 768.0 | 211.0 | 3.64× faster |
| arcsinh | 1,024 elements | 6,710.0 | 1,838.0 | 3.65× faster |
| distance | 1,024 elements | 1,804.7 | 493.3 | 3.66× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 805.0 | 220.0 | 3.66× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,120.0 | 305.0 | 3.67× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,805.0 | 2,670.0 | 3.67× faster |
| moveaxis | 16 × 64 | 1,731.0 | 470.5 | 3.68× faster |
| identity | 2 × 2 | 1,036.0 | 281.5 | 3.68× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 4,050.0 | 1,100.0 | 3.68× faster |
| Arguments: full like shape | 8 × 3, float64 | 810.0 | 220.0 | 3.68× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,500.0 | 2,850.0 | 3.68× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,800.0 | 1,300.0 | 3.69× faster |
| squared length | 1,024 elements | 851.2 | 230.0 | 3.70× faster |
| cross | 1,024 × 3 | 16,596.0 | 4,472.2 | 3.71× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 855.0 | 230.0 | 3.72× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 860.0 | 230.0 | 3.74× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 750.0 | 200.0 | 3.75× faster |
| in-place right shift | 1,024 elements | 750.0 | 200.0 | 3.75× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,290.0 | 610.0 | 3.75× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,280.0 | 340.0 | 3.76× faster |
| Output reuse: argmin | 8 × 3, float64 | 640.0 | 170.0 | 3.76× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,130.0 | 300.0 | 3.77× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 900.0 | 3.78× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 570.0 | 150.0 | 3.80× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,635.0 | 430.0 | 3.80× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,560.0 | 410.0 | 3.80× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,355.0 | 1,670.0 | 3.81× faster |
| full | 3 elements | 482.0 | 126.5 | 3.81× faster |
| integer operator.true divide | 3 elements, int64 | 541.3 | 141.9 | 3.81× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,870.0 | 490.0 | 3.82× faster |
| full like | 3 elements | 626.0 | 164.0 | 3.82× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,535.0 | 1,450.0 | 3.82× faster |
| where | 3 elements | 489.4 | 128.0 | 3.82× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,645.0 | 430.0 | 3.83× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,670.0 | 1,220.0 | 3.83× faster |
| rad2deg | 1,024 elements | 1,194.8 | 312.1 | 3.83× faster |
| Output reuse: stack | 8 × 3, float64 | 1,610.0 | 420.0 | 3.83× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,000.0 | 1,300.0 | 3.85× faster |
| degrees | 1,024 elements | 1,200.1 | 311.9 | 3.85× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,790.0 | 465.0 | 3.85× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 770.0 | 200.0 | 3.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 699.9 | 3.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 2,500.0 | 3.88× faster |
| argmax | 1,024 elements | 1,220.5 | 314.0 | 3.89× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,800.0 | 2,500.0 | 3.92× faster |
| interp.unordered | 3 elements | 642.0 | 163.5 | 3.93× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 700.0 | 3.93× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,150.0 | 800.0 | 3.94× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,550.0 | 900.0 | 3.94× faster |
| Arguments: ones like shape | 8 × 3, float64 | 830.0 | 210.0 | 3.95× faster |
| Array protocol: repr | 1,024 int64 elements | 15,872.0 | 4,012.4 | 3.96× faster |
| isposinf | 1,024 elements | 1,654.5 | 418.0 | 3.96× faster |
| stack | 3 elements | 1,346.8 | 340.1 | 3.96× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,100.0 | 530.0 | 3.96× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 799.9 | 200.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,160.0 | 540.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 900.0 | 4.00× faster |
| searchsorted | 3 elements | 592.0 | 148.0 | 4.00× faster |
| unique: return index | 512 elements | 13,130.0 | 3,275.0 | 4.01× faster |
| broadcast shapes | 1,024 elements | 818.0 | 203.5 | 4.02× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,610.0 | 400.0 | 4.03× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,370.0 | 340.0 | 4.03× faster |
| ptp | 1,024 elements | 1,557.0 | 386.0 | 4.03× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,090.0 | 270.0 | 4.04× faster |
| broadcast shapes | 3 elements | 824.5 | 204.0 | 4.04× faster |
| repeat | 3 elements | 580.0 | 143.0 | 4.06× faster |
| sin out | 512 elements | 2,720.0 | 670.0 | 4.06× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,850.0 | 700.0 | 4.07× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,385.0 | 1,320.0 | 4.08× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,760.0 | 430.0 | 4.09× faster |
| operator.matmul | 3 elements | 487.5 | 119.0 | 4.10× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,735.0 | 1,150.0 | 4.12× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,100.0 | 510.0 | 4.12× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,650.0 | 400.0 | 4.12× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,450.0 | 1,320.0 | 4.13× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,745.0 | 420.0 | 4.15× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| Array method: sum | 3 elements | 375.0 | 89.8 | 4.18× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,800.0 | 3,300.0 | 4.18× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,350.0 | 800.0 | 4.19× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| cumsum | 1,024 elements | 4,252.5 | 1,012.0 | 4.20× faster |
| hypot | 1,024 elements | 3,033.2 | 718.8 | 4.22× faster |
| around | 1,024 elements | 900.0 | 213.0 | 4.23× faster |
| Array method: mean | 1,024 elements | 1,563.0 | 369.5 | 4.23× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 850.0 | 4.24× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 850.0 | 200.0 | 4.25× faster |
| interp | 3 elements | 665.0 | 156.0 | 4.26× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,500.0 | 350.0 | 4.29× faster |
| Array method: all | 3 elements | 646.2 | 150.4 | 4.30× faster |
| 2D vector cross product | pre-existing rows | 312.8 | 72.7 | 4.30× faster |
| ix  | 1,024 elements | 1,460.5 | 339.1 | 4.31× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,175.0 | 500.0 | 4.35× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 3,100.0 | 4.35× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,050.0 | 700.0 | 4.36× faster |
| log10 | 1,024 elements | 4,700.5 | 1,077.0 | 4.36× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,335.0 | 760.0 | 4.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 500.0 | 4.40× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 750.0 | 4.40× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 500.0 | 4.40× faster |
| hstack | 1,024 elements | 1,413.6 | 321.0 | 4.40× faster |
| Array protocol: contains | 1,024 int64 elements | 1,144.6 | 259.4 | 4.41× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,370.0 | 760.0 | 4.43× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,830.0 | 1,540.0 | 4.44× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,550.0 | 800.0 | 4.44× faster |
| round | 1,024 elements | 817.7 | 184.2 | 4.44× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,000.0 | 6,965.0 | 4.45× faster |
| broadcast to | 3 elements | 1,483.0 | 330.5 | 4.49× faster |
| ix  | 3 elements | 1,470.5 | 327.5 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 899.9 | 200.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,350.0 | 300.0 | 4.50× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 600.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 400.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| expand dims | 3 elements | 1,037.0 | 229.5 | 4.52× faster |
| broadcast to | 1,024 elements | 1,505.5 | 332.0 | 4.53× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,345.0 | 6,910.0 | 4.54× faster |
| expand dims | 1,024 elements | 1,050.5 | 231.5 | 4.54× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| nansum | 1,024 elements, finite/NaN | 4,391.5 | 957.5 | 4.59× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,570.0 | 560.0 | 4.59× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 500.0 | 4.60× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,810.0 | 6,020.0 | 4.62× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,850.0 | 400.0 | 4.62× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,550.0 | 550.0 | 4.64× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,440.0 | 310.0 | 4.65× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,230.0 | 480.0 | 4.65× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,565.0 | 550.0 | 4.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,400.0 | 300.0 | 4.67× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,100.0 | 450.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| interp.unordered | 1,024 elements | 49,755.0 | 10,660.0 | 4.67× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,550.0 | 330.0 | 4.70× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,875.0 | 610.0 | 4.71× faster |
| fabs | 1,024 elements | 1,535.5 | 325.5 | 4.72× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,560.0 | 330.0 | 4.73× faster |
| ravel multi index | 1,024 elements | 3,686.5 | 779.5 | 4.73× faster |
| std | 1,024 elements | 5,871.0 | 1,238.5 | 4.74× faster |
| inner | 3 elements | 515.5 | 108.0 | 4.77× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,455.0 | 5,945.0 | 4.79× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,920.0 | 2,070.0 | 4.79× faster |
| argmin | 3 elements | 683.0 | 142.5 | 4.79× faster |
| argmax | 3 elements | 681.0 | 142.0 | 4.80× faster |
| Array method: any | 1,024 elements | 1,223.0 | 254.0 | 4.81× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,925.0 | 2,040.0 | 4.87× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,460.0 | 300.0 | 4.87× faster |
| array split | 1,024 elements | 3,839.5 | 788.5 | 4.87× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,400.0 | 1,100.0 | 4.91× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,400.0 | 1,100.0 | 4.91× faster |
| split | 1,024 elements | 4,248.0 | 863.0 | 4.92× faster |
| argsort | 3 elements, non-monotonic | 767.0 | 155.5 | 4.93× faster |
| array split | 3 elements | 3,282.0 | 662.5 | 4.95× faster |
| split | 3 elements | 3,713.0 | 747.0 | 4.97× faster |
| amin | 1,024 elements | 976.1 | 196.1 | 4.98× faster |
| Output reuse: stack | 512 × 3, float64 | 4,485.0 | 900.0 | 4.98× faster |
| around | 3 elements | 678.0 | 136.0 | 4.99× faster |
| zeros like | 1,024 elements | 853.7 | 170.8 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,500.0 | 500.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| in-place mod | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place left shift | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place right shift | 3 elements | 500.0 | 100.0 | 5.00× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,160.0 | 5,030.0 | 5.00× faster |
| amax | 1,024 elements | 971.3 | 193.9 | 5.01× faster |
| sum | 1,024 elements | 1,088.4 | 217.1 | 5.01× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,275.0 | 5,030.0 | 5.02× faster |
| zeros like: dtype=bool | 8 elements | 730.0 | 145.0 | 5.03× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,380.0 | 470.0 | 5.06× faster |
| meshgrid | two 3-element vectors | 6,304.5 | 1,243.0 | 5.07× faster |
| Output reuse: amax | 8 × 3, float64 | 1,270.0 | 250.0 | 5.08× faster |
| nonzero | 1,024 elements | 2,967.5 | 582.5 | 5.09× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,660.0 | 325.0 | 5.11× faster |
| Output reuse: amin | 8 × 3, float64 | 1,285.0 | 250.0 | 5.14× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,700.0 | 5.15× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,700.0 | 5.15× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,780.0 | 4,990.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| zeros like: dtype=int | 512 elements | 880.0 | 170.0 | 5.18× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 2,700.0 | 5.19× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,860.0 | 4,980.0 | 5.19× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,870.0 | 360.0 | 5.19× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,885.0 | 555.0 | 5.20× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,000.0 | 5.20× faster |
| zeros like: dtype=int | 8 elements | 730.0 | 140.0 | 5.21× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,530.0 | 1,060.0 | 5.22× faster |
| zeros like: dtype=float | 512 elements | 890.0 | 170.0 | 5.24× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 14,200.0 | 2,700.0 | 5.26× faster |
| flatnonzero | 1,024 elements | 3,350.0 | 636.0 | 5.27× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,710.0 | 5,060.0 | 5.28× faster |
| Array method: mean | 3 elements | 1,328.0 | 251.0 | 5.29× faster |
| array | 1,024 elements | 20,989.0 | 3,958.3 | 5.30× faster |
| dot | 3 elements | 382.1 | 71.9 | 5.31× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 600.0 | 5.33× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,945.0 | 5,050.0 | 5.34× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,880.0 | 5,025.0 | 5.35× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,700.0 | 5.37× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 2,600.0 | 5.38× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,300.0 | 2,650.0 | 5.40× faster |
| 3D vector dot product | pre-existing rows | 384.3 | 71.1 | 5.41× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,030.0 | 5,000.0 | 5.41× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,950.0 | 1,100.0 | 5.41× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,250.0 | 600.0 | 5.42× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,510.0 | 830.0 | 5.43× faster |
| interp | 1,024 elements | 4,792.5 | 880.0 | 5.45× faster |
| 2D vector dot product | pre-existing rows | 384.8 | 70.6 | 5.45× faster |
| Output reuse: logical and | 8 × 3, float64 | 930.0 | 170.0 | 5.47× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,250.0 | 410.0 | 5.49× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,500.0 | 1,000.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,650.0 | 300.0 | 5.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 2,600.0 | 5.54× faster |
| bincount | 1,024 elements | 1,545.5 | 279.0 | 5.54× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,450.0 | 2,600.0 | 5.56× faster |
| round | 3 elements | 589.3 | 105.7 | 5.58× faster |
| argwhere | 1,024 elements | 3,997.2 | 714.2 | 5.60× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,600.0 | 2,600.0 | 5.62× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,700.0 | 2,600.0 | 5.65× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 900.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,400.0 | 600.0 | 5.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,400.0 | 600.0 | 5.67× faster |
| deg2rad | 1,024 elements | 1,198.0 | 210.8 | 5.68× faster |
| radians | 1,024 elements | 1,197.6 | 210.6 | 5.69× faster |
| Output reuse: radians | 512 × 3, float64 | 1,650.0 | 290.0 | 5.69× faster |
| zeros like: dtype=float | 8 elements | 740.0 | 130.0 | 5.69× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,255.0 | 570.0 | 5.71× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,150.0 | 900.0 | 5.72× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,450.0 | 600.0 | 5.75× faster |
| Output reuse: logical xor | 8 × 3, float64 | 920.0 | 160.0 | 5.75× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,245.0 | 390.0 | 5.76× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,540.0 | 440.0 | 5.77× faster |
| Output reuse: logical or | 8 × 3, float64 | 925.0 | 160.0 | 5.78× faster |
| zeros like: dtype=bool | 512 elements | 810.0 | 140.0 | 5.79× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 15,100.0 | 2,600.0 | 5.81× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 550.0 | 5.82× faster |
| ones like | 3 elements | 752.0 | 129.0 | 5.83× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 900.0 | 5.89× faster |
| Output reuse: sum | 8 × 3, float64 | 1,180.0 | 200.0 | 5.90× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 850.0 | 6.00× faster |
| Output reuse: prod | 8 × 3, float64 | 1,140.0 | 190.0 | 6.00× faster |
| argmin | 1,024 elements | 1,209.0 | 201.5 | 6.00× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,650.0 | 440.0 | 6.02× faster |
| ones | 3 elements | 529.9 | 87.4 | 6.06× faster |
| searchsorted | 1,024 elements | 9,638.0 | 1,589.5 | 6.06× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,310.0 | 215.0 | 6.09× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,100.0 | 180.0 | 6.11× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,040.0 | 170.0 | 6.12× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,750.0 | 285.0 | 6.14× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,005.0 | 3,420.0 | 6.14× faster |
| Arguments: interp period | 8 elements | 5,795.0 | 940.0 | 6.16× faster |
| Arguments: unique options | 512 elements | 20,345.0 | 3,300.0 | 6.17× faster |
| cumsum | 3 elements | 869.0 | 140.5 | 6.19× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,500.0 | 400.0 | 6.25× faster |
| ptp | 3 elements | 1,342.5 | 213.5 | 6.29× faster |
| unique: return index | 8 elements | 2,715.0 | 430.0 | 6.31× faster |
| prod | 3 elements | 879.0 | 139.0 | 6.32× faster |
| random.randint | 1,024 elements | 8,132.0 | 1,285.0 | 6.33× faster |
| diagflat | 32 elements | 2,577.0 | 406.5 | 6.34× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,460.0 | 230.0 | 6.35× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,705.0 | 425.0 | 6.36× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 800.0 | 6.38× faster |
| random.uniform | 3 elements | 1,096.5 | 172.0 | 6.38× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| Output reuse: take | 8 × 3, float64 | 980.0 | 150.0 | 6.53× faster |
| outer | 3 elements | 1,201.0 | 183.5 | 6.54× faster |
| isneginf | 3 elements | 845.0 | 128.5 | 6.58× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 500.0 | 6.60× faster |
| mean | 1,024 elements | 1,825.5 | 274.0 | 6.66× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| tile | 1,024 elements | 2,166.0 | 320.0 | 6.77× faster |
| interp.periodic | 3 elements | 5,561.0 | 814.0 | 6.83× faster |
| 3D vector squared length | pre-existing rows | 423.6 | 62.0 | 6.83× faster |
| hstack | 3 elements | 965.3 | 140.8 | 6.86× faster |
| zeros like | 3 elements | 671.9 | 97.4 | 6.90× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,810.0 | 1,999.0 | 6.91× faster |
| squared length | 3 elements | 429.6 | 61.9 | 6.94× faster |
| Arguments: index memoryview | 8 × 3, float64 | 975.0 | 140.0 | 6.96× faster |
| 2D vector squared length | pre-existing rows | 423.5 | 60.6 | 6.99× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| Output reuse: all | 8 × 3, float64 | 1,190.0 | 170.0 | 7.00× faster |
| clip | 3 elements | 1,180.3 | 167.7 | 7.04× faster |
| Output reuse: any | 8 × 3, float64 | 1,200.0 | 170.0 | 7.06× faster |
| any | 3 elements | 1,155.5 | 163.0 | 7.09× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,900.0 | 405.0 | 7.16× faster |
| Output reuse: isneginf | 8 × 3, float64 | 860.0 | 120.0 | 7.17× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 500.0 | 7.20× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,225.0 | 170.0 | 7.21× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,595.0 | 360.0 | 7.21× faster |
| linspace: dtype=int64 | 8 samples | 3,190.0 | 440.0 | 7.25× faster |
| diagflat | 3 elements | 2,244.0 | 309.5 | 7.25× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,020.0 | 140.0 | 7.29× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,650.0 | 500.0 | 7.30× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,150.0 | 700.0 | 7.36× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,150.0 | 700.0 | 7.36× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,580.0 | 350.0 | 7.37× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,900.0 | 1,600.0 | 7.44× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,725.0 | 1,700.0 | 7.49× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,445.0 | 1,660.0 | 7.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,125.0 | 150.0 | 7.50× faster |
| cumprod | 3 elements | 801.8 | 106.8 | 7.51× faster |
| linspace: dtype=float64 | 8 samples | 2,790.0 | 370.0 | 7.54× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,495.0 | 1,650.0 | 7.57× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,150.0 | 1,600.0 | 7.59× faster |
| indices | 2 × 2 | 1,535.5 | 200.5 | 7.66× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,625.0 | 210.0 | 7.74× faster |
| amin | 3 elements | 849.1 | 107.8 | 7.88× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,195.0 | 150.0 | 7.97× faster |
| linspace: dtype=bool | 8 samples | 2,950.0 | 370.0 | 7.97× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| amax | 3 elements | 860.6 | 107.3 | 8.02× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,310.0 | 160.0 | 8.19× faster |
| isposinf | 3 elements | 1,072.0 | 129.0 | 8.31× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 300.0 | 8.33× faster |
| Output reuse: take | 512 × 3, float64 | 3,430.0 | 410.0 | 8.37× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,110.0 | 250.0 | 8.44× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,750.0 | 205.0 | 8.54× faster |
| linspace: retstep=True | 8 samples | 2,570.0 | 300.0 | 8.57× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,720.0 | 200.0 | 8.60× faster |
| 3D vector squared distance | pre-existing rows | 665.5 | 76.4 | 8.71× faster |
| roll | 1,024 elements | 3,891.5 | 445.5 | 8.74× faster |
| squared distance | 3 elements | 668.3 | 76.5 | 8.74× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,050.0 | 120.0 | 8.75× faster |
| sum | 3 elements | 872.9 | 99.7 | 8.76× faster |
| linspace: endpoint=False | 8 samples | 2,410.0 | 275.0 | 8.76× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,310.0 | 370.0 | 8.95× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,800.0 | 200.0 | 9.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,300.0 | 700.0 | 9.00× faster |
| linspace | 1,024 elements | 3,195.1 | 353.8 | 9.03× faster |
| 2D vector squared distance | pre-existing rows | 664.4 | 73.1 | 9.09× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| 3D vector distance | pre-existing rows | 1,070.8 | 116.9 | 9.16× faster |
| Output reuse: any | 512 × 3, float64 | 4,315.0 | 470.0 | 9.18× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 400.0 | 9.25× faster |
| 2D vector distance | pre-existing rows | 1,071.0 | 115.3 | 9.29× faster |
| distance | 3 elements | 1,083.8 | 116.6 | 9.30× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,910.0 | 840.0 | 9.42× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 700.0 | 9.43× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,190.0 | 230.0 | 9.52× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,200.0 | 230.0 | 9.57× faster |
| nansum | 3 elements, finite/NaN | 2,215.0 | 230.5 | 9.61× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,800.0 | 700.0 | 9.71× faster |
| Output reuse: all | 512 × 3, float64 | 4,600.0 | 470.0 | 9.79× faster |
| any | 1,024 elements | 1,605.5 | 164.0 | 9.79× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 699.9 | 9.86× faster |
| linalg.norm | 3 elements | 779.4 | 79.0 | 9.87× faster |
| 3D vector length (norm) | pre-existing rows | 775.0 | 78.2 | 9.91× faster |
| all | 3 elements | 1,065.8 | 106.1 | 10.05× faster |
| 2D vector length (norm) | pre-existing rows | 777.3 | 76.9 | 10.11× faster |
| mean | 3 elements | 1,576.0 | 155.5 | 10.14× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,825.0 | 180.0 | 10.14× faster |
| random.randint | 3 elements | 2,395.5 | 234.5 | 10.22× faster |
| determinant | 3 × 3 | 1,394.3 | 135.9 | 10.26× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,755.0 | 170.0 | 10.32× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,360.0 | 1,290.0 | 10.36× faster |
| linalg.det | 3 × 3 | 1,424.2 | 136.0 | 10.47× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 650.0 | 10.62× faster |
| Output reuse: mean | 8 × 3, float64 | 2,190.0 | 205.0 | 10.68× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,800.0 | 600.0 | 11.33× faster |
| tile | 3 elements | 1,651.0 | 145.0 | 11.39× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,535.0 | 130.0 | 11.81× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,000.0 | 500.0 | 12.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,000.0 | 500.0 | 12.00× faster |
| unique: return counts | 8 elements | 4,855.0 | 400.0 | 12.14× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,100.0 | 500.0 | 12.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,100.0 | 500.0 | 12.20× faster |
| Output reuse: var | 8 × 3, float64 | 5,170.0 | 420.0 | 12.31× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,200.0 | 500.0 | 12.40× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,600.0 | 2,140.0 | 12.43× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,610.0 | 2,130.0 | 12.49× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 200.0 | 12.50× faster |
| argwhere | 3 elements | 1,336.2 | 106.5 | 12.55× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,400.0 | 500.0 | 12.80× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,015.0 | 2,100.0 | 12.86× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 26,990.0 | 2,080.0 | 12.98× faster |
| normalize | 3 elements | 1,192.1 | 91.8 | 12.99× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,500.0 | 500.0 | 13.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,500.0 | 500.0 | 13.00× faster |
| roll | 3 elements | 3,524.5 | 270.5 | 13.03× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,620.0 | 200.0 | 13.10× faster |
| Output reuse: std | 8 × 3, float64 | 5,530.0 | 420.0 | 13.17× faster |
| nanmax | 3 elements, finite/NaN | 1,614.0 | 122.5 | 13.18× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,300.0 | 400.0 | 13.25× faster |
| 3D vector normalization | pre-existing rows | 1,221.8 | 91.5 | 13.35× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,240.0 | 610.0 | 13.51× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,900.0 | 140.0 | 13.57× faster |
| 2D vector normalization | pre-existing rows | 1,220.1 | 89.0 | 13.71× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 400.0 | 13.75× faster |
| nanmin | 3 elements, finite/NaN | 1,655.5 | 120.0 | 13.80× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,220.0 | 520.0 | 13.88× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,600.0 | 400.0 | 14.00× faster |
| linspace | 3 elements | 2,481.1 | 176.4 | 14.07× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,400.0 | 450.0 | 14.22× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,400.0 | 450.0 | 14.22× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,750.0 | 400.0 | 14.38× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,510.0 | 170.0 | 14.76× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,590.0 | 1,990.0 | 14.87× faster |
| Array protocol: contains | 3 int64 elements | 890.6 | 59.6 | 14.94× faster |
| Arguments: unique options | 8 elements | 8,295.0 | 550.0 | 15.08× faster |
| Arguments: unique equal nan | 8 elements | 4,690.0 | 310.0 | 15.13× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,845.0 | 1,630.0 | 15.24× faster |
| random.seed | seed value | 1,431.0 | 93.0 | 15.39× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,240.0 | 1,950.0 | 15.51× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,005.0 | 1,610.0 | 15.53× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,550.0 | 1,580.0 | 16.17× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,695.0 | 1,570.0 | 16.37× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,125.0 | 2,000.0 | 16.56× faster |
| Arguments: var correction | 8 × 3, float64 | 5,220.0 | 310.0 | 16.84× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,395.0 | 320.0 | 16.86× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,545.0 | 1,950.0 | 17.20× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,215.0 | 300.0 | 17.38× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,640.0 | 310.0 | 18.19× faster |
| Arguments: std correction | 8 × 3, float64 | 5,560.0 | 300.0 | 18.53× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,520.0 | 290.0 | 19.03× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,900.0 | 300.0 | 19.67× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 300.0 | 19.67× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,050.0 | 830.0 | 21.75× faster |
| std | 3 elements | 4,959.5 | 208.0 | 23.84× faster |
| unique | 3 elements | 4,800.0 | 191.7 | 25.04× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,125.0 | 680.0 | 25.18× faster |
| isclose | 3 elements | 8,079.0 | 270.0 | 29.92× faster |
| unique: axis=0, return index | 8 × 2 | 13,895.0 | 410.0 | 33.89× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,390.0 | 550.0 | 35.25× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 186,055.0 | 5,265.0 | 35.34× faster |
| unique: axis=0, return counts | 512 × 2 | 135,870.0 | 3,790.0 | 35.85× faster |
| unique: axis=0, return counts | 8 × 2 | 15,765.0 | 400.0 | 39.41× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 152,350.0 | 3,765.0 | 40.46× faster |
| unique: axis=0, return index | 512 × 2 | 144,560.0 | 3,470.0 | 41.66× faster |
| allclose | 3 elements | 9,145.0 | 183.0 | 49.97× faster |
| cross | 3 elements | 9,754.0 | 99.3 | 98.23× faster |
| 3D vector cross product | pre-existing rows | 9,731.5 | 98.9 | 98.40× faster |
| Array protocol: repr | 3 int64 elements | 11,297.5 | 88.3 | 127.94× faster |
| coplanar | 4 points | 12,248.5 | 65.0 | 188.44× faster |
| coplanar | 1,024 points | 742,010.5 | 986.5 | 752.16× faster |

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

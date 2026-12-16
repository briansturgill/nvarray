# nvarray full benchmark (arm64, windows)

**2026-12-16 03:42 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1988/1997**
Median nvarray vs NumPy: **2.68× faster** · Average nvarray vs NumPy: **4.35× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 77.0 | 82.0 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 77.0 | 82.0 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 76.5 | 80.0 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 77.0 | 80.0 | 1.04× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 51.3 | 51.5 | 1.00× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.4 | 51.5 | 1.00× slower |
| Arguments: array copy | 8 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: array copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Array method: tobytes | 1,024 elements | 197.8 | 194.2 | 1.02× faster |
| Array method: tolist | 3 elements | 100.8 | 98.5 | 1.02× faster |
| Array method: tobytes | 3 elements | 81.3 | 78.4 | 1.04× faster |
| Array method: reshape | 1,024 elements | 137.3 | 128.8 | 1.07× faster |
| Array protocol: reversed | 3 int64 elements | 206.6 | 186.3 | 1.11× faster |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 49,966.5 | 44,801.0 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 55,507.5 | 49,164.0 | 1.13× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 113.5 | 100.5 | 1.13× faster |
| Array method: transpose | 1,024 elements | 172.0 | 149.0 | 1.15× faster |
| Array method: tolist.rows | 3 × 3 float64 | 161.0 | 138.5 | 1.16× faster |
| Array method: transpose | 3 elements | 172.0 | 147.0 | 1.17× faster |
| Array method: tolist | 1,024 elements | 11,549.0 | 9,835.3 | 1.17× faster |
| Output reuse: isfinite | 512 × 3, float64 | 420.0 | 350.0 | 1.20× faster |
| Array method: reshape | 3 elements | 137.3 | 113.0 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,429.1 | 1,168.9 | 1.22× faster |
| Output reuse: isnan | 512 × 3, float64 | 430.0 | 350.0 | 1.23× faster |
| Array method: ravel | 1,024 elements | 97.5 | 78.5 | 1.24× faster |
| Array method: ravel | 3 elements | 97.6 | 78.5 | 1.24× faster |
| Output reuse: isinf | 512 × 3, float64 | 440.0 | 350.0 | 1.26× faster |
| pow | 3 elements | 270.9 | 213.2 | 1.27× faster |
| power | 3 elements | 270.7 | 213.0 | 1.27× faster |
| add | 3 elements | 248.3 | 193.4 | 1.28× faster |
| float64 | scalar 3 | 104.0 | 81.0 | 1.28× faster |
| float64 | scalar 1,024 | 104.5 | 81.0 | 1.29× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,055.0 | 39,150.0 | 1.30× faster |
| operator.divmod | 1,024 elements | 1,948.1 | 1,486.0 | 1.31× faster |
| divide | 1,024 elements | 484.4 | 368.3 | 1.32× faster |
| subtract | 3 elements | 248.5 | 187.9 | 1.32× faster |
| true divide | 1,024 elements | 487.0 | 368.1 | 1.32× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 47,303.0 | 35,618.5 | 1.33× faster |
| multiply | 3 elements | 247.3 | 186.1 | 1.33× faster |
| isnan | 1,024 elements | 413.5 | 311.0 | 1.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 1,200.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 300.0 | 1.33× faster |
| mod | 3 elements | 271.9 | 203.8 | 1.33× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,353.0 | 1,012.7 | 1.34× faster |
| remainder | 3 elements | 271.9 | 203.5 | 1.34× faster |
| Output reuse: logical not | 512 × 3, float64 | 830.0 | 620.0 | 1.34× faster |
| integer divmod | 1,024 elements, int64 | 1,954.4 | 1,457.2 | 1.34× faster |
| Output reuse: sqrt | 512 × 3, float64 | 780.0 | 580.0 | 1.34× faster |
| isinf | 1,024 elements | 418.0 | 310.0 | 1.35× faster |
| nvarray | 3 elements | 119.4 | 88.0 | 1.36× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 1,250.0 | 1.36× faster |
| frombuffer.writable | 3 elements | 161.5 | 118.5 | 1.36× faster |
| zeros | 1,024 elements | 231.4 | 169.4 | 1.37× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,600.0 | 1.38× faster |
| Output reuse: logical not | 8 × 3, float64 | 250.0 | 180.0 | 1.39× faster |
| iterable | 3 elements | 108.5 | 78.0 | 1.39× faster |
| iterable | 1,024 elements | 108.5 | 78.0 | 1.39× faster |
| zeros | 3 elements | 119.9 | 86.0 | 1.39× faster |
| integer floor divide | 1,024 elements, int64 | 1,407.0 | 1,005.6 | 1.40× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,631.9 | 1,165.9 | 1.40× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,810.0 | 4,150.0 | 1.40× faster |
| Output reuse: divmod | 8 × 3, float64 | 895.0 | 635.0 | 1.41× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,840.0 | 4,140.0 | 1.41× faster |
| fmin | 1,024 elements | 526.5 | 373.0 | 1.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,700.0 | 1.41× faster |
| integer minimum | 1,024 elements, int64 | 521.3 | 369.2 | 1.41× faster |
| Arguments: bincount weights | 512 elements | 1,060.0 | 750.0 | 1.41× faster |
| maximum | 1,024 elements | 490.6 | 345.7 | 1.42× faster |
| frombuffer.writable | 1,024 elements | 167.5 | 118.0 | 1.42× faster |
| integer maximum | 1,024 elements, int64 | 523.5 | 368.7 | 1.42× faster |
| frombuffer | 3 elements | 165.5 | 116.0 | 1.43× faster |
| minimum | 1,024 elements | 493.6 | 344.4 | 1.43× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| operator.floordiv | 1,024 elements | 1,425.4 | 989.8 | 1.44× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,450.0 | 1,700.0 | 1.44× faster |
| empty | 3 elements | 120.5 | 83.6 | 1.44× faster |
| Output reuse: degrees | 8 × 3, float64 | 260.0 | 180.0 | 1.44× faster |
| frombuffer | 1,024 elements | 167.0 | 115.5 | 1.45× faster |
| nvarray | 1,024 elements | 231.2 | 159.8 | 1.45× faster |
| integer not equal | 1,024 elements, int64 | 459.3 | 317.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| fmax | 1,024 elements | 521.0 | 358.0 | 1.46× faster |
| Arguments: empty like shape | 8 × 3, float64 | 270.0 | 185.0 | 1.46× faster |
| trunc | 3 elements | 247.0 | 169.0 | 1.46× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 985.0 | 670.0 | 1.47× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 450.0 | 300.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| Output reuse: trunc | 512 × 3, float64 | 450.0 | 300.0 | 1.50× faster |
| divide | 3 elements | 242.5 | 161.2 | 1.50× faster |
| true divide | 3 elements | 243.1 | 161.5 | 1.51× faster |
| 3D vector addition | pre-existing rows | 261.7 | 173.4 | 1.51× faster |
| fmin.different | 1,024 elements | 497.5 | 329.5 | 1.51× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,700.0 | 8,400.0 | 1.51× faster |
| sin out | 8 elements | 280.0 | 185.0 | 1.51× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 440.0 | 290.0 | 1.52× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 440.0 | 290.0 | 1.52× faster |
| floor divide | 3 elements | 275.6 | 181.6 | 1.52× faster |
| 2D vector addition | pre-existing rows | 260.3 | 171.5 | 1.52× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,700.0 | 8,350.0 | 1.52× faster |
| square | 3 elements | 255.0 | 167.5 | 1.52× faster |
| 3D vector subtraction | pre-existing rows | 261.4 | 171.1 | 1.53× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 235.0 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,500.0 | 1.53× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,180.0 | 1,420.0 | 1.54× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,198.3 | 1,430.9 | 1.54× faster |
| around.decimals | 1,024 elements | 2,057.0 | 1,338.0 | 1.54× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,000.0 | 1,300.0 | 1.54× faster |
| 3D vector component-wise multiplication | pre-existing rows | 260.4 | 169.0 | 1.54× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,500.0 | 8,100.0 | 1.54× faster |
| integer greater | 1,024 elements, int64 | 437.0 | 282.9 | 1.54× faster |
| 2D vector component-wise multiplication | pre-existing rows | 259.6 | 167.7 | 1.55× faster |
| interp.periodic | 1,024 elements | 25,479.0 | 16,455.5 | 1.55× faster |
| integer greater equal | 1,024 elements, int64 | 436.4 | 281.5 | 1.55× faster |
| integer less equal | 1,024 elements, int64 | 433.9 | 279.7 | 1.55× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 450.0 | 290.0 | 1.55× faster |
| 2D vector subtraction | pre-existing rows | 262.0 | 168.7 | 1.55× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,900.0 | 8,300.0 | 1.55× faster |
| copysign | 3 elements | 268.5 | 172.5 | 1.56× faster |
| integer less | 1,024 elements, int64 | 436.5 | 280.0 | 1.56× faster |
| negative | 1,024 elements | 412.5 | 264.1 | 1.56× faster |
| Output reuse: square | 8 × 3, float64 | 250.0 | 160.0 | 1.56× faster |
| ndim | 1,024 elements | 152.5 | 97.5 | 1.56× faster |
| fabs | 3 elements | 254.5 | 162.5 | 1.57× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,000.0 | 8,300.0 | 1.57× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,760.0 | 2,400.0 | 1.57× faster |
| integer equal | 1,024 elements, int64 | 441.1 | 281.0 | 1.57× faster |
| integer operator.not equal | 1,024 elements, int64 | 475.3 | 302.5 | 1.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,100.0 | 700.0 | 1.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,100.0 | 700.0 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 660.0 | 420.0 | 1.57× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 660.0 | 420.0 | 1.57× faster |
| empty | 1,024 elements | 142.8 | 90.7 | 1.57× faster |
| sqrt | 1,024 elements | 614.1 | 389.6 | 1.58× faster |
| Arguments: empty like shape | 512 × 3, float64 | 300.0 | 190.0 | 1.58× faster |
| Output reuse: round | 512 × 3, float64 | 840.0 | 530.0 | 1.58× faster |
| ndim | 3 elements | 153.0 | 96.5 | 1.59× faster |
| pow | 1,024 elements | 6,832.3 | 4,308.3 | 1.59× faster |
| power | 1,024 elements | 6,828.9 | 4,305.2 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,700.0 | 8,000.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| where(condition): 1d | 8 elements | 270.0 | 170.0 | 1.59× faster |
| Output reuse: square | 512 × 3, float64 | 445.0 | 280.0 | 1.59× faster |
| array | 3 elements | 219.7 | 138.2 | 1.59× faster |
| abs | 1,024 elements | 416.7 | 262.0 | 1.59× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 670.0 | 420.0 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| round.decimals | 1,024 elements | 2,118.5 | 1,323.5 | 1.60× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,817.3 | 2,384.0 | 1.60× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,650.0 | 1,650.0 | 1.61× faster |
| Arguments: transpose axes | 8 × 3, float64 | 355.0 | 220.0 | 1.61× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| trunc | 1,024 elements | 436.5 | 269.0 | 1.62× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,660.0 | 9,650.0 | 1.62× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,890.0 | 9,790.0 | 1.62× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,600.0 | 1,600.0 | 1.62× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 800.0 | 1.62× faster |
| Output reuse: signbit | 512 × 3, float64 | 390.0 | 240.0 | 1.62× faster |
| var | 1,024 elements | 5,515.5 | 3,393.0 | 1.63× faster |
| absolute | 1,024 elements | 426.2 | 262.0 | 1.63× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,730.0 | 9,660.0 | 1.63× faster |
| integer add | 3 elements, int64 | 247.9 | 152.0 | 1.63× faster |
| var | 3 elements | 4,743.5 | 2,902.0 | 1.63× faster |
| sqrt out | 512 elements | 450.0 | 275.0 | 1.64× faster |
| fmax | 3 elements | 278.5 | 170.0 | 1.64× faster |
| empty like | 3 elements | 205.0 | 124.0 | 1.65× faster |
| Arguments: fromiter count | 8 Python integers | 480.0 | 290.0 | 1.66× faster |
| left shift | 3 elements | 245.4 | 148.1 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,300.0 | 780.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| Output reuse: trunc | 8 × 3, float64 | 250.0 | 150.0 | 1.67× faster |
| Output reuse: rint | 512 × 3, float64 | 450.0 | 270.0 | 1.67× faster |
| Output reuse: clip | 512 × 3, float64 | 2,240.0 | 1,340.0 | 1.67× faster |
| Array method: copy | 3 elements | 163.2 | 97.4 | 1.68× faster |
| integer operator.less equal | 1,024 elements, int64 | 447.1 | 266.5 | 1.68× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,250.0 | 1.68× faster |
| logical not | 1,024 elements | 666.2 | 396.5 | 1.68× faster |
| fmin | 3 elements | 287.5 | 171.0 | 1.68× faster |
| right shift | 3 elements | 246.6 | 146.5 | 1.68× faster |
| Array method: flatten | 3 elements | 164.9 | 97.8 | 1.69× faster |
| Array protocol: unpickle | 3 int64 elements | 1,943.1 | 1,151.6 | 1.69× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,600.0 | 1.69× faster |
| rint | 3 elements | 246.0 | 145.5 | 1.69× faster |
| integer operator.equal | 1,024 elements, int64 | 449.3 | 265.7 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| integer operator.greater | 1,024 elements, int64 | 451.7 | 266.4 | 1.70× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 850.0 | 500.0 | 1.70× faster |
| atleast 1d | 3 elements | 227.5 | 133.5 | 1.70× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,700.0 | 1.71× faster |
| Output reuse: exp | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| Output reuse: minimum | 512 × 3, float64 | 905.0 | 530.0 | 1.71× faster |
| atleast 1d | 1,024 elements | 227.0 | 132.5 | 1.71× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| integer operator.greater equal | 1,024 elements, int64 | 457.8 | 266.5 | 1.72× faster |
| integer operator.less | 1,024 elements, int64 | 455.6 | 265.2 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| Output reuse: log2 | 8 × 3, float64 | 310.0 | 180.0 | 1.72× faster |
| arctan | 3 elements | 255.0 | 148.0 | 1.72× faster |
| integer floor divide | 3 elements, int64 | 250.9 | 145.6 | 1.72× faster |
| integer subtract | 3 elements, int64 | 249.7 | 144.8 | 1.72× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,520.0 | 880.0 | 1.73× faster |
| fromiter | 3 elements | 394.0 | 228.0 | 1.73× faster |
| where(condition): 2d | 8 × 2 | 450.0 | 260.0 | 1.73× faster |
| Output reuse: ceil | 512 × 3, float64 | 450.0 | 260.0 | 1.73× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,940.0 | 1,120.0 | 1.73× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 745.0 | 430.0 | 1.73× faster |
| square | 1,024 elements | 437.5 | 252.5 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,500.0 | 1.73× faster |
| sinh | 3 elements | 263.5 | 152.0 | 1.73× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 5,300.0 | 1.74× faster |
| Output reuse: maximum | 512 × 3, float64 | 920.0 | 530.0 | 1.74× faster |
| Output reuse: arctan | 8 × 3, float64 | 330.0 | 190.0 | 1.74× faster |
| integer multiply | 3 elements, int64 | 251.7 | 144.9 | 1.74× faster |
| isfinite | 1,024 elements | 409.5 | 235.5 | 1.74× faster |
| arcsinh | 3 elements | 270.5 | 155.5 | 1.74× faster |
| Output reuse: divide | 512 × 3, float64 | 680.0 | 390.0 | 1.74× faster |
| add | 1,024 elements | 485.5 | 278.4 | 1.74× faster |
| log1p | 3 elements | 267.0 | 153.0 | 1.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 699.9 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,370.0 | 780.0 | 1.76× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,350.0 | 7,600.0 | 1.76× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,400.0 | 1.76× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,200.0 | 7,500.0 | 1.76× faster |
| Output reuse: negative | 512 × 3, float64 | 440.0 | 250.0 | 1.76× faster |
| ones | 1,024 elements | 737.4 | 418.8 | 1.76× faster |
| Output reuse: amax | 512 × 3, float64 | 9,285.0 | 5,270.0 | 1.76× faster |
| diagonal | 32 × 32 | 454.0 | 257.5 | 1.76× faster |
| Arguments: searchsorted right | 512 elements | 670.0 | 380.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| Output reuse: log | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| integer remainder | 3 elements, int64 | 252.2 | 142.5 | 1.77× faster |
| flip | 3 elements | 358.0 | 202.0 | 1.77× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 450.0 | 1.78× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 450.0 | 1.78× faster |
| Output reuse: expm1 | 8 × 3, float64 | 320.0 | 180.0 | 1.78× faster |
| flip | 1,024 elements | 358.5 | 201.5 | 1.78× faster |
| subtract | 1,024 elements | 482.0 | 270.9 | 1.78× faster |
| integer power | 3 elements, int64 | 249.8 | 140.3 | 1.78× faster |
| size | 1,024 elements | 182.5 | 102.5 | 1.78× faster |
| degrees | 3 elements | 227.6 | 127.8 | 1.78× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,100.0 | 7,350.0 | 1.78× faster |
| arcsin | 3 elements | 262.0 | 147.0 | 1.78× faster |
| integer mod | 3 elements, int64 | 252.3 | 141.5 | 1.78× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| fmin.different | 3 elements | 256.5 | 143.0 | 1.79× faster |
| Output reuse: tan | 512 × 3, float64 | 4,595.0 | 2,560.0 | 1.79× faster |
| expm1 | 3 elements | 261.5 | 145.5 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| Output reuse: sinh | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| Output reuse: radians | 8 × 3, float64 | 270.0 | 150.0 | 1.80× faster |
| Output reuse: floor | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,150.0 | 7,300.0 | 1.80× faster |
| rad2deg | 3 elements | 229.9 | 127.6 | 1.80× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,800.0 | 7,100.0 | 1.80× faster |
| integer subtract | 1,024 elements, int64 | 476.2 | 264.1 | 1.80× faster |
| logical xor | 3 elements | 251.4 | 139.4 | 1.80× faster |
| integer pow | 3 elements, int64 | 250.7 | 139.0 | 1.80× faster |
| size | 3 elements | 184.0 | 102.0 | 1.80× faster |
| 3D vector component-wise division | pre-existing rows | 257.5 | 142.5 | 1.81× faster |
| Array method: prod | 1,024 elements | 1,689.0 | 934.0 | 1.81× faster |
| multiply | 1,024 elements | 487.2 | 268.9 | 1.81× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,050.0 | 7,200.0 | 1.81× faster |
| radians | 3 elements | 227.5 | 125.4 | 1.81× faster |
| bincount | 3 elements | 265.0 | 146.0 | 1.82× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,775.0 | 8,690.0 | 1.82× faster |
| deg2rad | 3 elements | 228.6 | 125.9 | 1.82× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,900.0 | 7,100.0 | 1.82× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,300.0 | 7,300.0 | 1.82× faster |
| diagonal | 1 × 3 | 469.5 | 257.5 | 1.82× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 310.0 | 170.0 | 1.82× faster |
| log | 3 elements | 261.0 | 143.0 | 1.83× faster |
| bitwise and | 3 elements | 247.5 | 135.6 | 1.83× faster |
| Array method: astype | 3 elements | 202.5 | 110.8 | 1.83× faster |
| floor divide | 1,024 elements | 7,490.7 | 4,095.7 | 1.83× faster |
| bitwise xor | 3 elements | 249.1 | 136.1 | 1.83× faster |
| integer less | 3 elements, int64 | 252.1 | 137.7 | 1.83× faster |
| bitwise or | 3 elements | 249.2 | 136.0 | 1.83× faster |
| integer less equal | 3 elements, int64 | 250.9 | 136.9 | 1.83× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,750.0 | 1,500.0 | 1.83× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 550.0 | 300.0 | 1.83× faster |
| in-place floor divide | 3 elements | 550.0 | 300.0 | 1.83× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 330.0 | 180.0 | 1.83× faster |
| Output reuse: abs | 512 × 3, float64 | 440.0 | 240.0 | 1.83× faster |
| copysign | 1,024 elements | 716.0 | 390.5 | 1.83× faster |
| not equal | 1,024 elements | 588.4 | 320.8 | 1.83× faster |
| integer greater equal | 3 elements, int64 | 252.4 | 137.5 | 1.84× faster |
| integer equal | 3 elements, int64 | 251.9 | 137.0 | 1.84× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.0 | 310.0 | 1.84× faster |
| 2D vector component-wise division | pre-existing rows | 257.6 | 140.0 | 1.84× faster |
| full | 1,024 elements | 666.5 | 362.0 | 1.84× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 190.0 | 1.84× faster |
| unique: return counts | 512 elements | 7,160.0 | 3,885.0 | 1.84× faster |
| Array method: copy | 1,024 elements | 335.5 | 182.0 | 1.84× faster |
| integer not equal | 3 elements, int64 | 252.8 | 137.1 | 1.84× faster |
| log10 | 3 elements | 263.0 | 142.5 | 1.85× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,400.0 | 1,300.0 | 1.85× faster |
| sqrt out | 8 elements | 240.0 | 130.0 | 1.85× faster |
| bitwise xor | 1,024 elements | 474.9 | 256.4 | 1.85× faster |
| exp | 3 elements | 258.5 | 139.5 | 1.85× faster |
| bitwise or | 1,024 elements | 476.1 | 256.7 | 1.85× faster |
| bitwise and | 1,024 elements | 476.5 | 256.9 | 1.85× faster |
| not equal | 3 elements | 254.6 | 137.0 | 1.86× faster |
| less equal | 3 elements | 255.5 | 137.1 | 1.86× faster |
| logical or | 3 elements | 258.2 | 138.5 | 1.86× faster |
| integer greater | 3 elements, int64 | 255.6 | 137.0 | 1.87× faster |
| equal | 3 elements | 255.9 | 137.1 | 1.87× faster |
| less | 3 elements | 257.1 | 137.5 | 1.87× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 400.0 | 1.88× faster |
| Output reuse: amin | 512 × 3, float64 | 9,330.0 | 4,970.0 | 1.88× faster |
| greater | 3 elements | 259.5 | 138.2 | 1.88× faster |
| nanmax | 1,024 elements, finite/NaN | 1,737.0 | 925.0 | 1.88× faster |
| Output reuse: equal | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| operator.divmod | 3 elements | 573.4 | 305.3 | 1.88× faster |
| log2 | 3 elements | 260.5 | 138.5 | 1.88× faster |
| arctan2 | 3 elements | 269.1 | 143.0 | 1.88× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 320.0 | 170.0 | 1.88× faster |
| signbit | 3 elements | 252.5 | 134.0 | 1.88× faster |
| signbit | 1,024 elements | 399.0 | 211.5 | 1.89× faster |
| greater equal | 3 elements | 260.2 | 137.8 | 1.89× faster |
| Output reuse: less | 512 × 3, float64 | 775.0 | 410.0 | 1.89× faster |
| Output reuse: greater equal | 512 × 3, float64 | 775.0 | 410.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,300.0 | 2,800.0 | 1.89× faster |
| Arguments: bincount weights | 8 elements | 360.0 | 190.0 | 1.89× faster |
| Output reuse: log1p | 8 × 3, float64 | 360.0 | 190.0 | 1.89× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,300.0 | 4,380.0 | 1.89× faster |
| isinf | 3 elements | 254.0 | 134.0 | 1.90× faster |
| empty like | 1,024 elements | 228.5 | 120.5 | 1.90× faster |
| divmod | 1,024 elements | 7,899.2 | 4,155.2 | 1.90× faster |
| Output reuse: not equal | 512 × 3, float64 | 780.0 | 410.0 | 1.90× faster |
| Output reuse: less equal | 512 × 3, float64 | 780.0 | 410.0 | 1.90× faster |
| Output reuse: greater | 512 × 3, float64 | 780.0 | 410.0 | 1.90× faster |
| operator.left shift | 3 elements | 258.8 | 136.0 | 1.90× faster |
| Output reuse: floor divide | 8 × 3, float64 | 610.0 | 320.0 | 1.91× faster |
| nanmin | 1,024 elements, finite/NaN | 1,770.5 | 927.5 | 1.91× faster |
| isscalar | 1,024 elements | 431.5 | 226.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,150.0 | 1.91× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| isfinite | 3 elements | 257.5 | 134.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| isscalar | 3 elements | 434.0 | 225.5 | 1.92× faster |
| isnan | 3 elements | 256.0 | 133.0 | 1.92× faster |
| integer operator.add | 3 elements, int64 | 260.1 | 135.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,400.0 | 2,800.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,400.0 | 2,800.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| Output reuse: power | 512 × 3, float64 | 10,130.0 | 5,250.0 | 1.93× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 290.0 | 1.93× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,550.0 | 800.0 | 1.94× faster |
| Array method: flatten | 1,024 elements | 355.0 | 182.9 | 1.94× faster |
| rint | 1,024 elements | 435.5 | 224.0 | 1.94× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 4,300.0 | 1.95× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 479.8 | 245.6 | 1.95× faster |
| round.decimals | 3 elements | 1,446.0 | 740.0 | 1.95× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 920.0 | 470.0 | 1.96× faster |
| Output reuse: invert | 512 × 3, int64 | 460.0 | 235.0 | 1.96× faster |
| operator.xor | 1,024 elements | 481.7 | 246.0 | 1.96× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 1,400.0 | 1.96× faster |
| right shift | 1,024 elements | 519.9 | 264.2 | 1.97× faster |
| integer divmod | 3 elements, int64 | 565.1 | 286.8 | 1.97× faster |
| Array protocol: pickle | 3 int64 elements | 3,121.5 | 1,579.2 | 1.98× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 485.8 | 245.7 | 1.98× faster |
| logical and | 1,024 elements | 1,011.5 | 511.5 | 1.98× faster |
| hypot | 3 elements | 251.1 | 126.8 | 1.98× faster |
| integer operator.subtract | 1,024 elements, int64 | 493.0 | 248.5 | 1.98× faster |
| operator.right shift | 3 elements | 258.5 | 130.2 | 1.99× faster |
| logical and | 3 elements | 258.0 | 129.8 | 1.99× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 799.9 | 400.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,400.0 | 2,700.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,600.0 | 4,800.0 | 2.00× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 5,000.0 | 2.00× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,900.0 | 4,950.0 | 2.00× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,600.0 | 5,300.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 4,150.0 | 2.00× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 350.0 | 2.00× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,220.0 | 610.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 250.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 250.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,560.0 | 1,780.0 | 2.00× faster |
| Output reuse: copysign | 512 × 3, float64 | 960.0 | 480.0 | 2.00× faster |
| squeeze | 1 × 16 × 64 | 240.0 | 120.0 | 2.00× faster |
| integer operator.multiply | 3 elements, int64 | 261.1 | 130.0 | 2.01× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,650.0 | 5,300.0 | 2.01× faster |
| concatenate | 3 elements | 407.0 | 202.5 | 2.01× faster |
| full like | 1,024 elements | 809.5 | 402.5 | 2.01× faster |
| integer power | 1,024 elements, int64 | 1,308.5 | 649.5 | 2.01× faster |
| operator.floordiv | 3 elements | 262.4 | 130.2 | 2.02× faster |
| integer pow | 1,024 elements, int64 | 1,309.4 | 649.7 | 2.02× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,050.0 | 3,000.0 | 2.02× faster |
| integer multiply | 1,024 elements, int64 | 776.2 | 384.6 | 2.02× faster |
| integer operator.subtract | 3 elements, int64 | 261.1 | 129.3 | 2.02× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,300.0 | 5,100.0 | 2.02× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,300.0 | 5,100.0 | 2.02× faster |
| around.decimals | 3 elements | 1,464.5 | 725.0 | 2.02× faster |
| integer operator.bitwise and | 3 elements, int64 | 263.0 | 129.5 | 2.03× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 3,200.0 | 2.03× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,050.0 | 1,500.0 | 2.03× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,800.0 | 4,800.0 | 2.04× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,450.0 | 1,200.0 | 2.04× faster |
| left shift | 1,024 elements | 500.7 | 245.0 | 2.04× faster |
| Array method: min | 1,024 elements | 489.8 | 239.4 | 2.05× faster |
| Output reuse: fmax | 512 × 3, float64 | 800.0 | 390.0 | 2.05× faster |
| Array method: max | 1,024 elements | 487.1 | 237.4 | 2.05× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,500.0 | 5,600.0 | 2.05× faster |
| Output reuse: vecdot | 8 × 3, float64 | 575.0 | 280.0 | 2.05× faster |
| copy | 1,024 elements | 496.0 | 241.5 | 2.05× faster |
| Output reuse: log10 | 8 × 3, float64 | 360.0 | 175.0 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,700.0 | 2.06× faster |
| atleast 2d | 3 elements | 398.5 | 193.0 | 2.06× faster |
| repeat | 1,024 elements | 1,702.0 | 822.5 | 2.07× faster |
| integer operator.power | 1,024 elements, int64 | 1,314.3 | 635.1 | 2.07× faster |
| less equal | 1,024 elements | 581.0 | 280.6 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,940.0 | 935.0 | 2.07× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| Output reuse: fmin | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| integer operator.bitwise or | 3 elements, int64 | 261.9 | 125.9 | 2.08× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,190.0 | 3,935.0 | 2.08× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,770.0 | 6,130.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,250.0 | 5,400.0 | 2.08× faster |
| Output reuse: floor | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: ceil | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,375.0 | 1,620.0 | 2.08× faster |
| result type | 3 elements | 143.3 | 68.7 | 2.09× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,490.0 | 2,630.0 | 2.09× faster |
| operator.xor | 3 elements | 261.6 | 125.2 | 2.09× faster |
| result type | 1,024 elements | 143.4 | 68.6 | 2.09× faster |
| Arguments: astype dtype | 8 × 3, float64 | 230.0 | 110.0 | 2.09× faster |
| atleast 2d | 1,024 elements | 401.5 | 192.0 | 2.09× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 240.3 | 114.8 | 2.09× faster |
| greater equal | 1,024 elements | 587.1 | 280.4 | 2.09× faster |
| less | 1,024 elements | 584.8 | 279.2 | 2.09× faster |
| linspace: dtype=float64 | 512 samples | 3,290.0 | 1,570.0 | 2.10× faster |
| shape | 1,024 elements | 164.5 | 78.5 | 2.10× faster |
| integer operator.remainder | 3 elements, int64 | 264.2 | 126.0 | 2.10× faster |
| operator.right shift | 1,024 elements | 532.9 | 254.0 | 2.10× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,150.0 | 1,500.0 | 2.10× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,400.0 | 4,000.0 | 2.10× faster |
| equal | 1,024 elements | 587.4 | 279.4 | 2.10× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| Output reuse: sign | 512 × 3, float64 | 990.0 | 470.0 | 2.11× faster |
| greater | 1,024 elements | 588.9 | 279.1 | 2.11× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 540.0 | 2.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 550.0 | 260.0 | 2.12× faster |
| Output reuse: power | 8 × 3, float64 | 550.0 | 260.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| copy | 3 elements | 325.5 | 153.5 | 2.12× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,495.0 | 5,885.0 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 800.0 | 2.12× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,800.0 | 3,200.0 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 850.0 | 400.0 | 2.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 850.0 | 400.0 | 2.12× faster |
| shape | 3 elements | 166.0 | 78.0 | 2.13× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 980.0 | 460.0 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 750.0 | 2.13× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 630.0 | 295.0 | 2.14× faster |
| sin | 3 elements | 235.8 | 110.4 | 2.14× faster |
| arccos | 3 elements | 237.0 | 110.9 | 2.14× faster |
| minimum | 3 elements | 253.5 | 118.6 | 2.14× faster |
| maximum | 3 elements | 252.9 | 118.1 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 1,400.0 | 2.14× faster |
| Output reuse: cos | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| cos | 3 elements | 230.1 | 107.3 | 2.14× faster |
| integer operator.power | 3 elements, int64 | 263.3 | 122.7 | 2.15× faster |
| tan | 1,024 elements | 3,704.9 | 1,720.2 | 2.15× faster |
| integer operator.multiply | 1,024 elements, int64 | 790.0 | 366.3 | 2.16× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,250.0 | 2.16× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,250.0 | 2.16× faster |
| Output reuse: exp | 512 × 3, float64 | 3,220.0 | 1,490.0 | 2.16× faster |
| tan | 3 elements | 234.8 | 108.5 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 650.0 | 300.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 650.0 | 300.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 650.0 | 300.0 | 2.17× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 300.0 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| Output reuse: abs | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| Output reuse: negative | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| Output reuse: sign | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| ones like | 1,024 elements | 965.0 | 445.0 | 2.17× faster |
| Output reuse: positive | 8 × 3, float64 | 250.0 | 115.0 | 2.17× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 115.0 | 2.17× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 115.0 | 2.17× faster |
| operator.left shift | 1,024 elements | 512.0 | 235.3 | 2.18× faster |
| exp | 1,024 elements | 2,293.5 | 1,053.5 | 2.18× faster |
| integer operator.greater equal | 3 elements, int64 | 266.9 | 122.5 | 2.18× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,100.0 | 2.18× faster |
| integer operator.less | 3 elements, int64 | 266.4 | 121.9 | 2.19× faster |
| logical not | 3 elements | 231.9 | 106.1 | 2.19× faster |
| integer operator.less equal | 3 elements, int64 | 265.3 | 121.3 | 2.19× faster |
| integer operator.equal | 3 elements, int64 | 265.1 | 121.2 | 2.19× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,600.0 | 2.19× faster |
| expm1 | 1,024 elements | 3,000.0 | 1,367.5 | 2.19× faster |
| bitwise not | 3 elements | 227.4 | 103.5 | 2.20× faster |
| integer operator.not equal | 3 elements, int64 | 265.7 | 120.9 | 2.20× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 5,500.0 | 2.20× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 150.0 | 2.20× faster |
| integer operator.greater | 3 elements, int64 | 268.6 | 121.9 | 2.20× faster |
| bitwise invert | 3 elements | 229.3 | 104.0 | 2.20× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,450.0 | 2.21× faster |
| integer add | 1,024 elements, int64 | 474.6 | 214.8 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| Output reuse: add | 512 × 3, float64 | 620.0 | 280.0 | 2.21× faster |
| Output reuse: subtract | 512 × 3, float64 | 620.0 | 280.0 | 2.21× faster |
| Output reuse: multiply | 512 × 3, float64 | 620.0 | 280.0 | 2.21× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,199.9 | 3,700.0 | 2.22× faster |
| invert | 3 elements | 230.0 | 103.5 | 2.22× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,000.0 | 450.0 | 2.22× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,360.0 | 1,960.0 | 2.22× faster |
| positive | 3 elements | 230.5 | 103.6 | 2.22× faster |
| ceil | 1,024 elements | 409.8 | 183.7 | 2.23× faster |
| integer negative | 1,024 elements, int64 | 416.1 | 186.4 | 2.23× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,700.0 | 2.24× faster |
| Output reuse: add | 8 × 3, float64 | 380.0 | 170.0 | 2.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,250.0 | 2.24× faster |
| integer negative | 3 elements, int64 | 232.2 | 103.5 | 2.24× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,010.0 | 450.0 | 2.24× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,010.0 | 450.0 | 2.24× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,990.0 | 1,330.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 899.9 | 400.0 | 2.25× faster |
| integer positive | 3 elements, int64 | 232.4 | 103.3 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 450.0 | 200.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 450.0 | 200.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,250.0 | 999.9 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 799.9 | 2.25× faster |
| arctan | 1,024 elements | 3,581.5 | 1,586.0 | 2.26× faster |
| integer abs | 1,024 elements, int64 | 425.7 | 188.5 | 2.26× faster |
| sign | 3 elements | 235.4 | 104.2 | 2.26× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,180.0 | 2,290.0 | 2.26× faster |
| integer absolute | 1,024 elements, int64 | 427.0 | 188.5 | 2.27× faster |
| integer positive | 1,024 elements, int64 | 423.2 | 186.8 | 2.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 750.0 | 2.27× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 150.0 | 2.27× faster |
| Arguments: interp period | 512 elements | 10,665.0 | 4,700.0 | 2.27× faster |
| invert | 1,024 elements | 420.3 | 185.0 | 2.27× faster |
| count nonzero | 3 elements | 217.0 | 95.5 | 2.27× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,100.0 | 2.27× faster |
| integer absolute | 3 elements, int64 | 232.5 | 102.3 | 2.27× faster |
| integer abs | 3 elements, int64 | 232.5 | 101.8 | 2.28× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,005.0 | 440.0 | 2.28× faster |
| Output reuse: cos | 512 × 3, float64 | 4,180.0 | 1,830.0 | 2.28× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 350.0 | 2.29× faster |
| Output reuse: sin | 8 × 3, float64 | 320.0 | 140.0 | 2.29× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,250.0 | 5,350.0 | 2.29× faster |
| transpose | 1 × 3 | 279.5 | 122.0 | 2.29× faster |
| reshape | 1,024 elements | 444.5 | 194.0 | 2.29× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,700.0 | 6,850.0 | 2.29× faster |
| bitwise invert | 1,024 elements | 424.8 | 185.2 | 2.29× faster |
| Output reuse: subtract | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| bitwise not | 1,024 elements | 424.6 | 184.9 | 2.30× faster |
| floor | 1,024 elements | 419.7 | 182.7 | 2.30× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,400.0 | 6,700.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,650.0 | 6,800.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,300.0 | 2.31× faster |
| cos | 1,024 elements | 2,842.3 | 1,231.3 | 2.31× faster |
| linspace: retstep=True | 512 samples | 3,050.0 | 1,320.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,850.0 | 800.0 | 2.31× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,800.0 | 2.31× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 370.0 | 160.0 | 2.31× faster |
| bool | scalar 3 | 179.5 | 77.5 | 2.32× faster |
| Output reuse: signbit | 8 × 3, float64 | 255.0 | 110.0 | 2.32× faster |
| arange | 1,024 elements | 447.0 | 192.7 | 2.32× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,250.0 | 2.32× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,500.0 | 2,800.0 | 2.32× faster |
| integer minimum | 3 elements, int64 | 252.3 | 108.4 | 2.33× faster |
| transpose | 16 × 64 | 284.5 | 122.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,400.0 | 6,600.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,200.0 | 2.33× faster |
| in-place power | 1,024 elements | 700.0 | 300.0 | 2.33× faster |
| indices | 32 × 32 | 2,343.5 | 1,003.0 | 2.34× faster |
| integer maximum | 3 elements, int64 | 252.6 | 108.0 | 2.34× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 303.0 | 129.5 | 2.34× faster |
| integer operator.negative | 1,024 elements, int64 | 419.6 | 179.3 | 2.34× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,700.0 | 6,700.0 | 2.34× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,700.0 | 6,700.0 | 2.34× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,050.0 | 1,300.0 | 2.35× faster |
| bool | scalar 1,024 | 181.0 | 77.0 | 2.35× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| Arguments: tobytes order | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| Output reuse: isnan | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| Output reuse: isinf | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| Output reuse: isfinite | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| Array method: all | 1,024 elements | 1,131.5 | 478.3 | 2.37× faster |
| prod | 1,024 elements | 2,133.0 | 901.0 | 2.37× faster |
| negative | 3 elements | 233.1 | 98.3 | 2.37× faster |
| unravel index | 3 elements | 512.5 | 216.0 | 2.37× faster |
| sqrt | 3 elements | 227.2 | 95.7 | 2.37× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,400.0 | 4,800.0 | 2.38× faster |
| Arguments: index range | 512 × 3, float64 | 17,155.0 | 7,210.0 | 2.38× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,525.0 | 5,260.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,600.0 | 6,550.0 | 2.38× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,500.0 | 2,300.0 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,500.0 | 2,300.0 | 2.39× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,350.0 | 1,400.0 | 2.39× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,850.0 | 6,600.0 | 2.40× faster |
| abs | 3 elements | 234.4 | 97.6 | 2.40× faster |
| integer operator.positive | 1,024 elements, int64 | 431.1 | 179.4 | 2.40× faster |
| absolute | 3 elements | 235.4 | 97.8 | 2.41× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| where | 1,024 elements | 1,098.3 | 454.3 | 2.42× faster |
| Output reuse: sum | 512 × 3, float64 | 4,040.0 | 1,670.0 | 2.42× faster |
| integer operator.add | 1,024 elements, int64 | 492.4 | 203.4 | 2.42× faster |
| 3D vector absolute value | pre-existing rows | 235.6 | 97.3 | 2.42× faster |
| Output reuse: round | 8 × 3, float64 | 630.0 | 260.0 | 2.42× faster |
| integer operator.absolute | 1,024 elements, int64 | 439.1 | 181.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 850.0 | 350.0 | 2.43× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,230.0 | 1,330.0 | 2.43× faster |
| Output reuse: fabs | 8 × 3, float64 | 280.0 | 115.0 | 2.43× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: multiply | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: divide | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: remainder | 8 × 3, float64 | 610.0 | 250.0 | 2.44× faster |
| arcsin | 1,024 elements | 4,220.5 | 1,729.0 | 2.44× faster |
| linspace: dtype=bool | 512 samples | 3,740.0 | 1,530.0 | 2.44× faster |
| Output reuse: right shift | 512 × 3, int64 | 660.0 | 270.0 | 2.44× faster |
| 2D vector absolute value | pre-existing rows | 236.3 | 96.3 | 2.45× faster |
| isclose | 1,024 elements | 10,610.5 | 4,317.5 | 2.46× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,400.0 | 2,600.0 | 2.46× faster |
| arange | 3 elements | 260.7 | 105.9 | 2.46× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,160.0 | 2,500.0 | 2.46× faster |
| reshape | 3 elements | 442.5 | 179.5 | 2.47× faster |
| Array method: max | 3 elements | 370.3 | 150.2 | 2.47× faster |
| ceil | 3 elements | 229.6 | 93.1 | 2.47× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,850.0 | 750.0 | 2.47× faster |
| nonzero | 3 elements | 395.0 | 160.0 | 2.47× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,300.0 | 930.0 | 2.47× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,300.0 | 3,750.0 | 2.48× faster |
| Array method: min | 3 elements | 376.6 | 151.5 | 2.49× faster |
| normalize | 1,024 elements | 1,897.2 | 761.3 | 2.49× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 999.9 | 400.0 | 2.50× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 2,200.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 2,200.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,750.0 | 1,100.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| in-place right shift | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Output reuse: fmax | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Output reuse: fmin | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,290.0 | 2,915.0 | 2.50× faster |
| floor | 3 elements | 230.6 | 91.8 | 2.51× faster |
| fliplr | 3 elements | 261.5 | 104.0 | 2.51× faster |
| take | 1,024 elements | 2,450.0 | 972.0 | 2.52× faster |
| integer operator.invert | 1,024 elements, int64 | 437.9 | 173.4 | 2.53× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 3,600.0 | 2.53× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 750.0 | 2.53× faster |
| integer operator.positive | 3 elements, int64 | 241.7 | 95.3 | 2.54× faster |
| mod | 1,024 elements | 7,503.0 | 2,953.2 | 2.54× faster |
| frombuffer.offset | 3 elements | 334.5 | 131.5 | 2.54× faster |
| remainder | 1,024 elements | 7,502.2 | 2,948.3 | 2.54× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,795.0 | 4,630.0 | 2.55× faster |
| integer operator.invert | 3 elements, int64 | 243.1 | 95.2 | 2.55× faster |
| 2D vector unary plus | pre-existing rows | 242.1 | 94.8 | 2.55× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| logical or | 1,024 elements | 1,006.3 | 393.7 | 2.56× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,500.0 | 2.56× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,250.0 | 2.56× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,250.0 | 2.56× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,250.0 | 2.56× faster |
| 3D vector unary plus | pre-existing rows | 243.5 | 95.1 | 2.56× faster |
| linspace: dtype=int64 | 512 samples | 4,075.0 | 1,590.0 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,300.0 | 4,400.0 | 2.57× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 14,900.0 | 5,800.0 | 2.57× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,900.0 | 3,850.0 | 2.57× faster |
| int64 | scalar 1,024 | 198.0 | 77.0 | 2.57× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,300.0 | 4,000.0 | 2.58× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,300.0 | 4,000.0 | 2.58× faster |
| Output reuse: left shift | 512 × 3, int64 | 670.0 | 260.0 | 2.58× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 5,700.0 | 2.58× faster |
| arccos | 1,024 elements | 4,568.1 | 1,769.0 | 2.58× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| integer operator.negative | 3 elements, int64 | 247.1 | 95.6 | 2.58× faster |
| logical xor | 1,024 elements | 916.9 | 354.2 | 2.59× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,650.0 | 4,500.0 | 2.59× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,650.0 | 4,500.0 | 2.59× faster |
| Array method: prod | 3 elements | 435.0 | 168.0 | 2.59× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,400.0 | 4,400.0 | 2.59× faster |
| fliplr | 1,024 elements | 269.5 | 104.0 | 2.59× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,600.0 | 1,000.0 | 2.60× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,590.0 | 995.0 | 2.60× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,900.0 | 3,800.0 | 2.61× faster |
| concatenate | 1,024 elements | 1,026.5 | 394.0 | 2.61× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,085.0 | 1,180.0 | 2.61× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 650.0 | 2.62× faster |
| column stack | 1,024 elements | 2,402.5 | 918.0 | 2.62× faster |
| sum method: out | 8 × 4 × 3, float64 | 970.0 | 370.0 | 2.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| Output reuse: sin | 512 × 3, float64 | 4,530.0 | 1,720.0 | 2.63× faster |
| integer operator.absolute | 3 elements, int64 | 245.6 | 93.1 | 2.64× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,200.0 | 2.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,400.0 | 2.64× faster |
| divmod | 3 elements | 572.4 | 216.0 | 2.65× faster |
| frombuffer.offset | 1,024 elements | 348.5 | 131.5 | 2.65× faster |
| Arguments: reshape copy | 512 × 3, float64 | 985.0 | 370.0 | 2.66× faster |
| Array method: any | 3 elements | 724.5 | 272.0 | 2.66× faster |
| 3D vector negation | pre-existing rows | 244.8 | 91.9 | 2.66× faster |
| variable-count repeat | 8 elements, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 300.0 | 2.67× faster |
| intp | scalar 1,024 | 200.5 | 75.0 | 2.67× faster |
| squeeze | 1 × 3 | 249.0 | 93.0 | 2.68× faster |
| integer divide | 1,024 elements, int64 | 1,692.0 | 631.1 | 2.68× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,900.0 | 2,200.0 | 2.68× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,000.0 | 4,100.0 | 2.68× faster |
| integer true divide | 1,024 elements, int64 | 1,694.0 | 630.7 | 2.69× faster |
| sinh | 1,024 elements | 4,925.0 | 1,830.5 | 2.69× faster |
| Arguments: tobytes order | 512 × 3, float64 | 970.0 | 360.0 | 2.69× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,150.0 | 2,650.0 | 2.70× faster |
| int64 | scalar 3 | 206.5 | 76.5 | 2.70× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 505.8 | 187.2 | 2.70× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 1,850.0 | 2.70× faster |
| 2D vector addition | indexed row, tuple as right operand | 513.2 | 189.7 | 2.71× faster |
| 2D vector negation | pre-existing rows | 246.0 | 90.9 | 2.71× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,400.0 | 2.71× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 508.7 | 187.8 | 2.71× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 505.0 | 186.4 | 2.71× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,100.0 | 2,250.0 | 2.71× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 509.3 | 187.8 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,800.0 | 5,800.0 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,700.0 | 5,750.0 | 2.73× faster |
| 2D vector addition | indexed row, tuple as left operand | 507.0 | 185.4 | 2.73× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,700.0 | 2,450.0 | 2.73× faster |
| array equiv | 3 elements | 1,051.5 | 384.5 | 2.73× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,600.0 | 2,400.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,950.0 | 5,800.0 | 2.75× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 800.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,700.0 | 5,700.0 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,700.0 | 5,700.0 | 2.75× faster |
| integer mod | 1,024 elements, int64 | 1,405.1 | 509.7 | 2.76× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 5,150.0 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,000.0 | 5,800.0 | 2.76× faster |
| Array method: sum | 1,024 elements | 571.8 | 206.9 | 2.76× faster |
| integer remainder | 1,024 elements, int64 | 1,407.3 | 509.2 | 2.76× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,700.0 | 2.76× faster |
| intp | scalar 3 | 207.5 | 75.0 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 16,050.0 | 5,800.0 | 2.77× faster |
| matmul | 1,024 elements | 908.4 | 327.7 | 2.77× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,100.0 | 2,200.0 | 2.77× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 2,200.0 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 16,100.0 | 5,800.0 | 2.78× faster |
| Arguments: index range | 8 × 3, float64 | 1,250.0 | 450.0 | 2.78× faster |
| 3D vector addition | indexed row, tuple as right operand | 532.4 | 191.6 | 2.78× faster |
| diag | 32 elements | 982.5 | 353.5 | 2.78× faster |
| unravel index | 1,024 elements | 1,941.5 | 697.5 | 2.78× faster |
| linspace: endpoint=False | 512 samples | 2,840.0 | 1,020.0 | 2.78× faster |
| Output reuse: copysign | 8 × 3, float64 | 390.0 | 140.0 | 2.79× faster |
| where(condition): 2d | 512 × 2 | 4,235.0 | 1,520.0 | 2.79× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,340.0 | 4,070.0 | 2.79× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,707.6 | 612.0 | 2.79× faster |
| allclose | 1,024 elements | 11,788.5 | 4,224.0 | 2.79× faster |
| sign | 1,024 elements | 947.3 | 339.3 | 2.79× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 528.2 | 189.1 | 2.79× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 250.0 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 250.0 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 250.0 | 2.80× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 5,000.0 | 2.80× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 3,250.0 | 2.80× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 528.9 | 188.4 | 2.81× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,270.0 | 4,725.0 | 2.81× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 508.8 | 181.0 | 2.81× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 535.2 | 190.1 | 2.82× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,800.0 | 2.82× faster |
| array equal | 3 elements | 895.5 | 318.0 | 2.82× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,200.0 | 2,200.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,700.0 | 2.82× faster |
| 3D vector addition | indexed row, tuple as left operand | 529.4 | 187.1 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,800.0 | 2,400.0 | 2.83× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 850.0 | 300.0 | 2.83× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 850.0 | 300.0 | 2.83× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 850.0 | 300.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 850.0 | 300.0 | 2.83× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,250.0 | 2,200.0 | 2.84× faster |
| array equiv | 1,024 elements | 1,486.0 | 523.0 | 2.84× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 538.9 | 189.4 | 2.85× faster |
| Output reuse: var | 512 × 3, float64 | 13,190.0 | 4,620.0 | 2.85× faster |
| array equal | 1,024 elements | 1,297.0 | 454.0 | 2.86× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 350.0 | 2.86× faster |
| Output reuse: maximum | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Output reuse: minimum | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 699.9 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,150.0 | 2,150.0 | 2.86× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,325.0 | 3,953.5 | 2.86× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 512.3 | 178.8 | 2.87× faster |
| log | 1,024 elements | 3,137.0 | 1,094.5 | 2.87× faster |
| eye | 2 × 2 | 705.0 | 245.5 | 2.87× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,200.0 | 2.88× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 920.0 | 320.0 | 2.88× faster |
| log2 | 1,024 elements | 3,109.5 | 1,078.5 | 2.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,600.0 | 900.0 | 2.89× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,419.8 | 491.4 | 2.89× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,370.0 | 820.0 | 2.89× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,070.0 | 370.0 | 2.89× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,950.0 | 2,400.0 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 2,100.0 | 2.90× faster |
| Output reuse: clip | 8 × 3, float64 | 1,250.0 | 430.0 | 2.91× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 533.8 | 183.1 | 2.92× faster |
| linalg.norm | 1,024 elements | 1,201.3 | 411.8 | 2.92× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,050.0 | 2.92× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 3,700.0 | 2.92× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 770.0 | 2.92× faster |
| eye | 32 × 32 | 1,024.0 | 350.0 | 2.93× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 790.0 | 270.0 | 2.93× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,610.0 | 550.0 | 2.93× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,480.0 | 1,530.0 | 2.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,100.0 | 1,400.0 | 2.93× faster |
| Array method: astype | 1,024 elements | 631.3 | 214.9 | 2.94× faster |
| log1p | 1,024 elements | 4,851.5 | 1,647.0 | 2.95× faster |
| squared distance | 1,024 elements | 1,346.4 | 457.0 | 2.95× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 560.0 | 190.0 | 2.95× faster |
| sort | 3 elements, non-monotonic | 589.5 | 200.0 | 2.95× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 529.1 | 179.5 | 2.95× faster |
| Output reuse: cumprod | 512 × 3, float64 | 3,950.0 | 1,340.0 | 2.95× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,330.0 | 790.0 | 2.95× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,800.0 | 610.0 | 2.95× faster |
| Output reuse: log | 512 × 3, float64 | 4,520.0 | 1,530.0 | 2.95× faster |
| column stack | 3 elements | 1,273.5 | 431.0 | 2.95× faster |
| diag | 3 elements | 756.5 | 255.5 | 2.96× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,295.0 | 4,490.0 | 2.96× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,000.0 | 2.97× faster |
| matmul | 3 elements | 470.8 | 158.4 | 2.97× faster |
| Arguments: var correction | 512 × 3, float64 | 13,320.0 | 4,480.0 | 2.97× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,650.0 | 1,900.0 | 2.97× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,260.0 | 760.0 | 2.97× faster |
| 2D vector subtraction | existing row, tuple as left operand | 415.5 | 139.7 | 2.97× faster |
| clip | 1,024 elements | 1,930.2 | 648.8 | 2.98× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,300.0 | 4,470.0 | 2.98× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,550.0 | 2,200.0 | 2.98× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 271.0 | 91.0 | 2.98× faster |
| Arguments: reshape copy | 8 × 3, float64 | 700.0 | 235.0 | 2.98× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,070.0 | 2,370.0 | 2.98× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,820.0 | 610.0 | 2.98× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 412.3 | 138.1 | 2.99× faster |
| 2D vector addition | existing row, tuple as right operand | 416.3 | 139.4 | 2.99× faster |
| random.rand | 1,024 elements | 3,793.0 | 1,266.5 | 2.99× faster |
| variable-count repeat | 8 elements, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 500.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 500.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| in-place power | 3 elements | 300.0 | 100.0 | 3.00× faster |
| random.rand | 3 elements | 396.0 | 132.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,600.1 | 2,200.0 | 3.00× faster |
| outer | 1,024 elements | 7,402.0 | 2,457.0 | 3.01× faster |
| arctan2 | 1,024 elements | 8,661.6 | 2,864.1 | 3.02× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,750.0 | 1,900.0 | 3.03× faster |
| 2D vector subtraction | existing row, tuple as right operand | 420.2 | 138.7 | 3.03× faster |
| Arguments: index tuple | 8 × 3, float64 | 940.0 | 310.0 | 3.03× faster |
| isneginf | 1,024 elements | 1,266.0 | 417.5 | 3.03× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,100.0 | 1,350.0 | 3.04× faster |
| Output reuse: greater equal | 8 × 3, float64 | 395.0 | 130.0 | 3.04× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,520.0 | 500.0 | 3.04× faster |
| trace | 32 × 32 | 708.5 | 233.0 | 3.04× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,700.0 | 2,200.0 | 3.05× faster |
| Arguments: searchsorted right | 8 elements | 640.0 | 210.0 | 3.05× faster |
| Output reuse: std | 512 × 3, float64 | 13,720.0 | 4,490.0 | 3.06× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 430.0 | 140.0 | 3.07× faster |
| Output reuse: equal | 8 × 3, float64 | 400.0 | 130.0 | 3.08× faster |
| Output reuse: less equal | 8 × 3, float64 | 400.0 | 130.0 | 3.08× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,550.0 | 1,150.0 | 3.09× faster |
| Arguments: index tuple | 512 × 3, float64 | 960.0 | 310.0 | 3.10× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,240.0 | 400.0 | 3.10× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D vector addition | existing row, tuple as left operand | 421.6 | 135.7 | 3.11× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 418.0 | 134.5 | 3.11× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| Arguments: take clip | 8 × 3, float64 | 700.0 | 225.0 | 3.11× faster |
| Output reuse: greater | 8 × 3, float64 | 405.0 | 130.0 | 3.12× faster |
| 3D vector addition | existing row, tuple as right operand | 441.8 | 141.1 | 3.13× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 427.3 | 136.4 | 3.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 1,500.0 | 3.13× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,350.0 | 750.0 | 3.13× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 350.0 | 3.14× faster |
| 3D vector subtraction | existing row, tuple as left operand | 443.8 | 141.0 | 3.15× faster |
| Output reuse: not equal | 8 × 3, float64 | 410.0 | 130.0 | 3.15× faster |
| Output reuse: less | 8 × 3, float64 | 410.0 | 130.0 | 3.15× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,670.0 | 1,480.0 | 3.16× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 434.6 | 137.7 | 3.16× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,000.0 | 1,900.0 | 3.16× faster |
| Output reuse: positive | 512 × 3, float64 | 790.0 | 250.0 | 3.16× faster |
| vstack | 3 elements | 1,358.5 | 429.5 | 3.16× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,850.0 | 900.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 950.0 | 300.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 950.0 | 300.0 | 3.17× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 431.8 | 136.3 | 3.17× faster |
| 3D vector subtraction | existing row, tuple as right operand | 444.9 | 140.1 | 3.18× faster |
| 3D vector addition | existing row, tuple as left operand | 436.1 | 137.3 | 3.18× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,820.0 | 4,330.0 | 3.19× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,800.0 | 4,320.0 | 3.19× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,550.0 | 485.0 | 3.20× faster |
| Output reuse: argmax | 8 × 3, float64 | 640.0 | 200.0 | 3.20× faster |
| Arguments: fromiter count | 512 Python integers | 7,010.0 | 2,190.0 | 3.20× faster |
| trace | 1 × 3 | 689.5 | 215.0 | 3.21× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 445.4 | 138.7 | 3.21× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,250.0 | 700.0 | 3.21× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 415.4 | 129.2 | 3.22× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,255.0 | 390.0 | 3.22× faster |
| determinant | 32 × 32 | 6,344.9 | 1,969.6 | 3.22× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| Arguments: std correction | 512 × 3, float64 | 13,920.0 | 4,320.0 | 3.22× faster |
| random.uniform | 1,024 elements | 4,564.5 | 1,416.0 | 3.22× faster |
| diff | 3 elements | 1,282.0 | 397.0 | 3.23× faster |
| operator.matmul | 1,024 elements | 939.5 | 290.5 | 3.23× faster |
| linalg.det | 32 × 32 | 6,403.2 | 1,977.2 | 3.24× faster |
| vstack | 1,024 elements | 2,071.5 | 639.5 | 3.24× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,720.0 | 530.0 | 3.25× faster |
| diff | 1,024 elements | 1,543.0 | 475.0 | 3.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,300.0 | 400.0 | 3.25× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 200.0 | 3.25× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,420.0 | 1,360.0 | 3.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,300.0 | 399.9 | 3.25× faster |
| integer true divide | 3 elements, int64 | 522.1 | 160.4 | 3.25× faster |
| count nonzero | 1,024 elements | 578.0 | 177.0 | 3.27× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 431.2 | 131.2 | 3.29× faster |
| integer divide | 3 elements, int64 | 531.7 | 161.3 | 3.30× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,000.0 | 3.30× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,885.0 | 570.0 | 3.31× faster |
| fromiter | 1,024 elements | 13,680.5 | 4,126.0 | 3.32× faster |
| Output reuse: argmin | 8 × 3, float64 | 630.0 | 190.0 | 3.32× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,250.0 | 6,100.0 | 3.32× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 450.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,050.0 | 3.33× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 6,000.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| in-place left shift | 3 elements | 500.0 | 150.0 | 3.33× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,740.0 | 520.0 | 3.35× faster |
| Arguments: take wrap | 8 × 3, float64 | 720.0 | 215.0 | 3.35× faster |
| integer operator.matmul | 3 elements, int64 | 460.8 | 137.1 | 3.36× faster |
| Arguments: unique equal nan | 512 elements | 7,680.0 | 2,280.0 | 3.37× faster |
| cumprod | 1,024 elements | 4,299.7 | 1,272.6 | 3.38× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 432.1 | 127.8 | 3.38× faster |
| Output reuse: right shift | 8 × 3, int64 | 440.0 | 130.0 | 3.38× faster |
| take | 3 elements | 621.5 | 183.5 | 3.39× faster |
| dot | 1,024 elements | 813.4 | 240.1 | 3.39× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 1,000.0 | 3.40× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,100.0 | 3,850.0 | 3.40× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,100.0 | 3,850.0 | 3.40× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,550.0 | 3,100.0 | 3.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| positive | 1,024 elements | 639.6 | 186.9 | 3.42× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 700.0 | 3.43× faster |
| rollaxis | 1 × 3 | 507.5 | 148.0 | 3.43× faster |
| Array protocol: iter | 3 int64 elements | 387.9 | 113.1 | 3.43× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,750.0 | 800.0 | 3.44× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| Output reuse: mean | 512 × 3, float64 | 5,240.0 | 1,520.0 | 3.45× faster |
| inner | 1,024 elements | 949.5 | 275.0 | 3.45× faster |
| stack | 1,024 elements | 1,826.4 | 528.5 | 3.46× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 485.0 | 3.46× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 950.0 | 3.47× faster |
| rollaxis | 16 × 64 | 514.0 | 147.5 | 3.48× faster |
| broadcast arrays | 3 elements | 828.0 | 237.5 | 3.49× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,600.0 | 1,600.0 | 3.50× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise and | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise xor | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place left shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place right shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,950.0 | 1,125.0 | 3.51× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,250.0 | 1,210.0 | 3.51× faster |
| sin | 1,024 elements | 4,100.4 | 1,165.1 | 3.52× faster |
| Arguments: astype dtype | 512 × 3, float64 | 880.0 | 250.0 | 3.52× faster |
| Output reuse: left shift | 8 × 3, int64 | 440.0 | 125.0 | 3.52× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,600.0 | 3,000.0 | 3.53× faster |
| identity | 32 × 32 | 1,339.5 | 379.0 | 3.53× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 2,600.0 | 3.54× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 2,600.0 | 3.54× faster |
| Output reuse: hypot | 8 × 3, float64 | 460.0 | 130.0 | 3.54× faster |
| broadcast arrays | 1,024 elements | 840.5 | 237.5 | 3.54× faster |
| moveaxis | 1 × 3 | 1,695.5 | 478.5 | 3.54× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| moveaxis | 16 × 64 | 1,697.0 | 477.0 | 3.56× faster |
| Array protocol: iter | 1,024 int64 elements | 19,222.5 | 5,400.8 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,850.0 | 800.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,850.0 | 800.0 | 3.56× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,700.0 | 1,600.0 | 3.56× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,060.0 | 1,980.0 | 3.57× faster |
| ravel multi index | 3 elements | 642.0 | 180.0 | 3.57× faster |
| all | 1,024 elements | 1,558.9 | 437.0 | 3.57× faster |
| vecdot | 3 elements | 441.0 | 123.5 | 3.57× faster |
| Output reuse: prod | 512 × 3, float64 | 3,840.0 | 1,070.0 | 3.59× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,623.0 | 5,456.2 | 3.60× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| distance | 1,024 elements | 1,797.4 | 496.1 | 3.62× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,450.0 | 400.0 | 3.62× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,450.0 | 400.0 | 3.62× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 580.0 | 160.0 | 3.62× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 1,350.0 | 3.63× faster |
| Arguments: full like shape | 8 × 3, float64 | 800.0 | 220.0 | 3.64× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 850.0 | 3.65× faster |
| flatnonzero | 3 elements | 776.0 | 212.5 | 3.65× faster |
| cross | 1,024 × 3 | 16,393.0 | 4,483.3 | 3.66× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| arcsinh | 1,024 elements | 6,716.0 | 1,831.5 | 3.67× faster |
| where | 3 elements | 485.1 | 131.9 | 3.68× faster |
| meshgrid | two 32-element vectors | 6,959.5 | 1,892.0 | 3.68× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 850.0 | 230.0 | 3.70× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,810.0 | 2,650.0 | 3.70× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,555.0 | 420.0 | 3.70× faster |
| squared length | 1,024 elements | 852.9 | 230.3 | 3.70× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 350.0 | 3.71× faster |
| full like | 3 elements | 620.5 | 166.5 | 3.73× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 750.0 | 3.73× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,120.0 | 300.0 | 3.73× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 860.0 | 230.0 | 3.74× faster |
| identity | 2 × 2 | 1,027.5 | 274.5 | 3.74× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 750.0 | 200.0 | 3.75× faster |
| ix  | 1,024 elements | 1,478.7 | 393.2 | 3.76× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 899.9 | 3.78× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,535.0 | 1,460.0 | 3.79× faster |
| integer operator.true divide | 3 elements, int64 | 544.8 | 143.4 | 3.80× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 2,550.0 | 3.80× faster |
| full | 3 elements | 477.5 | 125.5 | 3.80× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 800.0 | 210.0 | 3.81× faster |
| Output reuse: stack | 8 × 3, float64 | 1,600.0 | 420.0 | 3.81× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,375.0 | 1,670.0 | 3.82× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,100.0 | 3.82× faster |
| Arguments: take clip | 512 × 3, float64 | 3,710.0 | 970.0 | 3.82× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,300.0 | 600.0 | 3.83× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,680.0 | 1,220.0 | 3.84× faster |
| argmax | 1,024 elements | 1,208.5 | 315.0 | 3.84× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,310.0 | 340.0 | 3.85× faster |
| rad2deg | 1,024 elements | 1,201.3 | 311.7 | 3.85× faster |
| degrees | 1,024 elements | 1,203.3 | 312.1 | 3.86× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,780.0 | 460.0 | 3.87× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,280.0 | 330.0 | 3.88× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 900.0 | 3.89× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,130.0 | 290.0 | 3.90× faster |
| ix  | 3 elements | 1,468.5 | 376.1 | 3.90× faster |
| Arguments: ones like shape | 8 × 3, float64 | 820.0 | 210.0 | 3.90× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,640.0 | 420.0 | 3.90× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,875.0 | 480.0 | 3.91× faster |
| isposinf | 1,024 elements | 1,628.5 | 416.5 | 3.91× faster |
| interp.unordered | 3 elements | 640.0 | 163.5 | 3.91× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,350.0 | 600.0 | 3.92× faster |
| Array protocol: repr | 1,024 int64 elements | 15,710.0 | 4,010.1 | 3.92× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.0 | 540.0 | 3.93× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,160.0 | 550.0 | 3.93× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,730.0 | 440.0 | 3.93× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,620.0 | 410.0 | 3.95× faster |
| stack | 3 elements | 1,339.6 | 338.8 | 3.95× faster |
| searchsorted | 3 elements | 590.0 | 149.0 | 3.96× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 2,500.0 | 3.96× faster |
| around | 1,024 elements | 869.0 | 217.5 | 4.00× faster |
| in-place bitwise or | 1,024 elements | 799.9 | 200.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 800.0 | 200.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 600.0 | 150.0 | 4.00× faster |
| ptp | 1,024 elements | 1,551.5 | 387.5 | 4.00× faster |
| unique: return index | 512 elements | 13,215.0 | 3,295.0 | 4.01× faster |
| repeat | 3 elements | 573.5 | 142.0 | 4.04× faster |
| broadcast shapes | 3 elements | 834.5 | 206.5 | 4.04× faster |
| broadcast shapes | 1,024 elements | 838.0 | 207.0 | 4.05× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,370.0 | 1,325.0 | 4.05× faster |
| sin out | 512 elements | 2,720.0 | 670.0 | 4.06× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,850.0 | 700.0 | 4.07× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,100.0 | 270.0 | 4.07× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,630.0 | 400.0 | 4.08× faster |
| operator.matmul | 3 elements | 487.0 | 119.5 | 4.08× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,455.0 | 1,335.0 | 4.09× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 780.0 | 190.0 | 4.11× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 850.0 | 4.12× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,650.0 | 400.0 | 4.12× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| vecdot | 1,024 elements | 877.0 | 210.5 | 4.17× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,750.0 | 420.0 | 4.17× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| cumsum | 1,024 elements | 4,222.0 | 1,009.5 | 4.18× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.0 | 510.0 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| hypot | 1,024 elements | 3,033.5 | 719.4 | 4.22× faster |
| Array method: sum | 3 elements | 379.1 | 89.3 | 4.25× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,800.0 | 3,250.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 800.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| Array protocol: contains | 1,024 int64 elements | 1,118.6 | 260.3 | 4.30× faster |
| Array method: mean | 1,024 elements | 1,581.0 | 367.5 | 4.30× faster |
| interp | 3 elements | 665.0 | 154.5 | 4.30× faster |
| Array method: all | 3 elements | 638.4 | 148.2 | 4.31× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,180.0 | 505.0 | 4.32× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 900.0 | 4.33× faster |
| log10 | 1,024 elements | 4,706.0 | 1,080.5 | 4.36× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,050.0 | 700.0 | 4.36× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,360.0 | 310.0 | 4.39× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,550.0 | 350.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| broadcast to | 3 elements | 1,475.0 | 333.0 | 4.43× faster |
| broadcast to | 1,024 elements | 1,475.0 | 332.0 | 4.44× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,025.0 | 6,980.0 | 4.44× faster |
| round | 1,024 elements | 823.1 | 185.0 | 4.45× faster |
| expand dims | 3 elements | 1,028.0 | 230.5 | 4.46× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,830.0 | 1,530.0 | 4.46× faster |
| hstack | 1,024 elements | 1,450.5 | 324.6 | 4.47× faster |
| expand dims | 1,024 elements | 1,042.5 | 232.5 | 4.48× faster |
| 2D vector cross product | pre-existing rows | 313.7 | 69.9 | 4.49× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,350.0 | 300.0 | 4.50× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 600.0 | 4.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 800.0 | 4.50× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 3,000.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,540.0 | 340.0 | 4.53× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,405.0 | 6,890.0 | 4.56× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| argmin | 3 elements | 667.5 | 146.0 | 4.57× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,200.0 | 480.0 | 4.58× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 500.0 | 4.60× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,820.0 | 6,010.0 | 4.63× faster |
| nansum | 1,024 elements, finite/NaN | 4,427.5 | 955.5 | 4.63× faster |
| interp.unordered | 1,024 elements | 49,265.5 | 10,610.5 | 4.64× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,560.0 | 550.0 | 4.65× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,560.0 | 550.0 | 4.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,200.0 | 900.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,325.0 | 710.0 | 4.68× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,550.0 | 330.0 | 4.70× faster |
| argmax | 3 elements | 668.5 | 142.0 | 4.71× faster |
| meshgrid | two 3-element vectors | 6,278.0 | 1,333.5 | 4.71× faster |
| fabs | 1,024 elements | 1,540.5 | 327.0 | 4.71× faster |
| ravel multi index | 1,024 elements | 3,685.5 | 780.5 | 4.72× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,890.0 | 610.0 | 4.74× faster |
| Array method: any | 1,024 elements | 1,230.0 | 259.0 | 4.75× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,325.0 | 700.0 | 4.75× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,885.0 | 2,080.0 | 4.75× faster |
| std | 1,024 elements | 5,891.0 | 1,237.5 | 4.76× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,620.0 | 340.0 | 4.76× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,300.0 | 900.0 | 4.78× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,520.0 | 5,930.0 | 4.81× faster |
| array split | 1,024 elements | 3,829.5 | 796.0 | 4.81× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,880.0 | 2,050.0 | 4.82× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| split | 1,024 elements | 4,213.0 | 868.5 | 4.85× faster |
| array split | 3 elements | 3,226.5 | 663.5 | 4.86× faster |
| inner | 3 elements | 516.5 | 106.0 | 4.87× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,400.0 | 1,100.0 | 4.91× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,400.0 | 1,100.0 | 4.91× faster |
| amax | 1,024 elements | 966.2 | 196.6 | 4.91× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,475.0 | 300.0 | 4.92× faster |
| argsort | 3 elements, non-monotonic | 765.5 | 155.5 | 4.92× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,750.0 | 960.0 | 4.95× faster |
| Output reuse: stack | 512 × 3, float64 | 4,480.0 | 905.0 | 4.95× faster |
| amin | 1,024 elements | 973.1 | 196.5 | 4.95× faster |
| Output reuse: amax | 8 × 3, float64 | 1,290.0 | 260.0 | 4.96× faster |
| sum | 1,024 elements | 1,084.9 | 217.9 | 4.98× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,470.0 | 295.0 | 4.98× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 600.0 | 5.00× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,650.0 | 330.0 | 5.00× faster |
| zeros like: dtype=bool | 8 elements | 750.0 | 150.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,000.0 | 200.0 | 5.00× faster |
| in-place mod | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 100.0 | 5.00× faster |
| split | 3 elements | 3,702.5 | 739.5 | 5.01× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,185.0 | 5,030.0 | 5.01× faster |
| around | 3 elements | 684.5 | 136.0 | 5.03× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,275.0 | 5,020.0 | 5.03× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,370.0 | 470.0 | 5.04× faster |
| zeros like | 1,024 elements | 862.8 | 169.8 | 5.08× faster |
| nonzero | 1,024 elements | 2,961.0 | 581.5 | 5.09× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,800.0 | 2,700.0 | 5.11× faster |
| Output reuse: amin | 8 × 3, float64 | 1,280.0 | 250.0 | 5.12× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,700.0 | 5.15× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,700.0 | 5.15× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,700.0 | 5.15× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,520.0 | 1,070.0 | 5.16× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,805.0 | 4,990.0 | 5.17× faster |
| zeros like: dtype=int | 512 elements | 880.0 | 170.0 | 5.18× faster |
| zeros like: dtype=float | 512 elements | 880.0 | 170.0 | 5.18× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,840.0 | 355.0 | 5.18× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,890.0 | 4,980.0 | 5.20× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,860.0 | 550.0 | 5.20× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,510.0 | 5,055.0 | 5.24× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,100.0 | 400.0 | 5.25× faster |
| flatnonzero | 1,024 elements | 3,361.5 | 639.5 | 5.26× faster |
| zeros like: dtype=float | 8 elements | 740.0 | 140.0 | 5.29× faster |
| array | 1,024 elements | 20,974.5 | 3,958.8 | 5.30× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 999.9 | 5.30× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,720.0 | 5,040.0 | 5.30× faster |
| zeros like: dtype=int | 8 elements | 745.0 | 140.0 | 5.32× faster |
| dot | 3 elements | 383.7 | 72.1 | 5.32× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,850.0 | 2,600.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 600.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,600.0 | 300.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 599.9 | 5.33× faster |
| Array method: mean | 3 elements | 1,343.5 | 250.5 | 5.36× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,880.0 | 5,010.0 | 5.37× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,000.0 | 5.40× faster |
| zeros like: dtype=bool | 512 elements | 810.0 | 150.0 | 5.40× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,075.0 | 5,000.0 | 5.42× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,100.0 | 2,600.0 | 5.42× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,650.0 | 2,700.0 | 5.43× faster |
| 2D vector dot product | pre-existing rows | 382.8 | 70.5 | 5.43× faster |
| interp | 1,024 elements | 4,794.5 | 882.5 | 5.43× faster |
| 3D vector dot product | pre-existing rows | 386.9 | 71.2 | 5.43× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 1,100.0 | 5.45× faster |
| Output reuse: logical and | 8 × 3, float64 | 930.0 | 170.0 | 5.47× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,500.0 | 1,000.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,510.0 | 820.0 | 5.50× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 2,600.0 | 5.54× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.1 | 2,600.0 | 5.54× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,500.0 | 450.0 | 5.56× faster |
| argwhere | 1,024 elements | 3,969.9 | 712.1 | 5.57× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,230.0 | 400.0 | 5.58× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,600.0 | 5.58× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,600.0 | 5.58× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,255.0 | 400.0 | 5.64× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,700.0 | 2,600.0 | 5.65× faster |
| deg2rad | 1,024 elements | 1,202.7 | 212.3 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,400.0 | 600.0 | 5.67× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,290.0 | 580.0 | 5.67× faster |
| bincount | 1,024 elements | 1,546.5 | 272.0 | 5.69× faster |
| radians | 1,024 elements | 1,203.0 | 211.5 | 5.69× faster |
| round | 3 elements | 603.0 | 105.8 | 5.70× faster |
| argmin | 1,024 elements | 1,200.0 | 209.0 | 5.74× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,540.0 | 440.0 | 5.77× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,450.0 | 250.0 | 5.80× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,555.0 | 440.0 | 5.81× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 550.0 | 5.82× faster |
| searchsorted | 1,024 elements | 9,487.0 | 1,589.0 | 5.97× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 900.0 | 6.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 900.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 550.0 | 6.00× faster |
| ones like | 3 elements | 773.0 | 128.5 | 6.02× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,910.0 | 3,450.0 | 6.06× faster |
| Output reuse: radians | 512 × 3, float64 | 1,640.0 | 270.0 | 6.07× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,050.0 | 500.0 | 6.10× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,050.0 | 500.0 | 6.10× faster |
| diagflat | 32 elements | 2,506.5 | 410.5 | 6.11× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,100.0 | 180.0 | 6.11× faster |
| Output reuse: sum | 8 × 3, float64 | 1,170.0 | 190.0 | 6.16× faster |
| Output reuse: prod | 8 × 3, float64 | 1,140.0 | 185.0 | 6.16× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 600.0 | 6.17× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,050.0 | 170.0 | 6.18× faster |
| random.uniform | 3 elements | 1,087.5 | 176.0 | 6.18× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Arguments: unique options | 512 elements | 20,415.0 | 3,290.0 | 6.21× faster |
| random.randint | 1,024 elements | 8,105.0 | 1,305.0 | 6.21× faster |
| Arguments: interp period | 8 elements | 5,780.0 | 930.0 | 6.22× faster |
| ones | 3 elements | 547.3 | 87.9 | 6.23× faster |
| Output reuse: logical or | 8 × 3, float64 | 940.0 | 150.0 | 6.27× faster |
| ptp | 3 elements | 1,340.5 | 213.0 | 6.29× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| cumsum | 3 elements | 866.5 | 136.0 | 6.37× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,470.0 | 230.0 | 6.39× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,200.0 | 500.0 | 6.40× faster |
| unique: return index | 8 elements | 2,705.0 | 420.0 | 6.44× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,710.0 | 420.0 | 6.45× faster |
| isneginf | 3 elements | 838.5 | 128.5 | 6.53× faster |
| mean | 1,024 elements | 1,814.0 | 276.5 | 6.56× faster |
| Output reuse: take | 8 × 3, float64 | 990.0 | 150.0 | 6.60× faster |
| Output reuse: logical xor | 8 × 3, float64 | 925.0 | 140.0 | 6.61× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 800.0 | 6.62× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 800.0 | 6.62× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,800.0 | 270.0 | 6.67× faster |
| outer | 3 elements | 1,207.0 | 180.5 | 6.69× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| prod | 3 elements | 895.0 | 131.5 | 6.81× faster |
| tile | 1,024 elements | 2,165.5 | 318.0 | 6.81× faster |
| hstack | 3 elements | 960.6 | 140.7 | 6.83× faster |
| 3D vector squared length | pre-existing rows | 424.7 | 62.0 | 6.85× faster |
| Output reuse: any | 8 × 3, float64 | 1,200.0 | 175.0 | 6.86× faster |
| squared length | 3 elements | 427.9 | 62.0 | 6.90× faster |
| interp.periodic | 3 elements | 5,595.5 | 809.5 | 6.91× faster |
| Arguments: index memoryview | 8 × 3, float64 | 970.0 | 140.0 | 6.93× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,827.5 | 1,991.0 | 6.95× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,580.0 | 370.0 | 6.97× faster |
| diagflat | 3 elements | 2,197.5 | 315.0 | 6.98× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 300.0 | 7.00× faster |
| Output reuse: all | 8 × 3, float64 | 1,190.0 | 170.0 | 7.00× faster |
| clip | 3 elements | 1,167.9 | 166.5 | 7.01× faster |
| 2D vector squared length | pre-existing rows | 425.3 | 60.6 | 7.02× faster |
| zeros like | 3 elements | 682.1 | 96.8 | 7.05× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,560.0 | 360.0 | 7.11× faster |
| any | 3 elements | 1,180.5 | 165.5 | 7.13× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,150.0 | 300.0 | 7.17× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,220.0 | 170.0 | 7.18× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,900.0 | 400.0 | 7.25× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,020.0 | 140.0 | 7.29× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 300.0 | 7.33× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,105.0 | 150.0 | 7.37× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,800.0 | 1,600.0 | 7.38× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,690.0 | 1,710.0 | 7.42× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 700.0 | 7.43× faster |
| linspace: dtype=int64 | 8 samples | 3,220.0 | 430.0 | 7.49× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,390.0 | 1,650.0 | 7.51× faster |
| indices | 2 × 2 | 1,507.0 | 200.5 | 7.52× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,455.0 | 1,650.0 | 7.55× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 700.0 | 7.57× faster |
| linspace: dtype=float64 | 8 samples | 2,810.0 | 370.0 | 7.59× faster |
| Output reuse: take | 512 × 3, float64 | 3,445.0 | 450.0 | 7.66× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,000.0 | 1,550.0 | 7.74× faster |
| cumprod | 3 elements | 818.3 | 104.7 | 7.82× faster |
| Output reuse: isneginf | 8 × 3, float64 | 860.0 | 110.0 | 7.82× faster |
| amax | 3 elements | 844.1 | 107.5 | 7.85× faster |
| amin | 3 elements | 848.6 | 106.7 | 7.95× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,200.0 | 150.0 | 8.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 450.0 | 8.00× faster |
| linspace: dtype=bool | 8 samples | 3,030.0 | 370.0 | 8.19× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,100.0 | 500.0 | 8.20× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,320.0 | 160.0 | 8.25× faster |
| isposinf | 3 elements | 1,055.0 | 127.5 | 8.27× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,740.0 | 210.0 | 8.29× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 300.0 | 8.33× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,730.0 | 205.0 | 8.44× faster |
| linspace: retstep=True | 8 samples | 2,575.0 | 300.0 | 8.58× faster |
| linspace: endpoint=False | 8 samples | 2,410.0 | 280.0 | 8.61× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,600.0 | 300.0 | 8.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 300.0 | 8.67× faster |
| sum | 3 elements | 873.3 | 100.0 | 8.73× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,100.0 | 240.0 | 8.75× faster |
| roll | 1,024 elements | 3,903.0 | 444.5 | 8.78× faster |
| squared distance | 3 elements | 667.4 | 76.0 | 8.78× faster |
| 3D vector squared distance | pre-existing rows | 673.2 | 76.2 | 8.83× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,800.0 | 200.0 | 9.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 400.0 | 9.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 400.0 | 9.00× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 300.0 | 9.00× faster |
| linspace | 1,024 elements | 3,175.7 | 352.7 | 9.00× faster |
| 2D vector squared distance | pre-existing rows | 667.8 | 73.0 | 9.15× faster |
| Output reuse: any | 512 × 3, float64 | 4,330.0 | 470.0 | 9.21× faster |
| distance | 3 elements | 1,080.1 | 117.0 | 9.23× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,325.0 | 360.0 | 9.24× faster |
| 2D vector distance | pre-existing rows | 1,073.4 | 116.2 | 9.24× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,955.0 | 860.0 | 9.25× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 700.0 | 9.29× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 700.0 | 9.29× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 700.0 | 9.29× faster |
| 3D vector distance | pre-existing rows | 1,077.9 | 116.0 | 9.29× faster |
| linalg.norm | 3 elements | 770.4 | 82.5 | 9.34× faster |
| 3D vector length (norm) | pre-existing rows | 783.8 | 82.6 | 9.49× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,200.0 | 230.0 | 9.57× faster |
| Output reuse: all | 512 × 3, float64 | 4,610.0 | 480.0 | 9.60× faster |
| 2D vector length (norm) | pre-existing rows | 774.2 | 80.6 | 9.61× faster |
| nansum | 3 elements, finite/NaN | 2,220.5 | 231.0 | 9.61× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 110.0 | 9.64× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,220.0 | 230.0 | 9.65× faster |
| any | 1,024 elements | 1,611.5 | 165.5 | 9.74× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 650.0 | 9.85× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 700.0 | 9.86× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| mean | 3 elements | 1,577.0 | 159.5 | 9.89× faster |
| all | 3 elements | 1,061.4 | 107.0 | 9.92× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,760.0 | 175.0 | 10.06× faster |
| determinant | 3 × 3 | 1,379.6 | 135.6 | 10.17× faster |
| random.randint | 3 elements | 2,358.5 | 231.5 | 10.19× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,350.0 | 1,290.0 | 10.35× faster |
| linalg.det | 3 × 3 | 1,422.5 | 136.3 | 10.44× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,830.0 | 170.0 | 10.76× faster |
| Output reuse: mean | 8 × 3, float64 | 2,235.0 | 200.0 | 11.17× faster |
| tile | 3 elements | 1,654.0 | 145.0 | 11.41× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 600.0 | 11.50× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,410.0 | 630.0 | 11.76× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,545.0 | 130.0 | 11.88× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,100.0 | 500.0 | 12.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,100.0 | 500.0 | 12.20× faster |
| Output reuse: var | 8 × 3, float64 | 5,260.0 | 430.0 | 12.23× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,150.0 | 500.0 | 12.30× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,200.0 | 500.0 | 12.40× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 200.0 | 12.50× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,680.0 | 2,130.0 | 12.53× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,610.0 | 2,120.0 | 12.55× faster |
| unique: return counts | 8 elements | 4,780.0 | 380.0 | 12.58× faster |
| argwhere | 3 elements | 1,338.3 | 106.1 | 12.61× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,215.0 | 640.0 | 12.84× faster |
| nanmax | 3 elements, finite/NaN | 1,576.5 | 122.5 | 12.87× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,000.0 | 2,095.0 | 12.89× faster |
| normalize | 3 elements | 1,196.3 | 92.3 | 12.96× faster |
| mean function: out | 512 × 4 × 3, float64 | 26,990.0 | 2,080.0 | 12.98× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,500.0 | 500.0 | 13.00× faster |
| roll | 3 elements | 3,492.0 | 265.5 | 13.15× faster |
| Output reuse: std | 8 × 3, float64 | 5,530.0 | 420.0 | 13.17× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,600.0 | 500.0 | 13.20× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,650.0 | 200.0 | 13.25× faster |
| nanmin | 3 elements, finite/NaN | 1,639.5 | 122.5 | 13.38× faster |
| 3D vector normalization | pre-existing rows | 1,234.8 | 92.2 | 13.39× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,900.0 | 140.0 | 13.57× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,150.0 | 450.0 | 13.67× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,500.0 | 400.0 | 13.75× faster |
| 2D vector normalization | pre-existing rows | 1,241.6 | 89.8 | 13.83× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,550.0 | 400.0 | 13.88× faster |
| linspace | 3 elements | 2,449.7 | 174.5 | 14.04× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,650.0 | 400.0 | 14.12× faster |
| Array protocol: contains | 3 int64 elements | 875.0 | 59.7 | 14.66× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 400.0 | 14.75× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,950.0 | 400.0 | 14.88× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,600.0 | 1,985.0 | 14.91× faster |
| Arguments: unique equal nan | 8 elements | 4,675.0 | 310.0 | 15.08× faster |
| random.seed | seed value | 1,428.5 | 93.5 | 15.28× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,005.0 | 1,610.0 | 15.53× faster |
| Arguments: unique options | 8 elements | 8,270.0 | 530.0 | 15.60× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,250.0 | 400.0 | 15.62× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,005.0 | 1,600.0 | 15.63× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,360.0 | 1,940.0 | 15.65× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,510.0 | 160.0 | 15.69× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,505.0 | 1,570.0 | 16.25× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,745.0 | 1,560.0 | 16.50× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,225.0 | 1,990.0 | 16.70× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,440.0 | 320.0 | 17.00× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,630.0 | 1,970.0 | 17.07× faster |
| Arguments: var correction | 8 × 3, float64 | 5,310.0 | 310.0 | 17.13× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,310.0 | 300.0 | 17.70× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,700.0 | 320.0 | 17.81× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 300.0 | 18.67× faster |
| Arguments: std correction | 8 × 3, float64 | 5,630.0 | 300.0 | 18.77× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,620.0 | 290.0 | 19.38× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,050.0 | 830.0 | 21.75× faster |
| std | 3 elements | 4,972.5 | 209.5 | 23.74× faster |
| unique | 3 elements | 4,900.0 | 193.6 | 25.31× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,320.0 | 660.0 | 26.24× faster |
| unique | 1,024 elements | 12,304.0 | 435.0 | 28.29× faster |
| isclose | 3 elements | 8,076.5 | 274.5 | 29.42× faster |
| unique: axis=0, return index | 8 × 2 | 14,035.0 | 410.0 | 34.23× faster |
| unique: axis=0, return counts | 512 × 2 | 135,320.0 | 3,865.0 | 35.01× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 185,705.0 | 5,270.0 | 35.24× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,415.0 | 550.0 | 35.30× faster |
| unique: axis=0, return counts | 8 × 2 | 15,920.0 | 415.0 | 38.36× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 152,105.0 | 3,790.0 | 40.13× faster |
| unique: axis=0, return index | 512 × 2 | 145,115.0 | 3,535.0 | 41.05× faster |
| allclose | 3 elements | 9,065.0 | 184.5 | 49.13× faster |
| 3D vector cross product | pre-existing rows | 9,696.5 | 97.8 | 99.15× faster |
| cross | 3 elements | 9,729.0 | 98.1 | 99.17× faster |
| Array protocol: repr | 3 int64 elements | 11,299.0 | 86.3 | 130.93× faster |
| coplanar | 4 points | 12,196.0 | 67.0 | 182.03× faster |
| coplanar | 1,024 points | 740,727.5 | 990.0 | 748.21× faster |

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

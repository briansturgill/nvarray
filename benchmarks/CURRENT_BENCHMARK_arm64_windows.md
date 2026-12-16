# nvarray full benchmark (arm64, windows)

**2026-12-16 03:27 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1990/1997**
Median nvarray vs NumPy: **2.67× faster** · Average nvarray vs NumPy: **4.33× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 76.5 | 82.0 | 1.07× slower |
| asarray **NumPy wins** | 1,024 elements | 77.0 | 81.5 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 77.0 | 79.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 77.5 | 79.5 | 1.03× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.3 | 51.5 | 1.00× slower |
| Array protocol: len | 3 int64 elements | 51.5 | 51.5 | same speed |
| Arguments: array copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Array method: tobytes | 1,024 elements | 198.4 | 194.3 | 1.02× faster |
| Array method: tolist | 3 elements | 101.2 | 98.4 | 1.03× faster |
| Array method: tobytes | 3 elements | 81.3 | 78.4 | 1.04× faster |
| Array method: reshape | 1,024 elements | 137.3 | 128.1 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 206.5 | 185.7 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 55,767.5 | 50,134.5 | 1.11× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,220.5 | 44,859.5 | 1.12× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 111.5 | 99.0 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 155.5 | 135.0 | 1.15× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 95.0 | 1.16× faster |
| Array method: tolist | 1,024 elements | 11,435.5 | 9,846.6 | 1.16× faster |
| Array method: transpose | 1,024 elements | 174.5 | 149.5 | 1.17× faster |
| Array method: transpose | 3 elements | 174.0 | 148.5 | 1.17× faster |
| Array method: reshape | 3 elements | 136.8 | 113.5 | 1.21× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,420.7 | 1,165.9 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Array method: ravel | 3 elements | 97.4 | 78.3 | 1.24× faster |
| Array method: ravel | 1,024 elements | 97.6 | 78.3 | 1.25× faster |
| pow | 3 elements | 268.5 | 210.4 | 1.28× faster |
| power | 3 elements | 269.4 | 210.4 | 1.28× faster |
| integer absolute | 1,024 elements, int64 | 418.4 | 325.1 | 1.29× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,167.5 | 39,640.0 | 1.29× faster |
| integer abs | 1,024 elements, int64 | 421.3 | 324.8 | 1.30× faster |
| Output reuse: degrees | 8 × 3, float64 | 260.0 | 200.0 | 1.30× faster |
| add | 3 elements | 250.2 | 191.8 | 1.30× faster |
| integer divmod | 1,024 elements, int64 | 1,904.5 | 1,459.8 | 1.30× faster |
| operator.divmod | 1,024 elements | 1,929.5 | 1,477.3 | 1.31× faster |
| true divide | 1,024 elements | 480.3 | 367.3 | 1.31× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 1,300.0 | 1.31× faster |
| Output reuse: sqrt | 512 × 3, float64 | 775.0 | 590.0 | 1.31× faster |
| divide | 1,024 elements | 482.3 | 366.8 | 1.31× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 46,999.0 | 35,510.5 | 1.32× faster |
| subtract | 3 elements | 248.3 | 187.6 | 1.32× faster |
| float64 | scalar 3 | 104.0 | 78.5 | 1.32× faster |
| frombuffer.writable | 1,024 elements | 158.0 | 119.0 | 1.33× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,345.7 | 1,012.2 | 1.33× faster |
| remainder | 3 elements | 269.0 | 202.3 | 1.33× faster |
| float64 | scalar 1,024 | 104.5 | 78.5 | 1.33× faster |
| multiply | 3 elements | 249.9 | 187.7 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 300.0 | 1.33× faster |
| mod | 3 elements | 269.1 | 201.6 | 1.33× faster |
| frombuffer.writable | 3 elements | 160.5 | 119.0 | 1.35× faster |
| iterable | 3 elements | 108.0 | 79.5 | 1.36× faster |
| Output reuse: logical not | 512 × 3, float64 | 830.0 | 610.0 | 1.36× faster |
| zeros | 1,024 elements | 229.4 | 168.1 | 1.36× faster |
| isnan | 1,024 elements | 423.0 | 309.5 | 1.37× faster |
| integer maximum | 1,024 elements, int64 | 504.5 | 368.1 | 1.37× faster |
| nvarray | 3 elements | 119.3 | 86.6 | 1.38× faster |
| integer operator.absolute | 1,024 elements, int64 | 433.6 | 314.5 | 1.38× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,350.0 | 1,700.0 | 1.38× faster |
| iterable | 1,024 elements | 108.0 | 78.0 | 1.38× faster |
| integer floor divide | 1,024 elements, int64 | 1,394.2 | 1,005.2 | 1.39× faster |
| integer minimum | 1,024 elements, int64 | 513.1 | 369.5 | 1.39× faster |
| Output reuse: divmod | 8 × 3, float64 | 890.0 | 640.0 | 1.39× faster |
| zeros | 3 elements | 119.3 | 85.6 | 1.39× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,800.0 | 4,160.0 | 1.39× faster |
| isinf | 1,024 elements | 427.0 | 306.0 | 1.40× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,810.0 | 4,150.0 | 1.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,500.0 | 1.40× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,638.4 | 1,165.8 | 1.41× faster |
| minimum | 1,024 elements | 484.6 | 344.4 | 1.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,700.0 | 1.41× faster |
| Arguments: bincount weights | 512 elements | 1,060.0 | 750.0 | 1.41× faster |
| frombuffer | 3 elements | 165.5 | 117.0 | 1.41× faster |
| operator.floordiv | 1,024 elements | 1,406.7 | 990.1 | 1.42× faster |
| maximum | 1,024 elements | 488.9 | 344.0 | 1.42× faster |
| empty | 3 elements | 119.7 | 83.2 | 1.44× faster |
| fmax | 1,024 elements | 514.0 | 357.0 | 1.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| fmin | 1,024 elements | 517.0 | 358.5 | 1.44× faster |
| Output reuse: logical not | 8 × 3, float64 | 260.0 | 180.0 | 1.44× faster |
| integer not equal | 1,024 elements, int64 | 457.3 | 316.1 | 1.45× faster |
| nvarray | 1,024 elements | 229.2 | 158.3 | 1.45× faster |
| frombuffer | 1,024 elements | 167.5 | 115.5 | 1.45× faster |
| Output reuse: trunc | 512 × 3, float64 | 450.0 | 310.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,650.0 | 1.45× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,050.0 | 1,400.0 | 1.46× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,500.0 | 1.47× faster |
| Output reuse: square | 512 × 3, float64 | 440.0 | 300.0 | 1.47× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,272.3 | 1,547.6 | 1.47× faster |
| Output reuse: square | 8 × 3, float64 | 250.0 | 170.0 | 1.47× faster |
| fmin.different | 1,024 elements | 489.0 | 332.5 | 1.47× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 980.0 | 660.0 | 1.48× faster |
| floor divide | 3 elements | 269.9 | 180.4 | 1.50× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,500.0 | 8,350.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 270.0 | 180.0 | 1.50× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 450.0 | 300.0 | 1.50× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,500.0 | 8,300.0 | 1.51× faster |
| Output reuse: rint | 512 × 3, float64 | 440.0 | 290.0 | 1.52× faster |
| 3D vector addition | pre-existing rows | 262.5 | 173.0 | 1.52× faster |
| true divide | 3 elements | 243.1 | 160.2 | 1.52× faster |
| divide | 3 elements | 244.1 | 160.4 | 1.52× faster |
| integer greater equal | 1,024 elements, int64 | 431.0 | 282.0 | 1.53× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,600.0 | 1,700.0 | 1.53× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,600.0 | 1,700.0 | 1.53× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,400.0 | 8,100.0 | 1.53× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,190.0 | 1,430.0 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,500.0 | 1.53× faster |
| integer equal | 1,024 elements, int64 | 430.3 | 280.6 | 1.53× faster |
| empty | 1,024 elements | 141.4 | 92.2 | 1.53× faster |
| integer less equal | 1,024 elements, int64 | 427.7 | 278.8 | 1.53× faster |
| interp.periodic | 1,024 elements | 25,226.0 | 16,416.0 | 1.54× faster |
| integer greater | 1,024 elements, int64 | 429.3 | 279.2 | 1.54× faster |
| 2D vector addition | pre-existing rows | 262.5 | 170.6 | 1.54× faster |
| trunc | 3 elements | 255.5 | 166.0 | 1.54× faster |
| abs | 1,024 elements | 407.9 | 264.8 | 1.54× faster |
| integer less | 1,024 elements, int64 | 433.2 | 281.2 | 1.54× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 440.0 | 285.0 | 1.54× faster |
| 3D vector component-wise multiplication | pre-existing rows | 262.1 | 169.7 | 1.54× faster |
| 3D vector subtraction | pre-existing rows | 263.4 | 170.5 | 1.54× faster |
| negative | 1,024 elements | 409.2 | 264.7 | 1.55× faster |
| 2D vector subtraction | pre-existing rows | 259.9 | 167.9 | 1.55× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,700.0 | 8,200.0 | 1.55× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 450.0 | 290.0 | 1.55× faster |
| absolute | 1,024 elements | 410.8 | 264.5 | 1.55× faster |
| integer operator.not equal | 1,024 elements, int64 | 470.7 | 302.2 | 1.56× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,725.0 | 2,390.0 | 1.56× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,650.0 | 1,700.0 | 1.56× faster |
| Output reuse: signbit | 512 × 3, float64 | 390.0 | 250.0 | 1.56× faster |
| Output reuse: trunc | 8 × 3, float64 | 250.0 | 160.0 | 1.56× faster |
| 2D vector component-wise multiplication | pre-existing rows | 262.0 | 167.4 | 1.57× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,550.0 | 8,000.0 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 660.0 | 420.0 | 1.57× faster |
| ndim | 1,024 elements | 152.5 | 97.0 | 1.57× faster |
| sqrt | 1,024 elements | 613.6 | 389.9 | 1.57× faster |
| square | 3 elements | 259.0 | 164.5 | 1.57× faster |
| pow | 1,024 elements | 6,821.4 | 4,331.0 | 1.58× faster |
| power | 1,024 elements | 6,821.8 | 4,330.1 | 1.58× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,800.0 | 8,100.0 | 1.58× faster |
| ndim | 3 elements | 152.5 | 96.5 | 1.58× faster |
| around.decimals | 1,024 elements | 2,086.0 | 1,317.5 | 1.58× faster |
| Output reuse: round | 512 × 3, float64 | 840.0 | 530.0 | 1.58× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,830.0 | 9,975.0 | 1.59× faster |
| where(condition): 1d | 8 elements | 270.0 | 170.0 | 1.59× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 670.0 | 420.0 | 1.60× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 670.0 | 420.0 | 1.60× faster |
| array | 3 elements | 220.3 | 137.8 | 1.60× faster |
| var | 3 elements | 4,574.5 | 2,861.0 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| Arguments: transpose axes | 8 × 3, float64 | 360.0 | 225.0 | 1.60× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,590.0 | 9,730.0 | 1.60× faster |
| copysign | 3 elements | 272.0 | 169.5 | 1.60× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,829.5 | 2,380.0 | 1.61× faster |
| Arguments: empty like shape | 512 × 3, float64 | 290.0 | 180.0 | 1.61× faster |
| Output reuse: exp | 8 × 3, float64 | 290.0 | 180.0 | 1.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| var | 1,024 elements | 5,502.0 | 3,401.0 | 1.62× faster |
| Output reuse: maximum | 512 × 3, float64 | 890.0 | 550.0 | 1.62× faster |
| integer add | 3 elements, int64 | 247.8 | 152.5 | 1.62× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 800.0 | 1.62× faster |
| Output reuse: radians | 8 × 3, float64 | 260.0 | 160.0 | 1.62× faster |
| fabs | 3 elements | 265.0 | 163.0 | 1.63× faster |
| fmax | 3 elements | 280.5 | 172.5 | 1.63× faster |
| round.decimals | 1,024 elements | 2,116.5 | 1,298.5 | 1.63× faster |
| Output reuse: expm1 | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,680.0 | 9,600.0 | 1.63× faster |
| fromiter | 3 elements | 367.0 | 224.5 | 1.63× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,650.0 | 1.64× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,050.0 | 1,250.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| fmin | 3 elements | 281.0 | 171.0 | 1.64× faster |
| squeeze | 1 × 3 | 248.0 | 150.5 | 1.65× faster |
| Output reuse: minimum | 512 × 3, float64 | 890.0 | 540.0 | 1.65× faster |
| Output reuse: arctan | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| Array protocol: unpickle | 3 int64 elements | 1,945.3 | 1,176.5 | 1.65× faster |
| vecdot | 1,024 elements | 883.5 | 533.5 | 1.66× faster |
| integer operator.greater | 1,024 elements, int64 | 439.1 | 263.8 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,000.0 | 1,200.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 600.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| in-place floor divide | 3 elements | 500.0 | 300.0 | 1.67× faster |
| Output reuse: log2 | 8 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| Output reuse: sinh | 8 × 3, float64 | 350.0 | 210.0 | 1.67× faster |
| Output reuse: divide | 512 × 3, float64 | 670.0 | 400.0 | 1.68× faster |
| integer operator.greater equal | 1,024 elements, int64 | 447.0 | 266.7 | 1.68× faster |
| Output reuse: clip | 512 × 3, float64 | 2,250.0 | 1,340.0 | 1.68× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,250.0 | 1.68× faster |
| where(condition): 2d | 8 × 2 | 420.0 | 250.0 | 1.68× faster |
| logical not | 1,024 elements | 663.4 | 394.8 | 1.68× faster |
| arange | 1,024 elements | 446.3 | 265.5 | 1.68× faster |
| Array method: copy | 3 elements | 163.5 | 97.0 | 1.69× faster |
| integer operator.equal | 1,024 elements, int64 | 447.4 | 265.2 | 1.69× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,600.0 | 1.69× faster |
| trunc | 1,024 elements | 445.5 | 264.0 | 1.69× faster |
| rint | 3 elements | 243.0 | 144.0 | 1.69× faster |
| integer operator.less equal | 1,024 elements, int64 | 446.4 | 264.2 | 1.69× faster |
| ones | 1,024 elements | 706.0 | 417.3 | 1.69× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,100.0 | 650.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,700.0 | 7,500.0 | 1.69× faster |
| empty like | 3 elements | 205.0 | 121.0 | 1.69× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,340.0 | 790.0 | 1.70× faster |
| sin out | 8 elements | 280.0 | 165.0 | 1.70× faster |
| Output reuse: floor | 512 × 3, float64 | 450.0 | 265.0 | 1.70× faster |
| Output reuse: ceil | 512 × 3, float64 | 450.0 | 265.0 | 1.70× faster |
| left shift | 3 elements | 251.4 | 148.0 | 1.70× faster |
| right shift | 3 elements | 250.3 | 147.3 | 1.70× faster |
| Output reuse: arcsin | 8 × 3, float64 | 340.0 | 200.0 | 1.70× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,310.0 | 770.0 | 1.70× faster |
| arcsinh | 3 elements | 262.0 | 154.0 | 1.70× faster |
| sqrt out | 512 elements | 460.0 | 270.0 | 1.70× faster |
| integer floor divide | 3 elements, int64 | 248.3 | 145.7 | 1.70× faster |
| sinh | 3 elements | 255.0 | 149.5 | 1.71× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,900.0 | 1,700.0 | 1.71× faster |
| Array method: flatten | 3 elements | 164.8 | 96.6 | 1.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,050.0 | 1,200.0 | 1.71× faster |
| Arguments: searchsorted right | 512 elements | 650.0 | 380.0 | 1.71× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| Arguments: bincount weights | 8 elements | 360.0 | 210.0 | 1.71× faster |
| Arguments: fromiter count | 8 Python integers | 480.0 | 280.0 | 1.71× faster |
| integer subtract | 3 elements, int64 | 247.4 | 144.2 | 1.72× faster |
| integer operator.less | 1,024 elements, int64 | 455.1 | 265.2 | 1.72× faster |
| integer multiply | 3 elements, int64 | 249.2 | 145.2 | 1.72× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,515.0 | 880.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| Output reuse: log | 8 × 3, float64 | 310.0 | 180.0 | 1.72× faster |
| atleast 1d | 3 elements | 226.5 | 131.0 | 1.73× faster |
| rad2deg | 3 elements | 225.2 | 130.2 | 1.73× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,925.0 | 1,110.0 | 1.73× faster |
| add | 1,024 elements | 478.9 | 275.0 | 1.74× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 750.0 | 430.0 | 1.74× faster |
| atleast 1d | 1,024 elements | 228.5 | 131.0 | 1.74× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,300.0 | 7,600.0 | 1.75× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| fmin.different | 3 elements | 255.5 | 146.0 | 1.75× faster |
| arctan | 3 elements | 264.5 | 151.0 | 1.75× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,400.0 | 1.76× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,200.0 | 7,500.0 | 1.76× faster |
| isfinite | 1,024 elements | 407.5 | 231.5 | 1.76× faster |
| Output reuse: amax | 512 × 3, float64 | 9,290.0 | 5,270.0 | 1.76× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,700.0 | 7,200.0 | 1.76× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,700.0 | 7,200.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| size | 1,024 elements | 180.0 | 102.0 | 1.76× faster |
| integer subtract | 1,024 elements, int64 | 465.2 | 263.4 | 1.77× faster |
| size | 3 elements | 180.5 | 102.0 | 1.77× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,100.0 | 7,400.0 | 1.77× faster |
| degrees | 3 elements | 230.7 | 130.1 | 1.77× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,400.0 | 5,300.0 | 1.77× faster |
| square | 1,024 elements | 441.0 | 248.5 | 1.77× faster |
| subtract | 1,024 elements | 478.5 | 269.6 | 1.77× faster |
| Output reuse: tan | 512 × 3, float64 | 4,570.0 | 2,570.0 | 1.78× faster |
| Output reuse: negative | 512 × 3, float64 | 445.0 | 250.0 | 1.78× faster |
| logical xor | 3 elements | 249.4 | 140.0 | 1.78× faster |
| integer power | 3 elements, int64 | 247.1 | 138.7 | 1.78× faster |
| flip | 3 elements | 352.0 | 197.5 | 1.78× faster |
| multiply | 1,024 elements | 479.7 | 269.0 | 1.78× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| integer mod | 3 elements, int64 | 248.5 | 139.1 | 1.79× faster |
| integer remainder | 3 elements, int64 | 248.4 | 139.0 | 1.79× faster |
| arcsin | 3 elements | 260.5 | 145.5 | 1.79× faster |
| integer pow | 3 elements, int64 | 247.0 | 137.8 | 1.79× faster |
| full | 1,024 elements | 654.0 | 364.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 500.0 | 1.80× faster |
| Output reuse: log1p | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| Output reuse: abs | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| 3D vector component-wise division | pre-existing rows | 255.2 | 141.6 | 1.80× faster |
| copysign | 1,024 elements | 703.0 | 389.5 | 1.80× faster |
| integer equal | 3 elements, int64 | 247.9 | 137.3 | 1.81× faster |
| bitwise or | 1,024 elements | 463.4 | 256.6 | 1.81× faster |
| bitwise and | 1,024 elements | 464.0 | 256.8 | 1.81× faster |
| log1p | 3 elements | 264.5 | 146.0 | 1.81× faster |
| bincount | 3 elements | 268.5 | 148.0 | 1.81× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,250.0 | 7,300.0 | 1.82× faster |
| Array method: prod | 1,024 elements | 1,684.0 | 927.5 | 1.82× faster |
| Output reuse: floor divide | 8 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| logical or | 3 elements | 253.1 | 139.1 | 1.82× faster |
| flip | 1,024 elements | 358.5 | 197.0 | 1.82× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 310.0 | 170.0 | 1.82× faster |
| integer not equal | 3 elements, int64 | 249.2 | 136.6 | 1.82× faster |
| bitwise xor | 1,024 elements | 465.8 | 255.3 | 1.82× faster |
| integer greater equal | 3 elements, int64 | 250.8 | 137.3 | 1.83× faster |
| floor divide | 1,024 elements | 7,515.3 | 4,112.1 | 1.83× faster |
| integer less equal | 3 elements, int64 | 248.9 | 136.1 | 1.83× faster |
| 2D vector component-wise division | pre-existing rows | 254.8 | 139.2 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| integer less | 3 elements, int64 | 251.9 | 137.4 | 1.83× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 330.0 | 180.0 | 1.83× faster |
| Output reuse: less | 512 × 3, float64 | 770.0 | 420.0 | 1.83× faster |
| bitwise and | 3 elements | 248.7 | 135.6 | 1.83× faster |
| diagonal | 32 × 32 | 466.0 | 254.0 | 1.83× faster |
| Array method: astype | 3 elements | 201.2 | 109.5 | 1.84× faster |
| integer greater | 3 elements, int64 | 250.5 | 136.3 | 1.84× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,700.0 | 6,900.0 | 1.84× faster |
| deg2rad | 3 elements | 230.5 | 125.1 | 1.84× faster |
| bitwise or | 3 elements | 250.1 | 135.6 | 1.84× faster |
| Output reuse: equal | 512 × 3, float64 | 775.0 | 420.0 | 1.85× faster |
| Output reuse: greater equal | 512 × 3, float64 | 775.0 | 420.0 | 1.85× faster |
| expm1 | 3 elements | 263.0 | 142.5 | 1.85× faster |
| radians | 3 elements | 230.3 | 124.6 | 1.85× faster |
| Array method: copy | 1,024 elements | 336.4 | 181.8 | 1.85× faster |
| less | 3 elements | 255.6 | 138.1 | 1.85× faster |
| operator.divmod | 3 elements | 565.5 | 305.5 | 1.85× faster |
| not equal | 1,024 elements | 585.6 | 315.6 | 1.86× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,400.0 | 1.86× faster |
| Output reuse: not equal | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| Output reuse: less equal | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| Output reuse: greater | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| log10 | 3 elements | 267.5 | 144.0 | 1.86× faster |
| not equal | 3 elements | 255.8 | 137.6 | 1.86× faster |
| exp | 3 elements | 257.5 | 138.5 | 1.86× faster |
| bitwise xor | 3 elements | 251.8 | 135.3 | 1.86× faster |
| Output reuse: isfinite | 512 × 3, float64 | 410.0 | 220.0 | 1.86× faster |
| less equal | 3 elements | 255.8 | 136.8 | 1.87× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,515.0 | 810.0 | 1.87× faster |
| equal | 3 elements | 257.0 | 137.4 | 1.87× faster |
| Output reuse: amin | 512 × 3, float64 | 9,310.0 | 4,970.0 | 1.87× faster |
| unique: return counts | 512 elements | 7,215.0 | 3,850.0 | 1.87× faster |
| greater | 3 elements | 257.6 | 137.4 | 1.87× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,200.0 | 1.88× faster |
| Output reuse: cos | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| log2 | 3 elements | 254.5 | 135.5 | 1.88× faster |
| arctan2 | 3 elements | 268.7 | 143.0 | 1.88× faster |
| diagonal | 1 × 3 | 477.5 | 253.5 | 1.88× faster |
| greater equal | 3 elements | 258.8 | 137.3 | 1.88× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,650.0 | 1,400.0 | 1.89× faster |
| nanmax | 1,024 elements, finite/NaN | 1,762.5 | 930.5 | 1.89× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,320.0 | 4,390.0 | 1.90× faster |
| Output reuse: invert | 512 × 3, int64 | 455.0 | 240.0 | 1.90× faster |
| divmod | 1,024 elements | 7,889.0 | 4,153.0 | 1.90× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.0 | 300.0 | 1.90× faster |
| log | 3 elements | 257.0 | 135.0 | 1.90× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 400.0 | 210.0 | 1.90× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 4,300.0 | 1.91× faster |
| signbit | 1,024 elements | 396.0 | 207.5 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| isscalar | 3 elements | 432.5 | 226.0 | 1.91× faster |
| isnan | 3 elements | 256.5 | 134.0 | 1.91× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 900.0 | 470.0 | 1.91× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| Arguments: astype dtype | 8 × 3, float64 | 230.0 | 120.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: positive | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: floor | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: ceil | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: power | 512 × 3, float64 | 10,140.0 | 5,270.0 | 1.92× faster |
| signbit | 3 elements | 252.5 | 131.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| integer operator.subtract | 1,024 elements, int64 | 478.2 | 247.4 | 1.93× faster |
| Array method: flatten | 1,024 elements | 353.0 | 181.6 | 1.94× faster |
| integer operator.add | 3 elements, int64 | 260.0 | 133.3 | 1.95× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 478.3 | 245.2 | 1.95× faster |
| arange | 3 elements | 258.5 | 132.4 | 1.95× faster |
| Output reuse: isnan | 512 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| Output reuse: isinf | 512 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| logical and | 3 elements | 252.8 | 129.3 | 1.96× faster |
| logical and | 1,024 elements | 1,001.5 | 511.8 | 1.96× faster |
| integer divmod | 3 elements, int64 | 563.6 | 288.0 | 1.96× faster |
| nanmin | 1,024 elements, finite/NaN | 1,809.5 | 923.0 | 1.96× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,550.0 | 1,300.0 | 1.96× faster |
| rint | 1,024 elements | 433.5 | 221.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,400.0 | 2,750.0 | 1.96× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 481.2 | 245.0 | 1.96× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 285.0 | 1.96× faster |
| unique | 1,024 elements | 12,337.0 | 6,278.4 | 1.96× faster |
| isinf | 3 elements | 256.5 | 130.5 | 1.97× faster |
| operator.xor | 1,024 elements | 484.0 | 246.0 | 1.97× faster |
| isscalar | 1,024 elements | 429.5 | 217.5 | 1.97× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 4,200.0 | 1.98× faster |
| Output reuse: copysign | 512 × 3, float64 | 950.0 | 480.0 | 1.98× faster |
| right shift | 1,024 elements | 521.7 | 263.5 | 1.98× faster |
| integer pow | 1,024 elements, int64 | 1,289.8 | 650.3 | 1.98× faster |
| integer power | 1,024 elements, int64 | 1,289.6 | 649.9 | 1.98× faster |
| isfinite | 3 elements | 260.0 | 131.0 | 1.98× faster |
| operator.left shift | 3 elements | 261.6 | 131.5 | 1.99× faster |
| hypot | 3 elements | 251.7 | 126.3 | 1.99× faster |
| full like | 1,024 elements | 803.5 | 402.5 | 2.00× faster |
| integer multiply | 1,024 elements, int64 | 761.3 | 381.2 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,000.0 | 3,000.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,400.0 | 2,700.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,400.0 | 2,700.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,400.0 | 2,700.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,200.0 | 5,100.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 450.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 4,200.0 | 2.00× faster |
| sqrt out | 8 elements | 240.0 | 120.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 250.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 350.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 150.0 | 2.00× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,560.0 | 1,780.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 320.0 | 160.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: log10 | 8 × 3, float64 | 360.0 | 180.0 | 2.00× faster |
| Output reuse: sign | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 399.9 | 2.00× faster |
| round.decimals | 3 elements | 1,447.5 | 722.5 | 2.00× faster |
| operator.floordiv | 3 elements | 259.5 | 129.3 | 2.01× faster |
| integer operator.subtract | 3 elements, int64 | 258.3 | 128.7 | 2.01× faster |
| integer operator.multiply | 3 elements, int64 | 261.7 | 130.2 | 2.01× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,650.0 | 4,800.0 | 2.01× faster |
| around.decimals | 3 elements | 1,489.0 | 738.0 | 2.02× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,900.0 | 4,900.0 | 2.02× faster |
| operator.right shift | 3 elements | 261.8 | 129.4 | 2.02× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 810.0 | 400.0 | 2.02× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,450.0 | 1,700.0 | 2.03× faster |
| squeeze | 1 × 16 × 64 | 239.5 | 118.0 | 2.03× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,240.0 | 610.0 | 2.03× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,050.0 | 1,500.0 | 2.03× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,750.0 | 3,300.0 | 2.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,250.0 | 1,100.0 | 2.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,250.0 | 1,100.0 | 2.05× faster |
| atleast 2d | 3 elements | 392.0 | 191.5 | 2.05× faster |
| Array method: min | 1,024 elements | 488.7 | 238.2 | 2.05× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,930.0 | 940.0 | 2.05× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,500.0 | 5,600.0 | 2.05× faster |
| Array protocol: pickle | 3 int64 elements | 3,172.8 | 1,543.3 | 2.06× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,700.0 | 5,200.0 | 2.06× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,500.0 | 5,100.0 | 2.06× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,300.0 | 5,000.0 | 2.06× faster |
| left shift | 1,024 elements | 503.6 | 244.3 | 2.06× faster |
| integer operator.power | 1,024 elements, int64 | 1,307.7 | 634.1 | 2.06× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 160.0 | 2.06× faster |
| Output reuse: arccos | 8 × 3, float64 | 330.0 | 160.0 | 2.06× faster |
| Output reuse: sign | 512 × 3, float64 | 990.0 | 480.0 | 2.06× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,350.0 | 1,620.0 | 2.07× faster |
| copy | 1,024 elements | 497.5 | 240.5 | 2.07× faster |
| linspace: dtype=float64 | 512 samples | 3,270.0 | 1,580.0 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| Output reuse: vecdot | 8 × 3, float64 | 580.0 | 280.0 | 2.07× faster |
| concatenate | 3 elements | 422.0 | 203.5 | 2.07× faster |
| repeat | 1,024 elements | 1,704.0 | 821.5 | 2.07× faster |
| operator.xor | 3 elements | 261.7 | 126.1 | 2.08× faster |
| atleast 2d | 1,024 elements | 398.5 | 192.0 | 2.08× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,550.0 | 4,600.0 | 2.08× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| Output reuse: power | 8 × 3, float64 | 540.0 | 260.0 | 2.08× faster |
| Output reuse: fmax | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,490.0 | 2,640.0 | 2.08× faster |
| integer operator.power | 3 elements, int64 | 258.8 | 124.4 | 2.08× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,180.0 | 3,930.0 | 2.08× faster |
| less | 1,024 elements | 583.8 | 280.3 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| Output reuse: isinf | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: isfinite | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 120.0 | 2.08× faster |
| less equal | 1,024 elements | 583.3 | 279.6 | 2.09× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,800.0 | 6,130.0 | 2.09× faster |
| Array method: max | 1,024 elements | 493.7 | 236.2 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,400.0 | 2.09× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,050.0 | 4,800.0 | 2.09× faster |
| integer operator.bitwise and | 3 elements, int64 | 260.7 | 124.3 | 2.10× faster |
| greater equal | 1,024 elements | 586.4 | 279.3 | 2.10× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,000.0 | 2.10× faster |
| Output reuse: sin | 8 × 3, float64 | 315.0 | 150.0 | 2.10× faster |
| greater | 1,024 elements | 588.3 | 280.1 | 2.10× faster |
| shape | 3 elements | 164.0 | 78.0 | 2.10× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 242.7 | 115.4 | 2.10× faster |
| normalize | 1,024 elements | 1,900.6 | 903.1 | 2.10× faster |
| equal | 1,024 elements | 589.4 | 279.5 | 2.11× faster |
| integer operator.bitwise or | 3 elements, int64 | 261.7 | 124.1 | 2.11× faster |
| shape | 1,024 elements | 164.5 | 78.0 | 2.11× faster |
| result type | 1,024 elements | 143.2 | 67.9 | 2.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| integer operator.remainder | 3 elements, int64 | 260.6 | 123.3 | 2.11× faster |
| result type | 3 elements | 143.3 | 67.7 | 2.12× faster |
| ones like | 1,024 elements | 940.0 | 444.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| operator.right shift | 1,024 elements | 538.4 | 253.6 | 2.12× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 800.0 | 2.12× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 850.0 | 400.0 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 850.0 | 400.0 | 2.12× faster |
| where(condition): 1d | 512 elements | 1,150.0 | 540.0 | 2.13× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 980.0 | 460.0 | 2.13× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,510.0 | 5,870.0 | 2.13× faster |
| Output reuse: fmin | 512 × 3, float64 | 810.0 | 380.0 | 2.13× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| minimum | 3 elements | 254.2 | 119.0 | 2.14× faster |
| sin | 3 elements | 237.8 | 111.3 | 2.14× faster |
| integer operator.multiply | 1,024 elements, int64 | 779.2 | 364.6 | 2.14× faster |
| arccos | 3 elements | 237.8 | 111.1 | 2.14× faster |
| maximum | 3 elements | 253.3 | 118.3 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 700.0 | 2.14× faster |
| integer negative | 1,024 elements, int64 | 403.2 | 187.4 | 2.15× faster |
| Output reuse: exp | 512 × 3, float64 | 3,230.0 | 1,500.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,400.0 | 3,900.0 | 2.15× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 560.0 | 260.0 | 2.15× faster |
| tan | 1,024 elements | 3,703.1 | 1,717.7 | 2.16× faster |
| cos | 3 elements | 234.0 | 108.2 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 650.0 | 300.0 | 2.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 300.0 | 2.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 300.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 3,000.0 | 2.17× faster |
| Output reuse: isnan | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| copy | 3 elements | 330.0 | 152.0 | 2.17× faster |
| integer operator.less equal | 3 elements, int64 | 264.3 | 121.7 | 2.17× faster |
| integer operator.equal | 3 elements, int64 | 262.6 | 120.9 | 2.17× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 630.0 | 290.0 | 2.17× faster |
| Output reuse: add | 512 × 3, float64 | 630.0 | 290.0 | 2.17× faster |
| Output reuse: divide | 8 × 3, float64 | 370.0 | 170.0 | 2.18× faster |
| linalg.norm | 1,024 elements | 1,207.2 | 553.9 | 2.18× faster |
| exp | 1,024 elements | 2,292.0 | 1,051.5 | 2.18× faster |
| integer add | 1,024 elements, int64 | 468.9 | 215.1 | 2.18× faster |
| integer negative | 3 elements, int64 | 229.2 | 105.1 | 2.18× faster |
| tan | 3 elements | 236.2 | 108.3 | 2.18× faster |
| integer operator.not equal | 3 elements, int64 | 263.8 | 120.8 | 2.18× faster |
| operator.left shift | 1,024 elements | 514.0 | 235.0 | 2.19× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 800.0 | 2.19× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 985.0 | 450.0 | 2.19× faster |
| integer operator.less | 3 elements, int64 | 266.3 | 121.6 | 2.19× faster |
| integer positive | 3 elements, int64 | 229.7 | 104.8 | 2.19× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,850.0 | 1,300.0 | 2.19× faster |
| integer operator.greater | 3 elements, int64 | 266.0 | 121.2 | 2.19× faster |
| bitwise not | 3 elements | 229.6 | 104.5 | 2.20× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,650.0 | 750.0 | 2.20× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| integer positive | 1,024 elements, int64 | 412.5 | 187.4 | 2.20× faster |
| ceil | 1,024 elements | 405.7 | 184.1 | 2.20× faster |
| expm1 | 1,024 elements | 3,012.5 | 1,365.5 | 2.21× faster |
| bitwise invert | 3 elements | 231.3 | 104.8 | 2.21× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,200.0 | 2.21× faster |
| integer operator.greater equal | 3 elements, int64 | 266.8 | 120.8 | 2.21× faster |
| invert | 3 elements | 231.1 | 104.6 | 2.21× faster |
| Output reuse: multiply | 512 × 3, float64 | 630.0 | 285.0 | 2.21× faster |
| concatenate | 1,024 elements | 870.0 | 393.5 | 2.21× faster |
| logical not | 3 elements | 230.7 | 104.3 | 2.21× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,360.0 | 1,970.0 | 2.21× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,550.0 | 1,600.0 | 2.22× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,000.0 | 450.0 | 2.22× faster |
| bitwise not | 1,024 elements | 414.1 | 185.9 | 2.23× faster |
| integer absolute | 3 elements, int64 | 230.8 | 103.6 | 2.23× faster |
| integer abs | 3 elements, int64 | 230.6 | 103.5 | 2.23× faster |
| bitwise invert | 1,024 elements | 414.8 | 186.0 | 2.23× faster |
| Output reuse: subtract | 512 × 3, float64 | 625.0 | 280.0 | 2.23× faster |
| floor | 1,024 elements | 409.2 | 183.3 | 2.23× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,700.0 | 2.24× faster |
| invert | 1,024 elements | 416.1 | 185.8 | 2.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,250.0 | 2.24× faster |
| positive | 3 elements | 232.6 | 103.6 | 2.25× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,000.0 | 445.0 | 2.25× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,990.0 | 1,330.0 | 2.25× faster |
| reshape | 1,024 elements | 443.0 | 197.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 899.9 | 400.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 800.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 399.9 | 2.25× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 290.5 | 129.0 | 2.25× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,190.0 | 2,300.0 | 2.26× faster |
| arctan | 1,024 elements | 3,577.0 | 1,585.0 | 2.26× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,850.0 | 1,700.0 | 2.26× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,100.0 | 2.27× faster |
| bool | scalar 1,024 | 180.0 | 79.0 | 2.28× faster |
| Arguments: interp period | 512 elements | 10,755.0 | 4,720.0 | 2.28× faster |
| bool | scalar 3 | 181.5 | 79.5 | 2.28× faster |
| Output reuse: cos | 512 × 3, float64 | 4,180.0 | 1,830.0 | 2.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,400.0 | 2,800.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 700.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 700.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 350.0 | 2.29× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 350.0 | 2.29× faster |
| sign | 3 elements | 237.4 | 103.6 | 2.29× faster |
| integer minimum | 3 elements, int64 | 247.3 | 107.8 | 2.29× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Output reuse: add | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Output reuse: subtract | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Output reuse: multiply | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Output reuse: round | 8 × 3, float64 | 620.0 | 270.0 | 2.30× faster |
| linspace: retstep=True | 512 samples | 3,035.0 | 1,320.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| integer maximum | 3 elements, int64 | 247.5 | 107.6 | 2.30× faster |
| cos | 1,024 elements | 2,834.0 | 1,230.4 | 2.30× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,250.0 | 6,600.1 | 2.31× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,250.0 | 5,300.0 | 2.31× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,020.0 | 440.0 | 2.32× faster |
| indices | 32 × 32 | 2,319.0 | 1,000.0 | 2.32× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 5,200.0 | 2.33× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,600.0 | 6,700.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 699.9 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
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
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 700.0 | 300.0 | 2.33× faster |
| Output reuse: fabs | 8 × 3, float64 | 280.0 | 120.0 | 2.33× faster |
| transpose | 1 × 3 | 282.5 | 121.0 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,200.0 | 6,500.0 | 2.34× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,700.0 | 6,700.0 | 2.34× faster |
| 2D vector absolute value | pre-existing rows | 231.6 | 98.8 | 2.34× faster |
| transpose | 16 × 64 | 282.5 | 120.5 | 2.34× faster |
| unravel index | 3 elements | 510.0 | 217.5 | 2.34× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 4,900.0 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,300.0 | 6,500.0 | 2.35× faster |
| count nonzero | 3 elements | 218.0 | 92.5 | 2.36× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| integer operator.negative | 1,024 elements, int64 | 424.9 | 180.2 | 2.36× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,700.0 | 2.36× faster |
| abs | 3 elements | 235.5 | 99.7 | 2.36× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,600.0 | 6,600.0 | 2.36× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,600.0 | 6,600.0 | 2.36× faster |
| Arguments: tobytes order | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| integer operator.add | 1,024 elements, int64 | 479.5 | 202.8 | 2.36× faster |
| absolute | 3 elements | 235.6 | 99.6 | 2.37× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,490.0 | 5,270.0 | 2.37× faster |
| prod | 1,024 elements | 2,135.0 | 900.0 | 2.37× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 3D vector absolute value | pre-existing rows | 236.8 | 99.6 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,400.0 | 6,450.0 | 2.39× faster |
| Array method: all | 1,024 elements | 1,147.1 | 480.1 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 2,300.0 | 2.39× faster |
| sqrt | 3 elements | 226.1 | 94.3 | 2.40× faster |
| linspace: dtype=bool | 512 samples | 3,695.0 | 1,540.0 | 2.40× faster |
| integer operator.positive | 1,024 elements, int64 | 430.0 | 179.2 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 750.0 | 2.40× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 250.0 | 2.40× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,000.0 | 2.40× faster |
| Output reuse: remainder | 8 × 3, float64 | 600.0 | 250.0 | 2.40× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 385.0 | 160.0 | 2.41× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,550.0 | 2,300.0 | 2.41× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,400.0 | 2.43× faster |
| arccos | 1,024 elements | 4,293.8 | 1,766.8 | 2.43× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| arcsin | 1,024 elements | 4,215.0 | 1,727.5 | 2.44× faster |
| Output reuse: sum | 512 × 3, float64 | 4,085.0 | 1,670.0 | 2.45× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,300.0 | 3,800.0 | 2.45× faster |
| Array method: min | 3 elements | 377.3 | 154.1 | 2.45× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,160.0 | 2,510.0 | 2.45× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| Arguments: index range | 512 × 3, float64 | 17,160.0 | 6,990.0 | 2.45× faster |
| nonzero | 3 elements | 382.0 | 155.5 | 2.46× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,400.0 | 2,600.0 | 2.46× faster |
| integer operator.negative | 3 elements, int64 | 239.8 | 97.3 | 2.46× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,500.0 | 2.47× faster |
| isclose | 1,024 elements | 10,668.0 | 4,316.5 | 2.47× faster |
| column stack | 1,024 elements | 2,263.0 | 915.0 | 2.47× faster |
| frombuffer.offset | 1,024 elements | 331.0 | 133.5 | 2.48× faster |
| integer operator.invert | 1,024 elements, int64 | 432.6 | 174.4 | 2.48× faster |
| Output reuse: left shift | 512 × 3, int64 | 670.0 | 270.0 | 2.48× faster |
| ceil | 3 elements | 230.3 | 92.8 | 2.48× faster |
| mod | 1,024 elements | 7,480.2 | 3,011.2 | 2.48× faster |
| where | 1,024 elements | 1,094.9 | 440.5 | 2.49× faster |
| negative | 3 elements | 235.9 | 94.9 | 2.49× faster |
| integer operator.invert | 3 elements, int64 | 241.3 | 97.0 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,200.0 | 4,100.0 | 2.49× faster |
| remainder | 1,024 elements | 7,491.8 | 3,009.3 | 2.49× faster |
| reshape | 3 elements | 446.5 | 179.0 | 2.49× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,430.0 | 2,975.0 | 2.50× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 2,200.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 400.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,250.0 | 900.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,300.0 | 920.0 | 2.50× faster |
| Output reuse: fmax | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Array method: max | 3 elements | 375.9 | 150.3 | 2.50× faster |
| frombuffer.offset | 3 elements | 330.5 | 132.0 | 2.50× faster |
| take | 1,024 elements | 2,435.5 | 972.5 | 2.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,350.0 | 2.52× faster |
| Output reuse: right shift | 512 × 3, int64 | 680.0 | 270.0 | 2.52× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,050.0 | 2.52× faster |
| fliplr | 3 elements | 262.5 | 104.0 | 2.52× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 3,600.0 | 2.53× faster |
| Arguments: tobytes order | 512 × 3, float64 | 910.0 | 360.0 | 2.53× faster |
| integer operator.positive | 3 elements, int64 | 241.2 | 95.3 | 2.53× faster |
| 2D vector unary plus | pre-existing rows | 241.5 | 95.4 | 2.53× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 5,800.0 | 2.53× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,350.0 | 2,500.0 | 2.54× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 2,200.0 | 2.55× faster |
| logical or | 1,024 elements | 1,003.7 | 394.1 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,700.0 | 3,800.0 | 2.55× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| integer operator.absolute | 3 elements, int64 | 238.4 | 93.2 | 2.56× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,500.0 | 2.56× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,250.0 | 4,000.0 | 2.56× faster |
| fliplr | 1,024 elements | 265.5 | 103.5 | 2.57× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,550.0 | 4,500.0 | 2.57× faster |
| floor | 3 elements | 235.0 | 91.5 | 2.57× faster |
| logical xor | 1,024 elements | 912.4 | 355.0 | 2.57× faster |
| 3D vector unary plus | pre-existing rows | 245.0 | 95.3 | 2.57× faster |
| variable-count repeat | 8 elements, int64, reversed | 900.0 | 350.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 350.0 | 2.57× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,600.0 | 4,500.0 | 2.58× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,800.0 | 3,800.0 | 2.58× faster |
| sum method: out | 8 × 4 × 3, float64 | 980.0 | 380.0 | 2.58× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,100.0 | 4,300.0 | 2.58× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,100.0 | 4,300.0 | 2.58× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 850.0 | 2.59× faster |
| Arguments: reshape copy | 512 × 3, float64 | 960.0 | 370.0 | 2.59× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,570.0 | 990.0 | 2.60× faster |
| sign | 1,024 elements | 942.1 | 362.8 | 2.60× faster |
| Output reuse: minimum | 8 × 3, float64 | 390.0 | 150.0 | 2.60× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,975.0 | 4,590.0 | 2.61× faster |
| linspace: dtype=int64 | 512 samples | 4,070.0 | 1,560.0 | 2.61× faster |
| divmod | 3 elements | 560.7 | 214.9 | 2.61× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,220.0 | 1,230.0 | 2.62× faster |
| Output reuse: sin | 512 × 3, float64 | 4,520.0 | 1,725.0 | 2.62× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,600.0 | 2,500.0 | 2.64× faster |
| int64 | scalar 3 | 198.0 | 75.0 | 2.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,400.0 | 2.64× faster |
| Array method: sum | 1,024 elements | 573.5 | 216.9 | 2.64× faster |
| integer true divide | 1,024 elements, int64 | 1,672.4 | 629.3 | 2.66× faster |
| int64 | scalar 1,024 | 198.0 | 74.5 | 2.66× faster |
| integer divide | 1,024 elements, int64 | 1,674.0 | 629.2 | 2.66× faster |
| intp | scalar 1,024 | 198.5 | 74.5 | 2.66× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 799.9 | 300.0 | 2.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 799.9 | 300.0 | 2.67× faster |
| variable-count repeat | 8 elements, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| Output reuse: maximum | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| Output reuse: fmin | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 506.6 | 189.8 | 2.67× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 532.2 | 199.3 | 2.67× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 5,600.0 | 2.68× faster |
| sinh | 1,024 elements | 4,915.5 | 1,834.5 | 2.68× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,900.0 | 2,200.0 | 2.68× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,000.0 | 4,100.0 | 2.68× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,140.0 | 2,660.0 | 2.68× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,450.0 | 2,400.0 | 2.69× faster |
| Array method: prod | 3 elements | 437.0 | 162.5 | 2.69× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 512.4 | 189.9 | 2.70× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,750.0 | 2,500.0 | 2.70× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,950.0 | 5,900.0 | 2.70× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,950.0 | 2,200.0 | 2.70× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,100.0 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,000.0 | 5,900.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,800.0 | 5,800.0 | 2.72× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 508.3 | 186.4 | 2.73× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 2,200.0 | 2.73× faster |
| array equiv | 3 elements | 1,058.0 | 387.5 | 2.73× faster |
| Output reuse: equal | 8 × 3, float64 | 410.0 | 150.0 | 2.73× faster |
| 2D vector addition | indexed row, tuple as right operand | 516.0 | 188.7 | 2.73× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,350.0 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,500.0 | 5,650.0 | 2.74× faster |
| matmul | 1,024 elements | 900.4 | 328.0 | 2.75× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 512.4 | 186.6 | 2.75× faster |
| 2D vector addition | indexed row, tuple as left operand | 511.5 | 186.1 | 2.75× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| diag | 32 elements | 977.5 | 355.0 | 2.75× faster |
| integer mod | 1,024 elements, int64 | 1,394.4 | 506.4 | 2.75× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,685.3 | 611.6 | 2.76× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 3,300.0 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,000.0 | 5,800.0 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,450.0 | 5,600.0 | 2.76× faster |
| integer remainder | 1,024 elements, int64 | 1,395.3 | 504.8 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,500.0 | 5,600.0 | 2.77× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,340.0 | 4,090.0 | 2.77× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,100.0 | 2,200.0 | 2.77× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,100.0 | 2,200.0 | 2.77× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 532.8 | 192.1 | 2.77× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,800.0 | 2,450.0 | 2.78× faster |
| allclose | 1,024 elements | 11,725.0 | 4,222.5 | 2.78× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,300.0 | 5,500.0 | 2.78× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 5,100.0 | 2.78× faster |
| Output reuse: copysign | 8 × 3, float64 | 390.0 | 140.0 | 2.79× faster |
| 3D vector addition | indexed row, tuple as right operand | 532.0 | 190.9 | 2.79× faster |
| 3D vector negation | pre-existing rows | 245.3 | 88.0 | 2.79× faster |
| unravel index | 1,024 elements | 1,933.5 | 693.5 | 2.79× faster |
| sort | 3 elements, non-monotonic | 563.5 | 201.5 | 2.80× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,600.0 | 2,000.0 | 2.80× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,600.0 | 2,000.0 | 2.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 250.0 | 2.80× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 250.0 | 2.80× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 5,000.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 700.0 | 250.0 | 2.80× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 560.0 | 200.0 | 2.80× faster |
| empty like | 1,024 elements | 333.5 | 119.0 | 2.80× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,650.0 | 3,800.0 | 2.80× faster |
| intp | scalar 3 | 209.0 | 74.5 | 2.81× faster |
| linspace: endpoint=False | 512 samples | 2,835.0 | 1,010.0 | 2.81× faster |
| where(condition): 2d | 512 × 2 | 4,300.0 | 1,530.0 | 2.81× faster |
| array equiv | 1,024 elements | 1,486.5 | 528.5 | 2.81× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 529.5 | 188.2 | 2.81× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 3,800.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,700.0 | 2.82× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,080.0 | 1,090.0 | 2.83× faster |
| 2D vector negation | pre-existing rows | 246.2 | 87.0 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,950.0 | 2,100.0 | 2.83× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 2,400.0 | 2.83× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 850.0 | 300.0 | 2.83× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 850.0 | 300.0 | 2.83× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 850.0 | 300.0 | 2.83× faster |
| Array method: any | 3 elements | 728.5 | 257.0 | 2.83× faster |
| Arguments: index range | 8 × 3, float64 | 1,250.0 | 440.0 | 2.84× faster |
| Output reuse: var | 512 × 3, float64 | 13,125.0 | 4,620.0 | 2.84× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 536.2 | 188.7 | 2.84× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 256.5 | 90.0 | 2.85× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,340.0 | 820.0 | 2.85× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 1,750.0 | 2.86× faster |
| Output reuse: less | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,435.0 | 4,700.0 | 2.86× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,408.4 | 492.2 | 2.86× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,600.0 | 2,300.0 | 2.87× faster |
| array equal | 1,024 elements | 1,300.5 | 453.0 | 2.87× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,100.0 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,400.0 | 2.88× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,200.0 | 2.88× faster |
| Arguments: reshape copy | 8 × 3, float64 | 690.0 | 240.0 | 2.88× faster |
| 3D vector addition | indexed row, tuple as left operand | 539.9 | 187.0 | 2.89× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 925.0 | 320.0 | 2.89× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 523.9 | 181.2 | 2.89× faster |
| diag | 3 elements | 753.0 | 260.0 | 2.90× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 1,450.0 | 2.90× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,480.0 | 1,545.0 | 2.90× faster |
| 2D vector addition | existing row, tuple as left operand | 417.0 | 143.8 | 2.90× faster |
| log | 1,024 elements | 3,125.5 | 1,077.5 | 2.90× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 550.0 | 2.91× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,200.0 | 2.92× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,080.0 | 370.0 | 2.92× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,220.0 | 760.0 | 2.92× faster |
| matmul | 3 elements | 462.2 | 158.2 | 2.92× faster |
| eye | 32 × 32 | 1,015.5 | 347.5 | 2.92× faster |
| eye | 2 × 2 | 709.0 | 242.5 | 2.92× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,310.0 | 790.0 | 2.92× faster |
| array equal | 3 elements | 916.5 | 313.0 | 2.93× faster |
| Output reuse: not equal | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| Output reuse: less equal | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| Output reuse: greater | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| Output reuse: greater equal | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| Output reuse: clip | 8 × 3, float64 | 1,260.0 | 430.0 | 2.93× faster |
| Output reuse: log | 512 × 3, float64 | 4,520.0 | 1,540.0 | 2.94× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,350.0 | 800.0 | 2.94× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 527.8 | 179.2 | 2.95× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,950.0 | 1,000.0 | 2.95× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,610.0 | 545.0 | 2.95× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,265.0 | 4,490.0 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,200.0 | 2.95× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,500.0 | 2,200.0 | 2.95× faster |
| log1p | 1,024 elements | 4,848.0 | 1,639.0 | 2.96× faster |
| clip | 1,024 elements | 1,916.6 | 647.8 | 2.96× faster |
| squared distance | 1,024 elements | 1,339.4 | 452.2 | 2.96× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,215.0 | 4,460.0 | 2.96× faster |
| log2 | 1,024 elements | 3,194.5 | 1,078.0 | 2.96× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,000.0 | 2.97× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,810.0 | 610.0 | 2.97× faster |
| Array method: astype | 1,024 elements | 629.3 | 212.0 | 2.97× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 26,035.0 | 8,770.0 | 2.97× faster |
| Arguments: var correction | 512 × 3, float64 | 13,300.0 | 4,480.0 | 2.97× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,070.0 | 2,380.0 | 2.97× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 3,995.0 | 1,340.0 | 2.98× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,790.0 | 600.0 | 2.98× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,814.5 | 3,956.5 | 2.99× faster |
| 2D vector addition | existing row, tuple as right operand | 416.5 | 139.3 | 2.99× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 414.8 | 138.5 | 2.99× faster |
| random.rand | 3 elements | 391.0 | 130.5 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 750.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 800.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 100.0 | 3.00× faster |
| in-place power | 3 elements | 300.0 | 100.0 | 3.00× faster |
| in-place bitwise xor | 3 elements | 600.0 | 200.0 | 3.00× faster |
| Arguments: take clip | 8 × 3, float64 | 690.0 | 230.0 | 3.00× faster |
| vstack | 1,024 elements | 1,914.5 | 637.0 | 3.01× faster |
| outer | 1,024 elements | 7,404.5 | 2,461.5 | 3.01× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,005.0 | 1,330.0 | 3.01× faster |
| column stack | 3 elements | 1,304.0 | 432.5 | 3.02× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 555.3 | 183.8 | 3.02× faster |
| 2D vector subtraction | existing row, tuple as right operand | 415.6 | 137.5 | 3.02× faster |
| arctan2 | 1,024 elements | 8,657.5 | 2,862.4 | 3.02× faster |
| Arguments: index tuple | 8 × 3, float64 | 940.0 | 310.0 | 3.03× faster |
| trace | 32 × 32 | 705.5 | 232.5 | 3.03× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 551.8 | 181.8 | 3.04× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,520.0 | 500.0 | 3.04× faster |
| Arguments: searchsorted right | 8 elements | 640.0 | 210.0 | 3.05× faster |
| Output reuse: std | 512 × 3, float64 | 13,660.0 | 4,480.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,800.0 | 1,900.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,800.0 | 1,900.0 | 3.05× faster |
| 2D vector subtraction | existing row, tuple as left operand | 415.9 | 135.8 | 3.06× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 430.0 | 140.0 | 3.07× faster |
| random.rand | 1,024 elements | 3,773.0 | 1,227.5 | 3.07× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 800.0 | 260.0 | 3.08× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,000.0 | 3.10× faster |
| isneginf | 1,024 elements | 1,294.5 | 416.5 | 3.11× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,850.0 | 2,200.0 | 3.11× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,545.0 | 495.0 | 3.12× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,310.0 | 740.0 | 3.12× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 424.8 | 135.8 | 3.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 1,500.0 | 3.13× faster |
| Arguments: index tuple | 512 × 3, float64 | 940.0 | 300.0 | 3.13× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,660.0 | 1,480.0 | 3.15× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,210.0 | 700.0 | 3.16× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,000.0 | 1,900.0 | 3.16× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,000.0 | 1,900.0 | 3.16× faster |
| Output reuse: positive | 512 × 3, float64 | 790.0 | 250.0 | 3.16× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 950.0 | 300.0 | 3.17× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,100.0 | 3.18× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,720.0 | 4,310.0 | 3.18× faster |
| Arguments: fromiter count | 512 Python integers | 7,010.0 | 2,200.0 | 3.19× faster |
| 3D vector addition | existing row, tuple as right operand | 447.3 | 140.3 | 3.19× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,775.0 | 4,320.0 | 3.19× faster |
| Arguments: std correction | 512 × 3, float64 | 13,810.0 | 4,330.0 | 3.19× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 446.9 | 140.0 | 3.19× faster |
| 3D vector addition | existing row, tuple as left operand | 438.5 | 137.3 | 3.19× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 421.6 | 132.0 | 3.19× faster |
| 3D vector subtraction | existing row, tuple as right operand | 446.1 | 139.6 | 3.20× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 250.0 | 3.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 250.0 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 800.0 | 250.0 | 3.20× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 440.5 | 137.6 | 3.20× faster |
| trace | 1 × 3 | 691.5 | 216.0 | 3.20× faster |
| Output reuse: hypot | 8 × 3, float64 | 450.0 | 140.0 | 3.21× faster |
| Output reuse: left shift | 8 × 3, int64 | 450.0 | 140.0 | 3.21× faster |
| operator.matmul | 1,024 elements | 929.0 | 289.0 | 3.21× faster |
| vstack | 3 elements | 1,384.0 | 429.0 | 3.23× faster |
| 3D vector subtraction | existing row, tuple as left operand | 444.6 | 137.7 | 3.23× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,260.0 | 390.0 | 3.23× faster |
| determinant | 32 × 32 | 6,332.1 | 1,956.5 | 3.24× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 414.7 | 128.1 | 3.24× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,410.0 | 1,360.0 | 3.24× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,300.0 | 400.0 | 3.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,300.0 | 400.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 200.0 | 3.25× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,200.0 | 6,200.0 | 3.26× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 436.5 | 133.8 | 3.26× faster |
| diff | 1,024 elements | 1,541.5 | 472.5 | 3.26× faster |
| Arguments: take wrap | 8 × 3, float64 | 720.0 | 220.0 | 3.27× faster |
| linalg.det | 32 × 32 | 6,342.1 | 1,930.5 | 3.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,600.0 | 1,700.0 | 3.29× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,000.0 | 3.30× faster |
| integer true divide | 3 elements, int64 | 525.9 | 159.1 | 3.31× faster |
| fromiter | 1,024 elements | 13,602.0 | 4,106.0 | 3.31× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 430.7 | 129.9 | 3.32× faster |
| diff | 3 elements | 1,281.5 | 386.0 | 3.32× faster |
| integer divide | 3 elements, int64 | 533.4 | 160.5 | 3.32× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 19,950.0 | 6,000.0 | 3.33× faster |
| random.uniform | 1,024 elements | 4,586.0 | 1,376.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,000.0 | 3,900.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| in-place left shift | 3 elements | 500.0 | 150.0 | 3.33× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,300.0 | 390.0 | 3.33× faster |
| count nonzero | 1,024 elements | 577.0 | 173.0 | 3.34× faster |
| rollaxis | 1 × 3 | 507.5 | 152.0 | 3.34× faster |
| stack | 1,024 elements | 1,793.6 | 536.2 | 3.35× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,740.0 | 520.0 | 3.35× faster |
| cumprod | 1,024 elements | 4,262.2 | 1,272.3 | 3.35× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,885.0 | 560.0 | 3.37× faster |
| positive | 1,024 elements | 633.8 | 188.0 | 3.37× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,720.0 | 510.0 | 3.37× faster |
| dot | 1,024 elements | 811.8 | 239.9 | 3.38× faster |
| Output reuse: right shift | 8 × 3, int64 | 440.0 | 130.0 | 3.38× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 432.3 | 127.6 | 3.39× faster |
| rollaxis | 16 × 64 | 515.5 | 152.0 | 3.39× faster |
| meshgrid | two 32-element vectors | 6,975.0 | 2,053.0 | 3.40× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 1,000.0 | 3.40× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 999.9 | 3.40× faster |
| take | 3 elements | 622.5 | 183.0 | 3.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,000.0 | 3,800.0 | 3.42× faster |
| integer operator.matmul | 3 elements, int64 | 466.1 | 136.2 | 3.42× faster |
| inner | 1,024 elements | 942.0 | 275.0 | 3.43× faster |
| Output reuse: mean | 512 × 3, float64 | 5,250.0 | 1,530.0 | 3.43× faster |
| Arguments: unique equal nan | 512 elements | 7,730.0 | 2,250.0 | 3.44× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,850.0 | 1,700.0 | 3.44× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,800.0 | 1,100.0 | 3.45× faster |
| Array protocol: iter | 3 int64 elements | 390.9 | 112.8 | 3.47× faster |
| ix  | 1,024 elements | 1,458.1 | 420.0 | 3.47× faster |
| broadcast arrays | 1,024 elements | 824.5 | 237.0 | 3.48× faster |
| vecdot | 3 elements | 439.0 | 126.0 | 3.48× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,230.0 | 1,210.0 | 3.50× faster |
| broadcast arrays | 3 elements | 824.0 | 235.5 | 3.50× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,500.0 | 3,000.0 | 3.50× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,500.0 | 3,000.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise and | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise xor | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place left shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place right shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| identity | 32 × 32 | 1,325.0 | 378.5 | 3.50× faster |
| moveaxis | 1 × 3 | 1,661.0 | 472.5 | 3.52× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,690.0 | 480.0 | 3.52× faster |
| sin | 1,024 elements | 4,100.6 | 1,164.0 | 3.52× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 850.0 | 3.53× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,030.0 | 1,990.0 | 3.53× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 2,600.0 | 3.54× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| all | 1,024 elements | 1,552.6 | 437.9 | 3.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,800.0 | 1,350.0 | 3.56× faster |
| moveaxis | 16 × 64 | 1,685.5 | 472.5 | 3.57× faster |
| Array protocol: iter | 1,024 int64 elements | 19,200.0 | 5,381.6 | 3.57× faster |
| ravel multi index | 3 elements | 642.5 | 180.0 | 3.57× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,609.0 | 5,490.7 | 3.57× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 950.0 | 3.58× faster |
| Arguments: astype dtype | 512 × 3, float64 | 895.0 | 250.0 | 3.58× faster |
| argmax | 1,024 elements | 1,185.0 | 331.0 | 3.58× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 860.0 | 240.0 | 3.58× faster |
| Output reuse: prod | 512 × 3, float64 | 3,835.0 | 1,070.0 | 3.58× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 900.0 | 250.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| Arguments: full like shape | 8 × 3, float64 | 810.0 | 225.0 | 3.60× faster |
| Output reuse: argmax | 8 × 3, float64 | 650.0 | 180.0 | 3.61× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,450.0 | 400.0 | 3.62× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,450.0 | 400.0 | 3.62× faster |
| arcsinh | 1,024 elements | 6,708.5 | 1,839.5 | 3.65× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| distance | 1,024 elements | 1,806.6 | 492.1 | 3.67× faster |
| cross | 1,024 × 3 | 16,592.0 | 4,516.4 | 3.67× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 2,500.0 | 3.68× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,805.0 | 2,660.0 | 3.69× faster |
| squared length | 1,024 elements | 848.6 | 230.1 | 3.69× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,125.0 | 305.0 | 3.69× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,800.0 | 1,300.0 | 3.69× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,110.0 | 300.0 | 3.70× faster |
| flatnonzero | 3 elements | 771.0 | 208.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,300.0 | 350.0 | 3.71× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,600.0 | 700.0 | 3.71× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,600.0 | 700.0 | 3.71× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 1,050.0 | 3.71× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,085.0 | 560.0 | 3.72× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,640.0 | 440.0 | 3.73× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 2,600.0 | 3.73× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,575.0 | 420.0 | 3.75× faster |
| Output reuse: argmin | 8 × 3, float64 | 640.0 | 170.0 | 3.76× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,300.0 | 610.0 | 3.77× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,310.0 | 1,670.0 | 3.78× faster |
| integer operator.true divide | 3 elements, int64 | 536.5 | 141.9 | 3.78× faster |
| ix  | 3 elements | 1,466.5 | 387.8 | 3.78× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,650.0 | 700.0 | 3.79× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,780.0 | 470.0 | 3.79× faster |
| Arguments: take clip | 512 × 3, float64 | 3,680.0 | 970.0 | 3.79× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,290.0 | 340.0 | 3.79× faster |
| full like | 3 elements | 625.0 | 164.5 | 3.80× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 570.0 | 150.0 | 3.80× faster |
| degrees | 1,024 elements | 1,193.3 | 313.9 | 3.80× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,635.0 | 430.0 | 3.80× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 800.0 | 210.0 | 3.81× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,870.0 | 490.0 | 3.82× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,100.0 | 3.82× faster |
| rad2deg | 1,024 elements | 1,196.4 | 313.3 | 3.82× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,660.0 | 1,220.0 | 3.82× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 880.0 | 230.0 | 3.83× faster |
| broadcast shapes | 3 elements | 794.0 | 207.5 | 3.83× faster |
| where | 3 elements | 485.3 | 126.7 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| Output reuse: stack | 8 × 3, float64 | 1,610.0 | 420.0 | 3.83× faster |
| broadcast shapes | 1,024 elements | 796.5 | 207.5 | 3.84× faster |
| full | 3 elements | 480.5 | 125.0 | 3.84× faster |
| identity | 2 × 2 | 1,037.5 | 269.5 | 3.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| Arguments: ones like shape | 8 × 3, float64 | 810.0 | 210.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 900.0 | 3.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,350.0 | 600.0 | 3.92× faster |
| stack | 3 elements | 1,346.8 | 343.7 | 3.92× faster |
| Array protocol: repr | 1,024 int64 elements | 15,728.0 | 3,995.1 | 3.94× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,850.0 | 2,500.0 | 3.94× faster |
| interp.unordered | 3 elements | 646.5 | 164.0 | 3.94× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,550.0 | 900.0 | 3.94× faster |
| unique: return index | 512 elements | 13,200.0 | 3,330.0 | 3.96× faster |
| isposinf | 1,024 elements | 1,646.5 | 414.0 | 3.98× faster |
| around | 1,024 elements | 849.0 | 213.0 | 3.99× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 350.0 | 4.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 350.0 | 4.00× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,160.0 | 540.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 250.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| searchsorted | 3 elements | 600.0 | 148.5 | 4.04× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,620.0 | 400.0 | 4.05× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,250.0 | 800.0 | 4.06× faster |
| sin out | 512 elements | 2,730.0 | 670.0 | 4.07× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,755.0 | 430.0 | 4.08× faster |
| ptp | 1,024 elements | 1,593.5 | 388.5 | 4.10× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 780.0 | 190.0 | 4.11× faster |
| Array method: sum | 3 elements | 370.1 | 90.0 | 4.11× faster |
| operator.matmul | 3 elements | 492.0 | 119.5 | 4.12× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,460.0 | 1,320.0 | 4.14× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,120.0 | 270.0 | 4.15× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,700.0 | 3,300.0 | 4.15× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,250.0 | 300.0 | 4.17× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,735.0 | 415.0 | 4.18× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,100.0 | 500.0 | 4.20× faster |
| hypot | 1,024 elements | 3,029.4 | 718.4 | 4.22× faster |
| cumsum | 1,024 elements | 4,254.5 | 1,007.5 | 4.22× faster |
| repeat | 3 elements | 591.0 | 139.5 | 4.24× faster |
| Array method: mean | 1,024 elements | 1,582.0 | 372.5 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 850.0 | 200.0 | 4.25× faster |
| Array method: all | 3 elements | 638.2 | 149.6 | 4.27× faster |
| interp | 3 elements | 657.0 | 153.5 | 4.28× faster |
| Array protocol: contains | 1,024 int64 elements | 1,110.8 | 259.4 | 4.28× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 699.9 | 4.29× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,150.0 | 500.0 | 4.30× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| log10 | 1,024 elements | 4,695.5 | 1,080.5 | 4.35× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| round | 1,024 elements | 802.8 | 183.9 | 4.37× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 400.0 | 4.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,190.0 | 500.0 | 4.38× faster |
| hstack | 1,024 elements | 1,415.4 | 322.4 | 4.39× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 750.0 | 4.40× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 500.0 | 4.40× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 3,050.0 | 4.43× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,830.0 | 1,540.0 | 4.44× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,375.0 | 310.0 | 4.44× faster |
| argmin | 3 elements | 654.5 | 147.5 | 4.44× faster |
| 2D vector cross product | pre-existing rows | 313.4 | 70.3 | 4.46× faster |
| broadcast to | 3 elements | 1,491.5 | 333.5 | 4.47× faster |
| expand dims | 3 elements | 1,026.5 | 229.5 | 4.47× faster |
| expand dims | 1,024 elements | 1,026.5 | 229.0 | 4.48× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,020.0 | 6,920.0 | 4.48× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,350.0 | 300.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,350.0 | 300.0 | 4.50× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 600.0 | 4.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 900.0 | 200.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| broadcast to | 1,024 elements | 1,498.0 | 332.0 | 4.51× faster |
| nansum | 1,024 elements, finite/NaN | 4,404.0 | 975.0 | 4.52× faster |
| argmax | 3 elements | 663.5 | 145.5 | 4.56× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,650.0 | 800.0 | 4.56× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,430.0 | 6,865.0 | 4.58× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,550.0 | 555.0 | 4.59× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 500.0 | 4.60× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,215.0 | 480.0 | 4.61× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,810.0 | 5,960.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,540.0 | 330.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,570.0 | 550.0 | 4.67× faster |
| fabs | 1,024 elements | 1,533.5 | 327.0 | 4.69× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,390.0 | 720.0 | 4.71× faster |
| interp.unordered | 1,024 elements | 49,790.5 | 10,561.0 | 4.71× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,250.0 | 900.0 | 4.72× faster |
| ravel multi index | 1,024 elements | 3,678.0 | 778.0 | 4.73× faster |
| std | 1,024 elements | 5,889.0 | 1,243.0 | 4.74× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,520.0 | 320.0 | 4.75× faster |
| sum | 1,024 elements | 1,082.6 | 226.6 | 4.78× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,890.0 | 2,070.0 | 4.78× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,400.0 | 710.0 | 4.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,450.0 | 300.0 | 4.83× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,450.0 | 300.0 | 4.83× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,450.0 | 300.0 | 4.83× faster |
| array split | 1,024 elements | 3,817.0 | 789.5 | 4.83× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,905.0 | 600.0 | 4.84× faster |
| meshgrid | two 3-element vectors | 6,347.0 | 1,310.0 | 4.85× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,890.0 | 2,040.0 | 4.85× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,555.0 | 5,890.0 | 4.85× faster |
| inner | 3 elements | 514.0 | 106.0 | 4.85× faster |
| around | 3 elements | 660.5 | 136.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 350.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 350.0 | 4.86× faster |
| argsort | 3 elements, non-monotonic | 757.5 | 155.0 | 4.89× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,400.0 | 1,100.0 | 4.91× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,400.0 | 1,100.0 | 4.91× faster |
| array split | 3 elements | 3,233.5 | 657.0 | 4.92× faster |
| Output reuse: stack | 512 × 3, float64 | 4,480.0 | 910.0 | 4.92× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,730.0 | 960.0 | 4.93× faster |
| Array method: any | 1,024 elements | 1,227.5 | 248.5 | 4.94× faster |
| zeros like | 1,024 elements | 848.0 | 169.9 | 4.99× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 600.0 | 5.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 400.0 | 5.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,500.0 | 500.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,500.0 | 300.0 | 5.00× faster |
| in-place mod | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place right shift | 3 elements | 500.0 | 100.0 | 5.00× faster |
| amin | 1,024 elements | 971.3 | 194.2 | 5.00× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,165.0 | 5,030.0 | 5.00× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,655.0 | 330.0 | 5.02× faster |
| amax | 1,024 elements | 963.4 | 191.7 | 5.03× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,255.0 | 5,020.0 | 5.03× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,380.0 | 470.0 | 5.06× faster |
| split | 1,024 elements | 4,391.5 | 865.5 | 5.07× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,050.0 | 600.0 | 5.08× faster |
| Output reuse: amin | 8 × 3, float64 | 1,280.0 | 250.0 | 5.12× faster |
| nonzero | 1,024 elements | 2,960.5 | 578.0 | 5.12× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 6,775.0 | 1,320.0 | 5.13× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,700.0 | 5.15× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,700.0 | 5.15× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,700.0 | 5.15× faster |
| split | 3 elements | 3,788.5 | 735.5 | 5.15× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,860.0 | 555.0 | 5.15× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,775.0 | 5,000.0 | 5.16× faster |
| Output reuse: amax | 8 × 3, float64 | 1,290.0 | 250.0 | 5.16× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,550.0 | 300.0 | 5.17× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,485.0 | 1,060.0 | 5.17× faster |
| zeros like: dtype=int | 512 elements | 880.0 | 170.0 | 5.18× faster |
| zeros like: dtype=float | 512 elements | 880.0 | 170.0 | 5.18× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,860.0 | 4,980.0 | 5.19× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| zeros like: dtype=bool | 8 elements | 730.0 | 140.0 | 5.21× faster |
| flatnonzero | 1,024 elements | 3,339.5 | 637.0 | 5.24× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,100.0 | 400.0 | 5.25× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,200.0 | 800.0 | 5.25× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,745.0 | 5,060.0 | 5.29× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,850.0 | 350.0 | 5.29× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,700.0 | 5,050.0 | 5.29× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,000.0 | 5.30× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,000.0 | 5.30× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,000.0 | 5.30× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,800.0 | 2,600.0 | 5.31× faster |
| array | 1,024 elements | 20,980.5 | 3,947.3 | 5.32× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 600.0 | 5.33× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,400.1 | 2,700.0 | 5.33× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,490.0 | 840.0 | 5.35× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,600.0 | 5.35× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,895.0 | 5,030.0 | 5.35× faster |
| zeros like: dtype=int | 8 elements | 750.0 | 140.0 | 5.36× faster |
| 3D vector dot product | pre-existing rows | 382.8 | 71.3 | 5.37× faster |
| dot | 3 elements | 385.7 | 71.8 | 5.37× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,080.0 | 5,010.0 | 5.41× faster |
| Array method: mean | 3 elements | 1,333.0 | 246.0 | 5.42× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,100.0 | 2,600.0 | 5.42× faster |
| interp | 1,024 elements | 4,790.0 | 880.0 | 5.44× faster |
| 2D vector dot product | pre-existing rows | 383.5 | 70.4 | 5.45× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,650.0 | 5.47× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,500.0 | 1,000.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 600.0 | 5.50× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,350.0 | 2,600.0 | 5.52× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,450.0 | 2,600.0 | 5.56× faster |
| argwhere | 1,024 elements | 3,962.3 | 711.1 | 5.57× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,600.0 | 5.58× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 950.0 | 5.58× faster |
| Output reuse: logical and | 8 × 3, float64 | 950.0 | 170.0 | 5.59× faster |
| bincount | 1,024 elements | 1,547.5 | 276.5 | 5.60× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 250.0 | 5.60× faster |
| zeros like: dtype=float | 8 elements | 730.0 | 130.0 | 5.62× faster |
| argmin | 1,024 elements | 1,177.5 | 209.5 | 5.62× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,250.0 | 400.0 | 5.62× faster |
| deg2rad | 1,024 elements | 1,195.4 | 211.5 | 5.65× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,700.0 | 2,600.0 | 5.65× faster |
| round | 3 elements | 598.3 | 105.8 | 5.66× faster |
| Output reuse: radians | 512 × 3, float64 | 1,640.0 | 290.0 | 5.66× faster |
| radians | 1,024 elements | 1,194.8 | 211.2 | 5.66× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| zeros like: dtype=bool | 512 elements | 800.0 | 140.0 | 5.71× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,230.0 | 390.0 | 5.72× faster |
| Output reuse: logical xor | 8 × 3, float64 | 920.0 | 160.0 | 5.75× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,310.0 | 570.0 | 5.81× faster |
| Output reuse: logical or | 8 × 3, float64 | 930.0 | 160.0 | 5.81× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,560.0 | 440.0 | 5.82× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,750.0 | 300.0 | 5.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 600.0 | 5.83× faster |
| ones like | 3 elements | 742.0 | 127.0 | 5.84× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,575.0 | 440.0 | 5.85× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 900.0 | 5.89× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 1,000.0 | 5.90× faster |
| Output reuse: sum | 8 × 3, float64 | 1,180.0 | 200.0 | 5.90× faster |
| searchsorted | 1,024 elements | 9,502.5 | 1,586.5 | 5.99× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,800.0 | 300.0 | 6.00× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,080.0 | 180.0 | 6.00× faster |
| ones | 3 elements | 527.1 | 87.2 | 6.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,650.0 | 600.0 | 6.08× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,970.0 | 3,445.0 | 6.09× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,040.0 | 170.0 | 6.12× faster |
| unique: return index | 8 elements | 2,755.0 | 450.0 | 6.12× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,320.0 | 215.0 | 6.14× faster |
| Arguments: interp period | 8 elements | 5,940.0 | 965.0 | 6.16× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| diagflat | 32 elements | 2,576.0 | 415.0 | 6.21× faster |
| random.uniform | 3 elements | 1,063.0 | 170.0 | 6.25× faster |
| ptp | 3 elements | 1,345.0 | 215.0 | 6.26× faster |
| Arguments: unique options | 512 elements | 20,685.0 | 3,290.0 | 6.29× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 300.0 | 6.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| Output reuse: prod | 8 × 3, float64 | 1,140.0 | 180.0 | 6.33× faster |
| random.randint | 1,024 elements | 8,124.0 | 1,280.5 | 6.34× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,690.0 | 420.0 | 6.40× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,475.0 | 230.0 | 6.41× faster |
| Output reuse: all | 8 × 3, float64 | 1,190.0 | 185.0 | 6.43× faster |
| mean | 1,024 elements | 1,821.0 | 283.0 | 6.43× faster |
| cumsum | 3 elements | 866.5 | 133.5 | 6.49× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 800.0 | 6.50× faster |
| prod | 3 elements | 885.0 | 134.5 | 6.58× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 500.0 | 6.60× faster |
| outer | 3 elements | 1,194.5 | 179.5 | 6.65× faster |
| any | 3 elements | 1,138.5 | 171.0 | 6.66× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 450.0 | 6.67× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,800.0 | 270.0 | 6.67× faster |
| Output reuse: take | 8 × 3, float64 | 1,000.0 | 150.0 | 6.67× faster |
| tile | 1,024 elements | 2,154.5 | 321.0 | 6.71× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,640.0 | 1,130.0 | 6.76× faster |
| isneginf | 3 elements | 861.0 | 127.0 | 6.78× faster |
| squared length | 3 elements | 422.4 | 61.8 | 6.83× faster |
| 3D vector squared length | pre-existing rows | 424.9 | 62.1 | 6.84× faster |
| hstack | 3 elements | 960.4 | 140.1 | 6.86× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,790.5 | 1,986.0 | 6.94× faster |
| 2D vector squared length | pre-existing rows | 421.3 | 60.6 | 6.95× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,100.0 | 300.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 300.0 | 7.00× faster |
| Arguments: index memoryview | 8 × 3, float64 | 980.0 | 140.0 | 7.00× faster |
| diagflat | 3 elements | 2,235.0 | 317.5 | 7.04× faster |
| interp.periodic | 3 elements | 5,648.5 | 800.5 | 7.06× faster |
| Output reuse: any | 8 × 3, float64 | 1,200.0 | 170.0 | 7.06× faster |
| zeros like | 3 elements | 684.0 | 96.8 | 7.07× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,545.0 | 360.0 | 7.07× faster |
| clip | 3 elements | 1,183.9 | 167.4 | 7.07× faster |
| Output reuse: isneginf | 8 × 3, float64 | 860.0 | 120.0 | 7.17× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,600.0 | 360.0 | 7.22× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,450.0 | 200.0 | 7.25× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,240.0 | 170.0 | 7.29× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,630.0 | 1,455.0 | 7.31× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,950.0 | 400.0 | 7.38× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 500.0 | 7.40× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,185.0 | 160.0 | 7.41× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,695.0 | 1,700.0 | 7.47× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,950.0 | 1,600.0 | 7.47× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,950.0 | 1,600.0 | 7.47× faster |
| linspace: dtype=float64 | 8 samples | 2,765.0 | 370.0 | 7.47× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,360.0 | 1,650.0 | 7.49× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,650.0 | 220.0 | 7.50× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,415.0 | 1,650.0 | 7.52× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 700.0 | 7.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 700.0 | 7.57× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,025.0 | 135.0 | 7.59× faster |
| linspace: dtype=int64 | 8 samples | 3,190.0 | 420.0 | 7.60× faster |
| indices | 2 × 2 | 1,530.0 | 198.5 | 7.71× faster |
| cumprod | 3 elements | 808.7 | 104.2 | 7.76× faster |
| amin | 3 elements | 844.9 | 108.5 | 7.79× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,180.0 | 150.0 | 7.87× faster |
| amax | 3 elements | 844.1 | 107.3 | 7.87× faster |
| linspace: dtype=bool | 8 samples | 2,970.0 | 370.0 | 8.03× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,740.0 | 210.0 | 8.29× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,290.0 | 155.0 | 8.32× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 300.0 | 8.33× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,180.0 | 260.0 | 8.38× faster |
| Output reuse: take | 512 × 3, float64 | 3,440.0 | 410.0 | 8.39× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,100.0 | 250.0 | 8.40× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,550.0 | 300.0 | 8.50× faster |
| isposinf | 3 elements | 1,074.5 | 126.0 | 8.53× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,730.0 | 200.0 | 8.65× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 300.0 | 8.67× faster |
| sum | 3 elements | 867.4 | 99.9 | 8.68× faster |
| linspace: retstep=True | 8 samples | 2,570.0 | 295.0 | 8.71× faster |
| linspace: endpoint=False | 8 samples | 2,380.0 | 270.0 | 8.81× faster |
| roll | 1,024 elements | 3,907.0 | 441.0 | 8.86× faster |
| 3D vector squared distance | pre-existing rows | 666.6 | 75.2 | 8.86× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,065.0 | 120.0 | 8.88× faster |
| squared distance | 3 elements | 664.3 | 74.8 | 8.88× faster |
| linspace | 1,024 elements | 3,156.1 | 352.5 | 8.95× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 400.0 | 9.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 400.0 | 9.00× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 300.0 | 9.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 400.0 | 9.00× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,340.0 | 370.0 | 9.03× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| Output reuse: any | 512 × 3, float64 | 4,305.0 | 470.0 | 9.16× faster |
| 2D vector squared distance | pre-existing rows | 665.3 | 71.7 | 9.28× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 700.0 | 9.29× faster |
| any | 1,024 elements | 1,602.5 | 172.5 | 9.29× faster |
| 3D vector distance | pre-existing rows | 1,073.0 | 114.6 | 9.36× faster |
| distance | 3 elements | 1,070.3 | 113.9 | 9.40× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,170.0 | 230.0 | 9.43× faster |
| 2D vector distance | pre-existing rows | 1,073.6 | 113.1 | 9.49× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,915.0 | 830.0 | 9.54× faster |
| nansum | 3 elements, finite/NaN | 2,263.5 | 235.5 | 9.61× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,800.1 | 700.0 | 9.71× faster |
| linalg.norm | 3 elements | 777.5 | 79.9 | 9.73× faster |
| 3D vector length (norm) | pre-existing rows | 778.8 | 79.9 | 9.75× faster |
| Output reuse: all | 512 × 3, float64 | 4,590.0 | 470.0 | 9.77× faster |
| all | 3 elements | 1,054.7 | 107.5 | 9.81× faster |
| 2D vector length (norm) | pre-existing rows | 780.9 | 78.1 | 10.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 250.0 | 10.00× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,840.0 | 180.0 | 10.22× faster |
| determinant | 3 × 3 | 1,395.2 | 136.2 | 10.24× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,345.0 | 1,300.0 | 10.27× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,760.0 | 170.0 | 10.35× faster |
| mean | 3 elements | 1,603.0 | 154.0 | 10.41× faster |
| random.randint | 3 elements | 2,368.5 | 227.5 | 10.41× faster |
| linalg.det | 3 × 3 | 1,425.8 | 135.9 | 10.49× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 650.0 | 10.62× faster |
| Output reuse: mean | 8 × 3, float64 | 2,220.0 | 200.0 | 11.10× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,750.0 | 600.0 | 11.25× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 600.0 | 11.50× faster |
| tile | 3 elements | 1,677.0 | 145.0 | 11.57× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,530.0 | 130.0 | 11.77× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,100.0 | 500.0 | 12.20× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,150.0 | 500.0 | 12.30× faster |
| unique: return counts | 8 elements | 4,855.0 | 390.0 | 12.45× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,230.0 | 580.0 | 12.47× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,580.0 | 2,130.0 | 12.48× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,600.0 | 2,130.0 | 12.49× faster |
| argwhere | 3 elements | 1,325.6 | 104.3 | 12.71× faster |
| nanmax | 3 elements, finite/NaN | 1,627.0 | 128.0 | 12.71× faster |
| Output reuse: var | 8 × 3, float64 | 5,225.0 | 410.0 | 12.74× faster |
| normalize | 3 elements | 1,196.4 | 93.5 | 12.80× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 500.0 | 12.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 500.0 | 12.80× faster |
| mean function: out | 512 × 4 × 3, float64 | 26,985.0 | 2,090.0 | 12.91× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,005.0 | 2,090.0 | 12.92× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 500.0 | 13.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,500.0 | 500.0 | 13.00× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,265.0 | 630.0 | 13.12× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,650.0 | 200.0 | 13.25× faster |
| 3D vector normalization | pre-existing rows | 1,239.2 | 93.5 | 13.25× faster |
| Output reuse: std | 8 × 3, float64 | 5,520.0 | 410.0 | 13.46× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,400.0 | 400.0 | 13.50× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,890.0 | 140.0 | 13.50× faster |
| roll | 3 elements | 3,591.5 | 265.0 | 13.55× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 500.0 | 13.60× faster |
| 2D vector normalization | pre-existing rows | 1,240.0 | 91.1 | 13.61× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,850.0 | 500.0 | 13.70× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,550.0 | 400.0 | 13.88× faster |
| linspace | 3 elements | 2,434.3 | 174.6 | 13.94× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,510.0 | 180.0 | 13.94× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,600.0 | 400.0 | 14.00× faster |
| nanmin | 3 elements, finite/NaN | 1,657.5 | 118.0 | 14.05× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,450.0 | 450.0 | 14.33× faster |
| Array protocol: contains | 3 int64 elements | 874.8 | 59.6 | 14.68× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,950.0 | 400.0 | 14.88× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,950.0 | 400.0 | 14.88× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,950.0 | 400.0 | 14.88× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,590.0 | 1,985.0 | 14.91× faster |
| Arguments: unique options | 8 elements | 8,280.0 | 550.0 | 15.05× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,855.0 | 1,620.0 | 15.34× faster |
| Arguments: unique equal nan | 8 elements | 4,760.0 | 310.0 | 15.35× faster |
| random.seed | seed value | 1,429.5 | 93.0 | 15.37× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,260.0 | 1,960.0 | 15.44× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,040.0 | 1,610.0 | 15.55× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,515.0 | 1,580.0 | 16.15× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,655.0 | 1,565.0 | 16.39× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,440.0 | 330.0 | 16.48× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,165.0 | 1,990.0 | 16.67× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,575.0 | 1,960.0 | 17.13× faster |
| Arguments: var correction | 8 × 3, float64 | 5,280.0 | 305.0 | 17.31× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,255.0 | 290.0 | 18.12× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,590.0 | 300.0 | 18.63× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,630.0 | 300.0 | 18.77× faster |
| Arguments: std correction | 8 × 3, float64 | 5,610.0 | 290.0 | 19.34× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 300.0 | 20.00× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,030.0 | 830.0 | 21.72× faster |
| unique | 3 elements | 4,300.0 | 195.8 | 21.96× faster |
| std | 3 elements | 4,960.0 | 205.5 | 24.14× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,245.0 | 670.0 | 25.74× faster |
| isclose | 3 elements | 7,928.5 | 277.5 | 28.57× faster |
| unique: axis=0, return index | 8 × 2 | 13,945.0 | 410.0 | 34.01× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,310.0 | 550.0 | 35.11× faster |
| unique: axis=0, return counts | 512 × 2 | 135,405.0 | 3,840.0 | 35.26× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 186,200.0 | 5,250.0 | 35.47× faster |
| unique: axis=0, return counts | 8 × 2 | 15,910.0 | 410.0 | 38.80× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 152,790.0 | 3,795.0 | 40.26× faster |
| unique: axis=0, return index | 512 × 2 | 144,955.0 | 3,520.0 | 41.18× faster |
| allclose | 3 elements | 9,008.0 | 179.0 | 50.32× faster |
| cross | 3 elements | 9,702.0 | 96.7 | 100.33× faster |
| 3D vector cross product | pre-existing rows | 9,764.5 | 97.1 | 100.56× faster |
| Array protocol: repr | 3 int64 elements | 11,171.5 | 87.6 | 127.53× faster |
| coplanar | 4 points | 12,352.5 | 66.0 | 187.16× faster |
| coplanar | 1,024 points | 741,285.0 | 989.0 | 749.53× faster |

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

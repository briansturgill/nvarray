# nvarray full benchmark (arm64, windows)

**2026-12-16 03:52 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **2.70× faster** · Average nvarray vs NumPy: **4.39× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 76.5 | 82.5 | 1.08× slower |
| asarray **NumPy wins** | 1,024 elements | 77.0 | 81.5 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 77.0 | 79.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 77.0 | 79.0 | 1.03× slower |
| Arguments: array copy | 8 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: array copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 51.5 | 51.4 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 51.6 | 51.3 | 1.01× faster |
| Array method: tolist | 3 elements | 100.3 | 98.5 | 1.02× faster |
| Array method: tobytes | 3 elements | 81.1 | 78.7 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 200.8 | 193.9 | 1.04× faster |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 95.0 | 1.05× faster |
| Array method: reshape | 1,024 elements | 137.8 | 129.6 | 1.06× faster |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 56,609.5 | 50,455.0 | 1.12× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,692.5 | 45,069.0 | 1.12× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 112.5 | 99.0 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 156.5 | 137.5 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 214.0 | 185.3 | 1.15× faster |
| Array method: transpose | 3 elements | 170.0 | 147.0 | 1.16× faster |
| Array method: tolist | 1,024 elements | 11,654.0 | 9,884.8 | 1.18× faster |
| Array method: transpose | 1,024 elements | 174.0 | 145.5 | 1.20× faster |
| Output reuse: isfinite | 512 × 3, float64 | 420.0 | 350.0 | 1.20× faster |
| Array method: reshape | 3 elements | 137.4 | 113.9 | 1.21× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,425.0 | 1,172.8 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Output reuse: isnan | 512 × 3, float64 | 430.0 | 350.0 | 1.23× faster |
| Output reuse: isinf | 512 × 3, float64 | 430.0 | 350.0 | 1.23× faster |
| Array method: ravel | 1,024 elements | 98.0 | 78.3 | 1.25× faster |
| Array method: ravel | 3 elements | 98.2 | 78.4 | 1.25× faster |
| pow | 3 elements | 276.8 | 213.2 | 1.30× faster |
| power | 3 elements | 276.2 | 212.2 | 1.30× faster |
| true divide | 1,024 elements | 481.7 | 369.9 | 1.30× faster |
| float64 | scalar 3 | 103.0 | 79.0 | 1.30× faster |
| divide | 1,024 elements | 483.5 | 369.8 | 1.31× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,887.5 | 39,482.0 | 1.31× faster |
| Output reuse: logical not | 8 × 3, float64 | 250.0 | 190.0 | 1.32× faster |
| subtract | 3 elements | 247.9 | 187.8 | 1.32× faster |
| multiply | 3 elements | 248.9 | 188.5 | 1.32× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 46,983.5 | 35,530.5 | 1.32× faster |
| float64 | scalar 1,024 | 104.0 | 78.5 | 1.32× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,341.3 | 1,011.6 | 1.33× faster |
| add | 3 elements | 257.6 | 193.7 | 1.33× faster |
| frombuffer.writable | 1,024 elements | 159.0 | 119.5 | 1.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 1,200.0 | 1.33× faster |
| operator.divmod | 1,024 elements | 1,917.5 | 1,433.6 | 1.34× faster |
| Output reuse: logical not | 512 × 3, float64 | 830.0 | 620.0 | 1.34× faster |
| integer divmod | 1,024 elements, int64 | 1,901.0 | 1,418.1 | 1.34× faster |
| Output reuse: sqrt | 512 × 3, float64 | 780.0 | 580.0 | 1.34× faster |
| isinf | 1,024 elements | 423.0 | 310.5 | 1.36× faster |
| nvarray | 3 elements | 119.6 | 87.6 | 1.37× faster |
| mod | 3 elements | 277.3 | 202.8 | 1.37× faster |
| Output reuse: degrees | 8 × 3, float64 | 260.0 | 190.0 | 1.37× faster |
| remainder | 3 elements | 277.4 | 202.7 | 1.37× faster |
| zeros | 1,024 elements | 230.0 | 168.0 | 1.37× faster |
| integer maximum | 1,024 elements, int64 | 506.0 | 369.2 | 1.37× faster |
| frombuffer.writable | 3 elements | 164.0 | 119.5 | 1.37× faster |
| integer minimum | 1,024 elements, int64 | 507.8 | 369.0 | 1.38× faster |
| integer floor divide | 1,024 elements, int64 | 1,396.8 | 1,009.4 | 1.38× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,631.6 | 1,172.8 | 1.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,150.0 | 1.39× faster |
| Arguments: bincount weights | 512 elements | 1,060.0 | 760.0 | 1.39× faster |
| iterable | 3 elements | 109.5 | 78.5 | 1.39× faster |
| zeros | 3 elements | 119.8 | 85.8 | 1.40× faster |
| iterable | 1,024 elements | 109.0 | 78.0 | 1.40× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,820.0 | 4,150.0 | 1.40× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,830.0 | 4,150.0 | 1.40× faster |
| frombuffer | 3 elements | 166.0 | 118.0 | 1.41× faster |
| isnan | 1,024 elements | 435.5 | 309.5 | 1.41× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 1,200.0 | 1.42× faster |
| frombuffer | 1,024 elements | 166.5 | 117.5 | 1.42× faster |
| Arguments: empty like shape | 8 × 3, float64 | 270.0 | 190.0 | 1.42× faster |
| operator.floordiv | 1,024 elements | 1,415.2 | 995.1 | 1.42× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 1,400.0 | 1.43× faster |
| minimum | 1,024 elements | 492.1 | 343.8 | 1.43× faster |
| maximum | 1,024 elements | 493.1 | 344.0 | 1.43× faster |
| Output reuse: divmod | 8 × 3, float64 | 890.0 | 620.0 | 1.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| empty | 3 elements | 120.0 | 83.3 | 1.44× faster |
| integer not equal | 1,024 elements, int64 | 458.2 | 317.8 | 1.44× faster |
| nvarray | 1,024 elements | 229.7 | 159.1 | 1.44× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,175.8 | 1,492.7 | 1.46× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 970.0 | 660.0 | 1.47× faster |
| fmax | 1,024 elements | 531.5 | 358.5 | 1.48× faster |
| divide | 3 elements | 242.2 | 162.8 | 1.49× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,770.0 | 2,530.0 | 1.49× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,400.0 | 8,300.0 | 1.49× faster |
| fmin | 1,024 elements | 533.5 | 357.0 | 1.49× faster |
| true divide | 3 elements | 244.6 | 163.2 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 800.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| Output reuse: trunc | 512 × 3, float64 | 450.0 | 300.0 | 1.50× faster |
| 3D vector addition | pre-existing rows | 261.5 | 172.8 | 1.51× faster |
| 3D vector subtraction | pre-existing rows | 260.8 | 172.3 | 1.51× faster |
| square | 3 elements | 252.5 | 166.5 | 1.52× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 455.0 | 300.0 | 1.52× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 660.0 | 435.0 | 1.52× faster |
| fmin.different | 1,024 elements | 503.5 | 331.5 | 1.52× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,190.0 | 1,440.0 | 1.52× faster |
| 2D vector addition | pre-existing rows | 260.6 | 171.0 | 1.52× faster |
| integer equal | 1,024 elements, int64 | 428.8 | 280.9 | 1.53× faster |
| 3D vector component-wise multiplication | pre-existing rows | 260.0 | 170.0 | 1.53× faster |
| integer less equal | 1,024 elements, int64 | 428.4 | 280.1 | 1.53× faster |
| copysign | 3 elements | 268.5 | 175.5 | 1.53× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,700.0 | 8,300.0 | 1.53× faster |
| integer greater equal | 1,024 elements, int64 | 429.2 | 280.5 | 1.53× faster |
| trunc | 3 elements | 258.0 | 168.5 | 1.53× faster |
| floor divide | 3 elements | 277.8 | 181.4 | 1.53× faster |
| integer greater | 1,024 elements, int64 | 429.6 | 280.3 | 1.53× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,800.0 | 8,350.0 | 1.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,500.0 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,500.0 | 1.53× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 660.0 | 430.0 | 1.53× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 660.0 | 430.0 | 1.53× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,600.0 | 8,200.0 | 1.54× faster |
| interp.periodic | 1,024 elements | 25,331.0 | 16,462.5 | 1.54× faster |
| negative | 1,024 elements | 408.6 | 265.5 | 1.54× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,500.0 | 8,100.0 | 1.54× faster |
| 2D vector subtraction | pre-existing rows | 262.4 | 169.2 | 1.55× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 450.0 | 290.0 | 1.55× faster |
| integer less | 1,024 elements, int64 | 435.7 | 280.7 | 1.55× faster |
| abs | 1,024 elements | 409.1 | 262.8 | 1.56× faster |
| 2D vector component-wise multiplication | pre-existing rows | 260.6 | 167.4 | 1.56× faster |
| integer operator.not equal | 1,024 elements, int64 | 471.5 | 302.3 | 1.56× faster |
| empty | 1,024 elements | 141.6 | 90.5 | 1.56× faster |
| Arguments: transpose axes | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| sin out | 8 elements | 290.0 | 185.0 | 1.57× faster |
| power | 1,024 elements | 6,830.3 | 4,352.0 | 1.57× faster |
| absolute | 1,024 elements | 412.8 | 262.7 | 1.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,100.0 | 700.0 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,050.0 | 1,300.0 | 1.58× faster |
| sqrt | 1,024 elements | 611.4 | 387.3 | 1.58× faster |
| around.decimals | 1,024 elements | 2,105.0 | 1,332.5 | 1.58× faster |
| ndim | 3 elements | 152.0 | 96.0 | 1.58× faster |
| pow | 1,024 elements | 6,834.7 | 4,315.4 | 1.58× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 460.0 | 290.0 | 1.59× faster |
| var | 3 elements | 4,586.0 | 2,890.5 | 1.59× faster |
| fabs | 3 elements | 251.5 | 158.5 | 1.59× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,826.7 | 2,402.3 | 1.59× faster |
| ndim | 1,024 elements | 153.0 | 96.0 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,600.0 | 7,900.0 | 1.59× faster |
| integer add | 3 elements, int64 | 246.6 | 154.4 | 1.60× faster |
| array | 3 elements | 219.8 | 137.4 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 400.0 | 250.0 | 1.60× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 500.0 | 1.60× faster |
| round.decimals | 1,024 elements | 2,129.5 | 1,329.5 | 1.60× faster |
| Output reuse: round | 512 × 3, float64 | 850.0 | 530.0 | 1.60× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,250.0 | 1,400.0 | 1.61× faster |
| Output reuse: square | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| Arguments: transpose axes | 512 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| Arguments: empty like shape | 512 × 3, float64 | 290.0 | 180.0 | 1.61× faster |
| var | 1,024 elements | 5,477.0 | 3,393.0 | 1.61× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,615.0 | 9,670.0 | 1.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| Output reuse: square | 8 × 3, float64 | 260.0 | 160.0 | 1.62× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,840.0 | 9,730.0 | 1.63× faster |
| Output reuse: rint | 512 × 3, float64 | 440.0 | 270.0 | 1.63× faster |
| fromiter | 3 elements | 369.5 | 226.5 | 1.63× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,735.0 | 9,620.0 | 1.64× faster |
| fmax | 3 elements | 284.5 | 173.5 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| sqrt out | 512 elements | 460.0 | 280.0 | 1.64× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,150.0 | 700.0 | 1.64× faster |
| where(condition): 1d | 8 elements | 280.0 | 170.0 | 1.65× faster |
| empty like | 3 elements | 206.5 | 125.0 | 1.65× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,290.0 | 780.0 | 1.65× faster |
| Arguments: fromiter count | 8 Python integers | 480.0 | 290.0 | 1.66× faster |
| logical not | 1,024 elements | 662.1 | 398.5 | 1.66× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| right shift | 3 elements | 248.5 | 149.1 | 1.67× faster |
| in-place floor divide | 3 elements | 500.0 | 300.0 | 1.67× faster |
| Output reuse: trunc | 8 × 3, float64 | 250.0 | 150.0 | 1.67× faster |
| Output reuse: signbit | 512 × 3, float64 | 400.0 | 240.0 | 1.67× faster |
| integer operator.less equal | 1,024 elements, int64 | 441.9 | 265.0 | 1.67× faster |
| left shift | 3 elements | 248.5 | 148.8 | 1.67× faster |
| Output reuse: clip | 512 × 3, float64 | 2,255.0 | 1,350.0 | 1.67× faster |
| integer operator.greater | 1,024 elements, int64 | 445.2 | 266.1 | 1.67× faster |
| integer operator.less | 1,024 elements, int64 | 444.1 | 265.2 | 1.67× faster |
| trunc | 1,024 elements | 446.0 | 266.0 | 1.68× faster |
| integer operator.greater equal | 1,024 elements, int64 | 445.2 | 265.4 | 1.68× faster |
| Array protocol: unpickle | 3 int64 elements | 1,887.4 | 1,124.3 | 1.68× faster |
| fmin | 3 elements | 287.5 | 171.0 | 1.68× faster |
| Array method: flatten | 3 elements | 164.3 | 97.6 | 1.68× faster |
| Array method: copy | 3 elements | 163.6 | 97.0 | 1.69× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,600.0 | 1.69× faster |
| Output reuse: radians | 8 × 3, float64 | 270.0 | 160.0 | 1.69× faster |
| integer operator.equal | 1,024 elements, int64 | 447.6 | 265.2 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,050.0 | 1,800.0 | 1.69× faster |
| atleast 1d | 3 elements | 226.5 | 133.5 | 1.70× faster |
| Output reuse: maximum | 512 × 3, float64 | 900.0 | 530.0 | 1.70× faster |
| Output reuse: minimum | 512 × 3, float64 | 900.0 | 530.0 | 1.70× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 850.0 | 500.0 | 1.70× faster |
| integer floor divide | 3 elements, int64 | 249.6 | 146.8 | 1.70× faster |
| ones | 1,024 elements | 709.9 | 417.1 | 1.70× faster |
| integer subtract | 3 elements, int64 | 246.2 | 144.6 | 1.70× faster |
| arcsinh | 3 elements | 272.5 | 160.0 | 1.70× faster |
| atleast 1d | 1,024 elements | 227.5 | 133.5 | 1.70× faster |
| Output reuse: exp | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,050.0 | 1,200.0 | 1.71× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,350.0 | 790.0 | 1.71× faster |
| integer multiply | 3 elements, int64 | 248.0 | 145.1 | 1.71× faster |
| arctan | 3 elements | 262.0 | 153.0 | 1.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,200.0 | 700.0 | 1.71× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,920.0 | 1,120.0 | 1.71× faster |
| Output reuse: divide | 512 × 3, float64 | 670.0 | 390.0 | 1.72× faster |
| where(condition): 2d | 8 × 2 | 430.0 | 250.0 | 1.72× faster |
| expm1 | 3 elements | 258.0 | 150.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 310.0 | 180.0 | 1.72× faster |
| sinh | 3 elements | 268.0 | 155.5 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,450.0 | 1.72× faster |
| Output reuse: floor | 512 × 3, float64 | 450.0 | 260.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,500.0 | 1.73× faster |
| Output reuse: arctan | 8 × 3, float64 | 330.0 | 190.0 | 1.74× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,530.0 | 880.0 | 1.74× faster |
| subtract | 1,024 elements | 482.9 | 277.6 | 1.74× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,050.0 | 7,500.0 | 1.74× faster |
| rad2deg | 3 elements | 226.3 | 129.9 | 1.74× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,200.0 | 7,550.0 | 1.75× faster |
| integer subtract | 1,024 elements, int64 | 460.9 | 263.4 | 1.75× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 700.0 | 400.0 | 1.75× faster |
| rint | 3 elements | 252.0 | 144.0 | 1.75× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,150.0 | 7,500.0 | 1.75× faster |
| degrees | 3 elements | 227.6 | 129.7 | 1.75× faster |
| logical xor | 3 elements | 248.3 | 141.4 | 1.76× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,400.0 | 1.76× faster |
| Output reuse: amax | 512 × 3, float64 | 9,290.0 | 5,270.0 | 1.76× faster |
| flip | 1,024 elements | 352.0 | 199.5 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,900.0 | 7,300.0 | 1.77× faster |
| isfinite | 1,024 elements | 414.5 | 234.5 | 1.77× faster |
| integer less equal | 3 elements, int64 | 247.9 | 140.1 | 1.77× faster |
| log1p | 3 elements | 266.5 | 150.5 | 1.77× faster |
| add | 1,024 elements | 490.4 | 276.9 | 1.77× faster |
| flip | 3 elements | 354.5 | 200.0 | 1.77× faster |
| arcsin | 3 elements | 262.5 | 148.0 | 1.77× faster |
| diagonal | 1 × 3 | 448.0 | 252.5 | 1.77× faster |
| Output reuse: sinh | 8 × 3, float64 | 355.0 | 200.0 | 1.77× faster |
| fmin.different | 3 elements | 257.5 | 145.0 | 1.78× faster |
| Output reuse: log | 8 × 3, float64 | 320.0 | 180.0 | 1.78× faster |
| Output reuse: log2 | 8 × 3, float64 | 320.0 | 180.0 | 1.78× faster |
| size | 3 elements | 180.5 | 101.5 | 1.78× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,250.0 | 5,200.0 | 1.78× faster |
| Output reuse: tan | 512 × 3, float64 | 4,570.0 | 2,560.0 | 1.79× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,500.0 | 7,000.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| size | 1,024 elements | 181.5 | 101.5 | 1.79× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,700.0 | 7,100.0 | 1.79× faster |
| 3D vector component-wise division | pre-existing rows | 256.0 | 143.0 | 1.79× faster |
| integer remainder | 3 elements, int64 | 249.9 | 139.4 | 1.79× faster |
| integer less | 3 elements, int64 | 247.8 | 138.2 | 1.79× faster |
| integer power | 3 elements, int64 | 249.8 | 139.3 | 1.79× faster |
| integer not equal | 3 elements, int64 | 247.9 | 138.2 | 1.79× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,100.0 | 7,300.0 | 1.79× faster |
| integer equal | 3 elements, int64 | 248.2 | 138.3 | 1.79× faster |
| radians | 3 elements | 228.0 | 126.9 | 1.80× faster |
| Arguments: searchsorted right | 512 elements | 665.0 | 370.0 | 1.80× faster |
| integer pow | 3 elements, int64 | 249.5 | 138.8 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| Output reuse: ceil | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 499.9 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 499.9 | 1.80× faster |
| integer mod | 3 elements, int64 | 250.6 | 139.1 | 1.80× faster |
| integer greater | 3 elements, int64 | 250.3 | 138.7 | 1.80× faster |
| square | 1,024 elements | 450.5 | 249.5 | 1.81× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 560.0 | 310.0 | 1.81× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,200.0 | 7,300.0 | 1.81× faster |
| multiply | 1,024 elements | 488.6 | 270.2 | 1.81× faster |
| integer greater equal | 3 elements, int64 | 248.6 | 137.4 | 1.81× faster |
| logical or | 3 elements | 253.5 | 140.0 | 1.81× faster |
| Array method: prod | 1,024 elements | 1,679.0 | 926.0 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,650.0 | 1.82× faster |
| bitwise xor | 1,024 elements | 467.2 | 256.6 | 1.82× faster |
| bitwise xor | 3 elements | 249.7 | 137.1 | 1.82× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,845.0 | 8,680.0 | 1.83× faster |
| log2 | 3 elements | 256.5 | 140.5 | 1.83× faster |
| deg2rad | 3 elements | 231.7 | 126.9 | 1.83× faster |
| unique: return counts | 512 elements | 7,330.0 | 4,010.0 | 1.83× faster |
| bitwise and | 1,024 elements | 470.6 | 257.3 | 1.83× faster |
| floor divide | 1,024 elements | 7,531.2 | 4,116.1 | 1.83× faster |
| full | 1,024 elements | 663.5 | 362.5 | 1.83× faster |
| bitwise and | 3 elements | 249.7 | 136.4 | 1.83× faster |
| copysign | 1,024 elements | 720.5 | 393.5 | 1.83× faster |
| operator.divmod | 3 elements | 559.1 | 305.1 | 1.83× faster |
| Array method: astype | 3 elements | 204.7 | 111.7 | 1.83× faster |
| not equal | 3 elements | 254.0 | 138.6 | 1.83× faster |
| 2D vector component-wise division | pre-existing rows | 257.0 | 140.2 | 1.83× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 550.0 | 300.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 330.0 | 180.0 | 1.83× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 770.0 | 420.0 | 1.83× faster |
| Output reuse: expm1 | 8 × 3, float64 | 330.0 | 180.0 | 1.83× faster |
| Output reuse: negative | 512 × 3, float64 | 440.0 | 240.0 | 1.83× faster |
| exp | 3 elements | 256.5 | 139.5 | 1.84× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 190.0 | 1.84× faster |
| less equal | 3 elements | 255.2 | 138.2 | 1.85× faster |
| Array method: copy | 1,024 elements | 336.3 | 182.1 | 1.85× faster |
| Output reuse: power | 512 × 3, float64 | 10,145.0 | 5,490.0 | 1.85× faster |
| less | 3 elements | 255.1 | 137.9 | 1.85× faster |
| Arguments: bincount weights | 8 elements | 370.0 | 200.0 | 1.85× faster |
| equal | 3 elements | 255.9 | 138.2 | 1.85× faster |
| signbit | 3 elements | 251.0 | 135.5 | 1.85× faster |
| not equal | 1,024 elements | 587.8 | 316.9 | 1.85× faster |
| bitwise or | 1,024 elements | 476.1 | 256.5 | 1.86× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,400.0 | 1.86× faster |
| greater equal | 3 elements | 256.4 | 137.9 | 1.86× faster |
| arctan2 | 3 elements | 267.7 | 143.9 | 1.86× faster |
| isscalar | 1,024 elements | 442.0 | 237.5 | 1.86× faster |
| bitwise or | 3 elements | 254.4 | 136.6 | 1.86× faster |
| bincount | 3 elements | 271.0 | 145.5 | 1.86× faster |
| greater | 3 elements | 257.8 | 138.4 | 1.86× faster |
| Output reuse: not equal | 512 × 3, float64 | 765.0 | 410.0 | 1.87× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,515.0 | 810.0 | 1.87× faster |
| log10 | 3 elements | 268.5 | 143.5 | 1.87× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,240.0 | 4,400.0 | 1.87× faster |
| Output reuse: amin | 512 × 3, float64 | 9,310.0 | 4,970.0 | 1.87× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,200.0 | 1.88× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 750.0 | 400.0 | 1.88× faster |
| Output reuse: abs | 512 × 3, float64 | 450.0 | 240.0 | 1.88× faster |
| Output reuse: invert | 512 × 3, int64 | 450.0 | 240.0 | 1.88× faster |
| Output reuse: equal | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| Output reuse: greater | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| Output reuse: greater equal | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| signbit | 1,024 elements | 400.5 | 213.0 | 1.88× faster |
| isinf | 3 elements | 259.5 | 137.5 | 1.89× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,800.0 | 1.89× faster |
| Output reuse: less equal | 512 × 3, float64 | 775.0 | 410.0 | 1.89× faster |
| Output reuse: log1p | 8 × 3, float64 | 360.0 | 190.0 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,235.0 | 650.0 | 1.90× faster |
| log | 3 elements | 260.5 | 137.0 | 1.90× faster |
| Output reuse: less | 512 × 3, float64 | 780.0 | 410.0 | 1.90× faster |
| integer divmod | 3 elements, int64 | 548.4 | 287.9 | 1.90× faster |
| nanmax | 1,024 elements, finite/NaN | 1,768.5 | 926.5 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,050.0 | 550.0 | 1.91× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 900.0 | 470.0 | 1.91× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| Arguments: astype dtype | 8 × 3, float64 | 230.0 | 120.0 | 1.92× faster |
| integer operator.add | 3 elements, int64 | 261.5 | 136.2 | 1.92× faster |
| Output reuse: floor divide | 8 × 3, float64 | 615.0 | 320.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| sqrt out | 8 elements | 250.0 | 130.0 | 1.92× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,400.0 | 2,800.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,400.0 | 2,800.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| diagonal | 32 × 32 | 487.0 | 252.5 | 1.93× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 290.0 | 1.93× faster |
| integer operator.subtract | 1,024 elements, int64 | 483.1 | 249.8 | 1.93× faster |
| divmod | 1,024 elements | 7,898.0 | 4,075.6 | 1.94× faster |
| Array method: flatten | 1,024 elements | 354.5 | 182.8 | 1.94× faster |
| logical and | 3 elements | 253.8 | 130.2 | 1.95× faster |
| operator.left shift | 3 elements | 261.8 | 134.2 | 1.95× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 483.4 | 247.2 | 1.96× faster |
| logical and | 1,024 elements | 1,000.9 | 511.5 | 1.96× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,350.0 | 1,200.0 | 1.96× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,350.0 | 1,200.0 | 1.96× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,350.0 | 1,200.0 | 1.96× faster |
| hypot | 3 elements | 249.6 | 127.3 | 1.96× faster |
| nanmin | 1,024 elements, finite/NaN | 1,811.5 | 923.5 | 1.96× faster |
| right shift | 1,024 elements | 518.9 | 263.5 | 1.97× faster |
| Array protocol: pickle | 3 int64 elements | 3,092.0 | 1,568.0 | 1.97× faster |
| isnan | 3 elements | 263.5 | 133.5 | 1.97× faster |
| isscalar | 3 elements | 439.5 | 222.5 | 1.98× faster |
| around.decimals | 3 elements | 1,421.0 | 715.0 | 1.99× faster |
| integer power | 1,024 elements, int64 | 1,293.2 | 650.3 | 1.99× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 491.1 | 246.9 | 1.99× faster |
| integer operator.subtract | 3 elements, int64 | 260.5 | 130.9 | 1.99× faster |
| operator.xor | 1,024 elements | 488.6 | 245.3 | 1.99× faster |
| integer pow | 1,024 elements, int64 | 1,294.8 | 650.0 | 1.99× faster |
| round.decimals | 3 elements | 1,442.5 | 722.5 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,000.0 | 3,000.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,400.0 | 2,700.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,400.0 | 2,700.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,200.0 | 5,100.0 | 2.00× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,200.0 | 5,100.0 | 2.00× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,600.0 | 5,300.0 | 2.00× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,600.0 | 5,300.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 150.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 320.0 | 160.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 320.0 | 160.0 | 2.00× faster |
| Output reuse: copysign | 512 × 3, float64 | 960.0 | 480.0 | 2.00× faster |
| integer multiply | 1,024 elements, int64 | 764.4 | 381.2 | 2.01× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,590.0 | 1,790.0 | 2.01× faster |
| linspace: dtype=float64 | 512 samples | 3,270.0 | 1,630.0 | 2.01× faster |
| full like | 1,024 elements | 812.5 | 405.0 | 2.01× faster |
| squeeze | 1 × 16 × 64 | 240.5 | 119.5 | 2.01× faster |
| operator.right shift | 3 elements | 262.1 | 130.2 | 2.01× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 4,950.0 | 2.02× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,900.0 | 4,900.0 | 2.02× faster |
| integer operator.multiply | 3 elements, int64 | 261.2 | 129.2 | 2.02× faster |
| operator.floordiv | 3 elements | 263.7 | 130.3 | 2.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 4,100.0 | 2.02× faster |
| rint | 1,024 elements | 447.5 | 220.5 | 2.03× faster |
| copy | 3 elements | 309.5 | 152.5 | 2.03× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,050.0 | 1,500.0 | 2.03× faster |
| Output reuse: vecdot | 8 × 3, float64 | 590.0 | 290.0 | 2.03× faster |
| Output reuse: rint | 8 × 3, float64 | 245.0 | 120.0 | 2.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,600.0 | 4,200.0 | 2.05× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,500.0 | 5,600.0 | 2.05× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,700.0 | 4,700.0 | 2.06× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,940.0 | 940.0 | 2.06× faster |
| less equal | 1,024 elements | 582.0 | 282.0 | 2.06× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,600.0 | 4,650.0 | 2.06× faster |
| integer operator.power | 1,024 elements, int64 | 1,311.2 | 634.9 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,450.0 | 2.07× faster |
| left shift | 1,024 elements | 506.7 | 244.2 | 2.07× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 240.1 | 115.7 | 2.08× faster |
| less | 1,024 elements | 582.1 | 280.5 | 2.08× faster |
| concatenate | 3 elements | 423.5 | 204.0 | 2.08× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,180.0 | 3,940.0 | 2.08× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,385.0 | 1,630.0 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,300.0 | 2.08× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| Output reuse: fmax | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| Output reuse: fmin | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| Array method: min | 1,024 elements | 489.0 | 235.1 | 2.08× faster |
| Output reuse: sign | 8 × 3, float64 | 260.0 | 125.0 | 2.08× faster |
| greater | 1,024 elements | 586.2 | 281.4 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 120.0 | 2.08× faster |
| atleast 2d | 1,024 elements | 398.5 | 191.0 | 2.09× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,490.0 | 2,630.0 | 2.09× faster |
| equal | 1,024 elements | 588.1 | 281.6 | 2.09× faster |
| repeat | 1,024 elements | 1,723.5 | 825.0 | 2.09× faster |
| integer operator.bitwise or | 3 elements, int64 | 264.3 | 126.5 | 2.09× faster |
| integer operator.less equal | 3 elements, int64 | 263.0 | 125.8 | 2.09× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,795.0 | 6,120.0 | 2.09× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,100.0 | 2.09× faster |
| atleast 2d | 3 elements | 399.5 | 191.0 | 2.09× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,700.1 | 3,200.0 | 2.09× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,050.0 | 2.10× faster |
| greater equal | 1,024 elements | 590.0 | 281.3 | 2.10× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,000.0 | 2.10× faster |
| minimum | 3 elements | 252.3 | 120.1 | 2.10× faster |
| integer operator.bitwise and | 3 elements, int64 | 264.5 | 125.9 | 2.10× faster |
| Array method: max | 1,024 elements | 498.6 | 237.1 | 2.10× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| arccos | 3 elements | 236.2 | 112.0 | 2.11× faster |
| shape | 3 elements | 164.5 | 78.0 | 2.11× faster |
| operator.xor | 3 elements | 264.1 | 125.2 | 2.11× faster |
| tan | 3 elements | 236.3 | 112.0 | 2.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| operator.right shift | 1,024 elements | 536.1 | 253.8 | 2.11× faster |
| integer operator.equal | 3 elements, int64 | 263.0 | 124.2 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 360.0 | 170.0 | 2.12× faster |
| Output reuse: log10 | 8 × 3, float64 | 360.0 | 170.0 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,650.0 | 2.12× faster |
| result type | 3 elements | 143.1 | 67.4 | 2.12× faster |
| integer operator.power | 3 elements, int64 | 262.1 | 123.4 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 800.0 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 850.0 | 400.0 | 2.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 850.0 | 400.0 | 2.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 850.0 | 399.9 | 2.13× faster |
| result type | 1,024 elements | 143.4 | 67.4 | 2.13× faster |
| Output reuse: sign | 512 × 3, float64 | 1,000.0 | 470.0 | 2.13× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 980.0 | 460.0 | 2.13× faster |
| integer operator.remainder | 3 elements, int64 | 264.2 | 124.0 | 2.13× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,510.0 | 5,870.0 | 2.13× faster |
| sin | 3 elements | 236.4 | 110.9 | 2.13× faster |
| integer operator.greater equal | 3 elements, int64 | 263.5 | 123.6 | 2.13× faster |
| ones like | 1,024 elements | 949.0 | 444.5 | 2.13× faster |
| copy | 1,024 elements | 511.5 | 239.5 | 2.14× faster |
| maximum | 3 elements | 253.0 | 118.4 | 2.14× faster |
| integer operator.less | 3 elements, int64 | 263.7 | 123.4 | 2.14× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 620.0 | 290.0 | 2.14× faster |
| integer operator.multiply | 1,024 elements, int64 | 781.4 | 365.2 | 2.14× faster |
| shape | 1,024 elements | 166.0 | 77.5 | 2.14× faster |
| Output reuse: cos | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| integer operator.not equal | 3 elements, int64 | 263.7 | 123.0 | 2.14× faster |
| tan | 1,024 elements | 3,702.3 | 1,721.5 | 2.15× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 530.0 | 2.15× faster |
| integer negative | 1,024 elements, int64 | 406.2 | 188.7 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 560.0 | 260.0 | 2.15× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 3,800.0 | 2.16× faster |
| expm1 | 1,024 elements | 2,992.5 | 1,385.5 | 2.16× faster |
| cos | 3 elements | 232.9 | 107.7 | 2.16× faster |
| logical not | 3 elements | 227.5 | 105.2 | 2.16× faster |
| integer add | 1,024 elements, int64 | 463.8 | 214.4 | 2.16× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 300.0 | 2.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 300.0 | 2.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 300.0 | 2.17× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 300.0 | 2.17× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 3,000.0 | 2.17× faster |
| Output reuse: abs | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| Output reuse: negative | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| Output reuse: positive | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| Output reuse: ceil | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| Output reuse: exp | 512 × 3, float64 | 3,230.0 | 1,490.0 | 2.17× faster |
| integer negative | 3 elements, int64 | 229.4 | 105.8 | 2.17× faster |
| Output reuse: floor | 8 × 3, float64 | 250.0 | 115.0 | 2.17× faster |
| integer operator.greater | 3 elements, int64 | 269.2 | 123.6 | 2.18× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,500.0 | 3,900.0 | 2.18× faster |
| invert | 3 elements | 228.4 | 104.5 | 2.19× faster |
| exp | 1,024 elements | 2,302.0 | 1,052.0 | 2.19× faster |
| bitwise not | 3 elements | 229.0 | 104.5 | 2.19× faster |
| positive | 3 elements | 229.1 | 104.5 | 2.19× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,010.0 | 460.0 | 2.20× faster |
| bitwise invert | 3 elements | 229.7 | 104.5 | 2.20× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 990.0 | 450.0 | 2.20× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 150.0 | 2.20× faster |
| Output reuse: power | 8 × 3, float64 | 550.0 | 250.0 | 2.20× faster |
| operator.left shift | 1,024 elements | 518.5 | 235.0 | 2.21× faster |
| integer positive | 3 elements, int64 | 230.9 | 104.6 | 2.21× faster |
| integer positive | 1,024 elements, int64 | 411.7 | 186.5 | 2.21× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,960.0 | 1,340.0 | 2.21× faster |
| integer abs | 3 elements, int64 | 229.8 | 104.0 | 2.21× faster |
| integer absolute | 1,024 elements, int64 | 418.8 | 189.4 | 2.21× faster |
| ceil | 1,024 elements | 406.2 | 183.6 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| Output reuse: subtract | 512 × 3, float64 | 620.0 | 280.0 | 2.21× faster |
| integer absolute | 3 elements, int64 | 230.6 | 104.0 | 2.22× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,370.0 | 1,970.0 | 2.22× faster |
| integer abs | 1,024 elements, int64 | 420.3 | 189.4 | 2.22× faster |
| sign | 3 elements | 235.6 | 106.0 | 2.22× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,700.0 | 2.24× faster |
| integer minimum | 3 elements, int64 | 246.8 | 110.2 | 2.24× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,010.0 | 450.0 | 2.24× faster |
| bitwise not | 1,024 elements | 416.2 | 185.0 | 2.25× faster |
| variable-count repeat | 8 elements, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,200.0 | 2.25× faster |
| Output reuse: add | 512 × 3, float64 | 630.0 | 280.0 | 2.25× faster |
| Output reuse: multiply | 512 × 3, float64 | 630.0 | 280.0 | 2.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 399.9 | 2.25× faster |
| arctan | 1,024 elements | 3,599.0 | 1,598.0 | 2.25× faster |
| invert | 1,024 elements | 417.1 | 185.0 | 2.25× faster |
| integer maximum | 3 elements, int64 | 246.3 | 108.8 | 2.26× faster |
| floor | 1,024 elements | 416.0 | 183.6 | 2.27× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,190.0 | 2,290.0 | 2.27× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 150.0 | 2.27× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,350.0 | 2,800.0 | 2.27× faster |
| bitwise invert | 1,024 elements | 420.8 | 185.2 | 2.27× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,100.0 | 2.27× faster |
| reshape | 1,024 elements | 444.5 | 195.5 | 2.27× faster |
| Arguments: interp period | 512 elements | 10,760.0 | 4,730.0 | 2.27× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 295.0 | 129.5 | 2.28× faster |
| concatenate | 1,024 elements | 884.0 | 387.5 | 2.28× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 350.0 | 2.29× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 350.0 | 2.29× faster |
| Output reuse: sin | 8 × 3, float64 | 320.0 | 140.0 | 2.29× faster |
| transpose | 1 × 3 | 280.0 | 122.5 | 2.29× faster |
| Output reuse: cos | 512 × 3, float64 | 4,170.0 | 1,820.0 | 2.29× faster |
| count nonzero | 3 elements | 218.0 | 95.0 | 2.29× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| cos | 1,024 elements | 2,832.1 | 1,230.0 | 2.30× faster |
| integer operator.negative | 1,024 elements, int64 | 414.6 | 180.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,700.0 | 6,800.0 | 2.31× faster |
| unravel index | 3 elements | 512.5 | 221.5 | 2.31× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.0 | 6,600.0 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,300.0 | 6,600.0 | 2.32× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,020.0 | 440.0 | 2.32× faster |
| Output reuse: signbit | 8 × 3, float64 | 255.0 | 110.0 | 2.32× faster |
| linspace: retstep=True | 512 samples | 3,050.0 | 1,315.0 | 2.32× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,250.0 | 2.32× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,250.0 | 2.32× faster |
| bool | scalar 1,024 | 180.5 | 77.5 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 699.9 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 699.9 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 300.0 | 2.33× faster |
| in-place right shift | 1,024 elements | 700.0 | 300.0 | 2.33× faster |
| Output reuse: fabs | 8 × 3, float64 | 280.0 | 120.0 | 2.33× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 899.9 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 299.9 | 2.33× faster |
| bool | scalar 3 | 177.5 | 76.0 | 2.34× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,650.0 | 6,700.0 | 2.34× faster |
| transpose | 16 × 64 | 285.0 | 122.0 | 2.34× faster |
| 3D vector absolute value | pre-existing rows | 233.5 | 99.9 | 2.34× faster |
| arange | 1,024 elements | 442.5 | 189.1 | 2.34× faster |
| indices | 32 × 32 | 2,347.0 | 1,002.5 | 2.34× faster |
| absolute | 3 elements | 233.7 | 99.8 | 2.34× faster |
| integer operator.add | 1,024 elements, int64 | 481.5 | 205.6 | 2.34× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,700.0 | 6,700.0 | 2.34× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 4,900.0 | 2.35× faster |
| abs | 3 elements | 234.4 | 99.8 | 2.35× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,750.0 | 6,700.1 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,400.0 | 6,550.0 | 2.35× faster |
| Array method: all | 1,024 elements | 1,134.4 | 482.3 | 2.35× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,000.0 | 5,100.0 | 2.35× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| Output reuse: add | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| Output reuse: fmax | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| integer operator.absolute | 1,024 elements, int64 | 427.0 | 181.3 | 2.36× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,700.0 | 2.36× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,100.0 | 2.36× faster |
| Arguments: tobytes order | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| Output reuse: isnan | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| Output reuse: isinf | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| Output reuse: isfinite | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| integer operator.positive | 1,024 elements, int64 | 426.7 | 180.5 | 2.36× faster |
| 2D vector absolute value | pre-existing rows | 234.3 | 99.1 | 2.36× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 5,200.0 | 2.37× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,200.0 | 2.38× faster |
| Output reuse: divide | 8 × 3, float64 | 380.0 | 160.0 | 2.38× faster |
| sqrt | 3 elements | 226.5 | 95.3 | 2.38× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,495.0 | 5,250.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,500.0 | 6,500.0 | 2.38× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,500.0 | 2,300.0 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,500.0 | 2,300.0 | 2.39× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,250.0 | 2.40× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 250.0 | 2.40× faster |
| prod | 1,024 elements | 2,160.5 | 898.0 | 2.41× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| Output reuse: sum | 512 × 3, float64 | 4,045.0 | 1,670.0 | 2.42× faster |
| Output reuse: round | 8 × 3, float64 | 630.0 | 260.0 | 2.42× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 400.0 | 165.0 | 2.42× faster |
| negative | 3 elements | 237.3 | 97.8 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 850.0 | 350.0 | 2.43× faster |
| linspace: dtype=bool | 512 samples | 3,720.0 | 1,530.0 | 2.43× faster |
| Output reuse: subtract | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: multiply | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Arguments: index range | 512 × 3, float64 | 17,150.0 | 7,030.0 | 2.44× faster |
| arcsin | 1,024 elements | 4,217.5 | 1,728.5 | 2.44× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,270.0 | 930.0 | 2.44× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 2,250.0 | 2.44× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 900.0 | 2.44× faster |
| arange | 3 elements | 258.5 | 105.6 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| ceil | 3 elements | 229.5 | 93.5 | 2.45× faster |
| nonzero | 3 elements | 390.0 | 158.5 | 2.46× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,400.0 | 2,600.0 | 2.46× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| isclose | 1,024 elements | 10,624.5 | 4,310.0 | 2.47× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,170.0 | 2,500.0 | 2.47× faster |
| frombuffer.offset | 1,024 elements | 331.0 | 134.0 | 2.47× faster |
| integer operator.invert | 1,024 elements, int64 | 430.2 | 173.8 | 2.48× faster |
| normalize | 1,024 elements | 1,892.5 | 764.3 | 2.48× faster |
| reshape | 3 elements | 443.0 | 178.5 | 2.48× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,325.0 | 2,950.0 | 2.48× faster |
| isfinite | 3 elements | 331.5 | 133.5 | 2.48× faster |
| where | 1,024 elements | 1,098.7 | 442.2 | 2.48× faster |
| integer operator.negative | 3 elements, int64 | 241.9 | 97.1 | 2.49× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 2,200.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,250.0 | 4,100.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| in-place mod | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise xor | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Output reuse: fmin | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| integer operator.positive | 3 elements, int64 | 240.1 | 95.9 | 2.50× faster |
| 2D vector unary plus | pre-existing rows | 242.7 | 96.9 | 2.50× faster |
| fliplr | 3 elements | 262.0 | 104.5 | 2.51× faster |
| column stack | 1,024 elements | 2,299.5 | 916.5 | 2.51× faster |
| 3D vector unary plus | pre-existing rows | 243.4 | 97.0 | 2.51× faster |
| floor | 3 elements | 232.0 | 92.3 | 2.51× faster |
| integer operator.invert | 3 elements, int64 | 243.5 | 96.8 | 2.52× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,200.0 | 4,050.0 | 2.52× faster |
| fliplr | 1,024 elements | 262.0 | 104.0 | 2.52× faster |
| take | 1,024 elements | 2,455.5 | 974.5 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,100.0 | 4,400.0 | 2.52× faster |
| logical or | 1,024 elements | 1,001.2 | 396.4 | 2.53× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 3,600.0 | 2.53× faster |
| mod | 1,024 elements | 7,505.6 | 2,966.6 | 2.53× faster |
| remainder | 1,024 elements | 7,508.6 | 2,965.9 | 2.53× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,900.0 | 750.0 | 2.53× faster |
| frombuffer.offset | 3 elements | 339.5 | 134.0 | 2.53× faster |
| Output reuse: left shift | 512 × 3, int64 | 660.0 | 260.0 | 2.54× faster |
| Output reuse: right shift | 512 × 3, int64 | 660.0 | 260.0 | 2.54× faster |
| Array method: min | 3 elements | 376.7 | 148.3 | 2.54× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,400.0 | 3,700.0 | 2.54× faster |
| arccos | 1,024 elements | 4,516.9 | 1,767.6 | 2.56× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,500.0 | 4,500.0 | 2.56× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,500.0 | 4,500.0 | 2.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| integer operator.absolute | 3 elements, int64 | 241.3 | 94.1 | 2.56× faster |
| logical xor | 1,024 elements | 912.8 | 355.8 | 2.57× faster |
| Array method: max | 3 elements | 383.8 | 149.4 | 2.57× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,050.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 350.0 | 2.57× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,550.0 | 990.0 | 2.58× faster |
| sum method: out | 8 × 4 × 3, float64 | 980.0 | 380.0 | 2.58× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,150.0 | 4,300.0 | 2.59× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,800.0 | 4,520.0 | 2.61× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 2,450.0 | 2.61× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,240.0 | 1,240.0 | 2.61× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| linspace: dtype=int64 | 512 samples | 4,080.0 | 1,560.0 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,200.0 | 2.62× faster |
| Array method: prod | 3 elements | 436.0 | 166.0 | 2.63× faster |
| 2D vector addition | indexed row, tuple as right operand | 503.1 | 191.2 | 2.63× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,000.0 | 3,800.0 | 2.63× faster |
| intp | scalar 3 | 203.0 | 77.0 | 2.64× faster |
| Output reuse: sin | 512 × 3, float64 | 4,535.0 | 1,720.0 | 2.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,400.0 | 2.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,400.0 | 2.64× faster |
| intp | scalar 1,024 | 202.5 | 76.5 | 2.65× faster |
| Output reuse: remainder | 8 × 3, float64 | 610.0 | 230.0 | 2.65× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 5,650.0 | 2.65× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,100.0 | 3,800.0 | 2.66× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 799.9 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 799.9 | 300.0 | 2.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 799.9 | 300.0 | 2.67× faster |
| variable-count repeat | 8 elements, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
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
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 900.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| integer true divide | 1,024 elements, int64 | 1,683.1 | 631.1 | 2.67× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 508.4 | 190.5 | 2.67× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 505.2 | 189.3 | 2.67× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 504.8 | 189.1 | 2.67× faster |
| Arguments: reshape copy | 512 × 3, float64 | 990.0 | 370.0 | 2.68× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,900.0 | 2,200.0 | 2.68× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,450.0 | 2,400.0 | 2.69× faster |
| array equiv | 3 elements | 1,040.5 | 387.0 | 2.69× faster |
| integer divide | 1,024 elements, int64 | 1,698.4 | 631.4 | 2.69× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,450.0 | 2.69× faster |
| Arguments: tobytes order | 512 × 3, float64 | 970.0 | 360.0 | 2.69× faster |
| sinh | 1,024 elements | 4,937.0 | 1,831.5 | 2.70× faster |
| squeeze | 1 × 3 | 248.0 | 92.0 | 2.70× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,150.0 | 2,650.0 | 2.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 850.0 | 2.71× faster |
| int64 | scalar 3 | 203.0 | 75.0 | 2.71× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,100.0 | 2.71× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,400.0 | 2.71× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 507.0 | 187.2 | 2.71× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| Output reuse: copysign | 8 × 3, float64 | 380.0 | 140.0 | 2.71× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,000.0 | 2,200.0 | 2.73× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 2,200.0 | 2.73× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,750.0 | 5,400.0 | 2.73× faster |
| diag | 32 elements | 976.0 | 357.0 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,600.0 | 5,700.0 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,900.0 | 5,800.0 | 2.74× faster |
| 3D vector addition | indexed row, tuple as right operand | 529.0 | 192.8 | 2.74× faster |
| Array method: sum | 1,024 elements | 572.1 | 208.5 | 2.74× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,000.0 | 4,000.0 | 2.75× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,950.0 | 5,800.0 | 2.75× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 800.0 | 2.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 3,300.0 | 2.76× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 504.2 | 182.8 | 2.76× faster |
| 2D vector addition | indexed row, tuple as left operand | 514.8 | 186.6 | 2.76× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 525.5 | 190.3 | 2.76× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,700.0 | 2.76× faster |
| matmul | 1,024 elements | 892.9 | 322.8 | 2.77× faster |
| integer remainder | 1,024 elements, int64 | 1,399.0 | 505.3 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,650.0 | 5,650.0 | 2.77× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 535.5 | 193.3 | 2.77× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,340.0 | 4,090.0 | 2.77× faster |
| integer mod | 1,024 elements, int64 | 1,401.4 | 504.6 | 2.78× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| divmod | 3 elements | 596.7 | 214.6 | 2.78× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 532.3 | 191.2 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,600.0 | 5,600.0 | 2.79× faster |
| Output reuse: maximum | 8 × 3, float64 | 390.0 | 140.0 | 2.79× faster |
| sign | 1,024 elements | 942.6 | 338.1 | 2.79× faster |
| 3D vector negation | pre-existing rows | 247.6 | 88.8 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,900.0 | 5,700.0 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,900.0 | 5,700.0 | 2.79× faster |
| linspace: endpoint=False | 512 samples | 2,820.0 | 1,010.0 | 2.79× faster |
| where(condition): 2d | 512 × 2 | 4,245.0 | 1,520.0 | 2.79× faster |
| allclose | 1,024 elements | 11,794.5 | 4,219.0 | 2.80× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 504.9 | 180.6 | 2.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 250.0 | 2.80× faster |
| Arguments: index range | 8 × 3, float64 | 1,260.0 | 450.0 | 2.80× faster |
| unravel index | 1,024 elements | 1,954.0 | 697.5 | 2.80× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,055.0 | 1,090.0 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,700.0 | 5,600.0 | 2.80× faster |
| 2D vector negation | pre-existing rows | 247.4 | 88.2 | 2.80× faster |
| array equiv | 1,024 elements | 1,478.5 | 527.0 | 2.81× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,900.0 | 2,100.0 | 2.81× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,800.0 | 2.82× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 534.3 | 189.6 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,700.0 | 2.82× faster |
| int64 | scalar 1,024 | 212.0 | 75.0 | 2.83× faster |
| array equal | 1,024 elements | 1,293.5 | 457.5 | 2.83× faster |
| array equal | 3 elements | 896.5 | 317.0 | 2.83× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,732.6 | 612.4 | 2.83× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,250.0 | 2.83× faster |
| 3D vector addition | indexed row, tuple as left operand | 535.7 | 189.1 | 2.83× faster |
| variable-count repeat | 8 elements, int64, contiguous | 850.0 | 300.0 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 850.0 | 300.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 850.0 | 300.0 | 2.83× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 5,000.0 | 2.84× faster |
| empty like | 1,024 elements | 344.5 | 121.0 | 2.85× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,340.0 | 820.0 | 2.85× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,850.0 | 2,400.0 | 2.85× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 529.6 | 185.4 | 2.86× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,050.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| Output reuse: minimum | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,413.3 | 493.7 | 2.86× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,060.0 | 370.0 | 2.86× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,295.0 | 4,640.0 | 2.87× faster |
| Array method: any | 3 elements | 766.5 | 267.5 | 2.87× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 430.0 | 150.0 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,400.0 | 2.88× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,400.0 | 2.88× faster |
| Arguments: reshape copy | 8 × 3, float64 | 690.0 | 240.0 | 2.88× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 920.0 | 320.0 | 2.88× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 4,900.0 | 2.88× faster |
| Output reuse: clip | 8 × 3, float64 | 1,240.0 | 430.0 | 2.88× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 261.0 | 90.5 | 2.88× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,250.0 | 2.89× faster |
| log2 | 1,024 elements | 3,125.0 | 1,081.0 | 2.89× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 3,700.0 | 2.89× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,285.0 | 790.0 | 2.89× faster |
| Output reuse: var | 512 × 3, float64 | 13,365.0 | 4,620.0 | 2.89× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 529.7 | 183.0 | 2.89× faster |
| diag | 3 elements | 744.5 | 257.0 | 2.90× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,800.0 | 2,000.0 | 2.90× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,800.0 | 2,000.0 | 2.90× faster |
| log | 1,024 elements | 3,133.5 | 1,079.0 | 2.90× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 550.0 | 2.91× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 600.0 | 2.92× faster |
| linalg.norm | 1,024 elements | 1,198.0 | 410.5 | 2.92× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 790.0 | 270.0 | 2.93× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,586.0 | 3,954.0 | 2.93× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,450.0 | 2,200.0 | 2.93× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,800.0 | 3,000.0 | 2.93× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,490.0 | 1,530.0 | 2.93× faster |
| Output reuse: log | 512 × 3, float64 | 4,520.0 | 1,540.0 | 2.94× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 850.0 | 2.94× faster |
| sort | 3 elements, non-monotonic | 593.5 | 201.5 | 2.95× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,240.0 | 760.0 | 2.95× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 560.0 | 190.0 | 2.95× faster |
| vstack | 1,024 elements | 1,876.5 | 636.5 | 2.95× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,800.0 | 610.0 | 2.95× faster |
| log1p | 1,024 elements | 4,852.0 | 1,643.5 | 2.95× faster |
| eye | 2 × 2 | 723.5 | 245.0 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,200.0 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,200.0 | 2.95× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,800.1 | 2,300.0 | 2.96× faster |
| eye | 32 × 32 | 1,031.5 | 348.5 | 2.96× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,220.0 | 750.0 | 2.96× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,000.0 | 2.97× faster |
| Array method: astype | 1,024 elements | 639.2 | 214.9 | 2.97× faster |
| squared distance | 1,024 elements | 1,360.2 | 457.2 | 2.98× faster |
| Output reuse: cumprod | 512 × 3, float64 | 3,990.0 | 1,340.0 | 2.98× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,060.0 | 2,370.0 | 2.98× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 411.5 | 138.0 | 2.98× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,420.0 | 4,500.0 | 2.98× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,355.0 | 4,470.0 | 2.99× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 413.5 | 138.3 | 2.99× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,825.0 | 610.0 | 2.99× faster |
| outer | 1,024 elements | 7,379.5 | 2,463.0 | 3.00× faster |
| column stack | 3 elements | 1,285.0 | 428.5 | 3.00× faster |
| in-place right shift | 3 elements | 599.9 | 200.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 200.0 | 3.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| in-place power | 3 elements | 300.0 | 100.0 | 3.00× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,500.0 | 500.0 | 3.00× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,620.0 | 540.0 | 3.00× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,050.0 | 1,350.0 | 3.00× faster |
| matmul | 3 elements | 465.4 | 154.5 | 3.01× faster |
| clip | 1,024 elements | 1,956.0 | 648.7 | 3.02× faster |
| isneginf | 1,024 elements | 1,267.0 | 419.5 | 3.02× faster |
| arctan2 | 1,024 elements | 8,656.5 | 2,865.2 | 3.02× faster |
| random.rand | 3 elements | 406.5 | 134.0 | 3.03× faster |
| 2D vector subtraction | existing row, tuple as right operand | 423.5 | 139.5 | 3.04× faster |
| Arguments: var correction | 512 × 3, float64 | 13,615.0 | 4,480.0 | 3.04× faster |
| 2D vector addition | existing row, tuple as right operand | 422.6 | 139.0 | 3.04× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,150.0 | 3.04× faster |
| Arguments: take clip | 8 × 3, float64 | 700.0 | 230.0 | 3.04× faster |
| 2D vector addition | existing row, tuple as left operand | 415.4 | 136.4 | 3.05× faster |
| Arguments: searchsorted right | 8 elements | 640.0 | 210.0 | 3.05× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,050.0 | 1,000.0 | 3.05× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 411.8 | 134.5 | 3.06× faster |
| Output reuse: not equal | 8 × 3, float64 | 400.0 | 130.0 | 3.08× faster |
| Output reuse: greater equal | 8 × 3, float64 | 400.0 | 130.0 | 3.08× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,540.0 | 500.0 | 3.08× faster |
| 2D vector subtraction | existing row, tuple as left operand | 425.1 | 137.9 | 3.08× faster |
| random.rand | 1,024 elements | 3,785.0 | 1,226.5 | 3.09× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,000.0 | 3.10× faster |
| Arguments: index tuple | 8 × 3, float64 | 930.0 | 300.0 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,900.0 | 1,900.0 | 3.11× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,900.0 | 1,900.0 | 3.11× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,300.0 | 740.0 | 3.11× faster |
| Output reuse: greater | 8 × 3, float64 | 405.0 | 130.0 | 3.12× faster |
| trace | 32 × 32 | 718.5 | 230.0 | 3.12× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 800.0 | 3.12× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,950.0 | 1,900.0 | 3.13× faster |
| Arguments: index tuple | 512 × 3, float64 | 940.0 | 300.0 | 3.13× faster |
| Output reuse: std | 512 × 3, float64 | 14,030.0 | 4,470.0 | 3.14× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,680.0 | 1,490.0 | 3.14× faster |
| 3D vector subtraction | existing row, tuple as right operand | 445.9 | 141.6 | 3.15× faster |
| Output reuse: equal | 8 × 3, float64 | 410.0 | 130.0 | 3.15× faster |
| Output reuse: less | 8 × 3, float64 | 410.0 | 130.0 | 3.15× faster |
| Output reuse: less equal | 8 × 3, float64 | 410.0 | 130.0 | 3.15× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 950.0 | 300.0 | 3.17× faster |
| 3D vector addition | existing row, tuple as left operand | 437.6 | 138.0 | 3.17× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 444.3 | 139.8 | 3.18× faster |
| 3D vector addition | existing row, tuple as right operand | 445.4 | 140.1 | 3.18× faster |
| trace | 1 × 3 | 688.5 | 216.5 | 3.18× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 446.6 | 140.4 | 3.18× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 2,200.0 | 3.18× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,200.0 | 3.18× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,100.0 | 3.18× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 433.5 | 135.9 | 3.19× faster |
| vstack | 3 elements | 1,365.0 | 427.0 | 3.20× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 500.0 | 3.20× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 500.0 | 3.20× faster |
| 3D vector subtraction | existing row, tuple as left operand | 446.9 | 139.6 | 3.20× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 415.3 | 129.7 | 3.20× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,390.0 | 1,370.0 | 3.20× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,925.0 | 4,330.0 | 3.22× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,220.0 | 690.0 | 3.22× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,255.0 | 390.0 | 3.22× faster |
| Arguments: fromiter count | 512 Python integers | 7,070.0 | 2,190.0 | 3.23× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,260.0 | 390.0 | 3.23× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,975.0 | 4,320.0 | 3.23× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 422.2 | 130.2 | 3.24× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 650.0 | 200.0 | 3.25× faster |
| Arguments: std correction | 512 × 3, float64 | 14,065.0 | 4,325.0 | 3.25× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,000.0 | 2,150.0 | 3.26× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 2,150.0 | 3.26× faster |
| linalg.det | 32 × 32 | 6,338.3 | 1,946.7 | 3.26× faster |
| operator.matmul | 1,024 elements | 943.5 | 289.0 | 3.26× faster |
| integer divide | 3 elements, int64 | 533.0 | 163.0 | 3.27× faster |
| Arguments: take wrap | 8 × 3, float64 | 720.0 | 220.0 | 3.27× faster |
| diff | 3 elements | 1,282.0 | 391.5 | 3.27× faster |
| diff | 1,024 elements | 1,572.5 | 478.5 | 3.29× faster |
| Output reuse: positive | 512 × 3, float64 | 790.0 | 240.0 | 3.29× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,250.0 | 6,150.0 | 3.29× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,000.0 | 3.30× faster |
| Arguments: unique equal nan | 512 elements | 7,750.0 | 2,340.0 | 3.31× faster |
| fromiter | 1,024 elements | 13,607.5 | 4,108.5 | 3.31× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,890.0 | 570.0 | 3.32× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 19,900.0 | 6,000.0 | 3.32× faster |
| integer true divide | 3 elements, int64 | 537.8 | 162.1 | 3.32× faster |
| determinant | 32 × 32 | 6,478.7 | 1,950.9 | 3.32× faster |
| random.uniform | 1,024 elements | 4,570.0 | 1,376.0 | 3.32× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,730.0 | 520.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| count nonzero | 1,024 elements | 583.0 | 174.5 | 3.34× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,740.0 | 520.0 | 3.35× faster |
| cumprod | 1,024 elements | 4,271.2 | 1,272.2 | 3.36× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 442.6 | 131.6 | 3.36× faster |
| dot | 1,024 elements | 813.5 | 241.2 | 3.37× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| Output reuse: right shift | 8 × 3, int64 | 440.0 | 130.0 | 3.38× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| positive | 1,024 elements | 631.1 | 186.2 | 3.39× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,900.0 | 3,800.0 | 3.39× faster |
| take | 3 elements | 628.5 | 185.0 | 3.40× faster |
| meshgrid | two 32-element vectors | 6,969.5 | 2,051.0 | 3.40× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 1,000.0 | 3.40× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 999.9 | 3.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,000.0 | 3,800.0 | 3.42× faster |
| broadcast arrays | 1,024 elements | 825.0 | 240.0 | 3.44× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| rollaxis | 16 × 64 | 511.5 | 148.5 | 3.44× faster |
| rollaxis | 1 × 3 | 512.5 | 148.5 | 3.45× faster |
| Output reuse: left shift | 8 × 3, int64 | 450.0 | 130.0 | 3.46× faster |
| vecdot | 3 elements | 445.0 | 128.5 | 3.46× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 485.0 | 3.46× faster |
| broadcast arrays | 3 elements | 829.0 | 239.0 | 3.47× faster |
| ravel multi index | 3 elements | 638.5 | 184.0 | 3.47× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,900.0 | 1,700.0 | 3.47× faster |
| Array protocol: iter | 3 int64 elements | 391.3 | 112.5 | 3.48× faster |
| inner | 1,024 elements | 958.5 | 274.5 | 3.49× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 800.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,850.0 | 1,100.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise and | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise xor | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place left shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| Output reuse: hypot | 8 × 3, float64 | 455.0 | 130.0 | 3.50× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,250.0 | 1,210.0 | 3.51× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,975.0 | 1,130.0 | 3.52× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,150.0 | 2,600.0 | 3.52× faster |
| sin | 1,024 elements | 4,096.2 | 1,163.2 | 3.52× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,050.0 | 2,000.0 | 3.52× faster |
| Output reuse: mean | 512 × 3, float64 | 5,365.0 | 1,520.0 | 3.53× faster |
| stack | 1,024 elements | 1,857.4 | 526.2 | 3.53× faster |
| integer operator.matmul | 3 elements, int64 | 473.2 | 133.9 | 3.53× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 2,600.0 | 3.54× faster |
| moveaxis | 1 × 3 | 1,684.0 | 475.5 | 3.54× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 450.0 | 3.56× faster |
| Arguments: full like shape | 8 × 3, float64 | 800.0 | 225.0 | 3.56× faster |
| Output reuse: argmax | 8 × 3, float64 | 640.0 | 180.0 | 3.56× faster |
| Arguments: astype dtype | 512 × 3, float64 | 890.0 | 250.0 | 3.56× faster |
| moveaxis | 16 × 64 | 1,700.0 | 475.5 | 3.58× faster |
| Array protocol: iter | 1,024 int64 elements | 19,269.5 | 5,382.0 | 3.58× faster |
| Output reuse: prod | 512 × 3, float64 | 3,850.0 | 1,070.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,608.0 | 5,438.9 | 3.61× faster |
| identity | 32 × 32 | 1,365.0 | 378.0 | 3.61× faster |
| all | 1,024 elements | 1,577.9 | 436.0 | 3.62× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,500.0 | 2,900.0 | 3.62× faster |
| arcsinh | 1,024 elements | 6,716.0 | 1,837.5 | 3.65× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,850.0 | 1,600.0 | 3.66× faster |
| distance | 1,024 elements | 1,821.2 | 497.1 | 3.66× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| in-place bitwise and | 3 elements | 550.0 | 150.0 | 3.67× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,810.0 | 2,670.0 | 3.67× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 570.0 | 155.0 | 3.68× faster |
| squared length | 1,024 elements | 848.3 | 230.2 | 3.69× faster |
| flatnonzero | 3 elements | 774.0 | 210.0 | 3.69× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 850.0 | 230.0 | 3.70× faster |
| full like | 3 elements | 625.0 | 169.0 | 3.70× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,110.0 | 300.0 | 3.70× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 855.0 | 230.0 | 3.72× faster |
| cross | 1,024 × 3 | 16,701.0 | 4,487.7 | 3.72× faster |
| Arguments: ones like shape | 8 × 3, float64 | 820.0 | 220.0 | 3.73× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 2,600.0 | 3.73× faster |
| ix  | 1,024 elements | 1,463.6 | 391.7 | 3.74× faster |
| identity | 2 × 2 | 1,026.5 | 274.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 799.9 | 3.75× faster |
| where | 3 elements | 485.2 | 129.3 | 3.75× faster |
| full | 3 elements | 479.5 | 127.5 | 3.76× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,580.0 | 420.0 | 3.76× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,130.0 | 300.0 | 3.77× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,500.0 | 1,460.0 | 3.77× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 810.0 | 215.0 | 3.77× faster |
| Output reuse: stack | 8 × 3, float64 | 1,620.0 | 430.0 | 3.77× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,650.0 | 1,230.0 | 3.78× faster |
| Output reuse: argmin | 8 × 3, float64 | 645.0 | 170.0 | 3.79× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,860.0 | 490.0 | 3.80× faster |
| Arguments: take clip | 512 × 3, float64 | 3,690.0 | 970.0 | 3.80× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,850.0 | 2,850.0 | 3.81× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,325.0 | 610.0 | 3.81× faster |
| degrees | 1,024 elements | 1,196.4 | 313.5 | 3.82× faster |
| rad2deg | 1,024 elements | 1,196.4 | 313.5 | 3.82× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,100.0 | 3.82× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,280.0 | 335.0 | 3.82× faster |
| argmax | 1,024 elements | 1,192.5 | 312.0 | 3.82× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,450.0 | 900.0 | 3.83× faster |
| interp.unordered | 3 elements | 641.5 | 166.5 | 3.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,350.0 | 350.0 | 3.86× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,700.0 | 700.0 | 3.86× faster |
| ix  | 3 elements | 1,472.3 | 381.6 | 3.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| Array protocol: repr | 1,024 int64 elements | 15,691.0 | 4,043.9 | 3.88× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 2,550.0 | 3.88× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,320.0 | 340.0 | 3.88× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 900.0 | 3.89× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,790.0 | 460.0 | 3.89× faster |
| broadcast shapes | 3 elements | 808.0 | 207.0 | 3.90× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,570.0 | 1,680.0 | 3.91× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,155.0 | 550.0 | 3.92× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,650.0 | 420.0 | 3.93× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,650.0 | 420.0 | 3.93× faster |
| broadcast shapes | 1,024 elements | 812.5 | 206.0 | 3.94× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,550.0 | 900.0 | 3.94× faster |
| stack | 3 elements | 1,340.6 | 339.7 | 3.95× faster |
| searchsorted | 3 elements | 590.0 | 148.5 | 3.97× faster |
| around | 1,024 elements | 857.5 | 215.5 | 3.98× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 850.0 | 4.00× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 900.0 | 4.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 900.0 | 4.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,000.0 | 250.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 800.0 | 200.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 600.0 | 150.0 | 4.00× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,080.0 | 270.0 | 4.00× faster |
| unique: return index | 512 elements | 13,220.0 | 3,290.0 | 4.02× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,090.0 | 520.0 | 4.02× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,750.0 | 435.0 | 4.02× faster |
| ptp | 1,024 elements | 1,556.5 | 386.5 | 4.03× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,370.0 | 1,330.0 | 4.04× faster |
| isposinf | 1,024 elements | 1,691.5 | 418.5 | 4.04× faster |
| sin out | 512 elements | 2,720.0 | 670.0 | 4.06× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,440.0 | 1,340.0 | 4.06× faster |
| integer operator.true divide | 3 elements, int64 | 580.8 | 143.0 | 4.06× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,250.0 | 800.0 | 4.06× faster |
| repeat | 3 elements | 586.0 | 143.5 | 4.08× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,050.0 | 500.0 | 4.10× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,640.0 | 400.0 | 4.10× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,070.0 | 500.0 | 4.14× faster |
| vecdot | 1,024 elements | 886.5 | 214.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| Array method: mean | 1,024 elements | 1,558.5 | 376.0 | 4.14× faster |
| Array method: sum | 3 elements | 375.9 | 90.5 | 4.15× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 650.0 | 4.15× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 770.0 | 185.0 | 4.16× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,750.0 | 420.0 | 4.17× faster |
| cumsum | 1,024 elements | 4,233.5 | 1,010.0 | 4.19× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| nansum | 1,024 elements, finite/NaN | 4,412.5 | 1,050.5 | 4.20× faster |
| hypot | 1,024 elements | 3,026.6 | 719.2 | 4.21× faster |
| operator.matmul | 3 elements | 497.0 | 118.0 | 4.21× faster |
| interp | 3 elements | 659.0 | 156.0 | 4.22× faster |
| Array method: all | 3 elements | 638.1 | 150.5 | 4.24× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,550.0 | 600.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 750.0 | 4.27× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,700.0 | 3,200.0 | 4.28× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| Array protocol: contains | 1,024 int64 elements | 1,113.4 | 259.4 | 4.29× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,150.0 | 500.0 | 4.30× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,360.0 | 315.0 | 4.32× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,145.0 | 495.0 | 4.33× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,600.0 | 600.0 | 4.33× faster |
| std | 1,024 elements | 5,847.0 | 1,348.0 | 4.34× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,750.0 | 400.0 | 4.38× faster |
| log10 | 1,024 elements | 4,707.5 | 1,076.0 | 4.38× faster |
| interp.unordered | 1,024 elements | 46,975.0 | 10,706.0 | 4.39× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 750.0 | 4.40× faster |
| expand dims | 1,024 elements | 1,031.5 | 233.5 | 4.42× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| expand dims | 3 elements | 1,034.0 | 232.5 | 4.45× faster |
| hstack | 1,024 elements | 1,449.8 | 325.3 | 4.46× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 650.0 | 4.46× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,830.0 | 1,530.0 | 4.46× faster |
| argmin | 3 elements | 648.0 | 145.0 | 4.47× faster |
| round | 1,024 elements | 827.6 | 185.0 | 4.47× faster |
| broadcast to | 1,024 elements | 1,486.5 | 332.0 | 4.48× faster |
| 2D vector cross product | pre-existing rows | 314.4 | 70.2 | 4.48× faster |
| broadcast to | 3 elements | 1,487.5 | 331.0 | 4.49× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,110.0 | 6,915.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 600.0 | 4.50× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 3,000.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,250.0 | 500.0 | 4.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 900.0 | 200.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 900.0 | 200.0 | 4.50× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,470.0 | 6,940.0 | 4.53× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,550.0 | 340.0 | 4.56× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,860.0 | 6,070.0 | 4.59× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,220.0 | 480.0 | 4.62× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,530.0 | 330.0 | 4.64× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,570.0 | 550.0 | 4.67× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,330.0 | 710.0 | 4.69× faster |
| ravel multi index | 1,024 elements | 3,672.5 | 781.0 | 4.70× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,460.0 | 310.0 | 4.71× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,350.0 | 710.0 | 4.72× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 550.0 | 4.73× faster |
| fabs | 1,024 elements | 1,536.0 | 324.5 | 4.73× faster |
| meshgrid | two 3-element vectors | 6,302.5 | 1,321.0 | 4.77× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,300.0 | 900.0 | 4.78× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,580.0 | 540.0 | 4.78× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,890.0 | 2,070.0 | 4.78× faster |
| array split | 1,024 elements | 3,823.0 | 800.0 | 4.78× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,540.0 | 5,965.0 | 4.78× faster |
| Array method: any | 1,024 elements | 1,249.0 | 260.5 | 4.79× faster |
| argmax | 3 elements | 669.0 | 139.5 | 4.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 500.0 | 4.80× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,640.0 | 340.0 | 4.82× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,890.0 | 2,050.0 | 4.82× faster |
| array split | 3 elements | 3,220.5 | 666.5 | 4.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,450.0 | 300.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 350.0 | 4.86× faster |
| split | 1,024 elements | 4,242.5 | 872.5 | 4.86× faster |
| Output reuse: stack | 512 × 3, float64 | 4,450.0 | 910.0 | 4.89× faster |
| sum | 1,024 elements | 1,076.3 | 219.7 | 4.90× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,400.0 | 1,100.0 | 4.91× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,400.0 | 1,100.0 | 4.91× faster |
| split | 3 elements | 3,650.5 | 743.5 | 4.91× faster |
| nonzero | 1,024 elements | 2,946.0 | 599.5 | 4.91× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,950.0 | 600.0 | 4.92× faster |
| inner | 3 elements | 521.5 | 106.0 | 4.92× faster |
| amax | 1,024 elements | 971.9 | 197.2 | 4.93× faster |
| argsort | 3 elements, non-monotonic | 763.0 | 154.0 | 4.95× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,765.0 | 960.0 | 4.96× faster |
| around | 3 elements | 683.0 | 137.5 | 4.97× faster |
| amin | 1,024 elements | 958.6 | 192.9 | 4.97× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,500.0 | 500.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 100.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 299.9 | 5.00× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,210.0 | 5,040.0 | 5.00× faster |
| zeros like | 1,024 elements | 854.8 | 170.4 | 5.02× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,300.0 | 5,020.0 | 5.04× faster |
| Output reuse: amin | 8 × 3, float64 | 1,270.0 | 250.0 | 5.08× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,685.0 | 330.0 | 5.11× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,800.0 | 2,700.0 | 5.11× faster |
| Output reuse: amax | 8 × 3, float64 | 1,280.0 | 250.0 | 5.12× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,850.0 | 360.0 | 5.14× faster |
| flatnonzero | 1,024 elements | 3,369.5 | 655.0 | 5.14× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,700.0 | 5.15× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,370.0 | 460.0 | 5.15× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 599.9 | 5.17× faster |
| zeros like: dtype=int | 512 elements | 880.0 | 170.0 | 5.18× faster |
| zeros like: dtype=float | 512 elements | 880.0 | 170.0 | 5.18× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,860.0 | 4,995.0 | 5.18× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 2,700.0 | 5.19× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 2,700.0 | 5.19× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,925.0 | 4,980.0 | 5.21× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,800.0 | 2,650.0 | 5.21× faster |
| zeros like: dtype=bool | 8 elements | 730.0 | 140.0 | 5.21× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,530.0 | 1,060.0 | 5.22× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,880.0 | 550.0 | 5.24× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,200.0 | 800.0 | 5.25× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 600.0 | 5.25× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,585.0 | 5,060.0 | 5.25× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| array | 1,024 elements | 21,017.0 | 3,975.8 | 5.29× faster |
| 3D vector dot product | pre-existing rows | 382.6 | 72.3 | 5.29× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,745.0 | 5,050.0 | 5.30× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,600.0 | 300.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,600.0 | 300.0 | 5.33× faster |
| Array method: mean | 3 elements | 1,309.0 | 245.0 | 5.34× faster |
| dot | 3 elements | 389.2 | 72.8 | 5.35× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,450.0 | 2,700.0 | 5.35× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,450.0 | 2,700.0 | 5.35× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 1,100.0 | 5.36× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,700.0 | 5.37× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,700.0 | 5.37× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,150.0 | 400.0 | 5.38× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,085.0 | 5,020.0 | 5.40× faster |
| 2D vector dot product | pre-existing rows | 387.6 | 71.6 | 5.41× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,100.0 | 2,600.0 | 5.42× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,510.0 | 830.0 | 5.43× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 2,650.0 | 5.43× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,170.0 | 5,000.0 | 5.43× faster |
| interp | 1,024 elements | 4,796.0 | 881.0 | 5.44× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,500.0 | 1,000.0 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| in-place left shift | 3 elements | 550.0 | 100.0 | 5.50× faster |
| argwhere | 1,024 elements | 3,940.8 | 711.0 | 5.54× faster |
| bincount | 1,024 elements | 1,546.5 | 276.5 | 5.59× faster |
| round | 3 elements | 600.6 | 107.3 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 250.0 | 5.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 250.0 | 5.60× faster |
| zeros like: dtype=int | 8 elements | 730.0 | 130.0 | 5.62× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,250.0 | 400.0 | 5.62× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,700.0 | 2,600.0 | 5.65× faster |
| deg2rad | 1,024 elements | 1,198.2 | 211.5 | 5.67× faster |
| radians | 1,024 elements | 1,196.6 | 211.2 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| zeros like: dtype=float | 8 elements | 740.0 | 130.0 | 5.69× faster |
| ones like | 3 elements | 749.0 | 131.5 | 5.70× faster |
| zeros like: dtype=bool | 512 elements | 800.0 | 140.0 | 5.71× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,240.0 | 390.0 | 5.74× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,450.0 | 600.0 | 5.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,450.0 | 600.0 | 5.75× faster |
| argmin | 1,024 elements | 1,189.0 | 206.5 | 5.76× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,540.0 | 440.0 | 5.77× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 550.0 | 5.82× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 600.0 | 5.83× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,330.0 | 570.0 | 5.84× faster |
| unique: return index | 8 elements | 2,700.0 | 460.0 | 5.87× faster |
| Output reuse: logical and | 8 × 3, float64 | 940.0 | 160.0 | 5.88× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 900.0 | 5.89× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 900.0 | 5.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 900.0 | 5.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 900.0 | 5.89× faster |
| searchsorted | 1,024 elements | 9,378.5 | 1,592.5 | 5.89× faster |
| Output reuse: radians | 512 × 3, float64 | 1,650.0 | 280.0 | 5.89× faster |
| Arguments: interp period | 8 elements | 5,810.0 | 975.0 | 5.96× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,625.0 | 440.0 | 5.97× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 900.0 | 6.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 600.0 | 100.0 | 6.00× faster |
| Output reuse: prod | 8 × 3, float64 | 1,140.0 | 190.0 | 6.00× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,030.0 | 170.0 | 6.06× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,910.0 | 3,440.0 | 6.08× faster |
| ones | 3 elements | 530.7 | 87.3 | 6.08× faster |
| diagflat | 32 elements | 2,539.5 | 416.5 | 6.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 600.0 | 6.17× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,110.0 | 180.0 | 6.17× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,790.0 | 290.0 | 6.17× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Output reuse: logical xor | 8 × 3, float64 | 930.0 | 150.0 | 6.20× faster |
| ptp | 3 elements | 1,320.5 | 212.5 | 6.21× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,500.0 | 400.0 | 6.25× faster |
| cumsum | 3 elements | 856.5 | 137.0 | 6.25× faster |
| Output reuse: sum | 8 × 3, float64 | 1,190.0 | 190.0 | 6.26× faster |
| Arguments: unique options | 512 elements | 20,695.0 | 3,300.0 | 6.27× faster |
| random.uniform | 3 elements | 1,119.0 | 178.0 | 6.29× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 800.0 | 6.38× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,475.0 | 230.0 | 6.41× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,710.0 | 420.0 | 6.45× faster |
| isneginf | 3 elements | 843.5 | 130.0 | 6.49× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,250.0 | 500.0 | 6.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 500.0 | 6.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 500.0 | 6.60× faster |
| mean | 1,024 elements | 1,796.5 | 271.5 | 6.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 300.0 | 6.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,000.0 | 300.0 | 6.67× faster |
| Output reuse: all | 8 × 3, float64 | 1,200.0 | 180.0 | 6.67× faster |
| Output reuse: take | 8 × 3, float64 | 1,000.0 | 150.0 | 6.67× faster |
| outer | 3 elements | 1,219.0 | 182.0 | 6.70× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 700.0 | 6.71× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 700.0 | 6.71× faster |
| Output reuse: logical or | 8 × 3, float64 | 940.0 | 140.0 | 6.71× faster |
| tile | 1,024 elements | 2,176.0 | 322.5 | 6.75× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| hstack | 3 elements | 961.0 | 142.1 | 6.76× faster |
| prod | 3 elements | 890.0 | 131.0 | 6.79× faster |
| 3D vector squared length | pre-existing rows | 420.8 | 61.9 | 6.80× faster |
| squared length | 3 elements | 421.0 | 61.8 | 6.81× faster |
| interp.periodic | 3 elements | 5,554.0 | 806.0 | 6.89× faster |
| any | 3 elements | 1,161.5 | 166.5 | 6.98× faster |
| 2D vector squared length | pre-existing rows | 422.1 | 60.4 | 6.99× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 600.0 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 600.0 | 7.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 300.0 | 7.00× faster |
| zeros like | 3 elements | 684.7 | 97.5 | 7.02× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,610.0 | 370.0 | 7.05× faster |
| Output reuse: any | 8 × 3, float64 | 1,210.0 | 170.0 | 7.12× faster |
| clip | 3 elements | 1,195.4 | 167.3 | 7.15× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,215.0 | 170.0 | 7.15× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,110.0 | 155.0 | 7.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,150.0 | 300.0 | 7.17× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 14,250.5 | 1,983.0 | 7.19× faster |
| diagflat | 3 elements | 2,243.5 | 312.0 | 7.19× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 500.0 | 7.20× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,010.0 | 140.0 | 7.21× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,960.0 | 410.0 | 7.22× faster |
| random.randint | 1,024 elements | 9,291.0 | 1,281.0 | 7.25× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 300.0 | 7.33× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,570.0 | 350.0 | 7.34× faster |
| Arguments: index memoryview | 8 × 3, float64 | 995.0 | 135.0 | 7.37× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 500.0 | 7.40× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,690.0 | 1,710.0 | 7.42× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 700.0 | 7.43× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 700.0 | 7.43× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,900.0 | 1,600.0 | 7.44× faster |
| cumprod | 3 elements | 794.0 | 106.5 | 7.46× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,950.0 | 1,600.0 | 7.47× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,420.0 | 1,650.0 | 7.53× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,390.0 | 1,640.0 | 7.55× faster |
| linspace: dtype=int64 | 8 samples | 3,190.0 | 420.0 | 7.60× faster |
| linspace: dtype=float64 | 8 samples | 2,760.0 | 360.0 | 7.67× faster |
| Output reuse: isneginf | 8 × 3, float64 | 855.0 | 110.0 | 7.77× faster |
| amax | 3 elements | 844.2 | 108.4 | 7.79× faster |
| indices | 2 × 2 | 1,569.5 | 200.0 | 7.85× faster |
| amin | 3 elements | 841.8 | 106.8 | 7.88× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,310.0 | 160.0 | 8.19× faster |
| linspace: dtype=bool | 8 samples | 2,970.0 | 360.0 | 8.25× faster |
| isposinf | 3 elements | 1,069.5 | 129.5 | 8.26× faster |
| Output reuse: take | 512 × 3, float64 | 3,440.0 | 410.0 | 8.39× faster |
| sum | 3 elements | 869.4 | 102.9 | 8.45× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,710.0 | 200.0 | 8.55× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,720.0 | 200.0 | 8.60× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,210.0 | 140.0 | 8.64× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,600.0 | 300.0 | 8.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 300.0 | 8.67× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,500.0 | 400.0 | 8.75× faster |
| roll | 1,024 elements | 3,913.0 | 445.5 | 8.78× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,110.0 | 240.0 | 8.79× faster |
| squared distance | 3 elements | 663.9 | 75.1 | 8.84× faster |
| 3D vector squared distance | pre-existing rows | 664.0 | 74.8 | 8.88× faster |
| linspace | 1,024 elements | 3,165.6 | 352.3 | 8.99× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 400.0 | 9.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 300.0 | 9.00× faster |
| 3D vector distance | pre-existing rows | 1,078.4 | 119.1 | 9.05× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| Output reuse: any | 512 × 3, float64 | 4,305.0 | 470.0 | 9.16× faster |
| linspace: retstep=True | 8 samples | 2,570.0 | 280.0 | 9.18× faster |
| distance | 3 elements | 1,077.0 | 117.3 | 9.18× faster |
| linspace: endpoint=False | 8 samples | 2,390.0 | 260.0 | 9.19× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,450.0 | 699.9 | 9.22× faster |
| 2D vector distance | pre-existing rows | 1,072.9 | 115.9 | 9.26× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,345.0 | 360.0 | 9.29× faster |
| 2D vector squared distance | pre-existing rows | 667.3 | 71.8 | 9.29× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 200.0 | 9.50× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,190.0 | 230.0 | 9.52× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,190.0 | 230.0 | 9.52× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,050.0 | 110.0 | 9.55× faster |
| any | 1,024 elements | 1,603.0 | 166.5 | 9.63× faster |
| nansum | 3 elements, finite/NaN | 2,265.5 | 234.5 | 9.66× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,800.1 | 699.9 | 9.72× faster |
| linalg.norm | 3 elements | 768.4 | 78.6 | 9.78× faster |
| 3D vector length (norm) | pre-existing rows | 768.5 | 78.6 | 9.78× faster |
| Output reuse: all | 512 × 3, float64 | 4,600.0 | 470.0 | 9.79× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 699.9 | 9.86× faster |
| all | 3 elements | 1,060.8 | 105.6 | 10.05× faster |
| random.randint | 3 elements | 2,352.0 | 234.0 | 10.05× faster |
| 2D vector length (norm) | pre-existing rows | 772.9 | 76.8 | 10.06× faster |
| determinant | 3 × 3 | 1,375.5 | 135.3 | 10.17× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,850.0 | 180.0 | 10.28× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,750.0 | 170.0 | 10.29× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,360.0 | 1,290.0 | 10.36× faster |
| mean | 3 elements | 1,590.5 | 153.5 | 10.36× faster |
| linalg.det | 3 × 3 | 1,428.3 | 135.9 | 10.51× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,895.0 | 750.0 | 10.53× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| Output reuse: mean | 8 × 3, float64 | 2,235.0 | 200.0 | 11.17× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 600.0 | 11.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 600.0 | 11.50× faster |
| tile | 3 elements | 1,669.0 | 144.5 | 11.55× faster |
| unique: return counts | 8 elements | 4,845.0 | 410.0 | 11.82× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,540.0 | 130.0 | 11.85× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,000.0 | 500.0 | 12.00× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,450.0 | 450.0 | 12.11× faster |
| Output reuse: var | 8 × 3, float64 | 5,250.0 | 430.0 | 12.21× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 200.0 | 12.50× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,690.0 | 2,130.0 | 12.53× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,725.0 | 2,130.0 | 12.55× faster |
| argwhere | 3 elements | 1,317.5 | 104.3 | 12.63× faster |
| roll | 3 elements | 3,549.5 | 280.0 | 12.68× faster |
| mean function: out | 512 × 4 × 3, float64 | 26,970.0 | 2,100.0 | 12.84× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,255.0 | 640.0 | 12.90× faster |
| Output reuse: std | 8 × 3, float64 | 5,560.0 | 430.0 | 12.93× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 500.0 | 13.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 500.0 | 13.00× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,040.0 | 2,080.0 | 13.00× faster |
| normalize | 3 elements | 1,190.8 | 91.6 | 13.00× faster |
| nanmax | 3 elements, finite/NaN | 1,619.5 | 123.0 | 13.17× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,600.0 | 500.0 | 13.20× faster |
| 3D vector normalization | pre-existing rows | 1,224.4 | 92.7 | 13.21× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,650.0 | 200.0 | 13.25× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,400.0 | 400.0 | 13.50× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,890.0 | 140.0 | 13.50× faster |
| 2D vector normalization | pre-existing rows | 1,231.1 | 89.4 | 13.77× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,950.0 | 500.0 | 13.90× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,265.0 | 520.0 | 13.97× faster |
| linspace | 3 elements | 2,445.6 | 174.8 | 13.99× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,000.0 | 500.0 | 14.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,000.1 | 500.0 | 14.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 450.0 | 14.22× faster |
| nanmin | 3 elements, finite/NaN | 1,681.5 | 118.0 | 14.25× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,800.0 | 400.0 | 14.50× faster |
| Array protocol: contains | 3 int64 elements | 879.1 | 59.8 | 14.70× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,665.0 | 1,990.0 | 14.91× faster |
| Arguments: unique options | 8 elements | 8,200.0 | 550.0 | 14.91× faster |
| random.seed | seed value | 1,427.5 | 95.5 | 14.95× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 400.0 | 15.00× faster |
| Arguments: unique equal nan | 8 elements | 4,680.0 | 310.0 | 15.10× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,890.0 | 1,620.0 | 15.36× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,090.0 | 1,610.0 | 15.58× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,290.0 | 1,940.0 | 15.61× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,520.0 | 160.0 | 15.75× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,350.0 | 400.0 | 15.88× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,545.0 | 1,580.0 | 16.17× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,730.0 | 1,570.0 | 16.39× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.1 | 400.0 | 16.50× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,270.0 | 1,990.0 | 16.72× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,450.0 | 325.0 | 16.77× faster |
| Arguments: var correction | 8 × 3, float64 | 5,300.0 | 310.0 | 17.10× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,635.0 | 1,950.0 | 17.25× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,280.0 | 300.0 | 17.60× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,680.0 | 320.0 | 17.75× faster |
| Arguments: std correction | 8 × 3, float64 | 5,620.0 | 300.0 | 18.73× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,800.0 | 300.0 | 19.33× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,650.0 | 290.0 | 19.48× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,950.0 | 300.0 | 19.83× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,000.0 | 830.0 | 21.69× faster |
| std | 3 elements | 4,946.5 | 211.0 | 23.44× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,225.0 | 680.0 | 25.33× faster |
| unique | 1,024 elements | 12,330.0 | 437.5 | 28.18× faster |
| isclose | 3 elements | 8,015.0 | 272.5 | 29.41× faster |
| unique | 3 elements | 6,300.0 | 196.4 | 32.08× faster |
| unique: axis=0, return index | 8 × 2 | 14,015.0 | 410.0 | 34.18× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 186,370.0 | 5,330.0 | 34.97× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,405.0 | 550.0 | 35.28× faster |
| unique: axis=0, return counts | 512 × 2 | 135,480.0 | 3,800.0 | 35.65× faster |
| unique: axis=0, return counts | 8 × 2 | 15,945.0 | 410.0 | 38.89× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 152,440.0 | 3,790.0 | 40.22× faster |
| unique: axis=0, return index | 512 × 2 | 144,935.0 | 3,475.0 | 41.71× faster |
| allclose | 3 elements | 8,993.0 | 179.0 | 50.24× faster |
| 3D vector cross product | pre-existing rows | 9,717.5 | 97.6 | 99.56× faster |
| cross | 3 elements | 9,780.0 | 97.7 | 100.10× faster |
| Array protocol: repr | 3 int64 elements | 11,211.5 | 86.3 | 129.91× faster |
| coplanar | 4 points | 12,182.5 | 66.5 | 183.20× faster |
| coplanar | 1,024 points | 749,113.5 | 987.5 | 758.60× faster |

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

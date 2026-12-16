# nvarray full benchmark (arm64, windows)

**2026-12-16 04:47 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1989/1997**
Median nvarray vs NumPy: **2.90× faster** · Average nvarray vs NumPy: **4.61× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 77.0 | 81.5 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 78.5 | 81.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 76.5 | 79.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 77.0 | 79.5 | 1.03× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 51.5 | 51.8 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.2 | 51.3 | 1.00× slower |
| Arguments: array copy | 8 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: array copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Array method: tobytes | 1,024 elements | 198.4 | 191.4 | 1.04× faster |
| Array method: tobytes | 3 elements | 81.2 | 76.6 | 1.06× faster |
| Array method: tolist | 3 elements | 101.1 | 92.6 | 1.09× faster |
| Array protocol: reversed | 3 int64 elements | 212.9 | 190.8 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 55,667.5 | 49,509.5 | 1.12× faster |
| Array method: transpose | 1,024 elements | 176.5 | 154.0 | 1.15× faster |
| Array method: transpose | 3 elements | 178.0 | 155.0 | 1.15× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,293.0 | 43,755.5 | 1.15× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 95.0 | 1.16× faster |
| Array method: reshape | 1,024 elements | 137.2 | 118.2 | 1.16× faster |
| Array method: tolist | 1,024 elements | 11,564.5 | 9,938.1 | 1.16× faster |
| Arguments: asarray copy | 512 × 3, float64 | 105.0 | 90.0 | 1.17× faster |
| Output reuse: isinf | 512 × 3, float64 | 430.0 | 355.0 | 1.21× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,420.3 | 1,172.3 | 1.21× faster |
| Output reuse: isnan | 512 × 3, float64 | 420.0 | 345.0 | 1.22× faster |
| Arguments: asarray copy | 8 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Output reuse: isfinite | 512 × 3, float64 | 420.0 | 340.0 | 1.24× faster |
| Array method: tolist.rows | 3 × 3 float64 | 157.0 | 127.0 | 1.24× faster |
| Array method: reshape | 3 elements | 137.0 | 107.9 | 1.27× faster |
| Array method: ravel | 1,024 elements | 97.6 | 75.9 | 1.29× faster |
| Array method: ravel | 3 elements | 97.8 | 75.8 | 1.29× faster |
| Output reuse: degrees | 8 × 3, float64 | 260.0 | 200.0 | 1.30× faster |
| float64 | scalar 3 | 103.5 | 78.5 | 1.32× faster |
| integer divmod | 1,024 elements, int64 | 1,888.7 | 1,428.2 | 1.32× faster |
| add | 3 elements | 249.8 | 188.3 | 1.33× faster |
| operator.divmod | 1,024 elements | 1,930.7 | 1,451.7 | 1.33× faster |
| float64 | scalar 1,024 | 104.5 | 78.5 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 400.0 | 300.0 | 1.33× faster |
| Output reuse: sqrt | 512 × 3, float64 | 780.0 | 580.0 | 1.34× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,346.7 | 1,001.3 | 1.34× faster |
| true divide | 1,024 elements | 480.3 | 354.2 | 1.36× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,982.0 | 38,160.5 | 1.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,500.0 | 1,100.0 | 1.36× faster |
| divide | 1,024 elements | 484.6 | 354.7 | 1.37× faster |
| fmax | 1,024 elements | 529.5 | 386.5 | 1.37× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 112.5 | 82.0 | 1.37× faster |
| iterable | 1,024 elements | 108.0 | 78.0 | 1.38× faster |
| isnan | 1,024 elements | 423.5 | 305.5 | 1.39× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,760.0 | 4,150.0 | 1.39× faster |
| multiply | 3 elements | 251.7 | 181.3 | 1.39× faster |
| subtract | 3 elements | 251.7 | 181.2 | 1.39× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,628.8 | 1,171.6 | 1.39× faster |
| integer floor divide | 1,024 elements, int64 | 1,392.8 | 1,000.5 | 1.39× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,810.0 | 4,160.0 | 1.40× faster |
| isinf | 1,024 elements | 426.0 | 304.5 | 1.40× faster |
| iterable | 3 elements | 108.5 | 77.5 | 1.40× faster |
| zeros | 1,024 elements | 229.3 | 163.0 | 1.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,550.0 | 1,100.0 | 1.41× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 46,911.0 | 32,899.0 | 1.43× faster |
| operator.floordiv | 1,024 elements | 1,409.6 | 985.2 | 1.43× faster |
| Output reuse: trunc | 512 × 3, float64 | 445.0 | 310.0 | 1.44× faster |
| Arguments: bincount weights | 512 elements | 1,065.0 | 740.0 | 1.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| maximum | 1,024 elements | 484.7 | 334.3 | 1.45× faster |
| mod | 3 elements | 275.1 | 188.2 | 1.46× faster |
| integer not equal | 1,024 elements, int64 | 459.2 | 312.2 | 1.47× faster |
| minimum | 1,024 elements | 489.6 | 331.7 | 1.48× faster |
| nvarray | 1,024 elements | 229.4 | 154.6 | 1.48× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,245.2 | 1,511.2 | 1.49× faster |
| remainder | 3 elements | 279.8 | 187.8 | 1.49× faster |
| zeros | 3 elements | 119.6 | 80.0 | 1.50× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 800.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 270.0 | 180.0 | 1.50× faster |
| nvarray | 3 elements | 119.9 | 79.7 | 1.50× faster |
| fmin | 1,024 elements | 526.5 | 348.5 | 1.51× faster |
| Output reuse: divmod | 8 × 3, float64 | 900.0 | 595.0 | 1.51× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,135.0 | 1,395.0 | 1.53× faster |
| empty | 3 elements | 120.3 | 78.6 | 1.53× faster |
| interp.periodic | 1,024 elements | 25,526.0 | 16,672.0 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,500.0 | 1.53× faster |
| fmin.different | 1,024 elements | 500.0 | 325.5 | 1.54× faster |
| integer less equal | 1,024 elements, int64 | 425.8 | 275.5 | 1.55× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,400.0 | 8,000.0 | 1.55× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 980.0 | 630.0 | 1.56× faster |
| negative | 1,024 elements | 403.0 | 258.6 | 1.56× faster |
| 3D vector addition | pre-existing rows | 261.1 | 167.5 | 1.56× faster |
| integer greater | 1,024 elements, int64 | 432.3 | 277.1 | 1.56× faster |
| Output reuse: trunc | 8 × 3, float64 | 250.0 | 160.0 | 1.56× faster |
| Output reuse: square | 8 × 3, float64 | 250.0 | 160.0 | 1.56× faster |
| true divide | 3 elements | 244.4 | 156.3 | 1.56× faster |
| integer less | 1,024 elements, int64 | 431.1 | 275.4 | 1.57× faster |
| trunc | 3 elements | 254.5 | 162.5 | 1.57× faster |
| 2D vector addition | pre-existing rows | 260.3 | 166.1 | 1.57× faster |
| divide | 3 elements | 244.1 | 155.5 | 1.57× faster |
| sqrt | 1,024 elements | 608.4 | 387.4 | 1.57× faster |
| 3D vector subtraction | pre-existing rows | 260.0 | 165.5 | 1.57× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: square | 512 × 3, float64 | 440.0 | 280.0 | 1.57× faster |
| 3D vector component-wise multiplication | pre-existing rows | 260.5 | 165.2 | 1.58× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,740.0 | 2,370.0 | 1.58× faster |
| power | 1,024 elements | 6,819.4 | 4,306.4 | 1.58× faster |
| pow | 1,024 elements | 6,823.1 | 4,306.8 | 1.58× faster |
| integer equal | 1,024 elements, int64 | 437.6 | 276.1 | 1.58× faster |
| frombuffer.writable | 1,024 elements | 162.5 | 102.0 | 1.59× faster |
| integer operator.not equal | 1,024 elements, int64 | 474.4 | 297.4 | 1.60× faster |
| integer greater equal | 1,024 elements, int64 | 438.2 | 274.7 | 1.60× faster |
| 2D vector subtraction | pre-existing rows | 260.7 | 163.4 | 1.60× faster |
| 2D vector component-wise multiplication | pre-existing rows | 259.6 | 162.5 | 1.60× faster |
| around.decimals | 1,024 elements | 2,091.0 | 1,308.5 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 400.0 | 250.0 | 1.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| absolute | 1,024 elements | 413.5 | 258.4 | 1.60× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,880.3 | 2,415.9 | 1.61× faster |
| abs | 1,024 elements | 414.4 | 257.9 | 1.61× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,250.0 | 1,400.0 | 1.61× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,250.0 | 1,400.0 | 1.61× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,675.0 | 9,750.0 | 1.61× faster |
| square | 3 elements | 254.0 | 157.5 | 1.61× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,600.0 | 7,800.0 | 1.62× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| round.decimals | 1,024 elements | 2,143.5 | 1,324.5 | 1.62× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,300.0 | 7,600.0 | 1.62× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,720.0 | 9,700.0 | 1.62× faster |
| Output reuse: signbit | 512 × 3, float64 | 390.0 | 240.0 | 1.62× faster |
| fabs | 3 elements | 254.5 | 156.5 | 1.63× faster |
| Output reuse: rint | 512 × 3, float64 | 440.0 | 270.0 | 1.63× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,820.0 | 9,705.0 | 1.63× faster |
| Output reuse: log2 | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| frombuffer.writable | 3 elements | 166.5 | 102.0 | 1.63× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,650.0 | 1.64× faster |
| floor divide | 3 elements | 271.0 | 165.5 | 1.64× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,950.0 | 7,900.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,000.0 | 7,900.0 | 1.65× faster |
| sin out | 8 elements | 280.0 | 170.0 | 1.65× faster |
| Arguments: empty like shape | 512 × 3, float64 | 290.0 | 175.0 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| sqrt out | 512 elements | 450.0 | 270.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| ndim | 3 elements | 153.5 | 92.0 | 1.67× faster |
| logical not | 1,024 elements | 665.4 | 398.1 | 1.67× faster |
| Output reuse: amax | 512 × 3, float64 | 9,280.0 | 5,550.0 | 1.67× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,250.0 | 1.68× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,250.0 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,250.0 | 1.68× faster |
| integer add | 3 elements, int64 | 246.7 | 146.8 | 1.68× faster |
| empty | 1,024 elements | 140.9 | 83.7 | 1.68× faster |
| Output reuse: radians | 8 × 3, float64 | 270.0 | 160.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| trunc | 1,024 elements | 441.0 | 260.5 | 1.69× faster |
| integer operator.equal | 1,024 elements, int64 | 444.6 | 261.9 | 1.70× faster |
| Output reuse: minimum | 512 × 3, float64 | 900.0 | 530.0 | 1.70× faster |
| ndim | 1,024 elements | 155.5 | 91.5 | 1.70× faster |
| integer operator.less | 1,024 elements, int64 | 444.9 | 261.7 | 1.70× faster |
| var | 3 elements | 4,567.0 | 2,679.5 | 1.70× faster |
| left shift | 3 elements | 248.1 | 144.9 | 1.71× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| Arguments: transpose axes | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| Output reuse: maximum | 512 × 3, float64 | 900.0 | 525.0 | 1.71× faster |
| integer maximum | 1,024 elements, int64 | 506.0 | 295.1 | 1.71× faster |
| integer operator.less equal | 1,024 elements, int64 | 451.5 | 262.9 | 1.72× faster |
| integer minimum | 1,024 elements, int64 | 506.4 | 294.8 | 1.72× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,290.0 | 750.0 | 1.72× faster |
| integer operator.greater | 1,024 elements, int64 | 450.6 | 261.7 | 1.72× faster |
| var | 1,024 elements | 5,485.5 | 3,168.5 | 1.73× faster |
| integer operator.greater equal | 1,024 elements, int64 | 456.2 | 263.2 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,950.0 | 1,700.0 | 1.74× faster |
| ones | 1,024 elements | 712.7 | 410.2 | 1.74× faster |
| Output reuse: clip | 512 × 3, float64 | 2,260.0 | 1,300.0 | 1.74× faster |
| right shift | 3 elements | 247.7 | 142.4 | 1.74× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,700.0 | 7,300.0 | 1.74× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,400.0 | 5,400.0 | 1.74× faster |
| Output reuse: divide | 512 × 3, float64 | 680.0 | 390.0 | 1.74× faster |
| integer floor divide | 3 elements, int64 | 247.3 | 141.7 | 1.75× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,520.0 | 870.0 | 1.75× faster |
| fromiter | 3 elements | 378.5 | 216.5 | 1.75× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| Arguments: fromiter count | 8 Python integers | 490.0 | 280.0 | 1.75× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,350.0 | 770.0 | 1.75× faster |
| arcsinh | 3 elements | 263.0 | 150.0 | 1.75× faster |
| Arguments: searchsorted right | 512 elements | 650.0 | 370.0 | 1.76× faster |
| fmax | 3 elements | 284.0 | 161.5 | 1.76× faster |
| empty like | 3 elements | 205.0 | 116.5 | 1.76× faster |
| Output reuse: amin | 512 × 3, float64 | 9,270.0 | 5,260.0 | 1.76× faster |
| Output reuse: exp | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 5,200.0 | 1.77× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,300.0 | 7,500.0 | 1.77× faster |
| array | 3 elements | 219.5 | 123.7 | 1.77× faster |
| fmin | 3 elements | 287.0 | 161.5 | 1.78× faster |
| sinh | 3 elements | 259.5 | 145.5 | 1.78× faster |
| Array protocol: unpickle | 3 int64 elements | 1,949.1 | 1,092.4 | 1.78× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,400.0 | 7,500.0 | 1.79× faster |
| bitwise and | 1,024 elements | 463.8 | 259.3 | 1.79× faster |
| Output reuse: tan | 512 × 3, float64 | 4,580.0 | 2,560.0 | 1.79× faster |
| atleast 1d | 3 elements | 226.5 | 126.5 | 1.79× faster |
| integer multiply | 3 elements, int64 | 247.1 | 138.0 | 1.79× faster |
| arctan | 3 elements | 253.5 | 141.5 | 1.79× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,100.0 | 7,300.0 | 1.79× faster |
| integer power | 3 elements, int64 | 246.4 | 136.9 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| Output reuse: abs | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| Output reuse: floor | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| Output reuse: ceil | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| integer pow | 3 elements, int64 | 245.8 | 136.5 | 1.80× faster |
| bitwise xor | 1,024 elements | 462.1 | 256.2 | 1.80× faster |
| add | 1,024 elements | 478.7 | 265.4 | 1.80× faster |
| Output reuse: expm1 | 8 × 3, float64 | 325.0 | 180.0 | 1.81× faster |
| atleast 1d | 1,024 elements | 228.5 | 126.5 | 1.81× faster |
| Array method: flatten | 3 elements | 164.6 | 91.1 | 1.81× faster |
| integer subtract | 1,024 elements, int64 | 465.8 | 257.8 | 1.81× faster |
| integer mod | 3 elements, int64 | 247.3 | 136.8 | 1.81× faster |
| copysign | 1,024 elements | 710.5 | 393.0 | 1.81× faster |
| isfinite | 1,024 elements | 418.0 | 231.0 | 1.81× faster |
| Array method: prod | 1,024 elements | 1,690.0 | 933.0 | 1.81× faster |
| bitwise or | 1,024 elements | 463.2 | 255.5 | 1.81× faster |
| integer subtract | 3 elements, int64 | 249.2 | 137.4 | 1.81× faster |
| Array method: copy | 3 elements | 163.7 | 90.2 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,650.0 | 1.82× faster |
| floor divide | 1,024 elements | 7,516.4 | 4,132.7 | 1.82× faster |
| integer remainder | 3 elements, int64 | 248.9 | 136.8 | 1.82× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 14,400.0 | 7,900.0 | 1.82× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: log | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| bitwise xor | 3 elements | 248.2 | 136.0 | 1.82× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,500.0 | 8,480.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: arctan | 8 × 3, float64 | 330.0 | 180.0 | 1.83× faster |
| Output reuse: negative | 512 × 3, float64 | 440.0 | 240.0 | 1.83× faster |
| rint | 3 elements | 243.0 | 132.0 | 1.84× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 190.0 | 1.84× faster |
| size | 1,024 elements | 182.5 | 99.0 | 1.84× faster |
| bitwise and | 3 elements | 248.6 | 134.8 | 1.84× faster |
| Output reuse: sinh | 8 × 3, float64 | 360.0 | 195.0 | 1.85× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,300.0 | 7,200.0 | 1.85× faster |
| 3D vector component-wise division | pre-existing rows | 256.2 | 138.5 | 1.85× faster |
| bitwise or | 3 elements | 248.5 | 134.2 | 1.85× faster |
| size | 3 elements | 182.5 | 98.5 | 1.85× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,800.0 | 6,900.0 | 1.86× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,400.0 | 1.86× faster |
| subtract | 1,024 elements | 481.9 | 258.6 | 1.86× faster |
| square | 1,024 elements | 442.0 | 237.0 | 1.86× faster |
| where(condition): 1d | 8 elements | 280.0 | 150.0 | 1.87× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 560.0 | 300.0 | 1.87× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,900.0 | 6,900.0 | 1.87× faster |
| unique: return counts | 512 elements | 7,185.0 | 3,840.0 | 1.87× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,300.0 | 7,100.0 | 1.87× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 750.0 | 400.0 | 1.88× faster |
| Output reuse: invert | 512 × 3, int64 | 450.0 | 240.0 | 1.88× faster |
| fmin.different | 3 elements | 256.0 | 136.5 | 1.88× faster |
| integer equal | 3 elements, int64 | 248.2 | 132.3 | 1.88× faster |
| nanmax | 1,024 elements, finite/NaN | 1,732.5 | 923.0 | 1.88× faster |
| Output reuse: equal | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| Output reuse: greater equal | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| Output reuse: not equal | 512 × 3, float64 | 780.0 | 415.0 | 1.88× faster |
| multiply | 1,024 elements | 481.8 | 256.3 | 1.88× faster |
| integer greater | 3 elements, int64 | 250.7 | 133.1 | 1.88× faster |
| integer less equal | 3 elements, int64 | 247.7 | 131.4 | 1.89× faster |
| integer less | 3 elements, int64 | 247.8 | 131.3 | 1.89× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,510.0 | 800.0 | 1.89× faster |
| Array method: copy | 1,024 elements | 335.6 | 177.8 | 1.89× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 899.9 | 1.89× faster |
| degrees | 3 elements | 227.3 | 120.2 | 1.89× faster |
| not equal | 1,024 elements | 588.4 | 311.0 | 1.89× faster |
| Arguments: bincount weights | 8 elements | 360.0 | 190.0 | 1.89× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,300.0 | 4,380.0 | 1.89× faster |
| integer not equal | 3 elements, int64 | 249.7 | 131.7 | 1.90× faster |
| rad2deg | 3 elements | 228.0 | 120.2 | 1.90× faster |
| arcsin | 3 elements | 268.5 | 141.5 | 1.90× faster |
| Output reuse: less | 512 × 3, float64 | 780.0 | 410.0 | 1.90× faster |
| Output reuse: less equal | 512 × 3, float64 | 780.0 | 410.0 | 1.90× faster |
| Output reuse: greater | 512 × 3, float64 | 780.0 | 410.0 | 1.90× faster |
| full | 1,024 elements | 667.0 | 350.0 | 1.91× faster |
| 2D vector component-wise division | pre-existing rows | 258.3 | 135.3 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| logical xor | 3 elements | 248.7 | 130.2 | 1.91× faster |
| expm1 | 3 elements | 258.5 | 135.0 | 1.91× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 900.0 | 470.0 | 1.91× faster |
| integer greater equal | 3 elements, int64 | 250.5 | 130.6 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 130.0 | 1.92× faster |
| equal | 3 elements | 255.7 | 132.9 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,350.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,350.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,350.0 | 1.93× faster |
| greater | 3 elements | 256.9 | 133.2 | 1.93× faster |
| not equal | 3 elements | 255.5 | 132.3 | 1.93× faster |
| Output reuse: power | 512 × 3, float64 | 10,120.0 | 5,240.0 | 1.93× faster |
| isscalar | 3 elements | 434.5 | 224.5 | 1.94× faster |
| Output reuse: floor divide | 8 × 3, float64 | 600.0 | 310.0 | 1.94× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 330.0 | 170.0 | 1.94× faster |
| less equal | 3 elements | 257.0 | 132.3 | 1.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,800.0 | 1.94× faster |
| log10 | 3 elements | 262.5 | 135.0 | 1.94× faster |
| divmod | 1,024 elements | 7,857.5 | 4,039.0 | 1.95× faster |
| log2 | 3 elements | 254.0 | 130.5 | 1.95× faster |
| exp | 3 elements | 254.0 | 130.5 | 1.95× faster |
| frombuffer | 1,024 elements | 165.5 | 85.0 | 1.95× faster |
| Output reuse: log1p | 8 × 3, float64 | 370.0 | 190.0 | 1.95× faster |
| log1p | 3 elements | 267.0 | 137.0 | 1.95× faster |
| nanmin | 1,024 elements, finite/NaN | 1,793.0 | 919.0 | 1.95× faster |
| frombuffer | 3 elements | 166.0 | 85.0 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,150.0 | 1,100.0 | 1.95× faster |
| integer operator.subtract | 1,024 elements, int64 | 478.1 | 244.5 | 1.96× faster |
| where(condition): 2d | 8 × 2 | 450.0 | 230.0 | 1.96× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,800.0 | 920.0 | 1.96× faster |
| deg2rad | 3 elements | 229.0 | 117.0 | 1.96× faster |
| logical or | 3 elements | 253.0 | 129.2 | 1.96× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,350.0 | 1,200.0 | 1.96× faster |
| radians | 3 elements | 227.2 | 116.0 | 1.96× faster |
| signbit | 1,024 elements | 405.5 | 207.0 | 1.96× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.0 | 5,000.0 | 1.96× faster |
| Array method: flatten | 1,024 elements | 353.2 | 179.8 | 1.96× faster |
| flip | 1,024 elements | 364.5 | 185.0 | 1.97× faster |
| greater equal | 3 elements | 258.5 | 131.1 | 1.97× faster |
| Output reuse: log10 | 8 × 3, float64 | 355.0 | 180.0 | 1.97× faster |
| logical and | 1,024 elements | 1,001.2 | 507.3 | 1.97× faster |
| arctan2 | 3 elements | 269.4 | 136.5 | 1.97× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 475.7 | 240.5 | 1.98× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,500.0 | 4,800.0 | 1.98× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,900.0 | 5,000.0 | 1.98× faster |
| right shift | 1,024 elements | 519.0 | 262.0 | 1.98× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,500.0 | 5,300.0 | 1.98× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,500.0 | 5,300.0 | 1.98× faster |
| Array protocol: pickle | 3 int64 elements | 3,131.3 | 1,578.6 | 1.98× faster |
| log | 3 elements | 257.0 | 129.5 | 1.98× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 477.8 | 240.7 | 1.99× faster |
| flip | 3 elements | 369.5 | 185.5 | 1.99× faster |
| operator.xor | 1,024 elements | 478.4 | 240.0 | 1.99× faster |
| Array method: astype | 3 elements | 202.2 | 101.4 | 1.99× faster |
| less | 3 elements | 262.8 | 131.6 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 450.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 450.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 4,200.0 | 2.00× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 250.0 | 2.00× faster |
| sqrt out | 8 elements | 240.0 | 120.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 500.0 | 250.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 250.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 150.0 | 2.00× faster |
| Output reuse: logical not | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: copysign | 512 × 3, float64 | 960.0 | 480.0 | 2.00× faster |
| operator.left shift | 3 elements | 258.4 | 129.0 | 2.00× faster |
| isscalar | 1,024 elements | 440.5 | 219.0 | 2.01× faster |
| isnan | 3 elements | 260.0 | 129.0 | 2.02× faster |
| integer multiply | 1,024 elements, int64 | 759.1 | 376.0 | 2.02× faster |
| signbit | 3 elements | 258.5 | 128.0 | 2.02× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,200.0 | 5,050.0 | 2.02× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,400.0 | 4,650.0 | 2.02× faster |
| integer operator.add | 3 elements, int64 | 260.8 | 129.0 | 2.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 4,100.0 | 2.02× faster |
| isfinite | 3 elements | 260.5 | 128.5 | 2.03× faster |
| rint | 1,024 elements | 433.0 | 213.5 | 2.03× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,700.0 | 3,300.0 | 2.03× faster |
| bincount | 3 elements | 268.5 | 132.0 | 2.03× faster |
| left shift | 1,024 elements | 497.4 | 244.3 | 2.04× faster |
| operator.right shift | 3 elements | 258.7 | 127.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,500.0 | 2,700.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,500.0 | 2,700.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,500.0 | 2,700.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,500.0 | 2,700.0 | 2.04× faster |
| Output reuse: concatenate | 8 × 3, float64 | 550.0 | 270.0 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 4,900.0 | 2.04× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,450.0 | 1,200.0 | 2.04× faster |
| isinf | 3 elements | 263.5 | 129.0 | 2.04× faster |
| round.decimals | 3 elements | 1,429.0 | 693.0 | 2.06× faster |
| full like | 1,024 elements | 810.5 | 392.5 | 2.06× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,200.0 | 3,000.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| operator.floordiv | 3 elements | 260.9 | 126.2 | 2.07× faster |
| linspace: dtype=float64 | 512 samples | 3,250.0 | 1,570.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,360.0 | 1,620.0 | 2.07× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,160.0 | 3,930.0 | 2.08× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,100.0 | 3,900.0 | 2.08× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| Output reuse: fmax | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| Output reuse: floor | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: ceil | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,480.0 | 2,630.0 | 2.08× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,480.0 | 1,670.0 | 2.08× faster |
| operator.divmod | 3 elements | 584.8 | 280.6 | 2.08× faster |
| logical and | 3 elements | 253.7 | 121.4 | 2.09× faster |
| operator.right shift | 1,024 elements | 529.5 | 253.3 | 2.09× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,500.0 | 5,500.0 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,100.0 | 2.09× faster |
| Arguments: astype dtype | 8 × 3, float64 | 230.0 | 110.0 | 2.09× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 3,100.0 | 2.10× faster |
| integer operator.multiply | 3 elements, int64 | 259.2 | 123.4 | 2.10× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,790.0 | 6,080.0 | 2.10× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| Output reuse: sign | 512 × 3, float64 | 990.0 | 470.0 | 2.11× faster |
| integer add | 1,024 elements, int64 | 465.1 | 220.7 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| integer operator.subtract | 3 elements, int64 | 261.5 | 123.6 | 2.12× faster |
| around.decimals | 3 elements | 1,412.5 | 667.5 | 2.12× faster |
| copysign | 3 elements | 273.0 | 129.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,700.0 | 2.12× faster |
| greater equal | 1,024 elements | 585.7 | 276.4 | 2.12× faster |
| repeat | 1,024 elements | 1,722.0 | 812.0 | 2.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,550.0 | 1,200.0 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 800.0 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 850.0 | 400.0 | 2.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 850.0 | 400.0 | 2.12× faster |
| greater | 1,024 elements | 585.9 | 275.2 | 2.13× faster |
| Output reuse: fmin | 512 × 3, float64 | 810.0 | 380.0 | 2.13× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,300.0 | 2.13× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 320.0 | 150.0 | 2.13× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,495.0 | 5,850.0 | 2.14× faster |
| integer operator.multiply | 1,024 elements, int64 | 772.4 | 361.3 | 2.14× faster |
| less equal | 1,024 elements | 588.7 | 275.3 | 2.14× faster |
| equal | 1,024 elements | 588.2 | 274.8 | 2.14× faster |
| integer divmod | 3 elements, int64 | 557.6 | 260.5 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| Output reuse: cos | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| shape | 1,024 elements | 167.5 | 78.0 | 2.15× faster |
| integer operator.remainder | 3 elements, int64 | 262.9 | 122.4 | 2.15× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,150.0 | 1,000.0 | 2.15× faster |
| shape | 3 elements | 168.0 | 78.0 | 2.15× faster |
| hypot | 3 elements | 251.6 | 116.8 | 2.15× faster |
| ones like | 1,024 elements | 947.0 | 439.0 | 2.16× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,230.0 | 570.0 | 2.16× faster |
| tan | 1,024 elements | 3,701.7 | 1,714.8 | 2.16× faster |
| integer operator.power | 3 elements, int64 | 261.1 | 120.9 | 2.16× faster |
| less | 1,024 elements | 594.4 | 274.4 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,450.0 | 3,900.0 | 2.17× faster |
| Output reuse: abs | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| Output reuse: positive | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| Output reuse: sign | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| operator.xor | 3 elements | 261.4 | 120.6 | 2.17× faster |
| Output reuse: exp | 512 × 3, float64 | 3,230.0 | 1,490.0 | 2.17× faster |
| integer operator.bitwise and | 3 elements, int64 | 261.0 | 120.3 | 2.17× faster |
| integer operator.bitwise or | 3 elements, int64 | 261.6 | 120.5 | 2.17× faster |
| operator.left shift | 1,024 elements | 509.2 | 234.5 | 2.17× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,935.0 | 890.0 | 2.17× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 610.0 | 280.0 | 2.18× faster |
| Output reuse: power | 8 × 3, float64 | 545.0 | 250.0 | 2.18× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,840.0 | 1,300.0 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,050.0 | 2.19× faster |
| exp | 1,024 elements | 2,298.5 | 1,048.5 | 2.19× faster |
| expm1 | 1,024 elements | 2,993.5 | 1,364.0 | 2.19× faster |
| copy | 1,024 elements | 504.0 | 229.5 | 2.20× faster |
| Array method: max | 1,024 elements | 491.9 | 223.6 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 330.0 | 150.0 | 2.20× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 990.0 | 450.0 | 2.20× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 150.0 | 2.20× faster |
| arccos | 3 elements | 234.2 | 106.4 | 2.20× faster |
| Array method: min | 1,024 elements | 489.1 | 222.0 | 2.20× faster |
| Arguments: tobytes order | 8 × 3, float64 | 265.0 | 120.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| sin | 3 elements | 234.9 | 106.0 | 2.22× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 239.8 | 108.0 | 2.22× faster |
| result type | 3 elements | 143.1 | 64.4 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,360.0 | 1,960.0 | 2.22× faster |
| tan | 3 elements | 234.5 | 105.3 | 2.23× faster |
| result type | 1,024 elements | 143.5 | 64.4 | 2.23× faster |
| where(condition): 1d | 512 elements | 1,160.0 | 520.0 | 2.23× faster |
| integer operator.greater equal | 3 elements, int64 | 262.8 | 117.8 | 2.23× faster |
| integer negative | 1,024 elements, int64 | 405.2 | 181.6 | 2.23× faster |
| Output reuse: multiply | 512 × 3, float64 | 625.0 | 280.0 | 2.23× faster |
| squeeze | 1 × 16 × 64 | 239.0 | 107.0 | 2.23× faster |
| integer positive | 1,024 elements, int64 | 410.6 | 183.8 | 2.23× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,700.0 | 2.24× faster |
| cos | 3 elements | 229.4 | 102.5 | 2.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,250.0 | 2.24× faster |
| integer operator.less equal | 3 elements, int64 | 263.7 | 117.5 | 2.24× faster |
| integer operator.less | 3 elements, int64 | 264.1 | 117.6 | 2.25× faster |
| integer operator.greater | 3 elements, int64 | 262.9 | 117.0 | 2.25× faster |
| integer absolute | 1,024 elements, int64 | 415.4 | 184.8 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 899.9 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 899.9 | 400.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| Output reuse: fabs | 8 × 3, float64 | 270.0 | 120.0 | 2.25× faster |
| Output reuse: add | 512 × 3, float64 | 630.0 | 280.0 | 2.25× faster |
| integer operator.equal | 3 elements, int64 | 264.0 | 117.0 | 2.26× faster |
| Output reuse: vecdot | 8 × 3, float64 | 610.0 | 270.0 | 2.26× faster |
| concatenate | 3 elements | 420.5 | 186.0 | 2.26× faster |
| integer abs | 1,024 elements, int64 | 416.3 | 183.9 | 2.26× faster |
| arctan | 1,024 elements | 3,580.0 | 1,581.0 | 2.26× faster |
| floor | 1,024 elements | 407.0 | 179.6 | 2.27× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,190.0 | 2,290.0 | 2.27× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,020.0 | 450.0 | 2.27× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 150.0 | 2.27× faster |
| ceil | 1,024 elements | 406.2 | 178.8 | 2.27× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 110.0 | 2.27× faster |
| Output reuse: isnan | 8 × 3, float64 | 250.0 | 110.0 | 2.27× faster |
| Output reuse: isfinite | 8 × 3, float64 | 250.0 | 110.0 | 2.27× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 110.0 | 2.27× faster |
| integer operator.not equal | 3 elements, int64 | 264.6 | 116.3 | 2.28× faster |
| integer negative | 3 elements, int64 | 227.4 | 99.9 | 2.28× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 980.0 | 430.0 | 2.28× faster |
| sign | 3 elements | 233.7 | 102.4 | 2.28× faster |
| logical not | 3 elements | 229.9 | 100.7 | 2.28× faster |
| Output reuse: sin | 8 × 3, float64 | 320.0 | 140.0 | 2.29× faster |
| bitwise invert | 1,024 elements | 413.5 | 180.6 | 2.29× faster |
| Output reuse: cos | 512 × 3, float64 | 4,170.0 | 1,820.0 | 2.29× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 550.0 | 240.0 | 2.29× faster |
| integer minimum | 3 elements, int64 | 246.9 | 107.7 | 2.29× faster |
| integer positive | 3 elements, int64 | 229.2 | 99.9 | 2.29× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,010.0 | 440.0 | 2.30× faster |
| positive | 3 elements | 229.9 | 100.0 | 2.30× faster |
| integer maximum | 3 elements, int64 | 247.4 | 107.6 | 2.30× faster |
| count nonzero | 3 elements | 218.5 | 95.0 | 2.30× faster |
| Output reuse: negative | 8 × 3, float64 | 265.0 | 115.0 | 2.30× faster |
| cos | 1,024 elements | 2,825.5 | 1,225.9 | 2.30× faster |
| bool | scalar 1,024 | 177.5 | 77.0 | 2.31× faster |
| Arguments: interp period | 512 elements | 10,760.0 | 4,660.0 | 2.31× faster |
| invert | 3 elements | 230.0 | 99.5 | 2.31× faster |
| bool | scalar 3 | 178.0 | 77.0 | 2.31× faster |
| linspace: retstep=True | 512 samples | 3,030.0 | 1,310.0 | 2.31× faster |
| atleast 2d | 1,024 elements | 394.5 | 170.5 | 2.31× faster |
| bitwise not | 1,024 elements | 417.9 | 180.6 | 2.31× faster |
| invert | 1,024 elements | 418.7 | 180.5 | 2.32× faster |
| bitwise invert | 3 elements | 230.6 | 99.1 | 2.33× faster |
| bitwise not | 3 elements | 230.4 | 99.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 699.9 | 300.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 699.9 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 699.9 | 300.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 300.0 | 2.33× faster |
| Output reuse: subtract | 512 × 3, float64 | 630.0 | 270.0 | 2.33× faster |
| integer operator.add | 1,024 elements, int64 | 473.3 | 202.7 | 2.33× faster |
| copy | 3 elements | 325.0 | 139.0 | 2.34× faster |
| integer absolute | 3 elements, int64 | 230.8 | 98.6 | 2.34× faster |
| atleast 2d | 3 elements | 399.5 | 170.5 | 2.34× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,400.0 | 2.36× faster |
| indices | 32 × 32 | 2,311.5 | 980.5 | 2.36× faster |
| integer abs | 3 elements, int64 | 232.5 | 98.6 | 2.36× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,700.0 | 2.36× faster |
| Output reuse: isinf | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 5,200.0 | 2.37× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 5,100.0 | 2.37× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,400.0 | 4,800.0 | 2.38× faster |
| Output reuse: divide | 8 × 3, float64 | 380.0 | 160.0 | 2.38× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,515.0 | 5,250.0 | 2.38× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 2,300.0 | 2.39× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,700.0 | 2,800.0 | 2.39× faster |
| integer operator.negative | 1,024 elements, int64 | 417.4 | 174.2 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 250.0 | 2.40× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| minimum | 3 elements | 253.7 | 105.7 | 2.40× faster |
| prod | 1,024 elements | 2,140.5 | 891.5 | 2.40× faster |
| maximum | 3 elements | 253.6 | 105.6 | 2.40× faster |
| integer operator.absolute | 1,024 elements, int64 | 424.6 | 176.8 | 2.40× faster |
| Output reuse: subtract | 8 × 3, float64 | 385.0 | 160.0 | 2.41× faster |
| integer operator.positive | 1,024 elements, int64 | 425.1 | 176.3 | 2.41× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| Output reuse: sum | 512 × 3, float64 | 4,030.0 | 1,660.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,300.0 | 6,300.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 699.9 | 2.43× faster |
| concatenate | 1,024 elements | 878.0 | 361.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,600.0 | 2,300.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 2,300.0 | 2.43× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,350.0 | 6,300.0 | 2.44× faster |
| Output reuse: add | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: multiply | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 2,250.0 | 2.44× faster |
| arcsin | 1,024 elements | 4,217.0 | 1,725.0 | 2.44× faster |
| arccos | 1,024 elements | 4,320.2 | 1,763.4 | 2.45× faster |
| Array method: all | 1,024 elements | 1,147.1 | 468.0 | 2.45× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| Arguments: index range | 512 × 3, float64 | 17,110.0 | 6,970.0 | 2.45× faster |
| linspace: dtype=bool | 512 samples | 3,710.0 | 1,510.0 | 2.46× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,500.0 | 6,300.0 | 2.46× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 650.0 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,600.0 | 3,900.0 | 2.46× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 14,900.0 | 6,050.0 | 2.46× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,170.0 | 2,505.0 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,100.0 | 4,100.0 | 2.46× faster |
| arange | 1,024 elements | 445.7 | 180.7 | 2.47× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,800.0 | 6,000.0 | 2.47× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 370.0 | 150.0 | 2.47× faster |
| isclose | 1,024 elements | 10,584.5 | 4,285.5 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,000.0 | 4,450.0 | 2.47× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,100.0 | 6,100.0 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,150.0 | 4,100.0 | 2.48× faster |
| 3D vector absolute value | pre-existing rows | 232.4 | 93.8 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,400.0 | 4,600.0 | 2.48× faster |
| abs | 3 elements | 233.6 | 94.2 | 2.48× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,285.0 | 920.0 | 2.48× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,400.0 | 6,200.0 | 2.48× faster |
| absolute | 3 elements | 233.5 | 94.0 | 2.48× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,850.0 | 3,950.0 | 2.49× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 14,600.0 | 5,850.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 999.9 | 400.0 | 2.50× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 600.0 | 2.50× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 500.0 | 200.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 500.0 | 200.0 | 2.50× faster |
| in-place right shift | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Output reuse: fmax | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| reshape | 1,024 elements | 447.5 | 179.0 | 2.50× faster |
| sqrt | 3 elements | 226.9 | 90.7 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,150.0 | 4,450.0 | 2.51× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,300.0 | 3,700.0 | 2.51× faster |
| power | 3 elements | 268.8 | 106.8 | 2.52× faster |
| mod | 1,024 elements | 7,490.3 | 2,973.8 | 2.52× faster |
| pow | 3 elements | 268.6 | 106.6 | 2.52× faster |
| 2D vector absolute value | pre-existing rows | 235.5 | 93.2 | 2.53× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 3,600.0 | 2.53× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,900.0 | 750.0 | 2.53× faster |
| remainder | 1,024 elements | 7,497.0 | 2,952.8 | 2.54× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,020.0 | 400.0 | 2.55× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,500.0 | 4,500.0 | 2.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| where | 1,024 elements | 1,108.0 | 433.3 | 2.56× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,540.0 | 990.0 | 2.57× faster |
| unravel index | 3 elements | 517.5 | 201.5 | 2.57× faster |
| integer operator.invert | 1,024 elements, int64 | 433.0 | 168.4 | 2.57× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| column stack | 1,024 elements | 2,226.0 | 864.0 | 2.58× faster |
| normalize | 1,024 elements | 1,901.4 | 738.0 | 2.58× faster |
| negative | 3 elements | 232.4 | 90.2 | 2.58× faster |
| linspace: dtype=int64 | 512 samples | 4,020.0 | 1,560.0 | 2.58× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 670.0 | 260.0 | 2.58× faster |
| Output reuse: left shift | 512 × 3, int64 | 670.0 | 260.0 | 2.58× faster |
| Output reuse: right shift | 512 × 3, int64 | 670.0 | 260.0 | 2.58× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,700.1 | 2,600.0 | 2.58× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 5,700.0 | 2.58× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| take | 1,024 elements | 2,468.5 | 954.0 | 2.59× faster |
| logical or | 1,024 elements | 1,002.0 | 387.2 | 2.59× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 660.0 | 255.0 | 2.59× faster |
| Output reuse: fmin | 8 × 3, float64 | 390.0 | 150.0 | 2.60× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,150.0 | 2,750.0 | 2.60× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 999.9 | 2.60× faster |
| integer pow | 1,024 elements, int64 | 1,288.8 | 495.1 | 2.60× faster |
| Output reuse: remainder | 8 × 3, float64 | 600.0 | 230.0 | 2.61× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 680.0 | 260.0 | 2.62× faster |
| ceil | 3 elements | 228.9 | 87.3 | 2.62× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,850.0 | 4,510.0 | 2.63× faster |
| transpose | 16 × 64 | 283.0 | 107.5 | 2.63× faster |
| 2D vector unary plus | pre-existing rows | 240.9 | 91.5 | 2.63× faster |
| Output reuse: sin | 512 × 3, float64 | 4,530.0 | 1,720.0 | 2.63× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,330.0 | 2,780.0 | 2.64× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,250.0 | 2.64× faster |
| int64 | scalar 1,024 | 198.0 | 75.0 | 2.64× faster |
| transpose | 1 × 3 | 284.0 | 107.5 | 2.64× faster |
| integer operator.positive | 3 elements, int64 | 243.1 | 91.9 | 2.65× faster |
| reshape | 3 elements | 450.5 | 170.0 | 2.65× faster |
| 3D vector unary plus | pre-existing rows | 240.1 | 90.6 | 2.65× faster |
| integer power | 1,024 elements, int64 | 1,288.9 | 486.0 | 2.65× faster |
| logical xor | 1,024 elements | 916.4 | 345.5 | 2.65× faster |
| floor | 3 elements | 230.4 | 86.6 | 2.66× faster |
| variable-count repeat | 8 elements, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 900.0 | 2.67× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| Arguments: tobytes order | 512 × 3, float64 | 960.0 | 360.0 | 2.67× faster |
| integer operator.negative | 3 elements, int64 | 242.2 | 90.7 | 2.67× faster |
| integer operator.invert | 3 elements, int64 | 241.7 | 90.5 | 2.67× faster |
| intp | scalar 3 | 200.5 | 75.0 | 2.67× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,240.0 | 1,210.0 | 2.68× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 5,600.0 | 2.68× faster |
| intp | scalar 1,024 | 201.0 | 75.0 | 2.68× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,450.0 | 2,400.0 | 2.69× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,450.0 | 2,400.0 | 2.69× faster |
| arange | 3 elements | 260.5 | 96.8 | 2.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| Arguments: reshape copy | 512 × 3, float64 | 970.0 | 360.0 | 2.69× faster |
| Array method: max | 3 elements | 378.3 | 140.3 | 2.70× faster |
| sinh | 1,024 elements | 4,930.0 | 1,828.0 | 2.70× faster |
| integer true divide | 1,024 elements, int64 | 1,667.9 | 617.5 | 2.70× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 850.0 | 2.71× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 4,100.0 | 2.71× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 310.0 | 114.5 | 2.71× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,400.0 | 2.71× faster |
| integer divide | 1,024 elements, int64 | 1,674.5 | 617.3 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 950.0 | 350.0 | 2.71× faster |
| Output reuse: copysign | 8 × 3, float64 | 380.0 | 140.0 | 2.71× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 5,150.0 | 2.72× faster |
| integer remainder | 1,024 elements, int64 | 1,392.0 | 511.2 | 2.72× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 5,200.0 | 2.73× faster |
| squeeze | 1 × 3 | 248.5 | 91.0 | 2.73× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,200.0 | 4,100.0 | 2.73× faster |
| integer operator.absolute | 3 elements, int64 | 245.2 | 89.7 | 2.73× faster |
| Array method: min | 3 elements | 376.8 | 137.7 | 2.74× faster |
| frombuffer.offset | 1,024 elements | 329.5 | 120.0 | 2.75× faster |
| integer mod | 1,024 elements, int64 | 1,391.7 | 506.2 | 2.75× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,650.0 | 600.0 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 800.0 | 2.75× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 501.2 | 182.2 | 2.75× faster |
| integer operator.power | 1,024 elements, int64 | 1,306.3 | 473.8 | 2.76× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,700.0 | 2.76× faster |
| nonzero | 3 elements | 391.5 | 141.5 | 2.77× faster |
| Array method: prod | 3 elements | 443.5 | 160.0 | 2.77× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,340.0 | 4,080.0 | 2.78× faster |
| frombuffer.offset | 3 elements | 331.0 | 119.0 | 2.78× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 511.7 | 183.8 | 2.78× faster |
| Output reuse: minimum | 8 × 3, float64 | 390.0 | 140.0 | 2.79× faster |
| linspace: endpoint=False | 512 samples | 2,820.0 | 1,010.0 | 2.79× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,750.0 | 1,700.0 | 2.79× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 503.1 | 179.8 | 2.80× faster |
| allclose | 1,024 elements | 11,758.5 | 4,200.5 | 2.80× faster |
| 2D vector addition | indexed row, tuple as right operand | 514.8 | 183.9 | 2.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 250.0 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 250.0 | 2.80× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 3,250.0 | 2.80× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 250.0 | 2.80× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 420.0 | 150.0 | 2.80× faster |
| sign | 1,024 elements | 939.7 | 334.8 | 2.81× faster |
| int64 | scalar 3 | 209.5 | 74.5 | 2.81× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,692.2 | 601.4 | 2.81× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,800.0 | 2.82× faster |
| Array method: sum | 1,024 elements | 575.9 | 204.3 | 2.82× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 494.7 | 175.3 | 2.82× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,320.0 | 820.0 | 2.83× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,250.0 | 2.83× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,405.0 | 496.0 | 2.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 850.0 | 300.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 850.0 | 300.0 | 2.83× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,600.0 | 5,500.0 | 2.84× faster |
| unravel index | 1,024 elements | 1,959.0 | 690.5 | 2.84× faster |
| where(condition): 2d | 512 × 2 | 4,235.0 | 1,490.0 | 2.84× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,070.0 | 1,080.0 | 2.84× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 528.2 | 185.4 | 2.85× faster |
| 3D vector addition | indexed row, tuple as right operand | 528.9 | 185.5 | 2.85× faster |
| sum method: out | 8 × 4 × 3, float64 | 970.0 | 340.0 | 2.85× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 513.2 | 179.8 | 2.85× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,700.0 | 5,500.0 | 2.85× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| Output reuse: maximum | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Output reuse: var | 512 × 3, float64 | 13,175.0 | 4,610.0 | 2.86× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,600.0 | 5,450.0 | 2.86× faster |
| 2D vector addition | indexed row, tuple as left operand | 512.9 | 178.9 | 2.87× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,300.0 | 2.87× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,100.0 | 2.87× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 503.6 | 175.3 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 529.9 | 184.1 | 2.88× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,060.0 | 2,450.0 | 2.88× faster |
| random.rand | 3 elements | 380.5 | 132.0 | 2.88× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,250.0 | 4,595.0 | 2.88× faster |
| matmul | 1,024 elements | 893.8 | 309.9 | 2.88× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,300.0 | 5,300.0 | 2.89× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,300.0 | 5,300.0 | 2.89× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,600.0 | 5,400.0 | 2.89× faster |
| fliplr | 1,024 elements | 261.5 | 90.5 | 2.89× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,480.0 | 1,550.0 | 2.89× faster |
| log1p | 1,024 elements | 4,847.5 | 1,675.0 | 2.89× faster |
| fliplr | 3 elements | 262.0 | 90.5 | 2.90× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,350.0 | 5,300.0 | 2.90× faster |
| log2 | 1,024 elements | 3,119.0 | 1,075.5 | 2.90× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,750.0 | 3,700.0 | 2.91× faster |
| array equal | 1,024 elements | 1,291.5 | 444.5 | 2.91× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,570.0 | 540.0 | 2.91× faster |
| log | 1,024 elements | 3,125.5 | 1,075.0 | 2.91× faster |
| divmod | 3 elements | 568.3 | 195.3 | 2.91× faster |
| 3D vector addition | indexed row, tuple as left operand | 532.2 | 182.6 | 2.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 600.0 | 2.92× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 730.0 | 250.0 | 2.92× faster |
| array equiv | 1,024 elements | 1,465.0 | 501.5 | 2.92× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,200.0 | 5,200.0 | 2.92× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,000.0 | 2,050.0 | 2.93× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,150.0 | 2,100.0 | 2.93× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,050.0 | 700.0 | 2.93× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 910.0 | 310.0 | 2.94× faster |
| array equiv | 3 elements | 1,058.5 | 360.5 | 2.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,350.0 | 800.0 | 2.94× faster |
| outer | 1,024 elements | 7,223.5 | 2,459.0 | 2.94× faster |
| empty like | 1,024 elements | 334.5 | 113.5 | 2.95× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 560.0 | 190.0 | 2.95× faster |
| diag | 32 elements | 968.5 | 328.5 | 2.95× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 534.3 | 181.2 | 2.95× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,850.0 | 3,000.0 | 2.95× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 538.1 | 182.4 | 2.95× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,185.0 | 4,460.0 | 2.96× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 2,300.0 | 2.96× faster |
| Output reuse: log | 512 × 3, float64 | 4,530.0 | 1,530.0 | 2.96× faster |
| linalg.norm | 1,024 elements | 1,207.9 | 407.9 | 2.96× faster |
| array equal | 3 elements | 890.0 | 300.5 | 2.96× faster |
| Arguments: var correction | 512 × 3, float64 | 13,290.0 | 4,480.0 | 2.97× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 2,150.0 | 2.98× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,370.0 | 4,490.0 | 2.98× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 528.3 | 177.0 | 2.98× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 529.4 | 176.8 | 2.99× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 899.9 | 300.0 | 3.00× faster |
| 3D vector negation | pre-existing rows | 249.0 | 83.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 300.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 300.0 | 3.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 200.0 | 3.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 300.0 | 3.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 300.0 | 3.00× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,200.0 | 400.0 | 3.00× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 100.0 | 3.00× faster |
| in-place power | 3 elements | 300.0 | 100.0 | 3.00× faster |
| in-place bitwise and | 3 elements | 600.0 | 200.0 | 3.00× faster |
| Arguments: reshape copy | 8 × 3, float64 | 690.0 | 230.0 | 3.00× faster |
| Output reuse: round | 512 × 3, float64 | 840.0 | 280.0 | 3.00× faster |
| clip | 1,024 elements | 1,917.7 | 636.9 | 3.01× faster |
| 2D vector negation | pre-existing rows | 248.3 | 82.2 | 3.02× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,950.0 | 2,300.0 | 3.02× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,950.0 | 2,300.0 | 3.02× faster |
| 2D vector addition | existing row, tuple as right operand | 412.5 | 136.5 | 3.02× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,150.0 | 3.02× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,150.0 | 3.02× faster |
| arctan2 | 1,024 elements | 8,657.3 | 2,861.5 | 3.03× faster |
| Array method: astype | 1,024 elements | 626.3 | 206.8 | 3.03× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,030.0 | 1,330.0 | 3.03× faster |
| Arguments: index range | 8 × 3, float64 | 1,245.0 | 410.0 | 3.04× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,800.0 | 1,900.0 | 3.05× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,230.0 | 730.0 | 3.05× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,050.0 | 1,650.0 | 3.06× faster |
| Output reuse: std | 512 × 3, float64 | 13,690.0 | 4,470.0 | 3.06× faster |
| 2D vector subtraction | existing row, tuple as right operand | 415.3 | 135.4 | 3.07× faster |
| Output reuse: logical not | 512 × 3, float64 | 830.0 | 270.0 | 3.07× faster |
| isneginf | 1,024 elements | 1,285.0 | 418.0 | 3.07× faster |
| Output reuse: clip | 8 × 3, float64 | 1,230.0 | 400.0 | 3.08× faster |
| Output reuse: greater | 8 × 3, float64 | 400.0 | 130.0 | 3.08× faster |
| Output reuse: greater equal | 8 × 3, float64 | 400.0 | 130.0 | 3.08× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,000.0 | 3.10× faster |
| random.rand | 1,024 elements | 3,801.0 | 1,226.0 | 3.10× faster |
| squared distance | 1,024 elements | 1,352.4 | 435.9 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,900.0 | 1,900.0 | 3.11× faster |
| Output reuse: less equal | 8 × 3, float64 | 405.0 | 130.0 | 3.12× faster |
| Array method: any | 3 elements | 734.5 | 235.5 | 3.12× faster |
| 2D vector addition | existing row, tuple as left operand | 413.9 | 132.7 | 3.12× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,310.0 | 740.0 | 3.12× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 800.0 | 3.12× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 800.0 | 3.12× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 1,600.0 | 3.12× faster |
| diag | 3 elements | 742.5 | 237.5 | 3.13× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 419.8 | 134.1 | 3.13× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,800.0 | 1,850.0 | 3.14× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,820.0 | 580.0 | 3.14× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,820.0 | 580.0 | 3.14× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,645.0 | 1,480.0 | 3.14× faster |
| 2D vector subtraction | existing row, tuple as left operand | 420.7 | 133.9 | 3.14× faster |
| diagonal | 1 × 3 | 485.5 | 154.5 | 3.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 700.0 | 3.14× faster |
| eye | 32 × 32 | 1,013.5 | 322.0 | 3.15× faster |
| Output reuse: equal | 8 × 3, float64 | 410.0 | 130.0 | 3.15× faster |
| Output reuse: not equal | 8 × 3, float64 | 410.0 | 130.0 | 3.15× faster |
| Output reuse: less | 8 × 3, float64 | 410.0 | 130.0 | 3.15× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,210.0 | 700.0 | 3.16× faster |
| 3D vector addition | existing row, tuple as right operand | 437.2 | 138.3 | 3.16× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 950.0 | 300.0 | 3.17× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 710.0 | 3.17× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 423.1 | 133.3 | 3.17× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,200.0 | 3.18× faster |
| Arguments: take clip | 8 × 3, float64 | 700.0 | 220.0 | 3.18× faster |
| 3D vector subtraction | existing row, tuple as right operand | 437.8 | 137.5 | 3.18× faster |
| sort | 1,024 elements, non-monotonic, repeated | 12,396.0 | 3,889.0 | 3.19× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,900.0 | 1,850.0 | 3.19× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,500.0 | 470.0 | 3.19× faster |
| Arguments: std correction | 512 × 3, float64 | 13,785.0 | 4,310.0 | 3.20× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 750.0 | 3.20× faster |
| Arguments: searchsorted right | 8 elements | 640.0 | 200.0 | 3.20× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,880.0 | 4,320.0 | 3.21× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,840.0 | 4,300.0 | 3.22× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 436.8 | 135.7 | 3.22× faster |
| Arguments: fromiter count | 512 Python integers | 7,020.0 | 2,180.0 | 3.22× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 407.4 | 126.4 | 3.22× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 416.1 | 129.0 | 3.23× faster |
| diagonal | 32 × 32 | 499.5 | 154.5 | 3.23× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,070.0 | 330.0 | 3.24× faster |
| vstack | 1,024 elements | 1,911.5 | 589.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 200.0 | 3.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 200.0 | 3.25× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,600.0 | 799.9 | 3.25× faster |
| matmul | 3 elements | 460.2 | 141.3 | 3.26× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,405.0 | 1,350.0 | 3.26× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,320.0 | 710.0 | 3.27× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 441.9 | 135.1 | 3.27× faster |
| linalg.det | 32 × 32 | 6,358.9 | 1,943.9 | 3.27× faster |
| count nonzero | 1,024 elements | 576.5 | 176.0 | 3.28× faster |
| trace | 32 × 32 | 706.0 | 215.5 | 3.28× faster |
| 3D vector subtraction | existing row, tuple as left operand | 444.6 | 135.6 | 3.28× faster |
| determinant | 32 × 32 | 6,346.5 | 1,932.9 | 3.28× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,450.0 | 1,050.0 | 3.29× faster |
| Arguments: index tuple | 512 × 3, float64 | 920.0 | 280.0 | 3.29× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.1 | 2,100.0 | 3.29× faster |
| sort | 3 elements, non-monotonic | 587.5 | 178.5 | 3.29× faster |
| Output reuse: positive | 512 × 3, float64 | 790.0 | 240.0 | 3.29× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,000.0 | 3.30× faster |
| fromiter | 1,024 elements | 13,610.0 | 4,114.5 | 3.31× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 430.5 | 130.1 | 3.31× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,550.0 | 6,200.0 | 3.31× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 19,900.0 | 6,000.0 | 3.32× faster |
| eye | 2 × 2 | 733.5 | 220.5 | 3.33× faster |
| 3D vector addition | existing row, tuple as left operand | 445.6 | 133.8 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,030.0 | 2,105.0 | 3.34× faster |
| cumprod | 1,024 elements | 4,243.9 | 1,266.4 | 3.35× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,100.0 | 3,900.0 | 3.36× faster |
| operator.matmul | 1,024 elements | 933.0 | 277.5 | 3.36× faster |
| random.uniform | 1,024 elements | 4,563.0 | 1,353.5 | 3.37× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| Arguments: unique equal nan | 512 elements | 7,670.0 | 2,270.0 | 3.38× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,555.0 | 460.0 | 3.38× faster |
| Arguments: take wrap | 8 × 3, float64 | 710.0 | 210.0 | 3.38× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 432.4 | 127.8 | 3.38× faster |
| dot | 1,024 elements | 815.6 | 241.0 | 3.38× faster |
| Output reuse: right shift | 8 × 3, int64 | 440.0 | 130.0 | 3.38× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,225.0 | 360.0 | 3.40× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,840.0 | 540.0 | 3.41× faster |
| Arguments: index tuple | 8 × 3, float64 | 920.0 | 270.0 | 3.41× faster |
| inner | 1,024 elements | 944.5 | 277.0 | 3.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 445.0 | 130.0 | 3.42× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,255.0 | 365.0 | 3.44× faster |
| positive | 1,024 elements | 630.1 | 182.8 | 3.45× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,100.0 | 3,800.0 | 3.45× faster |
| column stack | 3 elements | 1,275.5 | 369.5 | 3.45× faster |
| vecdot | 3 elements | 444.0 | 128.5 | 3.46× faster |
| Output reuse: hypot | 8 × 3, float64 | 450.0 | 130.0 | 3.46× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 450.0 | 130.0 | 3.46× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 485.0 | 3.46× faster |
| Output reuse: mean | 512 × 3, float64 | 5,240.0 | 1,510.0 | 3.47× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 699.9 | 200.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise and | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise xor | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place left shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place right shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,220.0 | 1,205.0 | 3.50× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,610.0 | 1,315.0 | 3.51× faster |
| integer divide | 3 elements, int64 | 524.5 | 149.5 | 3.51× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,150.0 | 1,750.0 | 3.51× faster |
| Array protocol: iter | 3 int64 elements | 391.5 | 111.3 | 3.52× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 850.0 | 3.53× faster |
| trace | 1 × 3 | 690.5 | 195.5 | 3.53× faster |
| sin | 1,024 elements | 4,106.3 | 1,159.1 | 3.54× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 1,100.0 | 3.55× faster |
| integer true divide | 3 elements, int64 | 530.8 | 149.6 | 3.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 450.0 | 3.56× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,950.0 | 1,110.0 | 3.56× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 950.0 | 3.58× faster |
| vstack | 3 elements | 1,408.5 | 392.0 | 3.59× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 750.0 | 3.60× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 250.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 900.0 | 250.0 | 3.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,250.0 | 900.0 | 3.61× faster |
| all | 1,024 elements | 1,552.5 | 429.7 | 3.61× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,500.0 | 2,900.0 | 3.62× faster |
| Output reuse: prod | 512 × 3, float64 | 3,840.0 | 1,060.0 | 3.62× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,800.0 | 1,600.0 | 3.62× faster |
| diff | 1,024 elements | 1,553.5 | 427.5 | 3.63× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 426.5 | 116.9 | 3.65× faster |
| diff | 3 elements | 1,286.5 | 351.0 | 3.67× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| Arguments: astype dtype | 512 × 3, float64 | 880.0 | 240.0 | 3.67× faster |
| arcsinh | 1,024 elements | 6,712.5 | 1,828.0 | 3.67× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 2,500.0 | 3.68× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 460.0 | 125.0 | 3.68× faster |
| stack | 1,024 elements | 1,857.6 | 503.9 | 3.69× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,900.0 | 1,600.0 | 3.69× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,800.0 | 2,650.0 | 3.70× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,550.0 | 2,850.0 | 3.70× faster |
| squared length | 1,024 elements | 851.6 | 230.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,150.0 | 850.0 | 3.71× faster |
| cross | 1,024 × 3 | 16,539.0 | 4,459.1 | 3.71× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,729.0 | 5,310.8 | 3.71× faster |
| Array protocol: iter | 1,024 int64 elements | 19,455.0 | 5,233.3 | 3.72× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,750.0 | 470.0 | 3.72× faster |
| meshgrid | two 32-element vectors | 7,029.0 | 1,887.0 | 3.72× faster |
| ravel multi index | 3 elements | 645.0 | 172.5 | 3.74× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| Output reuse: left shift | 8 × 3, int64 | 450.0 | 120.0 | 3.75× faster |
| rollaxis | 1 × 3 | 510.0 | 136.0 | 3.75× faster |
| take | 3 elements | 619.5 | 165.0 | 3.75× faster |
| Output reuse: argmax | 8 × 3, float64 | 640.0 | 170.0 | 3.76× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,770.0 | 470.0 | 3.77× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 1,300.0 | 3.77× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 1,300.0 | 3.77× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,290.0 | 340.0 | 3.79× faster |
| rollaxis | 16 × 64 | 516.0 | 136.0 | 3.79× faster |
| distance | 1,024 elements | 1,816.0 | 476.3 | 3.81× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,100.0 | 3.82× faster |
| integer operator.matmul | 3 elements, int64 | 470.5 | 123.2 | 3.82× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,660.0 | 1,220.0 | 3.82× faster |
| Output reuse: argmin | 8 × 3, float64 | 650.0 | 170.0 | 3.82× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,530.0 | 1,445.0 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,270.0 | 330.0 | 3.85× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 810.0 | 210.0 | 3.86× faster |
| Arguments: full like shape | 8 × 3, float64 | 810.0 | 210.0 | 3.86× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,410.0 | 1,660.0 | 3.86× faster |
| Arguments: take clip | 512 × 3, float64 | 3,670.0 | 950.0 | 3.86× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 274.5 | 71.0 | 3.87× faster |
| argmax | 1,024 elements | 1,202.0 | 310.5 | 3.87× faster |
| isposinf | 1,024 elements | 1,607.0 | 415.0 | 3.87× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 2,500.0 | 3.88× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| identity | 32 × 32 | 1,354.0 | 348.0 | 3.89× faster |
| Output reuse: stack | 8 × 3, float64 | 1,600.0 | 410.0 | 3.90× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,640.0 | 420.0 | 3.90× faster |
| degrees | 1,024 elements | 1,195.9 | 306.2 | 3.91× faster |
| rad2deg | 1,024 elements | 1,196.6 | 306.2 | 3.91× faster |
| Array protocol: repr | 1,024 int64 elements | 15,680.0 | 4,006.5 | 3.91× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,350.0 | 600.0 | 3.92× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,870.0 | 475.0 | 3.94× faster |
| moveaxis | 16 × 64 | 1,687.0 | 428.5 | 3.94× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,150.0 | 800.0 | 3.94× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,850.0 | 2,500.0 | 3.94× faster |
| broadcast arrays | 1,024 elements | 842.5 | 212.0 | 3.97× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,630.0 | 410.0 | 3.98× faster |
| full like | 3 elements | 622.5 | 156.5 | 3.98× faster |
| moveaxis | 1 × 3 | 1,707.0 | 427.0 | 4.00× faster |
| in-place left shift | 3 elements | 599.9 | 150.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 800.0 | 200.0 | 4.00× faster |
| in-place bitwise or | 3 elements | 600.0 | 150.0 | 4.00× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,120.0 | 280.0 | 4.00× faster |
| broadcast arrays | 3 elements | 843.0 | 210.5 | 4.00× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,565.0 | 390.0 | 4.01× faster |
| unique: return index | 512 elements | 13,060.0 | 3,250.0 | 4.02× faster |
| flatnonzero | 3 elements | 766.5 | 190.5 | 4.02× faster |
| integer operator.true divide | 3 elements, int64 | 542.1 | 134.2 | 4.04× faster |
| interp.unordered | 3 elements | 640.5 | 158.5 | 4.04× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,350.0 | 1,320.0 | 4.05× faster |
| broadcast shapes | 3 elements | 802.0 | 197.5 | 4.06× faster |
| ix  | 1,024 elements | 1,451.5 | 357.4 | 4.06× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 570.0 | 140.0 | 4.07× faster |
| sin out | 512 elements | 2,730.0 | 670.0 | 4.07× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 775.0 | 190.0 | 4.08× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,145.0 | 280.0 | 4.09× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,400.0 | 1,320.0 | 4.09× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 860.0 | 210.0 | 4.10× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 860.0 | 210.0 | 4.10× faster |
| broadcast shapes | 1,024 elements | 807.0 | 196.5 | 4.11× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,110.0 | 270.0 | 4.11× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| around | 1,024 elements | 860.5 | 208.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 650.0 | 4.15× faster |
| vecdot | 1,024 elements | 879.0 | 211.0 | 4.17× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 600.0 | 4.17× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,750.0 | 3,300.0 | 4.17× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,085.0 | 500.0 | 4.17× faster |
| ix  | 3 elements | 1,461.3 | 349.7 | 4.18× faster |
| identity | 2 × 2 | 1,036.5 | 247.5 | 4.19× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 900.0 | 4.22× faster |
| Arguments: ones like shape | 8 × 3, float64 | 845.0 | 200.0 | 4.23× faster |
| full | 3 elements | 479.5 | 113.0 | 4.24× faster |
| hypot | 1,024 elements | 3,026.0 | 712.9 | 4.24× faster |
| cumsum | 1,024 elements | 4,258.5 | 1,003.0 | 4.25× faster |
| where | 3 elements | 499.8 | 117.7 | 4.25× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,550.0 | 600.0 | 4.25× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 850.0 | 200.0 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 850.0 | 200.0 | 4.25× faster |
| searchsorted | 3 elements | 589.0 | 138.5 | 4.25× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,170.0 | 510.0 | 4.25× faster |
| Array method: sum | 3 elements | 368.8 | 86.4 | 4.27× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,795.0 | 420.0 | 4.27× faster |
| Array method: mean | 1,024 elements | 1,556.5 | 364.0 | 4.28× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 699.9 | 4.29× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,600.0 | 600.0 | 4.33× faster |
| ptp | 1,024 elements | 1,591.5 | 367.0 | 4.34× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 3,100.0 | 4.35× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,050.0 | 700.0 | 4.36× faster |
| repeat | 3 elements | 570.0 | 130.5 | 4.37× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 400.0 | 4.38× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,500.0 | 800.0 | 4.38× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 800.0 | 4.38× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,750.0 | 400.0 | 4.38× faster |
| interp | 3 elements | 664.0 | 151.5 | 4.38× faster |
| log10 | 1,024 elements | 4,712.5 | 1,073.5 | 4.39× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 750.0 | 4.40× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 750.0 | 4.40× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,070.0 | 470.0 | 4.40× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,650.0 | 600.0 | 4.42× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,550.0 | 350.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,730.0 | 390.0 | 4.44× faster |
| stack | 3 elements | 1,346.7 | 303.4 | 4.44× faster |
| Array protocol: contains | 1,024 int64 elements | 1,156.8 | 260.4 | 4.44× faster |
| 2D vector cross product | pre-existing rows | 313.5 | 70.4 | 4.45× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,605.0 | 360.0 | 4.46× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,825.0 | 1,530.0 | 4.46× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,120.0 | 6,930.0 | 4.49× faster |
| round | 1,024 elements | 813.9 | 181.2 | 4.49× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,350.0 | 300.0 | 4.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 800.0 | 4.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 200.0 | 4.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 200.0 | 4.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 900.0 | 200.0 | 4.50× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,350.0 | 300.0 | 4.50× faster |
| operator.matmul | 3 elements | 495.0 | 109.5 | 4.52× faster |
| hstack | 1,024 elements | 1,405.9 | 310.8 | 4.52× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,515.0 | 6,880.0 | 4.58× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 600.0 | 4.58× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 500.0 | 4.60× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 650.0 | 4.62× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 650.0 | 4.62× faster |
| interp.unordered | 1,024 elements | 49,537.0 | 10,712.0 | 4.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 800.0 | 4.62× faster |
| Array method: all | 3 elements | 638.1 | 137.8 | 4.63× faster |
| nansum | 1,024 elements, finite/NaN | 4,421.5 | 954.5 | 4.63× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,805.0 | 6,000.0 | 4.63× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,180.0 | 470.0 | 4.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| inner | 3 elements | 512.5 | 109.5 | 4.68× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 550.0 | 4.73× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,615.0 | 340.0 | 4.75× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,570.0 | 540.0 | 4.76× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,575.0 | 540.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 650.0 | 4.77× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,550.0 | 325.0 | 4.77× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,300.0 | 900.0 | 4.78× faster |
| std | 1,024 elements | 5,878.5 | 1,230.0 | 4.78× faster |
| fabs | 1,024 elements | 1,539.5 | 321.5 | 4.79× faster |
| ravel multi index | 1,024 elements | 3,689.0 | 769.0 | 4.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 500.0 | 4.80× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,880.0 | 2,050.0 | 4.82× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,530.0 | 5,900.0 | 4.84× faster |
| argmax | 3 elements | 669.0 | 137.5 | 4.87× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,890.0 | 2,030.0 | 4.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 550.0 | 4.91× faster |
| zeros like: dtype=float | 512 elements | 885.0 | 180.0 | 4.92× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,220.0 | 450.0 | 4.93× faster |
| zeros like: dtype=int | 512 elements | 890.0 | 180.0 | 4.94× faster |
| Output reuse: stack | 512 × 3, float64 | 4,470.0 | 900.0 | 4.97× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,720.0 | 950.0 | 4.97× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,250.0 | 850.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,000.0 | 200.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,500.0 | 500.0 | 5.00× faster |
| in-place floor divide | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place mod | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 100.0 | 5.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,500.0 | 499.9 | 5.00× faster |
| expand dims | 1,024 elements | 1,028.0 | 205.5 | 5.00× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,205.0 | 5,000.0 | 5.04× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,275.0 | 4,990.0 | 5.07× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,420.0 | 280.0 | 5.07× faster |
| argmin | 3 elements | 662.5 | 130.5 | 5.08× faster |
| Output reuse: amax | 8 × 3, float64 | 1,270.0 | 250.0 | 5.08× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,900.0 | 570.0 | 5.09× faster |
| zeros like | 1,024 elements | 862.0 | 169.2 | 5.09× faster |
| expand dims | 3 elements | 1,046.5 | 205.0 | 5.10× faster |
| broadcast to | 1,024 elements | 1,483.5 | 290.0 | 5.12× faster |
| sum | 1,024 elements | 1,086.1 | 212.0 | 5.12× faster |
| Array method: any | 1,024 elements | 1,210.0 | 236.0 | 5.13× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 350.0 | 5.14× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,550.0 | 300.0 | 5.17× faster |
| broadcast to | 3 elements | 1,500.0 | 290.0 | 5.17× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,450.0 | 1,050.0 | 5.19× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,455.0 | 280.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,825.0 | 4,960.0 | 5.21× faster |
| Output reuse: round | 8 × 3, float64 | 625.0 | 120.0 | 5.21× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,875.0 | 4,950.0 | 5.23× faster |
| array | 1,024 elements | 20,964.5 | 4,009.7 | 5.23× faster |
| 3D vector dot product | pre-existing rows | 382.2 | 73.0 | 5.24× faster |
| meshgrid | two 3-element vectors | 6,357.5 | 1,213.0 | 5.24× faster |
| around | 3 elements | 668.5 | 127.5 | 5.24× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,100.0 | 400.0 | 5.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,150.0 | 600.0 | 5.25× faster |
| amax | 1,024 elements | 968.4 | 183.9 | 5.27× faster |
| nonzero | 1,024 elements | 2,982.0 | 566.0 | 5.27× faster |
| dot | 3 elements | 385.3 | 73.1 | 5.27× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,535.0 | 1,050.0 | 5.27× faster |
| argsort | 3 elements, non-monotonic | 763.0 | 144.5 | 5.28× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,465.0 | 5,010.0 | 5.28× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,390.0 | 640.0 | 5.30× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,800.0 | 2,600.0 | 5.31× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,685.0 | 5,010.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 600.0 | 5.33× faster |
| Output reuse: amin | 8 × 3, float64 | 1,285.0 | 240.0 | 5.35× faster |
| zeros like: dtype=int | 8 elements | 750.0 | 140.0 | 5.36× faster |
| zeros like: dtype=float | 8 elements | 750.0 | 140.0 | 5.36× faster |
| zeros like: dtype=bool | 8 elements | 750.0 | 140.0 | 5.36× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,500.0 | 840.0 | 5.36× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,385.0 | 630.0 | 5.37× faster |
| flatnonzero | 1,024 elements | 3,365.0 | 626.0 | 5.38× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 14,000.0 | 2,600.0 | 5.38× faster |
| amin | 1,024 elements | 979.4 | 181.7 | 5.39× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,890.0 | 4,980.0 | 5.40× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| zeros like: dtype=bool | 512 elements | 810.0 | 150.0 | 5.40× faster |
| 2D vector dot product | pre-existing rows | 389.7 | 71.9 | 5.42× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,105.0 | 4,970.0 | 5.45× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 1,100.0 | 5.45× faster |
| Array method: mean | 3 elements | 1,327.0 | 243.0 | 5.46× faster |
| interp | 1,024 elements | 4,782.5 | 875.0 | 5.47× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,650.0 | 5.47× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 950.0 | 5.47× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,500.0 | 1,000.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,200.0 | 400.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,300.0 | 2,600.0 | 5.50× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,660.0 | 300.0 | 5.53× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 900.0 | 5.56× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,600.0 | 5.58× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,550.0 | 2,600.0 | 5.60× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,600.0 | 2,600.0 | 5.62× faster |
| array split | 1,024 elements | 3,868.5 | 685.0 | 5.65× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,700.0 | 2,600.0 | 5.65× faster |
| Output reuse: radians | 512 × 3, float64 | 1,640.0 | 290.0 | 5.66× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 900.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 900.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,380.0 | 420.0 | 5.67× faster |
| split | 1,024 elements | 4,294.0 | 754.5 | 5.69× faster |
| argwhere | 1,024 elements | 4,024.8 | 701.8 | 5.73× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,840.0 | 320.0 | 5.75× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,820.0 | 490.0 | 5.76× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,700.0 | 2,550.0 | 5.76× faster |
| array split | 3 elements | 3,286.5 | 569.0 | 5.78× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 900.0 | 5.78× faster |
| radians | 1,024 elements | 1,198.6 | 206.5 | 5.80× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 15,100.0 | 2,600.0 | 5.81× faster |
| split | 3 elements | 3,739.0 | 643.0 | 5.81× faster |
| deg2rad | 1,024 elements | 1,197.1 | 205.8 | 5.82× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,750.0 | 300.0 | 5.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 600.0 | 5.83× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,300.0 | 565.0 | 5.84× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,300.0 | 1,400.0 | 5.93× faster |
| Output reuse: logical and | 8 × 3, float64 | 950.0 | 160.0 | 5.94× faster |
| bincount | 1,024 elements | 1,547.0 | 260.0 | 5.95× faster |
| argmin | 1,024 elements | 1,208.5 | 203.0 | 5.95× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 450.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,235.0 | 370.0 | 6.04× faster |
| round | 3 elements | 602.6 | 99.3 | 6.07× faster |
| searchsorted | 1,024 elements | 9,602.5 | 1,581.5 | 6.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,650.0 | 600.0 | 6.08× faster |
| ones like | 3 elements | 745.5 | 122.5 | 6.09× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,070.0 | 175.0 | 6.11× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,570.0 | 420.0 | 6.12× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,985.0 | 3,420.0 | 6.14× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,000.0 | 1,300.0 | 6.15× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,850.0 | 300.0 | 6.17× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 600.0 | 6.17× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,220.0 | 360.0 | 6.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Output reuse: sum | 8 × 3, float64 | 1,165.0 | 185.0 | 6.30× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,150.0 | 500.0 | 6.30× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| Arguments: unique options | 512 elements | 20,710.0 | 3,255.0 | 6.36× faster |
| ones | 3 elements | 529.9 | 82.8 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| unique: return index | 8 elements | 2,755.0 | 430.0 | 6.41× faster |
| Arguments: interp period | 8 elements | 5,790.0 | 900.0 | 6.43× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,030.0 | 160.0 | 6.44× faster |
| random.randint | 1,024 elements | 8,149.0 | 1,259.0 | 6.47× faster |
| isneginf | 3 elements | 844.5 | 130.0 | 6.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 9,100.0 | 1,400.0 | 6.50× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,540.0 | 390.0 | 6.51× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 9,200.0 | 1,400.0 | 6.57× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,780.0 | 270.0 | 6.59× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 500.0 | 6.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 500.0 | 6.60× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,300.0 | 1,250.0 | 6.64× faster |
| Output reuse: logical xor | 8 × 3, float64 | 930.0 | 140.0 | 6.64× faster |
| Output reuse: prod | 8 × 3, float64 | 1,130.0 | 170.0 | 6.65× faster |
| Output reuse: all | 8 × 3, float64 | 1,200.0 | 180.0 | 6.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,700.0 | 1,300.0 | 6.69× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,475.0 | 220.0 | 6.70× faster |
| Output reuse: logical or | 8 × 3, float64 | 950.0 | 140.0 | 6.79× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,720.0 | 400.0 | 6.80× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,400.0 | 500.0 | 6.80× faster |
| 3D vector squared length | pre-existing rows | 422.4 | 62.0 | 6.81× faster |
| mean | 1,024 elements | 1,795.5 | 263.5 | 6.81× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,200.0 | 1,200.0 | 6.83× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,200.0 | 1,200.0 | 6.83× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,200.0 | 1,200.0 | 6.83× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,200.0 | 1,200.0 | 6.83× faster |
| squared length | 3 elements | 422.6 | 61.8 | 6.84× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 700.0 | 6.86× faster |
| ptp | 3 elements | 1,351.0 | 196.5 | 6.88× faster |
| diagflat | 32 elements | 2,574.0 | 374.0 | 6.88× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,300.0 | 1,200.0 | 6.92× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,300.0 | 1,200.0 | 6.92× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,300.0 | 1,200.0 | 6.92× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,300.0 | 1,200.0 | 6.92× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,300.0 | 1,200.0 | 6.92× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,850.0 | 700.0 | 6.93× faster |
| prod | 3 elements | 883.5 | 127.5 | 6.93× faster |
| cumsum | 3 elements | 863.5 | 124.0 | 6.96× faster |
| random.uniform | 3 elements | 1,074.5 | 154.0 | 6.98× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 600.0 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 600.0 | 7.00× faster |
| outer | 3 elements | 1,214.0 | 172.5 | 7.04× faster |
| tile | 1,024 elements | 2,187.0 | 310.5 | 7.04× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,934.5 | 1,975.5 | 7.05× faster |
| Output reuse: take | 8 × 3, float64 | 990.0 | 140.0 | 7.07× faster |
| 2D vector squared length | pre-existing rows | 428.6 | 60.5 | 7.08× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 700.0 | 7.14× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 19,500.0 | 2,700.0 | 7.22× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,030.0 | 140.0 | 7.36× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 700.0 | 7.43× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,900.0 | 1,600.0 | 7.44× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,900.0 | 1,600.0 | 7.44× faster |
| Output reuse: any | 8 × 3, float64 | 1,195.0 | 160.0 | 7.47× faster |
| zeros like | 3 elements | 678.2 | 90.8 | 7.47× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 19,500.0 | 2,600.0 | 7.50× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 19,500.0 | 2,600.0 | 7.50× faster |
| interp.periodic | 3 elements | 5,571.5 | 741.5 | 7.51× faster |
| Arguments: index memoryview | 8 × 3, float64 | 980.0 | 130.0 | 7.54× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,800.0 | 500.0 | 7.60× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,290.0 | 300.0 | 7.63× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,620.0 | 1,650.0 | 7.65× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,230.0 | 160.0 | 7.69× faster |
| any | 3 elements | 1,148.0 | 149.0 | 7.70× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,415.0 | 1,610.0 | 7.71× faster |
| linspace: dtype=float64 | 8 samples | 2,780.0 | 360.0 | 7.72× faster |
| Output reuse: isneginf | 8 × 3, float64 | 850.0 | 110.0 | 7.73× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,550.0 | 200.0 | 7.75× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,490.0 | 1,610.0 | 7.76× faster |
| linspace: dtype=int64 | 8 samples | 3,190.0 | 410.0 | 7.78× faster |
| hstack | 3 elements | 957.9 | 122.9 | 7.79× faster |
| clip | 3 elements | 1,177.0 | 150.9 | 7.80× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,180.0 | 150.0 | 7.87× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,600.0 | 330.0 | 7.88× faster |
| diagflat | 3 elements | 2,233.5 | 280.0 | 7.98× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,560.0 | 320.0 | 8.00× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,925.0 | 360.0 | 8.12× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,220.0 | 150.0 | 8.13× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,200.0 | 1,000.0 | 8.20× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,300.0 | 999.9 | 8.30× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 300.0 | 8.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 300.0 | 8.33× faster |
| cumprod | 3 elements | 794.4 | 94.8 | 8.38× faster |
| indices | 2 × 2 | 1,511.0 | 180.0 | 8.39× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,100.0 | 250.0 | 8.40× faster |
| Output reuse: take | 512 × 3, float64 | 3,450.0 | 410.0 | 8.41× faster |
| amax | 3 elements | 849.1 | 100.8 | 8.42× faster |
| amin | 3 elements | 845.0 | 99.8 | 8.47× faster |
| linspace: dtype=bool | 8 samples | 2,980.0 | 350.0 | 8.51× faster |
| isposinf | 3 elements | 1,087.0 | 126.0 | 8.63× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,740.0 | 200.0 | 8.70× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,320.0 | 150.0 | 8.80× faster |
| linspace: endpoint=False | 8 samples | 2,380.0 | 270.0 | 8.81× faster |
| 3D vector squared distance | pre-existing rows | 665.6 | 75.5 | 8.82× faster |
| linspace: retstep=True | 8 samples | 2,580.0 | 290.0 | 8.90× faster |
| squared distance | 3 elements | 669.7 | 74.9 | 8.94× faster |
| roll | 1,024 elements | 3,816.5 | 425.0 | 8.98× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 400.0 | 9.00× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,715.0 | 190.0 | 9.03× faster |
| Output reuse: any | 512 × 3, float64 | 4,315.0 | 470.0 | 9.18× faster |
| 2D vector squared distance | pre-existing rows | 665.2 | 72.4 | 9.19× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,450.0 | 700.0 | 9.21× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 699.9 | 9.29× faster |
| sum | 3 elements | 873.8 | 93.3 | 9.37× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,900.0 | 950.0 | 9.37× faster |
| linspace | 1,024 elements | 3,178.9 | 337.9 | 9.41× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,600.0 | 700.0 | 9.43× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,170.0 | 230.0 | 9.43× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,180.0 | 230.0 | 9.48× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 400.0 | 9.50× faster |
| distance | 3 elements | 1,075.0 | 112.1 | 9.59× faster |
| 3D vector distance | pre-existing rows | 1,075.1 | 111.9 | 9.61× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 110.0 | 9.64× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,320.0 | 340.0 | 9.76× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| 2D vector distance | pre-existing rows | 1,081.8 | 109.0 | 9.92× faster |
| Output reuse: all | 512 × 3, float64 | 4,620.0 | 465.0 | 9.94× faster |
| linalg.norm | 3 elements | 765.6 | 77.0 | 9.94× faster |
| 3D vector length (norm) | pre-existing rows | 772.7 | 77.0 | 10.04× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,050.0 | 200.0 | 10.25× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,750.0 | 170.0 | 10.29× faster |
| 2D vector length (norm) | pre-existing rows | 773.1 | 75.1 | 10.29× faster |
| nansum | 3 elements, finite/NaN | 2,228.5 | 214.5 | 10.39× faster |
| determinant | 3 × 3 | 1,393.9 | 133.9 | 10.41× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,325.0 | 1,280.0 | 10.41× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 200.0 | 10.50× faster |
| linalg.det | 3 × 3 | 1,425.5 | 133.8 | 10.65× faster |
| all | 3 elements | 1,058.3 | 98.8 | 10.71× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,000.0 | 650.0 | 10.77× faster |
| mean | 3 elements | 1,562.5 | 144.5 | 10.81× faster |
| any | 1,024 elements | 1,611.0 | 148.5 | 10.85× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,550.0 | 600.0 | 10.92× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,880.0 | 720.0 | 10.94× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,835.0 | 165.0 | 11.12× faster |
| random.randint | 3 elements | 2,376.0 | 212.0 | 11.21× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 600.0 | 11.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,950.0 | 600.0 | 11.58× faster |
| Output reuse: mean | 8 × 3, float64 | 2,210.0 | 190.0 | 11.63× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,540.0 | 130.0 | 11.85× faster |
| unique: return counts | 8 elements | 4,810.0 | 390.0 | 12.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 200.0 | 12.50× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,705.0 | 2,090.0 | 12.78× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,720.0 | 2,090.0 | 12.78× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 500.0 | 12.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 500.0 | 12.80× faster |
| tile | 3 elements | 1,682.0 | 130.5 | 12.89× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,450.0 | 500.0 | 12.90× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 200.0 | 13.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,195.0 | 2,060.0 | 13.20× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,135.0 | 2,055.0 | 13.20× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,300.0 | 400.0 | 13.25× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,230.0 | 620.0 | 13.27× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,650.0 | 500.0 | 13.30× faster |
| Output reuse: var | 8 × 3, float64 | 5,220.0 | 390.0 | 13.38× faster |
| normalize | 3 elements | 1,190.0 | 88.9 | 13.39× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,400.0 | 400.0 | 13.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 200.0 | 13.50× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,890.0 | 140.0 | 13.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,800.1 | 500.0 | 13.60× faster |
| nanmax | 3 elements, finite/NaN | 1,637.5 | 120.0 | 13.65× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,610.0 | 190.0 | 13.74× faster |
| Output reuse: std | 8 × 3, float64 | 5,515.0 | 400.0 | 13.79× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 500.0 | 13.80× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 500.0 | 13.80× faster |
| nanmin | 3 elements, finite/NaN | 1,662.5 | 119.5 | 13.91× faster |
| 3D vector normalization | pre-existing rows | 1,235.6 | 88.0 | 14.04× faster |
| 2D vector normalization | pre-existing rows | 1,223.1 | 85.9 | 14.24× faster |
| argwhere | 3 elements | 1,364.9 | 95.3 | 14.32× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,350.0 | 500.0 | 14.70× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 400.0 | 14.75× faster |
| roll | 3 elements | 3,522.5 | 238.0 | 14.80× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,900.0 | 600.0 | 14.83× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,950.0 | 400.0 | 14.88× faster |
| Array protocol: contains | 3 int64 elements | 884.6 | 59.3 | 14.92× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,050.0 | 400.0 | 15.12× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,610.0 | 1,955.0 | 15.15× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,100.0 | 400.0 | 15.25× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 400.0 | 15.25× faster |
| linspace | 3 elements | 2,437.5 | 159.3 | 15.30× faster |
| random.seed | seed value | 1,424.0 | 92.5 | 15.39× faster |
| Arguments: unique options | 8 elements | 8,180.0 | 520.0 | 15.73× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,885.0 | 1,580.0 | 15.75× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,305.0 | 1,920.0 | 15.78× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,015.0 | 1,580.0 | 15.83× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,500.0 | 155.0 | 16.13× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,385.0 | 330.0 | 16.32× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,625.0 | 1,550.0 | 16.53× faster |
| Arguments: unique equal nan | 8 elements | 4,650.0 | 280.0 | 16.61× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,795.0 | 1,550.0 | 16.64× faster |
| Arguments: var correction | 8 × 3, float64 | 5,240.0 | 310.0 | 16.90× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,285.0 | 1,960.0 | 16.98× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,620.0 | 1,920.0 | 17.51× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,240.0 | 290.0 | 18.07× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,670.0 | 300.0 | 18.90× faster |
| Arguments: std correction | 8 × 3, float64 | 5,570.0 | 290.0 | 19.21× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,580.0 | 290.0 | 19.24× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,800.0 | 300.0 | 19.33× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,020.0 | 820.0 | 21.98× faster |
| std | 3 elements | 4,958.0 | 193.5 | 25.62× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,350.0 | 665.0 | 26.09× faster |
| unique | 3 elements | 5,100.0 | 179.5 | 28.41× faster |
| unique | 1,024 elements | 12,319.0 | 420.3 | 29.31× faster |
| isclose | 3 elements | 8,186.0 | 253.5 | 32.29× faster |
| unique: axis=0, return counts | 8 × 2 | 15,975.0 | 440.0 | 36.31× faster |
| unique: axis=0, return counts | 512 × 2 | 137,435.0 | 3,770.0 | 36.45× faster |
| unique: axis=0, return index | 8 × 2 | 14,060.0 | 385.0 | 36.52× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 191,910.0 | 5,240.0 | 36.62× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,550.0 | 510.0 | 38.33× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 154,470.0 | 3,740.0 | 41.30× faster |
| unique: axis=0, return index | 512 × 2 | 146,790.0 | 3,440.0 | 42.67× faster |
| allclose | 3 elements | 9,062.5 | 168.0 | 53.94× faster |
| cross | 3 elements | 9,784.5 | 92.7 | 105.55× faster |
| 3D vector cross product | pre-existing rows | 9,777.5 | 92.6 | 105.59× faster |
| Array protocol: repr | 3 int64 elements | 11,211.5 | 81.8 | 137.06× faster |
| coplanar | 4 points | 12,301.0 | 63.5 | 193.72× faster |
| coplanar | 1,024 points | 743,219.5 | 991.5 | 749.59× faster |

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

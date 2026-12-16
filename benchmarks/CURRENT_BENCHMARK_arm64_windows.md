# nvarray full benchmark (arm64, windows)

**2026-12-16 05:01 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1989/1997**
Median nvarray vs NumPy: **2.83× faster** · Average nvarray vs NumPy: **4.55× faster**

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
| Array protocol: len **NumPy wins** | 3 int64 elements | 51.4 | 51.5 | 1.00× slower |
| Array protocol: len | 1,024 int64 elements | 51.4 | 51.4 | same speed |
| Arguments: array copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Array method: tobytes | 1,024 elements | 198.7 | 191.9 | 1.04× faster |
| Array method: tobytes | 3 elements | 81.3 | 77.0 | 1.06× faster |
| Array protocol: reversed | 3 int64 elements | 207.2 | 196.2 | 1.06× faster |
| Array method: tolist | 3 elements | 100.9 | 93.4 | 1.08× faster |
| Arguments: array copy | 8 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 55,224.5 | 48,556.5 | 1.14× faster |
| Array method: reshape | 1,024 elements | 137.7 | 119.9 | 1.15× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,289.5 | 43,615.0 | 1.15× faster |
| Array method: tolist | 1,024 elements | 11,555.0 | 9,992.6 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,447.5 | 1,227.8 | 1.18× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Array method: tolist.rows | 3 × 3 float64 | 155.5 | 125.5 | 1.24× faster |
| Output reuse: isnan | 512 × 3, float64 | 440.0 | 350.0 | 1.26× faster |
| Output reuse: isfinite | 512 × 3, float64 | 440.0 | 350.0 | 1.26× faster |
| Array method: reshape | 3 elements | 137.3 | 109.0 | 1.26× faster |
| Array method: transpose | 1,024 elements | 182.0 | 143.5 | 1.27× faster |
| Array method: transpose | 3 elements | 183.5 | 142.0 | 1.29× faster |
| Array method: ravel | 3 elements | 98.6 | 75.9 | 1.30× faster |
| Array method: ravel | 1,024 elements | 98.5 | 75.8 | 1.30× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 340.0 | 1.32× faster |
| float64 | scalar 3 | 104.0 | 78.5 | 1.32× faster |
| float64 | scalar 1,024 | 104.5 | 78.5 | 1.33× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,339.1 | 1,004.9 | 1.33× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,657.9 | 1,240.8 | 1.34× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 50,906.5 | 37,811.5 | 1.35× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 111.5 | 82.0 | 1.36× faster |
| Output reuse: sqrt | 512 × 3, float64 | 790.0 | 580.0 | 1.36× faster |
| true divide | 1,024 elements | 481.8 | 353.4 | 1.36× faster |
| divide | 1,024 elements | 489.6 | 352.3 | 1.39× faster |
| isnan | 1,024 elements | 430.5 | 309.5 | 1.39× faster |
| integer floor divide | 1,024 elements, int64 | 1,395.8 | 1,003.1 | 1.39× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,810.0 | 4,150.0 | 1.40× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,810.0 | 4,150.0 | 1.40× faster |
| isinf | 1,024 elements | 435.0 | 309.5 | 1.41× faster |
| zeros | 1,024 elements | 229.5 | 162.7 | 1.41× faster |
| iterable | 1,024 elements | 110.5 | 78.0 | 1.42× faster |
| iterable | 3 elements | 111.0 | 78.0 | 1.42× faster |
| Arguments: bincount weights | 512 elements | 1,070.0 | 750.0 | 1.43× faster |
| operator.floordiv | 1,024 elements | 1,410.7 | 985.0 | 1.43× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 47,058.5 | 32,809.5 | 1.43× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| integer not equal | 1,024 elements, int64 | 453.1 | 311.8 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| maximum | 1,024 elements | 485.8 | 332.3 | 1.46× faster |
| minimum | 1,024 elements | 487.0 | 331.8 | 1.47× faster |
| fmin | 1,024 elements | 524.5 | 357.0 | 1.47× faster |
| fmax | 1,024 elements | 529.0 | 359.0 | 1.47× faster |
| Output reuse: degrees | 8 × 3, float64 | 280.0 | 190.0 | 1.47× faster |
| nvarray | 1,024 elements | 229.2 | 154.6 | 1.48× faster |
| trunc | 3 elements | 253.5 | 170.0 | 1.49× faster |
| mod | 3 elements | 272.7 | 182.0 | 1.50× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 800.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 270.0 | 180.0 | 1.50× faster |
| zeros | 3 elements | 119.4 | 79.5 | 1.50× faster |
| remainder | 3 elements | 273.1 | 181.5 | 1.50× faster |
| nvarray | 3 elements | 119.5 | 79.4 | 1.51× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,180.0 | 1,430.0 | 1.52× faster |
| Output reuse: divmod | 8 × 3, float64 | 900.0 | 590.0 | 1.53× faster |
| frombuffer.writable | 1,024 elements | 165.0 | 108.0 | 1.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,500.0 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,500.0 | 1.53× faster |
| Output reuse: trunc | 512 × 3, float64 | 460.0 | 300.0 | 1.53× faster |
| fmin.different | 1,024 elements | 498.0 | 323.5 | 1.54× faster |
| empty | 3 elements | 120.3 | 78.1 | 1.54× faster |
| frombuffer.writable | 3 elements | 165.0 | 107.0 | 1.54× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,650.0 | 8,200.0 | 1.54× faster |
| square | 3 elements | 256.5 | 166.0 | 1.55× faster |
| integer less | 1,024 elements, int64 | 426.0 | 274.9 | 1.55× faster |
| true divide | 3 elements | 242.9 | 155.8 | 1.56× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,500.0 | 8,000.0 | 1.56× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,000.0 | 640.0 | 1.56× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,720.0 | 2,380.0 | 1.56× faster |
| integer less equal | 1,024 elements, int64 | 431.6 | 276.1 | 1.56× faster |
| interp.periodic | 1,024 elements | 25,697.5 | 16,416.0 | 1.57× faster |
| negative | 1,024 elements | 405.1 | 258.6 | 1.57× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,100.0 | 700.0 | 1.57× faster |
| absolute | 1,024 elements | 408.8 | 260.0 | 1.57× faster |
| integer greater | 1,024 elements, int64 | 433.2 | 274.9 | 1.58× faster |
| around.decimals | 1,024 elements | 2,065.5 | 1,310.5 | 1.58× faster |
| sqrt | 1,024 elements | 611.4 | 387.9 | 1.58× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,050.0 | 1,300.0 | 1.58× faster |
| abs | 1,024 elements | 410.2 | 260.0 | 1.58× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,295.9 | 1,452.6 | 1.58× faster |
| divide | 3 elements | 244.1 | 154.2 | 1.58× faster |
| power | 1,024 elements | 6,821.8 | 4,299.5 | 1.59× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| pow | 1,024 elements | 6,827.9 | 4,297.7 | 1.59× faster |
| integer equal | 1,024 elements, int64 | 438.0 | 275.2 | 1.59× faster |
| integer operator.not equal | 1,024 elements, int64 | 477.2 | 298.8 | 1.60× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| integer greater equal | 1,024 elements, int64 | 438.2 | 273.6 | 1.60× faster |
| fabs | 3 elements | 254.0 | 158.5 | 1.60× faster |
| round.decimals | 1,024 elements | 2,112.5 | 1,316.5 | 1.60× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,700.0 | 9,780.0 | 1.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,550.0 | 2,200.0 | 1.61× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,785.0 | 9,700.0 | 1.63× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,864.3 | 2,369.1 | 1.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 2,200.0 | 1.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 2,200.0 | 1.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,600.0 | 7,700.0 | 1.64× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,800.0 | 7,800.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,795.0 | 9,590.0 | 1.65× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,900.0 | 7,800.0 | 1.65× faster |
| integer add | 3 elements, int64 | 247.3 | 148.9 | 1.66× faster |
| floor divide | 3 elements | 273.4 | 164.2 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| Arguments: empty like shape | 512 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| empty like | 3 elements | 206.0 | 123.5 | 1.67× faster |
| logical not | 1,024 elements | 663.7 | 397.8 | 1.67× faster |
| trunc | 1,024 elements | 450.5 | 270.0 | 1.67× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,250.0 | 1.68× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,450.0 | 7,400.0 | 1.68× faster |
| var | 1,024 elements | 5,474.5 | 3,244.5 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| fmin | 3 elements | 285.5 | 168.5 | 1.69× faster |
| Output reuse: maximum | 512 × 3, float64 | 900.0 | 530.0 | 1.70× faster |
| Output reuse: clip | 512 × 3, float64 | 2,260.0 | 1,330.0 | 1.70× faster |
| Output reuse: rint | 512 × 3, float64 | 460.0 | 270.0 | 1.70× faster |
| Output reuse: square | 512 × 3, float64 | 460.0 | 270.0 | 1.70× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,700.0 | 1.71× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 240.0 | 1.71× faster |
| empty | 1,024 elements | 141.5 | 82.8 | 1.71× faster |
| integer subtract | 3 elements, int64 | 246.6 | 144.0 | 1.71× faster |
| Output reuse: minimum | 512 × 3, float64 | 910.0 | 530.0 | 1.72× faster |
| integer maximum | 1,024 elements, int64 | 503.6 | 293.3 | 1.72× faster |
| integer minimum | 1,024 elements, int64 | 504.7 | 293.8 | 1.72× faster |
| ndim | 1,024 elements | 159.0 | 92.5 | 1.72× faster |
| ndim | 3 elements | 160.0 | 93.0 | 1.72× faster |
| integer operator.greater equal | 1,024 elements, int64 | 450.5 | 261.8 | 1.72× faster |
| integer operator.less equal | 1,024 elements, int64 | 451.4 | 261.9 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,500.0 | 1.73× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,300.0 | 750.0 | 1.73× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,950.0 | 1,700.0 | 1.74× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,520.0 | 875.0 | 1.74× faster |
| rint | 3 elements | 246.0 | 141.5 | 1.74× faster |
| fromiter | 3 elements | 378.5 | 217.5 | 1.74× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,450.0 | 1.74× faster |
| Output reuse: divide | 512 × 3, float64 | 680.0 | 390.0 | 1.74× faster |
| left shift | 3 elements | 246.6 | 141.4 | 1.74× faster |
| integer operator.equal | 1,024 elements, int64 | 457.9 | 262.5 | 1.74× faster |
| flip | 1,024 elements | 346.5 | 198.5 | 1.75× faster |
| ones | 1,024 elements | 718.0 | 410.9 | 1.75× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 700.0 | 400.0 | 1.75× faster |
| integer operator.greater | 1,024 elements, int64 | 458.9 | 262.1 | 1.75× faster |
| integer multiply | 3 elements, int64 | 250.1 | 142.7 | 1.75× faster |
| arcsinh | 3 elements | 274.5 | 156.5 | 1.75× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,300.0 | 1.75× faster |
| integer subtract | 1,024 elements, int64 | 463.3 | 263.9 | 1.76× faster |
| Arguments: searchsorted right | 512 elements | 650.0 | 370.0 | 1.76× faster |
| Array protocol: unpickle | 3 int64 elements | 1,962.8 | 1,116.0 | 1.76× faster |
| fmax | 3 elements | 298.5 | 169.5 | 1.76× faster |
| integer floor divide | 3 elements, int64 | 247.6 | 140.4 | 1.76× faster |
| integer operator.less | 1,024 elements, int64 | 462.3 | 262.0 | 1.76× faster |
| var | 3 elements | 4,618.0 | 2,617.0 | 1.76× faster |
| Output reuse: amax | 512 × 3, float64 | 9,290.0 | 5,260.0 | 1.77× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,360.0 | 770.0 | 1.77× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,100.0 | 7,400.0 | 1.77× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,300.0 | 7,500.0 | 1.77× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,700.0 | 7,150.0 | 1.78× faster |
| rad2deg | 3 elements | 226.0 | 127.2 | 1.78× faster |
| degrees | 3 elements | 227.5 | 128.0 | 1.78× faster |
| atleast 1d | 3 elements | 227.5 | 128.0 | 1.78× faster |
| sqrt out | 512 elements | 480.0 | 270.0 | 1.78× faster |
| size | 1,024 elements | 180.5 | 101.5 | 1.78× faster |
| arcsin | 3 elements | 265.0 | 149.0 | 1.78× faster |
| sinh | 3 elements | 265.0 | 149.0 | 1.78× faster |
| right shift | 3 elements | 247.0 | 138.6 | 1.78× faster |
| floor divide | 1,024 elements | 7,499.6 | 4,199.9 | 1.79× faster |
| copysign | 1,024 elements | 710.5 | 396.5 | 1.79× faster |
| atleast 1d | 1,024 elements | 228.5 | 127.5 | 1.79× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,200.0 | 7,350.0 | 1.80× faster |
| Output reuse: tan | 512 × 3, float64 | 4,590.0 | 2,555.0 | 1.80× faster |
| size | 3 elements | 181.5 | 101.0 | 1.80× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,390.0 | 8,555.0 | 1.80× faster |
| Array method: flatten | 3 elements | 164.5 | 91.4 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| where(condition): 1d | 8 elements | 270.0 | 150.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| array | 3 elements | 219.6 | 122.0 | 1.80× faster |
| Arguments: transpose axes | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| Output reuse: trunc | 8 × 3, float64 | 270.0 | 150.0 | 1.80× faster |
| Output reuse: square | 8 × 3, float64 | 270.0 | 150.0 | 1.80× faster |
| flip | 3 elements | 357.5 | 198.5 | 1.80× faster |
| add | 1,024 elements | 483.4 | 267.9 | 1.80× faster |
| integer pow | 3 elements, int64 | 246.7 | 136.7 | 1.80× faster |
| integer power | 3 elements, int64 | 247.3 | 137.0 | 1.81× faster |
| Output reuse: log2 | 8 × 3, float64 | 325.0 | 180.0 | 1.81× faster |
| square | 1,024 elements | 442.5 | 245.0 | 1.81× faster |
| bitwise xor | 1,024 elements | 459.2 | 253.7 | 1.81× faster |
| multiply | 1,024 elements | 477.0 | 262.9 | 1.81× faster |
| bitwise and | 1,024 elements | 462.2 | 254.7 | 1.81× faster |
| Array method: copy | 3 elements | 163.4 | 89.9 | 1.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| deg2rad | 3 elements | 226.4 | 124.5 | 1.82× faster |
| bitwise or | 1,024 elements | 461.7 | 253.8 | 1.82× faster |
| subtract | 1,024 elements | 479.6 | 263.4 | 1.82× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: exp | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| arctan | 3 elements | 266.5 | 146.0 | 1.83× faster |
| Array method: prod | 1,024 elements | 1,690.5 | 925.5 | 1.83× faster |
| exp | 3 elements | 251.5 | 137.5 | 1.83× faster |
| where(condition): 2d | 8 × 2 | 430.0 | 235.0 | 1.83× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,480.0 | 1,900.0 | 1.83× faster |
| isfinite | 1,024 elements | 430.5 | 235.0 | 1.83× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| radians | 3 elements | 229.0 | 124.5 | 1.84× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 650.0 | 1.85× faster |
| expm1 | 3 elements | 268.0 | 144.5 | 1.85× faster |
| bitwise and | 3 elements | 249.3 | 134.3 | 1.86× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,400.0 | 1.86× faster |
| Output reuse: ceil | 512 × 3, float64 | 465.0 | 250.0 | 1.86× faster |
| log2 | 3 elements | 258.0 | 138.5 | 1.86× faster |
| integer mod | 3 elements, int64 | 248.2 | 132.9 | 1.87× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,900.0 | 6,900.0 | 1.87× faster |
| Arguments: fromiter count | 8 Python integers | 515.0 | 275.0 | 1.87× faster |
| sin out | 8 elements | 300.0 | 160.0 | 1.88× faster |
| Output reuse: amin | 512 × 3, float64 | 9,290.0 | 4,950.0 | 1.88× faster |
| bitwise xor | 3 elements | 250.4 | 133.4 | 1.88× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| Output reuse: equal | 512 × 3, float64 | 780.0 | 415.0 | 1.88× faster |
| log10 | 3 elements | 266.0 | 141.5 | 1.88× faster |
| integer remainder | 3 elements, int64 | 247.4 | 131.6 | 1.88× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 250.0 | 1.88× faster |
| logical xor | 3 elements | 247.9 | 131.7 | 1.88× faster |
| Array method: copy | 1,024 elements | 337.0 | 178.6 | 1.89× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,360.0 | 1,780.0 | 1.89× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 900.0 | 1.89× faster |
| Output reuse: expm1 | 8 × 3, float64 | 340.0 | 180.0 | 1.89× faster |
| nanmax | 1,024 elements, finite/NaN | 1,760.5 | 932.0 | 1.89× faster |
| fmin.different | 3 elements | 257.0 | 136.0 | 1.89× faster |
| unique: return counts | 512 elements | 7,220.0 | 3,820.0 | 1.89× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,500.0 | 6,600.0 | 1.89× faster |
| not equal | 1,024 elements | 588.9 | 310.9 | 1.89× faster |
| signbit | 1,024 elements | 401.0 | 211.5 | 1.90× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,290.0 | 4,370.0 | 1.90× faster |
| bitwise or | 3 elements | 249.6 | 131.5 | 1.90× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,300.0 | 7,000.0 | 1.90× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 950.0 | 500.0 | 1.90× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.0 | 300.0 | 1.90× faster |
| Output reuse: sinh | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| integer equal | 3 elements, int64 | 248.0 | 130.5 | 1.90× faster |
| integer less | 3 elements, int64 | 247.9 | 130.4 | 1.90× faster |
| Output reuse: not equal | 512 × 3, float64 | 780.0 | 410.0 | 1.90× faster |
| Output reuse: less | 512 × 3, float64 | 780.0 | 410.0 | 1.90× faster |
| Output reuse: less equal | 512 × 3, float64 | 780.0 | 410.0 | 1.90× faster |
| integer less equal | 3 elements, int64 | 247.1 | 129.8 | 1.90× faster |
| full | 1,024 elements | 670.5 | 352.0 | 1.90× faster |
| 3D vector component-wise division | pre-existing rows | 259.7 | 136.2 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,200.0 | 6,900.1 | 1.91× faster |
| Output reuse: greater | 512 × 3, float64 | 785.0 | 410.0 | 1.91× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 900.0 | 470.0 | 1.91× faster |
| log | 3 elements | 259.5 | 135.5 | 1.92× faster |
| log1p | 3 elements | 274.0 | 143.0 | 1.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,150.0 | 600.0 | 1.92× faster |
| Output reuse: abs | 512 × 3, float64 | 460.0 | 240.0 | 1.92× faster |
| isfinite | 3 elements | 255.0 | 133.0 | 1.92× faster |
| Output reuse: arctan | 8 × 3, float64 | 355.0 | 185.0 | 1.92× faster |
| integer not equal | 3 elements, int64 | 248.8 | 129.4 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| isinf | 3 elements | 254.0 | 132.0 | 1.92× faster |
| Output reuse: greater equal | 512 × 3, float64 | 790.0 | 410.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,400.0 | 1.93× faster |
| Output reuse: power | 512 × 3, float64 | 10,140.0 | 5,250.0 | 1.93× faster |
| signbit | 3 elements | 256.0 | 132.5 | 1.93× faster |
| integer greater | 3 elements, int64 | 251.3 | 129.8 | 1.94× faster |
| Output reuse: negative | 512 × 3, float64 | 465.0 | 240.0 | 1.94× faster |
| divmod | 1,024 elements | 7,888.6 | 4,070.3 | 1.94× faster |
| logical or | 3 elements | 252.4 | 130.2 | 1.94× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 330.0 | 170.0 | 1.94× faster |
| Output reuse: log | 8 × 3, float64 | 330.0 | 170.0 | 1.94× faster |
| frombuffer | 3 elements | 166.0 | 85.5 | 1.94× faster |
| rint | 1,024 elements | 439.0 | 226.0 | 1.94× faster |
| integer operator.subtract | 1,024 elements, int64 | 483.7 | 248.9 | 1.94× faster |
| integer greater equal | 3 elements, int64 | 251.2 | 129.2 | 1.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,800.0 | 1.94× faster |
| less | 3 elements | 255.0 | 130.7 | 1.95× faster |
| isscalar | 1,024 elements | 431.5 | 221.0 | 1.95× faster |
| equal | 3 elements | 256.2 | 131.2 | 1.95× faster |
| frombuffer | 1,024 elements | 168.0 | 86.0 | 1.95× faster |
| bincount | 3 elements | 271.0 | 138.5 | 1.96× faster |
| Array method: flatten | 1,024 elements | 352.2 | 179.9 | 1.96× faster |
| nanmin | 1,024 elements, finite/NaN | 1,815.5 | 926.0 | 1.96× faster |
| 2D vector component-wise division | pre-existing rows | 259.7 | 132.4 | 1.96× faster |
| arctan2 | 3 elements | 270.1 | 137.6 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,500.0 | 2,800.0 | 1.96× faster |
| isscalar | 3 elements | 428.5 | 218.0 | 1.97× faster |
| Output reuse: radians | 8 × 3, float64 | 295.0 | 150.0 | 1.97× faster |
| greater | 3 elements | 258.3 | 131.3 | 1.97× faster |
| Output reuse: floor divide | 8 × 3, float64 | 610.0 | 310.0 | 1.97× faster |
| less equal | 3 elements | 256.5 | 130.2 | 1.97× faster |
| Arguments: bincount weights | 8 elements | 375.0 | 190.0 | 1.97× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,580.0 | 800.0 | 1.97× faster |
| Array method: astype | 3 elements | 203.2 | 102.7 | 1.98× faster |
| not equal | 3 elements | 257.1 | 129.9 | 1.98× faster |
| right shift | 1,024 elements | 517.1 | 260.7 | 1.98× faster |
| integer operator.add | 3 elements, int64 | 260.5 | 131.3 | 1.98× faster |
| logical and | 1,024 elements | 1,002.7 | 505.0 | 1.99× faster |
| integer multiply | 1,024 elements, int64 | 759.9 | 381.9 | 1.99× faster |
| greater equal | 3 elements | 258.8 | 129.8 | 1.99× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 480.8 | 241.1 | 1.99× faster |
| isnan | 3 elements | 264.5 | 132.5 | 2.00× faster |
| around.decimals | 3 elements | 1,438.5 | 720.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,500.0 | 2,750.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 350.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 150.0 | 2.00× faster |
| Output reuse: log10 | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: log1p | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: arcsin | 8 × 3, float64 | 360.0 | 180.0 | 2.00× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 485.7 | 241.4 | 2.01× faster |
| operator.xor | 1,024 elements | 488.3 | 241.8 | 2.02× faster |
| Output reuse: copysign | 512 × 3, float64 | 970.0 | 480.0 | 2.02× faster |
| round.decimals | 3 elements | 1,486.0 | 733.0 | 2.03× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,450.0 | 1,200.0 | 2.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,600.0 | 4,200.0 | 2.05× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,400.0 | 4,100.0 | 2.05× faster |
| shape | 3 elements | 165.0 | 80.5 | 2.05× faster |
| shape | 1,024 elements | 165.0 | 80.5 | 2.05× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,650.0 | 4,700.0 | 2.05× faster |
| operator.divmod | 3 elements | 569.3 | 277.0 | 2.06× faster |
| left shift | 1,024 elements | 498.1 | 242.3 | 2.06× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,700.0 | 5,200.0 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,700.0 | 2.06× faster |
| integer operator.subtract | 3 elements, int64 | 261.3 | 126.9 | 2.06× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,800.0 | 3,300.0 | 2.06× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,100.0 | 4,900.0 | 2.06× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,600.0 | 3,200.0 | 2.06× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 805.0 | 390.0 | 2.06× faster |
| logical and | 3 elements | 253.1 | 122.6 | 2.06× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,500.0 | 4,600.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,220.0 | 590.0 | 2.07× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,820.0 | 880.0 | 2.07× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,500.0 | 4,100.0 | 2.07× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 270.0 | 2.07× faster |
| integer operator.multiply | 3 elements, int64 | 261.3 | 125.8 | 2.08× faster |
| linspace: dtype=float64 | 512 samples | 3,230.0 | 1,555.0 | 2.08× faster |
| full like | 1,024 elements | 817.0 | 393.0 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,250.0 | 2.08× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,160.0 | 3,920.0 | 2.08× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 4,800.0 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| operator.left shift | 3 elements | 262.4 | 125.8 | 2.09× faster |
| squeeze | 1 × 16 × 64 | 242.0 | 116.0 | 2.09× faster |
| Output reuse: invert | 512 × 3, int64 | 480.0 | 230.0 | 2.09× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,650.0 | 5,100.0 | 2.09× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,450.0 | 5,000.0 | 2.09× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,400.0 | 2.09× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,050.0 | 4,800.0 | 2.09× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,520.0 | 2,630.0 | 2.10× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,300.0 | 3,000.0 | 2.10× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,800.0 | 6,085.0 | 2.10× faster |
| operator.floordiv | 3 elements | 263.1 | 124.8 | 2.11× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,600.0 | 5,500.0 | 2.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| Array protocol: pickle | 3 int64 elements | 3,216.0 | 1,522.9 | 2.11× faster |
| integer operator.multiply | 1,024 elements, int64 | 773.2 | 365.6 | 2.11× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,750.0 | 1,300.0 | 2.12× faster |
| repeat | 1,024 elements | 1,732.5 | 819.0 | 2.12× faster |
| operator.right shift | 1,024 elements | 536.7 | 253.3 | 2.12× faster |
| ones like | 1,024 elements | 945.5 | 446.0 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 800.0 | 2.12× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,550.0 | 1,200.0 | 2.12× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,550.0 | 1,200.0 | 2.12× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,550.0 | 1,200.0 | 2.12× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 850.0 | 400.0 | 2.12× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 850.0 | 400.0 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 850.0 | 400.0 | 2.12× faster |
| Output reuse: tan | 8 × 3, float64 | 340.0 | 160.0 | 2.12× faster |
| operator.right shift | 3 elements | 262.1 | 123.3 | 2.13× faster |
| greater | 1,024 elements | 584.8 | 275.0 | 2.13× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 820.0 | 385.0 | 2.13× faster |
| integer divmod | 3 elements, int64 | 552.9 | 259.4 | 2.13× faster |
| Output reuse: fmax | 512 × 3, float64 | 810.0 | 380.0 | 2.13× faster |
| Output reuse: fmin | 512 × 3, float64 | 810.0 | 380.0 | 2.13× faster |
| less | 1,024 elements | 586.0 | 274.7 | 2.13× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 320.0 | 150.0 | 2.13× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 320.0 | 150.0 | 2.13× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,350.0 | 1,100.0 | 2.14× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,545.0 | 5,860.0 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| greater equal | 1,024 elements | 585.9 | 273.2 | 2.14× faster |
| atleast 2d | 3 elements | 396.0 | 184.5 | 2.15× faster |
| hypot | 3 elements | 252.1 | 117.4 | 2.15× faster |
| less equal | 1,024 elements | 587.0 | 273.3 | 2.15× faster |
| Output reuse: sign | 512 × 3, float64 | 1,010.0 | 470.0 | 2.15× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| Output reuse: logical not | 8 × 3, float64 | 280.0 | 130.0 | 2.15× faster |
| equal | 1,024 elements | 590.3 | 274.0 | 2.15× faster |
| tan | 1,024 elements | 3,700.9 | 1,715.9 | 2.16× faster |
| integer operator.power | 3 elements, int64 | 260.4 | 120.7 | 2.16× faster |
| expm1 | 1,024 elements | 2,967.0 | 1,374.0 | 2.16× faster |
| copy | 1,024 elements | 505.5 | 233.5 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 650.0 | 300.0 | 2.17× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 650.0 | 300.0 | 2.17× faster |
| sqrt out | 8 elements | 260.0 | 120.0 | 2.17× faster |
| Output reuse: sqrt | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| Output reuse: ceil | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 239.1 | 110.0 | 2.17× faster |
| atleast 2d | 1,024 elements | 400.0 | 184.0 | 2.17× faster |
| exp | 1,024 elements | 2,301.0 | 1,056.5 | 2.18× faster |
| Output reuse: exp | 512 × 3, float64 | 3,250.0 | 1,490.0 | 2.18× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| Arguments: astype dtype | 8 × 3, float64 | 240.0 | 110.0 | 2.18× faster |
| Output reuse: vecdot | 8 × 3, float64 | 600.0 | 275.0 | 2.18× faster |
| integer add | 1,024 elements, int64 | 461.7 | 211.4 | 2.18× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 3,800.0 | 2.18× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,050.0 | 2.19× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,930.0 | 880.0 | 2.19× faster |
| result type | 3 elements | 143.9 | 65.6 | 2.19× faster |
| operator.left shift | 1,024 elements | 515.9 | 234.6 | 2.20× faster |
| result type | 1,024 elements | 144.1 | 65.5 | 2.20× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| Array method: min | 1,024 elements | 497.7 | 226.0 | 2.20× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,885.0 | 1,310.0 | 2.20× faster |
| integer operator.remainder | 3 elements, int64 | 260.0 | 117.9 | 2.21× faster |
| operator.xor | 3 elements | 263.7 | 119.5 | 2.21× faster |
| copysign | 3 elements | 280.5 | 127.0 | 2.21× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| integer operator.bitwise or | 3 elements, int64 | 263.2 | 118.8 | 2.22× faster |
| Output reuse: power | 8 × 3, float64 | 555.0 | 250.0 | 2.22× faster |
| integer negative | 1,024 elements, int64 | 403.6 | 181.8 | 2.22× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 450.0 | 2.22× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 450.0 | 2.22× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,000.0 | 450.0 | 2.22× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 980.0 | 440.0 | 2.23× faster |
| integer positive | 1,024 elements, int64 | 409.7 | 183.9 | 2.23× faster |
| integer absolute | 1,024 elements, int64 | 414.9 | 186.1 | 2.23× faster |
| where(condition): 1d | 512 elements | 1,160.0 | 520.0 | 2.23× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 625.0 | 280.0 | 2.23× faster |
| integer abs | 1,024 elements, int64 | 415.5 | 186.1 | 2.23× faster |
| cos | 3 elements | 229.1 | 102.6 | 2.23× faster |
| arccos | 3 elements | 235.1 | 105.2 | 2.23× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,700.0 | 2.24× faster |
| tan | 3 elements | 237.1 | 106.0 | 2.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,250.0 | 2.24× faster |
| Array method: max | 1,024 elements | 496.8 | 221.7 | 2.24× faster |
| integer negative | 3 elements, int64 | 227.6 | 101.3 | 2.25× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,405.0 | 1,960.0 | 2.25× faster |
| integer operator.bitwise and | 3 elements, int64 | 265.0 | 117.8 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 360.0 | 160.0 | 2.25× faster |
| Output reuse: negative | 8 × 3, float64 | 270.0 | 120.0 | 2.25× faster |
| Output reuse: floor | 8 × 3, float64 | 270.0 | 120.0 | 2.25× faster |
| Output reuse: rint | 8 × 3, float64 | 270.0 | 120.0 | 2.25× faster |
| arctan | 1,024 elements | 3,598.0 | 1,596.0 | 2.25× faster |
| ceil | 1,024 elements | 407.0 | 180.3 | 2.26× faster |
| bitwise not | 1,024 elements | 410.8 | 181.8 | 2.26× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 565.0 | 250.0 | 2.26× faster |
| integer positive | 3 elements, int64 | 228.0 | 100.7 | 2.26× faster |
| sin | 3 elements | 237.1 | 104.7 | 2.26× faster |
| bitwise invert | 3 elements | 229.2 | 101.1 | 2.27× faster |
| bitwise not | 3 elements | 229.3 | 101.0 | 2.27× faster |
| bitwise invert | 1,024 elements | 413.5 | 181.8 | 2.27× faster |
| invert | 1,024 elements | 414.3 | 181.8 | 2.28× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,220.0 | 2,290.0 | 2.28× faster |
| integer absolute | 3 elements, int64 | 228.4 | 100.1 | 2.28× faster |
| integer abs | 3 elements, int64 | 229.2 | 100.3 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 700.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 700.0 | 2.29× faster |
| Output reuse: cos | 8 × 3, float64 | 320.0 | 140.0 | 2.29× faster |
| floor | 1,024 elements | 409.7 | 179.2 | 2.29× faster |
| invert | 3 elements | 231.3 | 101.0 | 2.29× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,750.0 | 1,200.0 | 2.29× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,750.0 | 1,200.0 | 2.29× faster |
| positive | 3 elements | 230.7 | 100.6 | 2.29× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,010.0 | 440.0 | 2.30× faster |
| Arguments: interp period | 512 elements | 10,675.0 | 4,650.0 | 2.30× faster |
| logical not | 3 elements | 230.0 | 100.1 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| Output reuse: cos | 512 × 3, float64 | 4,190.0 | 1,820.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,300.0 | 2.31× faster |
| cos | 1,024 elements | 2,831.7 | 1,226.4 | 2.31× faster |
| integer maximum | 3 elements, int64 | 246.8 | 106.7 | 2.31× faster |
| integer operator.less equal | 3 elements, int64 | 267.1 | 115.4 | 2.31× faster |
| integer operator.equal | 3 elements, int64 | 267.0 | 115.2 | 2.32× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,250.0 | 2.32× faster |
| integer operator.not equal | 3 elements, int64 | 268.0 | 115.5 | 2.32× faster |
| linspace: retstep=True | 512 samples | 3,040.0 | 1,310.0 | 2.32× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 5,300.0 | 2.32× faster |
| integer minimum | 3 elements, int64 | 247.9 | 106.8 | 2.32× faster |
| integer operator.less | 3 elements, int64 | 268.8 | 115.8 | 2.32× faster |
| integer operator.greater equal | 3 elements, int64 | 269.5 | 115.8 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 699.9 | 300.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 980.0 | 420.0 | 2.33× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,200.0 | 2.33× faster |
| in-place left shift | 1,024 elements | 700.0 | 300.0 | 2.33× faster |
| Output reuse: abs | 8 × 3, float64 | 280.0 | 120.0 | 2.33× faster |
| Output reuse: sign | 8 × 3, float64 | 280.0 | 120.0 | 2.33× faster |
| Output reuse: multiply | 512 × 3, float64 | 630.0 | 270.0 | 2.33× faster |
| copy | 3 elements | 327.0 | 140.0 | 2.34× faster |
| count nonzero | 3 elements | 217.5 | 93.0 | 2.34× faster |
| reshape | 1,024 elements | 447.5 | 191.0 | 2.34× faster |
| transpose | 1 × 3 | 283.5 | 121.0 | 2.34× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,600.0 | 4,950.0 | 2.34× faster |
| concatenate | 1,024 elements | 852.0 | 363.5 | 2.34× faster |
| integer operator.positive | 1,024 elements, int64 | 419.1 | 178.7 | 2.35× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,250.0 | 6,500.0 | 2.35× faster |
| integer operator.greater | 3 elements, int64 | 271.6 | 115.7 | 2.35× faster |
| concatenate | 3 elements | 435.0 | 185.0 | 2.35× faster |
| Output reuse: subtract | 512 × 3, float64 | 635.0 | 270.0 | 2.35× faster |
| sign | 3 elements | 235.4 | 100.0 | 2.35× faster |
| Output reuse: sin | 8 × 3, float64 | 330.0 | 140.0 | 2.36× faster |
| Arguments: tobytes order | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| arcsin | 1,024 elements | 4,222.0 | 1,782.0 | 2.37× faster |
| Output reuse: add | 512 × 3, float64 | 640.0 | 270.0 | 2.37× faster |
| transpose | 16 × 64 | 284.5 | 120.0 | 2.37× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 5,100.0 | 2.37× faster |
| integer operator.add | 1,024 elements, int64 | 480.3 | 202.4 | 2.37× faster |
| bool | scalar 1,024 | 184.0 | 77.5 | 2.37× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,900.0 | 2,900.0 | 2.38× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,200.0 | 4,700.0 | 2.38× faster |
| integer operator.negative | 1,024 elements, int64 | 417.8 | 175.2 | 2.38× faster |
| indices | 32 × 32 | 2,337.0 | 979.0 | 2.39× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,535.0 | 5,250.0 | 2.39× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,300.0 | 6,400.0 | 2.39× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.0 | 6,400.0 | 2.39× faster |
| prod | 1,024 elements | 2,142.5 | 895.5 | 2.39× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,350.0 | 1,400.0 | 2.39× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,200.0 | 6,350.0 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 250.0 | 2.40× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| Output reuse: arccos | 8 × 3, float64 | 360.0 | 150.0 | 2.40× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,650.0 | 2,350.0 | 2.40× faster |
| integer operator.absolute | 1,024 elements, int64 | 430.7 | 179.0 | 2.41× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,400.0 | 6,400.0 | 2.41× faster |
| bool | scalar 3 | 183.5 | 76.0 | 2.41× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| Output reuse: fabs | 8 × 3, float64 | 290.0 | 120.0 | 2.42× faster |
| minimum | 3 elements | 254.3 | 105.2 | 2.42× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,250.0 | 6,300.0 | 2.42× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 950.0 | 2.42× faster |
| maximum | 3 elements | 253.6 | 104.7 | 2.42× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 14,800.0 | 6,100.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 850.0 | 350.0 | 2.43× faster |
| linspace: dtype=bool | 512 samples | 3,700.0 | 1,520.0 | 2.43× faster |
| arccos | 1,024 elements | 4,294.6 | 1,764.2 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,600.0 | 2,300.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,600.0 | 2,300.0 | 2.43× faster |
| Output reuse: positive | 8 × 3, float64 | 280.0 | 115.0 | 2.43× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: add | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: divide | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| isclose | 1,024 elements | 10,513.5 | 4,309.0 | 2.44× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,900.0 | 6,100.0 | 2.44× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 899.9 | 2.44× faster |
| Output reuse: sum | 512 × 3, float64 | 4,060.0 | 1,660.0 | 2.45× faster |
| Array method: all | 1,024 elements | 1,143.6 | 466.9 | 2.45× faster |
| arange | 1,024 elements | 444.6 | 181.3 | 2.45× faster |
| Arguments: index range | 512 × 3, float64 | 17,130.0 | 6,980.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| Output reuse: isfinite | 8 × 3, float64 | 270.0 | 110.0 | 2.45× faster |
| Output reuse: signbit | 8 × 3, float64 | 270.0 | 110.0 | 2.45× faster |
| Output reuse: invert | 8 × 3, int64 | 270.0 | 110.0 | 2.45× faster |
| 3D vector absolute value | pre-existing rows | 234.6 | 95.5 | 2.46× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 3,700.0 | 2.46× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 650.0 | 2.46× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,600.0 | 650.0 | 2.46× faster |
| absolute | 3 elements | 235.1 | 95.5 | 2.46× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,010.0 | 410.0 | 2.46× faster |
| abs | 3 elements | 235.3 | 95.3 | 2.47× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,250.0 | 1,315.0 | 2.47× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,195.0 | 2,500.0 | 2.48× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,700.0 | 2,300.0 | 2.48× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 410.0 | 165.0 | 2.48× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,290.0 | 920.0 | 2.49× faster |
| 2D vector absolute value | pre-existing rows | 235.6 | 94.6 | 2.49× faster |
| operator.divmod | 1,024 elements | 1,924.9 | 772.2 | 2.49× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 400.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,500.0 | 3,800.0 | 2.50× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 750.0 | 300.0 | 2.50× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 300.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| in-place mod | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place left shift | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Output reuse: isinf | 8 × 3, float64 | 275.0 | 110.0 | 2.50× faster |
| Output reuse: fmax | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Output reuse: copysign | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| sqrt | 3 elements | 227.3 | 90.5 | 2.51× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,300.0 | 4,100.0 | 2.51× faster |
| integer operator.invert | 1,024 elements, int64 | 424.9 | 168.6 | 2.52× faster |
| where | 1,024 elements | 1,102.5 | 435.6 | 2.53× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,300.0 | 2.54× faster |
| pow | 3 elements | 270.9 | 106.7 | 2.54× faster |
| power | 3 elements | 270.8 | 106.6 | 2.54× faster |
| remainder | 1,024 elements | 7,489.2 | 2,947.8 | 2.54× faster |
| mod | 1,024 elements | 7,490.3 | 2,947.1 | 2.54× faster |
| integer divmod | 1,024 elements, int64 | 1,899.5 | 747.3 | 2.54× faster |
| Output reuse: isnan | 8 × 3, float64 | 280.0 | 110.0 | 2.55× faster |
| negative | 3 elements | 233.3 | 91.6 | 2.55× faster |
| normalize | 1,024 elements | 1,876.7 | 736.8 | 2.55× faster |
| unravel index | 3 elements | 511.0 | 200.5 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 3,800.0 | 2.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| take | 1,024 elements | 2,446.0 | 955.0 | 2.56× faster |
| column stack | 1,024 elements | 2,222.0 | 867.5 | 2.56× faster |
| nonzero | 3 elements | 385.0 | 150.0 | 2.57× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,050.0 | 2.57× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 350.0 | 2.57× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,300.0 | 4,000.0 | 2.58× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,350.0 | 1,300.0 | 2.58× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 670.0 | 260.0 | 2.58× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 670.0 | 260.0 | 2.58× faster |
| Output reuse: right shift | 512 × 3, int64 | 670.0 | 260.0 | 2.58× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,450.0 | 950.0 | 2.58× faster |
| Output reuse: multiply | 8 × 3, float64 | 400.0 | 155.0 | 2.58× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,100.0 | 3,900.0 | 2.59× faster |
| linspace: dtype=int64 | 512 samples | 4,020.0 | 1,550.0 | 2.59× faster |
| logical or | 1,024 elements | 1,001.9 | 385.9 | 2.60× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,300.0 | 4,350.0 | 2.60× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,720.0 | 4,510.0 | 2.60× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,700.0 | 4,500.0 | 2.60× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,700.0 | 4,500.0 | 2.60× faster |
| Output reuse: subtract | 8 × 3, float64 | 390.0 | 150.0 | 2.60× faster |
| empty like | 1,024 elements | 325.0 | 125.0 | 2.60× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,550.0 | 980.0 | 2.60× faster |
| Output reuse: remainder | 8 × 3, float64 | 600.0 | 230.0 | 2.61× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| Output reuse: left shift | 512 × 3, int64 | 680.0 | 260.0 | 2.62× faster |
| reshape | 3 elements | 469.5 | 179.5 | 2.62× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,275.0 | 2,780.0 | 2.62× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,000.0 | 4,200.0 | 2.62× faster |
| fliplr | 1,024 elements | 266.0 | 101.5 | 2.62× faster |
| integer pow | 1,024 elements, int64 | 1,290.0 | 491.5 | 2.62× faster |
| integer power | 1,024 elements, int64 | 1,290.5 | 490.2 | 2.63× faster |
| logical xor | 1,024 elements | 913.0 | 346.8 | 2.63× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,850.0 | 2,600.0 | 2.63× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 685.0 | 260.0 | 2.63× faster |
| frombuffer.offset | 3 elements | 323.0 | 122.5 | 2.64× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,085.0 | 1,170.0 | 2.64× faster |
| squeeze | 1 × 3 | 248.0 | 94.0 | 2.64× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,500.0 | 2.64× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,250.0 | 2.64× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,400.0 | 2.64× faster |
| intp | scalar 1,024 | 198.5 | 75.0 | 2.65× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 302.5 | 114.0 | 2.65× faster |
| add | 3 elements | 253.2 | 95.4 | 2.65× faster |
| integer operator.positive | 3 elements, int64 | 243.3 | 91.4 | 2.66× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 799.9 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 799.9 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 799.9 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 799.9 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 799.9 | 300.0 | 2.67× faster |
| variable-count repeat | 8 elements, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| variable-count repeat | 8 elements, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 750.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,400.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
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
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| Arguments: reshape copy | 512 × 3, float64 | 960.0 | 360.0 | 2.67× faster |
| Arguments: tobytes order | 512 × 3, float64 | 960.0 | 360.0 | 2.67× faster |
| Output reuse: sin | 512 × 3, float64 | 4,560.0 | 1,710.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 899.9 | 2.67× faster |
| subtract | 3 elements | 248.7 | 93.2 | 2.67× faster |
| fliplr | 3 elements | 271.5 | 101.5 | 2.67× faster |
| ceil | 3 elements | 230.6 | 86.1 | 2.68× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,000.0 | 4,100.0 | 2.68× faster |
| sinh | 1,024 elements | 4,921.0 | 1,830.0 | 2.69× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 5,500.0 | 2.69× faster |
| integer operator.negative | 3 elements, int64 | 241.4 | 89.7 | 2.69× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,100.0 | 5,600.0 | 2.70× faster |
| 2D vector unary plus | pre-existing rows | 246.2 | 91.3 | 2.70× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| Array method: min | 3 elements | 378.0 | 139.9 | 2.70× faster |
| floor | 3 elements | 231.9 | 85.8 | 2.70× faster |
| integer true divide | 1,024 elements, int64 | 1,671.2 | 618.2 | 2.70× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,170.0 | 2,650.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 850.0 | 2.71× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,400.0 | 2.71× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,200.0 | 2.71× faster |
| integer divide | 1,024 elements, int64 | 1,675.6 | 618.1 | 2.71× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 5,200.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| integer operator.power | 1,024 elements, int64 | 1,306.0 | 480.0 | 2.72× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,450.0 | 900.0 | 2.72× faster |
| 3D vector unary plus | pre-existing rows | 248.9 | 91.3 | 2.73× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,200.0 | 2.73× faster |
| frombuffer.offset | 1,024 elements | 334.5 | 122.5 | 2.73× faster |
| multiply | 3 elements | 249.4 | 91.3 | 2.73× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,200.0 | 4,100.0 | 2.73× faster |
| Output reuse: fmin | 8 × 3, float64 | 410.0 | 150.0 | 2.73× faster |
| integer operator.invert | 3 elements, int64 | 244.8 | 89.5 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,600.0 | 5,700.0 | 2.74× faster |
| Array method: prod | 3 elements | 441.0 | 161.0 | 2.74× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| int64 | scalar 1,024 | 206.5 | 75.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,700.0 | 5,700.0 | 2.75× faster |
| Array method: max | 3 elements | 377.8 | 137.0 | 2.76× faster |
| integer operator.absolute | 3 elements, int64 | 247.1 | 89.5 | 2.76× faster |
| integer mod | 1,024 elements, int64 | 1,392.1 | 503.9 | 2.76× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,500.0 | 5,600.0 | 2.77× faster |
| integer remainder | 1,024 elements, int64 | 1,391.7 | 502.8 | 2.77× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 650.0 | 2.77× faster |
| arange | 3 elements | 260.6 | 94.1 | 2.77× faster |
| array equiv | 3 elements | 1,047.5 | 378.0 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,000.0 | 5,400.0 | 2.78× faster |
| diagonal | 1 × 3 | 455.0 | 163.5 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| sum method: out | 8 × 4 × 3, float64 | 975.0 | 350.0 | 2.79× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,550.0 | 2,350.0 | 2.79× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,300.0 | 2.79× faster |
| Array method: sum | 1,024 elements | 571.0 | 204.6 | 2.79× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,360.0 | 4,070.0 | 2.79× faster |
| intp | scalar 3 | 209.5 | 75.0 | 2.79× faster |
| allclose | 1,024 elements | 11,775.5 | 4,210.5 | 2.80× faster |
| 2D vector addition | indexed row, tuple as right operand | 511.9 | 183.0 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,400.0 | 5,500.0 | 2.80× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,500.0 | 2.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 250.0 | 2.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 250.0 | 2.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 250.0 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 250.0 | 2.80× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 506.5 | 180.7 | 2.80× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,250.0 | 3,300.0 | 2.80× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,900.0 | 2,100.0 | 2.81× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,800.0 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,350.0 | 5,450.0 | 2.82× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,696.5 | 602.1 | 2.82× faster |
| sign | 1,024 elements | 943.2 | 334.7 | 2.82× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,200.0 | 2,200.0 | 2.82× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,200.0 | 2,200.0 | 2.82× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,200.0 | 2,200.0 | 2.82× faster |
| array equiv | 1,024 elements | 1,475.5 | 523.5 | 2.82× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 505.7 | 179.0 | 2.83× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,800.0 | 2,050.0 | 2.83× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 850.0 | 300.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 850.0 | 300.0 | 2.83× faster |
| linspace: endpoint=False | 512 samples | 2,840.0 | 1,000.0 | 2.84× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,330.0 | 820.0 | 2.84× faster |
| matmul | 1,024 elements | 895.8 | 314.6 | 2.85× faster |
| unravel index | 1,024 elements | 1,954.0 | 685.0 | 2.85× faster |
| Output reuse: var | 512 × 3, float64 | 13,095.0 | 4,590.0 | 2.85× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,700.0 | 5,500.0 | 2.85× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,404.1 | 491.7 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 350.0 | 2.86× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,300.0 | 5,000.0 | 2.86× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,300.0 | 2,200.0 | 2.86× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 14,900.0 | 5,200.0 | 2.87× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,100.0 | 2.87× faster |
| log2 | 1,024 elements | 3,111.0 | 1,083.0 | 2.87× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,450.0 | 1,200.0 | 2.88× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,400.0 | 2.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| 3D vector addition | indexed row, tuple as right operand | 528.4 | 183.6 | 2.88× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,260.0 | 4,605.0 | 2.88× faster |
| diag | 32 elements | 959.5 | 333.0 | 2.88× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 506.9 | 175.9 | 2.88× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,266.0 | 3,902.0 | 2.89× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 3,700.0 | 2.89× faster |
| log | 1,024 elements | 3,129.5 | 1,082.0 | 2.89× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,000.0 | 3,100.0 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 2,100.0 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 2,100.0 | 2.90× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 536.0 | 184.1 | 2.91× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 513.9 | 176.5 | 2.91× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| array equal | 1,024 elements | 1,315.5 | 451.0 | 2.92× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 501.2 | 171.8 | 2.92× faster |
| Output reuse: maximum | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| linalg.norm | 1,024 elements | 1,199.4 | 409.3 | 2.93× faster |
| outer | 1,024 elements | 7,210.5 | 2,458.5 | 2.93× faster |
| 2D vector addition | indexed row, tuple as left operand | 510.4 | 174.0 | 2.93× faster |
| divmod | 3 elements | 572.7 | 195.1 | 2.94× faster |
| Output reuse: clip | 8 × 3, float64 | 1,235.0 | 420.0 | 2.94× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,650.0 | 900.0 | 2.94× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,650.0 | 900.0 | 2.94× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 534.1 | 181.3 | 2.95× faster |
| log1p | 1,024 elements | 4,854.5 | 1,644.5 | 2.95× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 507.7 | 171.9 | 2.95× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,520.0 | 1,530.0 | 2.95× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,500.0 | 2,200.0 | 2.95× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,240.0 | 4,470.0 | 2.96× faster |
| array equal | 3 elements | 894.5 | 301.5 | 2.97× faster |
| Output reuse: log | 512 × 3, float64 | 4,540.0 | 1,530.0 | 2.97× faster |
| Arguments: var correction | 512 × 3, float64 | 13,220.0 | 4,455.0 | 2.97× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 920.0 | 310.0 | 2.97× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,050.0 | 1,700.0 | 2.97× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,650.0 | 1,900.0 | 2.97× faster |
| Arguments: index range | 8 × 3, float64 | 1,250.0 | 420.0 | 2.98× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,205.0 | 4,435.0 | 2.98× faster |
| where(condition): 2d | 512 × 2 | 4,500.0 | 1,510.0 | 2.98× faster |
| linalg.det | 32 × 32 | 6,372.6 | 2,137.7 | 2.98× faster |
| determinant | 32 × 32 | 6,445.5 | 2,154.6 | 2.99× faster |
| Array method: astype | 1,024 elements | 630.5 | 210.7 | 2.99× faster |
| diagonal | 32 × 32 | 491.0 | 164.0 | 2.99× faster |
| 3D vector negation | pre-existing rows | 248.7 | 83.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 200.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 300.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 700.0 | 3.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| in-place power | 3 elements | 300.0 | 100.0 | 3.00× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 750.0 | 250.0 | 3.00× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 536.4 | 178.3 | 3.01× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,100.0 | 2,360.0 | 3.01× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 536.9 | 178.1 | 3.01× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,010.0 | 1,330.0 | 3.02× faster |
| Output reuse: cumprod | 512 × 3, float64 | 3,980.0 | 1,320.0 | 3.02× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,600.0 | 530.0 | 3.02× faster |
| clip | 1,024 elements | 1,930.0 | 637.4 | 3.03× faster |
| arctan2 | 1,024 elements | 8,656.0 | 2,857.2 | 3.03× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 526.1 | 173.6 | 3.03× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 425.0 | 140.0 | 3.04× faster |
| 3D vector addition | indexed row, tuple as left operand | 535.6 | 176.1 | 3.04× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 2,300.0 | 3.04× faster |
| diag | 3 elements | 732.0 | 240.5 | 3.04× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,700.0 | 2,200.0 | 3.05× faster |
| sort | 3 elements, non-monotonic | 594.0 | 195.0 | 3.05× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 565.0 | 185.0 | 3.05× faster |
| 2D vector negation | pre-existing rows | 251.3 | 82.1 | 3.06× faster |
| Output reuse: std | 512 × 3, float64 | 13,665.0 | 4,460.0 | 3.06× faster |
| 3D vector addition | pre-existing rows | 263.3 | 85.6 | 3.08× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| Output reuse: minimum | 8 × 3, float64 | 400.0 | 130.0 | 3.08× faster |
| Output reuse: equal | 8 × 3, float64 | 400.0 | 130.0 | 3.08× faster |
| trace | 32 × 32 | 702.0 | 228.0 | 3.08× faster |
| Array method: any | 3 elements | 741.0 | 240.5 | 3.08× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D vector addition | existing row, tuple as right operand | 416.8 | 135.1 | 3.09× faster |
| 2D vector addition | pre-existing rows | 260.4 | 84.4 | 3.09× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 537.7 | 174.1 | 3.09× faster |
| squared distance | 1,024 elements | 1,350.5 | 437.0 | 3.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,000.0 | 3.10× faster |
| isneginf | 1,024 elements | 1,301.0 | 419.0 | 3.11× faster |
| random.rand | 1,024 elements | 3,805.5 | 1,225.5 | 3.11× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 899.9 | 3.11× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,800.0 | 575.0 | 3.13× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,320.0 | 740.0 | 3.14× faster |
| Arguments: reshape copy | 8 × 3, float64 | 690.0 | 220.0 | 3.14× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,260.0 | 720.0 | 3.14× faster |
| eye | 32 × 32 | 1,021.0 | 325.0 | 3.14× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 350.0 | 3.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 700.0 | 3.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 700.0 | 3.14× faster |
| Output reuse: less | 8 × 3, float64 | 410.0 | 130.0 | 3.15× faster |
| Output reuse: less equal | 8 × 3, float64 | 410.0 | 130.0 | 3.15× faster |
| Output reuse: greater | 8 × 3, float64 | 410.0 | 130.0 | 3.15× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,800.0 | 570.0 | 3.16× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 420.2 | 132.8 | 3.16× faster |
| variable-count repeat | 8 elements, int64, reversed | 950.0 | 300.0 | 3.17× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,200.0 | 3.17× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,655.0 | 1,470.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 850.0 | 3.18× faster |
| eye | 2 × 2 | 707.0 | 222.5 | 3.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D vector subtraction | existing row, tuple as right operand | 427.1 | 134.1 | 3.18× faster |
| Output reuse: round | 512 × 3, float64 | 860.0 | 270.0 | 3.19× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,700.0 | 2,100.0 | 3.19× faster |
| 3D vector component-wise multiplication | pre-existing rows | 261.6 | 81.9 | 3.19× faster |
| 3D vector subtraction | pre-existing rows | 264.2 | 82.7 | 3.19× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,270.0 | 710.0 | 3.20× faster |
| matmul | 3 elements | 468.4 | 146.4 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 250.0 | 3.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 250.0 | 3.20× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 750.0 | 3.20× faster |
| Arguments: searchsorted right | 8 elements | 640.0 | 200.0 | 3.20× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 414.3 | 129.4 | 3.20× faster |
| Output reuse: logical not | 512 × 3, float64 | 850.0 | 265.0 | 3.21× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,800.0 | 4,300.0 | 3.21× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,510.0 | 470.0 | 3.21× faster |
| Arguments: fromiter count | 512 Python integers | 7,050.0 | 2,190.0 | 3.22× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,845.0 | 4,300.0 | 3.22× faster |
| Arguments: std correction | 512 × 3, float64 | 13,850.0 | 4,300.0 | 3.22× faster |
| 2D vector subtraction | existing row, tuple as left operand | 421.1 | 130.7 | 3.22× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| vstack | 1,024 elements | 1,873.5 | 580.0 | 3.23× faster |
| Output reuse: not equal | 8 × 3, float64 | 420.0 | 130.0 | 3.23× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,230.0 | 690.0 | 3.23× faster |
| 2D vector component-wise multiplication | pre-existing rows | 260.5 | 80.6 | 3.23× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,750.0 | 850.0 | 3.24× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,070.0 | 330.0 | 3.24× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,000.0 | 4,000.0 | 3.25× faster |
| inner | 1,024 elements | 952.0 | 292.0 | 3.26× faster |
| 2D vector subtraction | pre-existing rows | 265.0 | 81.2 | 3.26× faster |
| 2D vector addition | existing row, tuple as left operand | 419.8 | 128.6 | 3.26× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,410.0 | 1,350.0 | 3.27× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 6,200.0 | 3.27× faster |
| 3D vector subtraction | existing row, tuple as right operand | 446.8 | 136.1 | 3.28× faster |
| Arguments: take clip | 8 × 3, float64 | 690.0 | 210.0 | 3.29× faster |
| Output reuse: hypot | 8 × 3, float64 | 460.0 | 140.0 | 3.29× faster |
| random.rand | 3 elements | 409.5 | 124.5 | 3.29× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 443.4 | 134.8 | 3.29× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,250.0 | 380.0 | 3.29× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,100.0 | 6,100.0 | 3.30× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 413.7 | 125.4 | 3.30× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,315.0 | 700.0 | 3.31× faster |
| Output reuse: greater equal | 8 × 3, float64 | 430.0 | 130.0 | 3.31× faster |
| trace | 1 × 3 | 696.0 | 210.0 | 3.31× faster |
| fromiter | 1,024 elements | 13,600.0 | 4,097.5 | 3.32× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,860.0 | 560.0 | 3.32× faster |
| 3D vector addition | existing row, tuple as right operand | 452.1 | 136.1 | 3.32× faster |
| operator.matmul | 1,024 elements | 930.5 | 279.5 | 3.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 999.9 | 300.0 | 3.33× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,000.0 | 3,900.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| Arguments: unique equal nan | 512 elements | 7,660.0 | 2,280.0 | 3.36× faster |
| cumprod | 1,024 elements | 4,258.4 | 1,266.9 | 3.36× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,100.0 | 2,110.0 | 3.36× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,550.0 | 460.0 | 3.37× faster |
| Arguments: index tuple | 512 × 3, float64 | 910.0 | 270.0 | 3.37× faster |
| count nonzero | 1,024 elements | 587.5 | 174.0 | 3.38× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,300.0 | 3,050.0 | 3.38× faster |
| random.uniform | 1,024 elements | 4,580.0 | 1,354.5 | 3.38× faster |
| diff | 1,024 elements | 1,541.0 | 455.5 | 3.38× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| 3D vector subtraction | existing row, tuple as left operand | 446.1 | 131.6 | 3.39× faster |
| dot | 1,024 elements | 814.5 | 240.1 | 3.39× faster |
| column stack | 3 elements | 1,286.0 | 379.0 | 3.39× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 1,000.0 | 3.40× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| 3D vector addition | existing row, tuple as left operand | 445.5 | 130.7 | 3.41× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 446.2 | 130.7 | 3.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| Output reuse: positive | 512 × 3, float64 | 820.0 | 240.0 | 3.42× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,600.0 | 3,100.0 | 3.42× faster |
| positive | 1,024 elements | 630.6 | 184.1 | 3.43× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 415.2 | 121.2 | 3.43× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,000.0 | 1,750.0 | 3.43× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 800.0 | 3.44× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| Arguments: index tuple | 8 × 3, float64 | 930.0 | 270.0 | 3.44× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 438.1 | 127.0 | 3.45× faster |
| Output reuse: mean | 512 × 3, float64 | 5,255.0 | 1,520.0 | 3.46× faster |
| diff | 3 elements | 1,281.5 | 370.5 | 3.46× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 450.0 | 130.0 | 3.46× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 450.0 | 130.0 | 3.46× faster |
| Output reuse: right shift | 8 × 3, int64 | 450.0 | 130.0 | 3.46× faster |
| vstack | 3 elements | 1,353.5 | 390.5 | 3.47× faster |
| rollaxis | 16 × 64 | 505.0 | 145.5 | 3.47× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,950.0 | 1,130.0 | 3.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,150.0 | 900.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,600.0 | 1,600.0 | 3.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,260.0 | 360.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise and | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise xor | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| Arguments: take wrap | 8 × 3, float64 | 700.0 | 200.0 | 3.50× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 480.0 | 3.50× faster |
| integer true divide | 3 elements, int64 | 526.1 | 149.6 | 3.52× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,240.0 | 1,205.0 | 3.52× faster |
| rollaxis | 1 × 3 | 514.0 | 146.0 | 3.52× faster |
| sin | 1,024 elements | 4,096.3 | 1,158.7 | 3.54× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 460.0 | 130.0 | 3.54× faster |
| Output reuse: left shift | 8 × 3, int64 | 460.0 | 130.0 | 3.54× faster |
| Arguments: astype dtype | 512 × 3, float64 | 885.0 | 250.0 | 3.54× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,550.0 | 1,000.0 | 3.55× faster |
| vecdot | 3 elements | 439.0 | 123.5 | 3.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| integer divide | 3 elements, int64 | 532.0 | 149.5 | 3.56× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 424.9 | 119.4 | 3.56× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 441.0 | 123.4 | 3.57× faster |
| Array protocol: iter | 3 int64 elements | 389.1 | 108.1 | 3.60× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 499.9 | 3.60× faster |
| meshgrid | two 32-element vectors | 6,991.0 | 1,939.5 | 3.60× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,800.0 | 1,600.0 | 3.62× faster |
| stack | 1,024 elements | 1,815.8 | 500.2 | 3.63× faster |
| Output reuse: prod | 512 × 3, float64 | 3,850.0 | 1,060.0 | 3.63× faster |
| arcsinh | 1,024 elements | 6,716.5 | 1,842.0 | 3.65× faster |
| all | 1,024 elements | 1,561.8 | 427.8 | 3.65× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| squared length | 1,024 elements | 847.1 | 230.9 | 3.67× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 2,500.0 | 3.68× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,730.0 | 470.0 | 3.68× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,800.0 | 1,300.0 | 3.69× faster |
| Array protocol: iter | 1,024 int64 elements | 19,346.5 | 5,236.2 | 3.69× faster |
| integer operator.matmul | 3 elements, int64 | 465.8 | 126.0 | 3.70× faster |
| take | 3 elements | 617.0 | 166.5 | 3.71× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,150.0 | 850.0 | 3.71× faster |
| Output reuse: argmin | 8 × 3, float64 | 630.0 | 170.0 | 3.71× faster |
| cross | 1,024 × 3 | 16,562.0 | 4,463.0 | 3.71× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,757.0 | 5,323.0 | 3.71× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,840.0 | 2,650.0 | 3.71× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,600.0 | 700.0 | 3.71× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,300.0 | 2,500.0 | 3.72× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,750.0 | 470.0 | 3.72× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| moveaxis | 1 × 3 | 1,697.5 | 451.5 | 3.76× faster |
| argmax | 1,024 elements | 1,192.5 | 317.0 | 3.76× faster |
| broadcast arrays | 1,024 elements | 828.0 | 220.0 | 3.76× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 267.5 | 71.0 | 3.77× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 1,300.0 | 3.77× faster |
| distance | 1,024 elements | 1,790.2 | 474.1 | 3.78× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| ravel multi index | 3 elements | 646.0 | 169.5 | 3.81× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,510.0 | 1,445.0 | 3.81× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,260.0 | 330.0 | 3.82× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,100.0 | 3.82× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,660.0 | 1,220.0 | 3.82× faster |
| broadcast arrays | 3 elements | 829.0 | 217.0 | 3.82× faster |
| rad2deg | 1,024 elements | 1,194.8 | 312.1 | 3.83× faster |
| flatnonzero | 3 elements | 769.5 | 201.0 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,450.0 | 900.0 | 3.83× faster |
| Arguments: take clip | 512 × 3, float64 | 3,690.0 | 960.0 | 3.84× faster |
| identity | 32 × 32 | 1,345.0 | 349.5 | 3.85× faster |
| degrees | 1,024 elements | 1,194.4 | 310.3 | 3.85× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,395.0 | 1,660.0 | 3.85× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,310.0 | 340.0 | 3.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,700.0 | 700.0 | 3.86× faster |
| moveaxis | 16 × 64 | 1,721.5 | 445.5 | 3.86× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,880.0 | 480.0 | 3.92× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,800.0 | 2,500.0 | 3.92× faster |
| Array protocol: repr | 1,024 int64 elements | 15,738.0 | 3,989.2 | 3.95× faster |
| broadcast shapes | 1,024 elements | 823.5 | 208.5 | 3.95× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,660.0 | 420.0 | 3.95× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 2,500.0 | 3.96× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,110.0 | 280.0 | 3.96× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,110.0 | 280.0 | 3.96× faster |
| Output reuse: argmax | 8 × 3, float64 | 655.0 | 165.0 | 3.97× faster |
| isposinf | 1,024 elements | 1,679.5 | 422.5 | 3.98× faster |
| full like | 3 elements | 623.5 | 156.5 | 3.98× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 350.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 350.0 | 4.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 900.0 | 4.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 850.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 200.0 | 4.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 900.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 800.0 | 200.0 | 4.00× faster |
| in-place right shift | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 800.0 | 200.0 | 4.00× faster |
| Output reuse: stack | 8 × 3, float64 | 1,600.0 | 400.0 | 4.00× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,640.0 | 410.0 | 4.00× faster |
| broadcast shapes | 3 elements | 836.0 | 209.0 | 4.00× faster |
| ix  | 1,024 elements | 1,462.8 | 364.4 | 4.01× faster |
| integer operator.true divide | 3 elements, int64 | 539.3 | 134.3 | 4.02× faster |
| around | 1,024 elements | 872.0 | 216.5 | 4.03× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 850.0 | 210.0 | 4.05× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 850.0 | 210.0 | 4.05× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,580.0 | 390.0 | 4.05× faster |
| unique: return index | 512 elements | 13,170.0 | 3,250.0 | 4.05× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,360.0 | 1,320.0 | 4.06× faster |
| interp.unordered | 3 elements | 649.0 | 159.5 | 4.07× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,850.0 | 700.0 | 4.07× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,440.0 | 1,330.0 | 4.09× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,050.0 | 500.0 | 4.10× faster |
| Arguments: ones like shape | 8 × 3, float64 | 820.0 | 200.0 | 4.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 900.0 | 4.11× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,110.0 | 270.0 | 4.11× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,650.0 | 400.0 | 4.12× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,650.0 | 400.0 | 4.12× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 580.0 | 140.0 | 4.14× faster |
| searchsorted | 3 elements | 593.0 | 143.0 | 4.15× faster |
| Arguments: full like shape | 8 × 3, float64 | 830.0 | 200.0 | 4.15× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 650.0 | 4.15× faster |
| ptp | 1,024 elements | 1,552.5 | 373.5 | 4.16× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 600.0 | 4.17× faster |
| sin out | 512 elements | 2,750.0 | 660.0 | 4.17× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 599.9 | 4.17× faster |
| ix  | 3 elements | 1,469.1 | 351.1 | 4.18× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| cumsum | 1,024 elements | 4,254.0 | 1,011.0 | 4.21× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,900.0 | 3,300.0 | 4.21× faster |
| identity | 2 × 2 | 1,044.5 | 247.0 | 4.23× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 850.0 | 4.24× faster |
| where | 3 elements | 491.7 | 116.0 | 4.24× faster |
| vecdot | 1,024 elements | 880.0 | 207.5 | 4.24× faster |
| hypot | 1,024 elements | 3,027.5 | 712.6 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 850.0 | 200.0 | 4.25× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,550.0 | 600.0 | 4.25× faster |
| full | 3 elements | 486.0 | 114.0 | 4.26× faster |
| int64 | scalar 3 | 321.0 | 75.0 | 4.28× faster |
| Array method: sum | 3 elements | 369.8 | 86.4 | 4.28× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,190.0 | 510.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 650.0 | 4.31× faster |
| inner | 3 elements | 511.0 | 118.5 | 4.31× faster |
| repeat | 3 elements | 591.0 | 136.5 | 4.33× faster |
| Array protocol: contains | 1,024 int64 elements | 1,127.0 | 260.1 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 650.0 | 150.0 | 4.33× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,780.0 | 410.0 | 4.34× faster |
| stack | 3 elements | 1,345.6 | 309.6 | 4.35× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,130.0 | 490.0 | 4.35× faster |
| log10 | 1,024 elements | 4,707.5 | 1,080.5 | 4.36× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 550.0 | 4.36× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,500.0 | 800.0 | 4.38× faster |
| operator.matmul | 3 elements | 493.0 | 112.5 | 4.38× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,600.0 | 3,100.0 | 4.39× faster |
| interp | 3 elements | 665.0 | 151.5 | 4.39× faster |
| hstack | 1,024 elements | 1,389.4 | 315.8 | 4.40× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| broadcast to | 1,024 elements | 1,464.5 | 332.0 | 4.41× faster |
| broadcast to | 3 elements | 1,465.0 | 332.0 | 4.41× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 795.0 | 180.0 | 4.42× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,125.0 | 480.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,550.0 | 350.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,550.0 | 350.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,880.0 | 1,550.0 | 4.44× faster |
| 2D vector cross product | pre-existing rows | 312.9 | 70.2 | 4.46× faster |
| round | 1,024 elements | 816.7 | 183.1 | 4.46× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,340.0 | 300.0 | 4.47× faster |
| Array method: mean | 1,024 elements | 1,572.5 | 352.0 | 4.47× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,040.0 | 6,940.0 | 4.47× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,750.0 | 390.0 | 4.49× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,350.0 | 300.0 | 4.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 200.0 | 4.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 200.0 | 4.50× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,620.0 | 360.0 | 4.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 900.0 | 200.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 900.0 | 200.0 | 4.50× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,370.0 | 6,880.0 | 4.56× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| nansum | 1,024 elements, finite/NaN | 4,383.5 | 955.5 | 4.59× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 500.0 | 4.60× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,750.0 | 380.0 | 4.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 800.0 | 4.62× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,560.0 | 550.0 | 4.65× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,190.0 | 470.0 | 4.66× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 600.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 28,060.0 | 6,000.0 | 4.68× faster |
| interp.unordered | 1,024 elements | 49,433.0 | 10,561.5 | 4.68× faster |
| argmin | 3 elements | 669.5 | 142.5 | 4.70× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,530.0 | 325.0 | 4.71× faster |
| ravel multi index | 1,024 elements | 3,683.0 | 781.5 | 4.71× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| fabs | 1,024 elements | 1,537.0 | 324.5 | 4.74× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,570.0 | 540.0 | 4.76× faster |
| expand dims | 3 elements | 1,027.5 | 215.5 | 4.77× faster |
| Array method: all | 3 elements | 652.2 | 136.3 | 4.79× faster |
| std | 1,024 elements | 5,873.0 | 1,227.0 | 4.79× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 500.0 | 4.80× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,575.0 | 5,950.0 | 4.80× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,905.0 | 2,060.0 | 4.81× faster |
| expand dims | 1,024 elements | 1,033.0 | 214.5 | 4.82× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,350.0 | 900.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,450.0 | 300.0 | 4.83× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,660.0 | 340.0 | 4.88× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,915.0 | 2,030.0 | 4.88× faster |
| meshgrid | two 3-element vectors | 6,269.5 | 1,277.5 | 4.91× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,400.0 | 1,100.0 | 4.91× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,400.0 | 1,100.0 | 4.91× faster |
| around | 3 elements | 664.0 | 134.5 | 4.94× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,870.0 | 580.0 | 4.95× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,210.0 | 445.0 | 4.97× faster |
| argsort | 3 elements, non-monotonic | 773.0 | 155.5 | 4.97× faster |
| zeros like: dtype=int | 512 elements | 870.0 | 175.0 | 4.97× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,730.0 | 950.0 | 4.98× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,500.0 | 500.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,500.0 | 500.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,500.0 | 300.0 | 5.00× faster |
| in-place floor divide | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place right shift | 3 elements | 500.0 | 100.0 | 5.00× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,450.0 | 290.0 | 5.00× faster |
| argmax | 3 elements | 690.0 | 137.5 | 5.02× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,195.0 | 5,000.0 | 5.04× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,245.0 | 5,000.0 | 5.05× faster |
| array split | 1,024 elements | 3,812.5 | 754.0 | 5.06× faster |
| sum | 1,024 elements | 1,074.8 | 211.7 | 5.08× faster |
| split | 1,024 elements | 4,266.5 | 840.0 | 5.08× faster |
| Output reuse: stack | 512 × 3, float64 | 4,480.0 | 880.0 | 5.09× faster |
| Array method: any | 1,024 elements | 1,221.5 | 238.5 | 5.12× faster |
| nonzero | 1,024 elements | 2,954.5 | 573.5 | 5.15× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 600.0 | 5.17× faster |
| Output reuse: round | 8 × 3, float64 | 620.0 | 120.0 | 5.17× faster |
| zeros like | 1,024 elements | 859.2 | 166.0 | 5.18× faster |
| zeros like: dtype=float | 512 elements | 880.0 | 170.0 | 5.18× faster |
| Output reuse: amax | 8 × 3, float64 | 1,270.0 | 245.0 | 5.18× faster |
| array split | 3 elements | 3,241.5 | 625.0 | 5.19× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,500.0 | 1,060.0 | 5.19× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,000.0 | 5.20× faster |
| zeros like: dtype=bool | 8 elements | 730.0 | 140.0 | 5.21× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,900.0 | 4,960.0 | 5.22× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,100.0 | 2,700.0 | 5.22× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,895.0 | 4,940.0 | 5.24× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,650.0 | 5.25× faster |
| split | 3 elements | 3,726.0 | 710.0 | 5.25× faster |
| array | 1,024 elements | 21,008.0 | 4,003.1 | 5.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,150.0 | 600.0 | 5.25× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,200.0 | 800.0 | 5.25× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,580.0 | 300.0 | 5.27× faster |
| amin | 1,024 elements | 968.5 | 183.8 | 5.27× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,575.0 | 5,030.0 | 5.28× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,000.0 | 5.30× faster |
| flatnonzero | 1,024 elements | 3,350.5 | 632.0 | 5.30× faster |
| amax | 1,024 elements | 973.8 | 183.1 | 5.32× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,710.0 | 5,015.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 600.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,600.0 | 300.0 | 5.33× faster |
| Output reuse: amin | 8 × 3, float64 | 1,280.0 | 240.0 | 5.33× faster |
| 3D vector dot product | pre-existing rows | 383.6 | 71.9 | 5.34× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,600.0 | 5.35× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 2,600.0 | 5.38× faster |
| dot | 3 elements | 388.7 | 72.1 | 5.39× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,885.0 | 4,980.0 | 5.40× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,350.0 | 620.0 | 5.40× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,360.0 | 620.0 | 5.42× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,100.0 | 2,600.0 | 5.42× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 1,100.0 | 5.45× faster |
| interp | 1,024 elements | 4,783.5 | 876.5 | 5.46× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,125.0 | 4,970.0 | 5.46× faster |
| 2D vector dot product | pre-existing rows | 386.7 | 70.4 | 5.49× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,200.0 | 400.0 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,530.0 | 820.0 | 5.52× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,660.0 | 300.0 | 5.53× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,400.0 | 2,600.0 | 5.54× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 700.0 | 5.57× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,600.0 | 5.58× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,600.0 | 5.58× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,600.0 | 5.58× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,350.0 | 600.0 | 5.58× faster |
| deg2rad | 1,024 elements | 1,192.0 | 213.3 | 5.59× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,400.0 | 250.0 | 5.60× faster |
| radians | 1,024 elements | 1,193.3 | 212.9 | 5.60× faster |
| zeros like: dtype=float | 8 elements | 730.0 | 130.0 | 5.62× faster |
| argwhere | 1,024 elements | 3,957.1 | 704.0 | 5.62× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,700.0 | 2,600.0 | 5.65× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 900.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| zeros like: dtype=int | 8 elements | 740.0 | 130.0 | 5.69× faster |
| argmin | 1,024 elements | 1,196.0 | 210.0 | 5.70× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,400.0 | 420.0 | 5.71× faster |
| zeros like: dtype=bool | 512 elements | 800.0 | 140.0 | 5.71× faster |
| Array method: mean | 3 elements | 1,329.5 | 232.5 | 5.72× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,900.0 | 2,600.0 | 5.73× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,840.0 | 320.0 | 5.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,450.0 | 600.0 | 5.75× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| bincount | 1,024 elements | 1,547.0 | 266.0 | 5.82× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 550.0 | 5.82× faster |
| ones like | 3 elements | 745.5 | 128.0 | 5.82× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,860.0 | 490.0 | 5.84× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 15,200.0 | 2,600.0 | 5.85× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,060.0 | 180.0 | 5.89× faster |
| Output reuse: radians | 512 × 3, float64 | 1,670.0 | 280.0 | 5.96× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,270.0 | 380.0 | 5.97× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,570.0 | 430.0 | 5.98× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 600.0 | 6.00× faster |
| Output reuse: logical and | 8 × 3, float64 | 935.0 | 155.0 | 6.03× faster |
| searchsorted | 1,024 elements | 9,586.5 | 1,585.5 | 6.05× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,915.0 | 3,430.0 | 6.10× faster |
| round | 3 elements | 609.8 | 99.7 | 6.12× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,325.0 | 540.0 | 6.16× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 600.0 | 6.17× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,535.0 | 410.0 | 6.18× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Output reuse: sum | 8 × 3, float64 | 1,180.0 | 190.0 | 6.21× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,250.0 | 360.0 | 6.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 800.0 | 6.38× faster |
| ones | 3 elements | 526.1 | 82.4 | 6.38× faster |
| Arguments: unique options | 512 elements | 20,765.0 | 3,250.0 | 6.39× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,480.0 | 230.0 | 6.43× faster |
| unique: return index | 8 elements | 2,725.0 | 420.0 | 6.49× faster |
| ptp | 3 elements | 1,322.5 | 203.5 | 6.50× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,040.0 | 160.0 | 6.50× faster |
| isneginf | 3 elements | 831.0 | 127.0 | 6.54× faster |
| prod | 3 elements | 885.0 | 135.0 | 6.56× faster |
| Output reuse: logical xor | 8 × 3, float64 | 920.0 | 140.0 | 6.57× faster |
| Arguments: interp period | 8 elements | 5,800.0 | 880.0 | 6.59× faster |
| random.randint | 1,024 elements | 8,352.5 | 1,266.0 | 6.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 500.0 | 6.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 500.0 | 6.60× faster |
| cumsum | 3 elements | 866.5 | 131.0 | 6.61× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,650.0 | 400.0 | 6.62× faster |
| diagflat | 32 elements | 2,522.5 | 380.5 | 6.63× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,650.0 | 550.0 | 6.64× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,700.0 | 405.0 | 6.67× faster |
| Output reuse: prod | 8 × 3, float64 | 1,140.0 | 170.0 | 6.71× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 700.0 | 6.71× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,750.0 | 260.0 | 6.73× faster |
| mean | 1,024 elements | 1,831.5 | 272.0 | 6.73× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| outer | 3 elements | 1,205.0 | 177.5 | 6.79× faster |
| 3D vector squared length | pre-existing rows | 423.1 | 61.9 | 6.84× faster |
| squared length | 3 elements | 423.9 | 62.0 | 6.84× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 700.0 | 6.86× faster |
| Output reuse: logical or | 8 × 3, float64 | 960.0 | 140.0 | 6.86× faster |
| tile | 1,024 elements | 2,173.5 | 316.5 | 6.87× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 600.0 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 600.0 | 7.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,500.0 | 500.0 | 7.00× faster |
| random.uniform | 3 elements | 1,072.5 | 152.5 | 7.03× faster |
| 2D vector squared length | pre-existing rows | 426.9 | 60.5 | 7.06× faster |
| Output reuse: take | 8 × 3, float64 | 990.0 | 140.0 | 7.07× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 14,077.0 | 1,989.0 | 7.08× faster |
| Output reuse: all | 8 × 3, float64 | 1,210.0 | 170.0 | 7.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,150.0 | 300.0 | 7.17× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,090.0 | 150.0 | 7.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 700.0 | 7.29× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,700.0 | 1,600.0 | 7.31× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 300.0 | 7.33× faster |
| any | 3 elements | 1,174.0 | 160.0 | 7.34× faster |
| Output reuse: any | 8 × 3, float64 | 1,215.0 | 165.0 | 7.36× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 700.0 | 7.43× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,010.0 | 135.0 | 7.48× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| zeros like | 3 elements | 683.1 | 90.4 | 7.56× faster |
| interp.periodic | 3 elements | 5,603.0 | 735.5 | 7.62× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,220.0 | 160.0 | 7.62× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,645.0 | 1,650.0 | 7.66× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,000.0 | 130.0 | 7.69× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,310.0 | 300.0 | 7.70× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,505.0 | 1,620.0 | 7.72× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,550.0 | 330.0 | 7.73× faster |
| Output reuse: isneginf | 8 × 3, float64 | 850.0 | 110.0 | 7.73× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,450.0 | 1,605.0 | 7.76× faster |
| hstack | 3 elements | 967.3 | 124.6 | 7.76× faster |
| diagflat | 3 elements | 2,223.0 | 285.5 | 7.79× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,570.0 | 330.0 | 7.79× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,920.0 | 370.0 | 7.89× faster |
| linspace: dtype=float64 | 8 samples | 2,770.0 | 350.0 | 7.91× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,900.0 | 1,500.0 | 7.93× faster |
| linspace: dtype=int64 | 8 samples | 3,185.0 | 400.0 | 7.96× faster |
| clip | 3 elements | 1,172.5 | 147.0 | 7.98× faster |
| isposinf | 3 elements | 1,078.0 | 132.0 | 8.17× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 300.0 | 8.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 300.0 | 8.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 300.0 | 8.33× faster |
| cumprod | 3 elements | 791.1 | 94.7 | 8.35× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,130.0 | 250.0 | 8.52× faster |
| indices | 2 × 2 | 1,544.5 | 180.0 | 8.58× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,290.0 | 150.0 | 8.60× faster |
| Output reuse: take | 512 × 3, float64 | 3,440.0 | 400.0 | 8.60× faster |
| amin | 3 elements | 847.3 | 98.5 | 8.60× faster |
| amax | 3 elements | 852.9 | 98.7 | 8.64× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,210.0 | 140.0 | 8.64× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,740.0 | 200.0 | 8.70× faster |
| linspace: dtype=bool | 8 samples | 2,970.0 | 340.0 | 8.74× faster |
| roll | 1,024 elements | 3,835.0 | 434.0 | 8.84× faster |
| squared distance | 3 elements | 669.1 | 75.1 | 8.91× faster |
| 3D vector squared distance | pre-existing rows | 669.0 | 75.0 | 8.92× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,800.0 | 200.0 | 9.00× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,730.0 | 190.0 | 9.11× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,650.0 | 400.0 | 9.12× faster |
| Output reuse: any | 512 × 3, float64 | 4,330.0 | 470.0 | 9.21× faster |
| linspace: endpoint=False | 8 samples | 2,400.0 | 260.0 | 9.23× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 700.0 | 9.29× faster |
| linspace | 1,024 elements | 3,136.5 | 337.5 | 9.29× faster |
| 2D vector squared distance | pre-existing rows | 670.3 | 72.1 | 9.30× faster |
| sum | 3 elements | 871.4 | 93.5 | 9.32× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,600.1 | 700.0 | 9.43× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,180.0 | 230.0 | 9.48× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 400.0 | 9.50× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,190.0 | 230.0 | 9.52× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,340.0 | 350.0 | 9.54× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,050.0 | 110.0 | 9.55× faster |
| linspace: retstep=True | 8 samples | 2,595.0 | 270.0 | 9.61× faster |
| distance | 3 elements | 1,070.9 | 109.9 | 9.74× faster |
| 3D vector distance | pre-existing rows | 1,076.5 | 110.2 | 9.77× faster |
| linalg.norm | 3 elements | 768.9 | 77.2 | 9.96× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 650.0 | 10.00× faster |
| Output reuse: all | 512 × 3, float64 | 4,610.0 | 460.0 | 10.02× faster |
| 2D vector distance | pre-existing rows | 1,074.9 | 106.8 | 10.06× faster |
| 3D vector length (norm) | pre-existing rows | 777.4 | 77.2 | 10.07× faster |
| nansum | 3 elements, finite/NaN | 2,298.0 | 227.0 | 10.12× faster |
| any | 1,024 elements | 1,636.0 | 160.0 | 10.22× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,050.0 | 200.0 | 10.25× faster |
| 2D vector length (norm) | pre-existing rows | 777.8 | 75.3 | 10.33× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,770.0 | 170.0 | 10.41× faster |
| determinant | 3 × 3 | 1,399.4 | 133.4 | 10.49× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 200.0 | 10.50× faster |
| mean | 3 elements | 1,594.5 | 151.5 | 10.52× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,380.0 | 1,265.0 | 10.58× faster |
| linalg.det | 3 × 3 | 1,429.7 | 133.3 | 10.73× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,875.0 | 730.0 | 10.79× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 600.0 | 10.83× faster |
| random.randint | 3 elements | 2,361.5 | 217.0 | 10.88× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,860.0 | 170.0 | 10.94× faster |
| all | 3 elements | 1,071.1 | 97.2 | 11.02× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 600.0 | 11.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 600.0 | 11.50× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 600.0 | 11.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 600.0 | 11.67× faster |
| Output reuse: mean | 8 × 3, float64 | 2,220.0 | 190.0 | 11.68× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,565.0 | 130.0 | 12.04× faster |
| tile | 3 elements | 1,650.0 | 136.5 | 12.09× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,100.0 | 500.0 | 12.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,100.0 | 500.0 | 12.20× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,200.0 | 500.0 | 12.40× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 200.0 | 12.50× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,250.0 | 500.0 | 12.50× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,685.0 | 2,110.0 | 12.65× faster |
| unique: return counts | 8 elements | 4,815.0 | 380.0 | 12.67× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,780.0 | 2,090.0 | 12.81× faster |
| nanmax | 3 elements, finite/NaN | 1,679.0 | 131.0 | 12.82× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,500.0 | 500.0 | 13.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,500.0 | 500.0 | 13.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 500.0 | 13.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,500.0 | 500.0 | 13.00× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,085.0 | 2,070.0 | 13.08× faster |
| Output reuse: var | 8 × 3, float64 | 5,250.0 | 400.0 | 13.12× faster |
| nanmin | 3 elements, finite/NaN | 1,663.5 | 126.5 | 13.15× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,015.0 | 2,050.0 | 13.18× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,300.0 | 400.0 | 13.25× faster |
| argwhere | 3 elements | 1,333.7 | 99.7 | 13.38× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,885.0 | 140.0 | 13.46× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,400.0 | 400.0 | 13.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 200.0 | 13.50× faster |
| normalize | 3 elements | 1,193.2 | 87.3 | 13.67× faster |
| Output reuse: std | 8 × 3, float64 | 5,520.0 | 400.0 | 13.80× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,550.0 | 400.0 | 13.88× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,650.0 | 190.0 | 13.95× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,600.0 | 400.0 | 14.00× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,290.0 | 590.0 | 14.05× faster |
| 3D vector normalization | pre-existing rows | 1,230.4 | 87.1 | 14.13× faster |
| 2D vector normalization | pre-existing rows | 1,232.3 | 85.3 | 14.45× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,250.0 | 500.0 | 14.50× faster |
| roll | 3 elements | 3,489.0 | 238.0 | 14.66× faster |
| Array protocol: contains | 3 int64 elements | 882.7 | 59.9 | 14.74× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 400.0 | 14.75× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,000.0 | 400.0 | 15.00× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,600.0 | 1,940.0 | 15.26× faster |
| random.seed | seed value | 1,430.0 | 92.5 | 15.46× faster |
| linspace | 3 elements | 2,434.7 | 157.3 | 15.48× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,885.0 | 1,580.0 | 15.75× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,325.0 | 1,920.0 | 15.79× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,095.0 | 1,570.0 | 15.98× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,400.0 | 400.0 | 16.00× faster |
| Arguments: unique equal nan | 8 elements | 4,730.0 | 290.0 | 16.31× faster |
| Arguments: unique options | 8 elements | 8,185.0 | 500.0 | 16.37× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,560.0 | 1,540.0 | 16.60× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,730.0 | 1,550.0 | 16.60× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,515.0 | 150.0 | 16.77× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,285.0 | 1,950.0 | 17.07× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 350.0 | 17.14× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,605.0 | 1,920.0 | 17.50× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,450.0 | 310.0 | 17.58× faster |
| Arguments: var correction | 8 × 3, float64 | 5,290.0 | 300.0 | 17.63× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,275.0 | 280.0 | 18.84× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,685.0 | 300.0 | 18.95× faster |
| Arguments: std correction | 8 × 3, float64 | 5,600.0 | 290.0 | 19.31× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,610.0 | 280.0 | 20.04× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,065.0 | 830.0 | 21.77× faster |
| std | 3 elements | 4,953.5 | 190.0 | 26.07× faster |
| unique | 3 elements | 4,800.0 | 178.3 | 26.92× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,135.0 | 630.0 | 27.20× faster |
| isclose | 3 elements | 8,095.0 | 271.5 | 29.82× faster |
| unique | 1,024 elements | 12,637.5 | 419.8 | 30.10× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 185,995.0 | 5,270.0 | 35.29× faster |
| unique: axis=0, return counts | 512 × 2 | 135,910.0 | 3,800.0 | 35.77× faster |
| unique: axis=0, return index | 8 × 2 | 14,050.0 | 390.0 | 36.03× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,500.0 | 530.0 | 36.79× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 153,030.0 | 3,765.0 | 40.65× faster |
| unique: axis=0, return counts | 8 × 2 | 15,880.0 | 390.0 | 40.72× faster |
| unique: axis=0, return index | 512 × 2 | 144,820.0 | 3,470.0 | 41.73× faster |
| allclose | 3 elements | 9,092.0 | 173.5 | 52.40× faster |
| 3D vector cross product | pre-existing rows | 9,709.0 | 93.7 | 103.62× faster |
| cross | 3 elements | 9,725.0 | 93.7 | 103.79× faster |
| Array protocol: repr | 3 int64 elements | 11,250.5 | 81.9 | 137.37× faster |
| coplanar | 4 points | 12,734.5 | 64.0 | 198.98× faster |
| coplanar | 1,024 points | 751,177.0 | 990.0 | 758.76× faster |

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

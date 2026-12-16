# nvarray full benchmark (arm64, windows)

**2026-12-16 04:55 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1992/1997**
Median nvarray vs NumPy: **2.82× faster** · Average nvarray vs NumPy: **4.48× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 76.5 | 81.5 | 1.07× slower |
| asarray **NumPy wins** | 3 elements | 77.5 | 82.0 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 76.5 | 79.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 77.0 | 79.5 | 1.03× slower |
| Arguments: asarray copy | 512 × 3, float64 | 110.0 | 110.0 | same speed |
| Array protocol: len | 3 int64 elements | 51.1 | 51.0 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 51.2 | 51.0 | 1.00× faster |
| Array method: tobytes | 1,024 elements | 198.4 | 190.9 | 1.04× faster |
| Array protocol: reversed | 3 int64 elements | 207.0 | 196.2 | 1.06× faster |
| Array method: tobytes | 3 elements | 81.3 | 76.8 | 1.06× faster |
| Array method: tolist | 3 elements | 100.1 | 93.3 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Arguments: asarray copy | 8 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Arguments: array copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Array method: reshape | 1,024 elements | 137.2 | 120.2 | 1.14× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 56,071.0 | 48,924.5 | 1.15× faster |
| Arguments: astype copy | 8 × 3, float64 | 115.0 | 100.0 | 1.15× faster |
| Arguments: astype copy | 512 × 3, float64 | 115.0 | 100.0 | 1.15× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,706.0 | 43,994.0 | 1.15× faster |
| Array method: transpose | 1,024 elements | 171.5 | 148.5 | 1.15× faster |
| Array method: tolist | 1,024 elements | 11,747.0 | 10,080.5 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,432.6 | 1,227.8 | 1.17× faster |
| Array method: transpose | 3 elements | 169.0 | 142.0 | 1.19× faster |
| Output reuse: isfinite | 512 × 3, float64 | 420.0 | 350.0 | 1.20× faster |
| Array method: tolist.rows | 3 × 3 float64 | 155.5 | 125.0 | 1.24× faster |
| Output reuse: isnan | 512 × 3, float64 | 440.0 | 350.0 | 1.26× faster |
| Output reuse: isinf | 512 × 3, float64 | 440.0 | 350.0 | 1.26× faster |
| Array method: reshape | 3 elements | 137.9 | 109.0 | 1.27× faster |
| true divide | 1,024 elements | 490.7 | 385.3 | 1.27× faster |
| divide | 1,024 elements | 492.9 | 385.5 | 1.28× faster |
| Array method: ravel | 3 elements | 97.9 | 75.7 | 1.29× faster |
| Array method: ravel | 1,024 elements | 98.2 | 75.7 | 1.30× faster |
| float64 | scalar 1,024 | 104.5 | 78.5 | 1.33× faster |
| integer divmod | 1,024 elements, int64 | 1,909.5 | 1,434.3 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 300.0 | 1.33× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,346.5 | 1,005.2 | 1.34× faster |
| operator.divmod | 1,024 elements | 1,959.2 | 1,461.5 | 1.34× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,641.9 | 1,222.3 | 1.34× faster |
| Output reuse: sqrt | 512 × 3, float64 | 780.0 | 580.0 | 1.34× faster |
| float64 | scalar 3 | 105.0 | 78.0 | 1.35× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,611.5 | 38,141.0 | 1.35× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 111.0 | 81.5 | 1.36× faster |
| isinf | 1,024 elements | 428.0 | 310.0 | 1.38× faster |
| isnan | 1,024 elements | 432.0 | 312.0 | 1.38× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,805.0 | 4,160.0 | 1.40× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,840.0 | 4,155.0 | 1.41× faster |
| integer floor divide | 1,024 elements, int64 | 1,407.3 | 998.8 | 1.41× faster |
| iterable | 3 elements | 110.0 | 78.0 | 1.41× faster |
| iterable | 1,024 elements | 110.0 | 77.5 | 1.42× faster |
| zeros | 1,024 elements | 230.8 | 162.6 | 1.42× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,550.0 | 2,500.0 | 1.42× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,550.0 | 2,500.0 | 1.42× faster |
| Arguments: bincount weights | 512 elements | 1,070.0 | 750.0 | 1.43× faster |
| operator.floordiv | 1,024 elements | 1,415.5 | 985.8 | 1.44× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 47,182.5 | 32,710.5 | 1.44× faster |
| Output reuse: degrees | 8 × 3, float64 | 275.0 | 190.0 | 1.45× faster |
| remainder | 3 elements | 268.4 | 184.9 | 1.45× faster |
| Output reuse: trunc | 512 × 3, float64 | 450.0 | 310.0 | 1.45× faster |
| mod | 3 elements | 269.6 | 185.7 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| zeros | 3 elements | 119.3 | 81.0 | 1.47× faster |
| fmin | 1,024 elements | 540.0 | 366.5 | 1.47× faster |
| integer not equal | 1,024 elements, int64 | 463.3 | 312.9 | 1.48× faster |
| fmax | 1,024 elements | 533.5 | 359.5 | 1.48× faster |
| Output reuse: divmod | 8 × 3, float64 | 895.0 | 600.0 | 1.49× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 800.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| nvarray | 3 elements | 119.3 | 79.4 | 1.50× faster |
| maximum | 1,024 elements | 500.3 | 332.2 | 1.51× faster |
| nvarray | 1,024 elements | 232.7 | 154.4 | 1.51× faster |
| frombuffer.writable | 1,024 elements | 157.5 | 104.5 | 1.51× faster |
| fmin.different | 1,024 elements | 498.0 | 329.5 | 1.51× faster |
| minimum | 1,024 elements | 504.0 | 332.4 | 1.52× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,261.4 | 1,479.5 | 1.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,500.0 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,500.0 | 1.53× faster |
| trunc | 3 elements | 258.5 | 168.5 | 1.53× faster |
| integer less | 1,024 elements, int64 | 429.4 | 278.3 | 1.54× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,500.0 | 8,100.0 | 1.54× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,500.0 | 8,100.0 | 1.54× faster |
| square | 3 elements | 255.5 | 165.0 | 1.55× faster |
| true divide | 3 elements | 242.7 | 156.5 | 1.55× faster |
| divide | 3 elements | 243.4 | 156.9 | 1.55× faster |
| empty | 3 elements | 120.7 | 77.7 | 1.55× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,000.0 | 640.0 | 1.56× faster |
| Output reuse: trunc | 8 × 3, float64 | 250.0 | 160.0 | 1.56× faster |
| interp.periodic | 1,024 elements | 25,735.0 | 16,463.5 | 1.56× faster |
| integer equal | 1,024 elements, int64 | 435.2 | 277.9 | 1.57× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,180.0 | 1,390.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,750.0 | 2,380.0 | 1.58× faster |
| integer greater equal | 1,024 elements, int64 | 436.7 | 276.9 | 1.58× faster |
| frombuffer.writable | 3 elements | 165.0 | 104.5 | 1.58× faster |
| integer greater | 1,024 elements, int64 | 438.3 | 277.3 | 1.58× faster |
| integer operator.not equal | 1,024 elements, int64 | 477.7 | 302.2 | 1.58× faster |
| power | 1,024 elements | 6,827.2 | 4,308.5 | 1.58× faster |
| pow | 1,024 elements | 6,834.7 | 4,310.0 | 1.59× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| integer less equal | 1,024 elements, int64 | 437.1 | 274.6 | 1.59× faster |
| sqrt | 1,024 elements | 620.7 | 388.7 | 1.60× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,200.0 | 7,600.0 | 1.61× faster |
| fmin | 3 elements | 290.0 | 180.5 | 1.61× faster |
| Output reuse: square | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| round.decimals | 1,024 elements | 2,153.0 | 1,333.0 | 1.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| negative | 1,024 elements | 419.1 | 259.2 | 1.62× faster |
| Arguments: empty like shape | 8 × 3, float64 | 275.0 | 170.0 | 1.62× faster |
| absolute | 1,024 elements | 420.3 | 258.8 | 1.62× faster |
| Output reuse: square | 8 × 3, float64 | 260.0 | 160.0 | 1.62× faster |
| Output reuse: log2 | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| ndim | 1,024 elements | 151.5 | 92.5 | 1.64× faster |
| around.decimals | 1,024 elements | 2,128.0 | 1,299.0 | 1.64× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,695.0 | 9,580.0 | 1.64× faster |
| abs | 1,024 elements | 424.3 | 258.9 | 1.64× faster |
| fabs | 3 elements | 259.0 | 158.0 | 1.64× faster |
| integer minimum | 1,024 elements, int64 | 515.1 | 314.1 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,795.0 | 9,610.0 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,500.0 | 7,600.0 | 1.64× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,905.0 | 9,670.0 | 1.64× faster |
| integer add | 3 elements, int64 | 247.2 | 150.2 | 1.65× faster |
| Output reuse: signbit | 512 × 3, float64 | 395.0 | 240.0 | 1.65× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,934.5 | 2,385.7 | 1.65× faster |
| trunc | 1,024 elements | 442.0 | 268.0 | 1.65× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,800.0 | 7,750.0 | 1.65× faster |
| ndim | 3 elements | 152.5 | 92.0 | 1.66× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,800.0 | 7,700.0 | 1.66× faster |
| empty | 1,024 elements | 141.7 | 85.1 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| Arguments: empty like shape | 512 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| Output reuse: exp | 8 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| Output reuse: rint | 512 × 3, float64 | 450.0 | 270.0 | 1.67× faster |
| fmax | 3 elements | 292.0 | 174.0 | 1.68× faster |
| sqrt out | 512 elements | 470.0 | 280.0 | 1.68× faster |
| logical not | 1,024 elements | 669.7 | 398.8 | 1.68× faster |
| floor divide | 3 elements | 278.6 | 165.9 | 1.68× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,250.0 | 1.68× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,250.0 | 1.68× faster |
| empty like | 3 elements | 204.5 | 121.5 | 1.68× faster |
| Output reuse: maximum | 512 × 3, float64 | 910.0 | 540.0 | 1.69× faster |
| Output reuse: clip | 512 × 3, float64 | 2,250.0 | 1,330.0 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| integer operator.greater | 1,024 elements, int64 | 453.1 | 266.8 | 1.70× faster |
| sin out | 8 elements | 290.0 | 170.0 | 1.71× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,700.0 | 1.71× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| integer operator.equal | 1,024 elements, int64 | 452.8 | 264.1 | 1.71× faster |
| Output reuse: minimum | 512 × 3, float64 | 910.0 | 530.0 | 1.72× faster |
| integer operator.greater equal | 1,024 elements, int64 | 454.6 | 264.6 | 1.72× faster |
| integer operator.less | 1,024 elements, int64 | 454.5 | 264.5 | 1.72× faster |
| arcsinh | 3 elements | 267.0 | 155.0 | 1.72× faster |
| integer subtract | 3 elements, int64 | 247.3 | 143.5 | 1.72× faster |
| ones | 1,024 elements | 713.7 | 413.2 | 1.73× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,500.0 | 1.73× faster |
| integer multiply | 3 elements, int64 | 248.3 | 143.5 | 1.73× faster |
| Output reuse: floor | 512 × 3, float64 | 450.0 | 260.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,500.0 | 1.73× faster |
| var | 1,024 elements | 5,631.5 | 3,248.0 | 1.73× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 5,300.0 | 1.74× faster |
| Arguments: searchsorted right | 512 elements | 660.0 | 380.0 | 1.74× faster |
| Output reuse: expm1 | 8 × 3, float64 | 330.0 | 190.0 | 1.74× faster |
| left shift | 3 elements | 249.3 | 143.4 | 1.74× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,530.0 | 880.0 | 1.74× faster |
| fromiter | 3 elements | 373.0 | 214.5 | 1.74× faster |
| integer operator.less equal | 1,024 elements, int64 | 459.4 | 263.9 | 1.74× faster |
| Output reuse: radians | 8 × 3, float64 | 270.0 | 155.0 | 1.74× faster |
| Output reuse: divide | 512 × 3, float64 | 680.0 | 390.0 | 1.74× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,310.0 | 750.0 | 1.75× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,600.0 | 7,200.0 | 1.75× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| isfinite | 1,024 elements | 425.0 | 242.5 | 1.75× faster |
| integer maximum | 1,024 elements, int64 | 518.4 | 295.4 | 1.75× faster |
| Output reuse: amax | 512 × 3, float64 | 9,300.0 | 5,285.0 | 1.76× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,250.0 | 1.76× faster |
| sinh | 3 elements | 265.0 | 150.5 | 1.76× faster |
| Arguments: transpose axes | 8 × 3, float64 | 370.0 | 210.0 | 1.76× faster |
| Arguments: transpose axes | 512 × 3, float64 | 370.0 | 210.0 | 1.76× faster |
| right shift | 3 elements | 248.5 | 140.9 | 1.76× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,345.0 | 760.0 | 1.77× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,100.0 | 7,400.0 | 1.77× faster |
| integer subtract | 1,024 elements, int64 | 468.5 | 264.0 | 1.77× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,150.0 | 7,400.0 | 1.78× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,800.0 | 7,200.0 | 1.78× faster |
| arctan | 3 elements | 262.5 | 147.5 | 1.78× faster |
| copysign | 1,024 elements | 715.0 | 401.5 | 1.78× faster |
| Arguments: fromiter count | 8 Python integers | 490.0 | 275.0 | 1.78× faster |
| Output reuse: arctan | 8 × 3, float64 | 330.0 | 185.0 | 1.78× faster |
| integer pow | 3 elements, int64 | 245.9 | 137.8 | 1.78× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,400.0 | 1.79× faster |
| sqrt out | 8 elements | 250.0 | 140.0 | 1.79× faster |
| integer floor divide | 3 elements, int64 | 248.8 | 139.3 | 1.79× faster |
| Output reuse: tan | 512 × 3, float64 | 4,580.0 | 2,560.0 | 1.79× faster |
| flip | 1,024 elements | 343.5 | 192.0 | 1.79× faster |
| floor divide | 1,024 elements | 7,520.9 | 4,195.7 | 1.79× faster |
| Array protocol: unpickle | 3 int64 elements | 1,949.5 | 1,087.4 | 1.79× faster |
| integer power | 3 elements, int64 | 246.7 | 137.5 | 1.79× faster |
| Array method: flatten | 3 elements | 164.2 | 91.5 | 1.79× faster |
| arcsin | 3 elements | 261.5 | 145.5 | 1.80× faster |
| atleast 1d | 3 elements | 228.5 | 127.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| Output reuse: log1p | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| Output reuse: sinh | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| Output reuse: ceil | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| array | 3 elements | 219.7 | 122.0 | 1.80× faster |
| atleast 1d | 1,024 elements | 228.5 | 126.5 | 1.81× faster |
| expm1 | 3 elements | 260.5 | 144.0 | 1.81× faster |
| flip | 3 elements | 349.5 | 193.0 | 1.81× faster |
| rint | 3 elements | 251.0 | 138.5 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,900.0 | 1,600.0 | 1.81× faster |
| add | 1,024 elements | 487.5 | 268.9 | 1.81× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,700.0 | 7,000.0 | 1.81× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 550.0 | 1.82× faster |
| Array method: copy | 3 elements | 164.3 | 90.3 | 1.82× faster |
| Output reuse: log | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,150.0 | 7,200.0 | 1.83× faster |
| square | 1,024 elements | 450.0 | 246.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 550.0 | 300.0 | 1.83× faster |
| Output reuse: not equal | 512 × 3, float64 | 770.0 | 420.0 | 1.83× faster |
| Output reuse: greater | 512 × 3, float64 | 770.0 | 420.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 599.9 | 1.83× faster |
| Output reuse: abs | 512 × 3, float64 | 460.0 | 250.0 | 1.84× faster |
| bitwise or | 1,024 elements | 474.0 | 257.6 | 1.84× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 190.0 | 1.84× faster |
| Array method: prod | 1,024 elements | 1,696.0 | 920.0 | 1.84× faster |
| bitwise and | 3 elements | 248.1 | 134.4 | 1.85× faster |
| log10 | 3 elements | 259.5 | 140.5 | 1.85× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,795.0 | 8,540.0 | 1.85× faster |
| bitwise or | 3 elements | 249.1 | 134.5 | 1.85× faster |
| logical xor | 3 elements | 249.2 | 134.5 | 1.85× faster |
| rad2deg | 3 elements | 228.1 | 123.1 | 1.85× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 575.0 | 310.0 | 1.85× faster |
| log2 | 3 elements | 256.0 | 138.0 | 1.86× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,400.0 | 1.86× faster |
| Output reuse: equal | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| Output reuse: less | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| Output reuse: less equal | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| multiply | 1,024 elements | 489.9 | 263.7 | 1.86× faster |
| integer mod | 3 elements, int64 | 248.3 | 133.5 | 1.86× faster |
| bitwise and | 1,024 elements | 477.5 | 256.6 | 1.86× faster |
| subtract | 1,024 elements | 489.9 | 263.1 | 1.86× faster |
| bitwise xor | 3 elements | 250.8 | 134.6 | 1.86× faster |
| size | 3 elements | 186.5 | 100.0 | 1.86× faster |
| where(condition): 1d | 8 elements | 280.0 | 150.0 | 1.87× faster |
| degrees | 3 elements | 229.8 | 123.1 | 1.87× faster |
| bitwise xor | 1,024 elements | 475.1 | 254.5 | 1.87× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,700.0 | 6,800.0 | 1.87× faster |
| Output reuse: amin | 512 × 3, float64 | 9,290.0 | 4,970.0 | 1.87× faster |
| deg2rad | 3 elements | 228.0 | 121.9 | 1.87× faster |
| 3D vector component-wise division | pre-existing rows | 257.2 | 137.5 | 1.87× faster |
| size | 1,024 elements | 188.0 | 100.5 | 1.87× faster |
| integer remainder | 3 elements, int64 | 248.5 | 132.7 | 1.87× faster |
| fmin.different | 3 elements | 257.5 | 137.5 | 1.87× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 750.0 | 400.0 | 1.88× faster |
| Output reuse: negative | 512 × 3, float64 | 450.0 | 240.0 | 1.88× faster |
| signbit | 1,024 elements | 402.5 | 214.5 | 1.88× faster |
| var | 3 elements | 4,873.0 | 2,596.0 | 1.88× faster |
| integer less equal | 3 elements, int64 | 248.0 | 132.1 | 1.88× faster |
| integer not equal | 3 elements, int64 | 248.7 | 132.4 | 1.88× faster |
| integer less | 3 elements, int64 | 248.5 | 132.2 | 1.88× faster |
| integer equal | 3 elements, int64 | 248.0 | 131.8 | 1.88× faster |
| integer greater equal | 3 elements, int64 | 251.6 | 133.5 | 1.88× faster |
| nanmin | 1,024 elements, finite/NaN | 1,757.0 | 931.0 | 1.89× faster |
| radians | 3 elements | 229.8 | 121.7 | 1.89× faster |
| signbit | 3 elements | 254.0 | 134.5 | 1.89× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 900.0 | 1.89× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 340.0 | 180.0 | 1.89× faster |
| Array method: copy | 1,024 elements | 339.2 | 179.4 | 1.89× faster |
| unique: return counts | 512 elements | 7,250.0 | 3,830.0 | 1.89× faster |
| not equal | 1,024 elements | 591.0 | 312.2 | 1.89× faster |
| log | 3 elements | 257.5 | 136.0 | 1.89× faster |
| exp | 3 elements | 257.5 | 136.0 | 1.89× faster |
| log1p | 3 elements | 269.0 | 142.0 | 1.89× faster |
| Output reuse: log10 | 8 × 3, float64 | 360.0 | 190.0 | 1.89× faster |
| full | 1,024 elements | 666.0 | 351.5 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| nanmax | 1,024 elements, finite/NaN | 1,779.5 | 936.0 | 1.90× faster |
| Output reuse: greater equal | 512 × 3, float64 | 780.0 | 410.0 | 1.90× faster |
| integer greater | 3 elements, int64 | 251.6 | 132.2 | 1.90× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,345.0 | 4,380.0 | 1.91× faster |
| Output reuse: floor divide | 8 × 3, float64 | 610.0 | 320.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 325.0 | 170.0 | 1.91× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,520.0 | 795.0 | 1.91× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,200.0 | 6,900.0 | 1.91× faster |
| not equal | 3 elements | 255.4 | 133.4 | 1.91× faster |
| 2D vector component-wise division | pre-existing rows | 256.9 | 134.1 | 1.92× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 910.0 | 475.0 | 1.92× faster |
| less equal | 3 elements | 255.8 | 133.5 | 1.92× faster |
| isfinite | 3 elements | 263.5 | 137.5 | 1.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,150.0 | 600.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| where(condition): 2d | 8 × 2 | 460.0 | 240.0 | 1.92× faster |
| Output reuse: invert | 512 × 3, int64 | 460.0 | 240.0 | 1.92× faster |
| less | 3 elements | 255.5 | 133.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: power | 512 × 3, float64 | 10,135.0 | 5,260.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,400.0 | 2,800.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,400.0 | 2,800.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 1,400.0 | 1.93× faster |
| equal | 3 elements | 255.3 | 132.3 | 1.93× faster |
| logical or | 3 elements | 253.3 | 131.2 | 1.93× faster |
| greater equal | 3 elements | 258.5 | 133.0 | 1.94× faster |
| frombuffer | 3 elements | 165.5 | 85.0 | 1.95× faster |
| Arguments: bincount weights | 8 elements | 370.0 | 190.0 | 1.95× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 4,300.0 | 1.95× faster |
| greater | 3 elements | 258.9 | 132.5 | 1.95× faster |
| divmod | 1,024 elements | 7,876.0 | 4,028.8 | 1.95× faster |
| integer operator.add | 3 elements, int64 | 260.0 | 132.8 | 1.96× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,350.0 | 1,200.0 | 1.96× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,350.0 | 1,200.0 | 1.96× faster |
| integer operator.subtract | 1,024 elements, int64 | 487.4 | 248.6 | 1.96× faster |
| isnan | 3 elements | 262.0 | 133.5 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,500.0 | 2,800.0 | 1.96× faster |
| Array method: astype | 3 elements | 202.7 | 103.0 | 1.97× faster |
| frombuffer | 1,024 elements | 166.5 | 84.5 | 1.97× faster |
| logical and | 1,024 elements | 997.0 | 505.7 | 1.97× faster |
| rint | 1,024 elements | 433.5 | 219.5 | 1.97× faster |
| Array method: flatten | 1,024 elements | 357.6 | 180.9 | 1.98× faster |
| bincount | 3 elements | 271.0 | 136.5 | 1.99× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 805.0 | 405.0 | 1.99× faster |
| arctan2 | 3 elements | 268.6 | 135.1 | 1.99× faster |
| Array protocol: pickle | 3 int64 elements | 3,117.0 | 1,565.4 | 1.99× faster |
| right shift | 1,024 elements | 526.0 | 263.2 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 499.9 | 250.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,400.0 | 2,700.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 250.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 150.0 | 2.00× faster |
| Output reuse: logical not | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: copysign | 512 × 3, float64 | 960.0 | 480.0 | 2.00× faster |
| isinf | 3 elements | 264.5 | 132.0 | 2.00× faster |
| operator.floordiv | 3 elements | 260.7 | 130.0 | 2.01× faster |
| isscalar | 1,024 elements | 436.0 | 216.0 | 2.02× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,100.0 | 5,000.0 | 2.02× faster |
| integer multiply | 1,024 elements, int64 | 772.5 | 382.2 | 2.02× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,580.0 | 1,770.0 | 2.02× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 489.0 | 241.7 | 2.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 4,100.0 | 2.02× faster |
| operator.divmod | 3 elements | 582.3 | 286.9 | 2.03× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 492.5 | 242.2 | 2.03× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,850.0 | 1,400.0 | 2.04× faster |
| Output reuse: concatenate | 8 × 3, float64 | 550.0 | 270.0 | 2.04× faster |
| integer operator.subtract | 3 elements, int64 | 260.2 | 127.7 | 2.04× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,750.0 | 3,300.0 | 2.05× faster |
| integer operator.multiply | 3 elements, int64 | 258.8 | 126.5 | 2.05× faster |
| operator.xor | 1,024 elements | 494.6 | 241.6 | 2.05× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| left shift | 1,024 elements | 501.8 | 244.6 | 2.05× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,500.0 | 2.05× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,500.0 | 5,100.0 | 2.06× faster |
| isscalar | 3 elements | 439.0 | 213.0 | 2.06× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 160.0 | 2.06× faster |
| operator.left shift | 3 elements | 263.4 | 127.6 | 2.06× faster |
| squeeze | 1 × 16 × 64 | 240.5 | 116.5 | 2.06× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,500.0 | 4,600.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| round.decimals | 3 elements | 1,495.5 | 723.0 | 2.07× faster |
| operator.right shift | 3 elements | 262.5 | 126.9 | 2.07× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| Output reuse: fmax | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| Output reuse: fmin | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,600.0 | 5,100.0 | 2.08× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,175.0 | 3,930.0 | 2.08× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,100.0 | 4,850.0 | 2.08× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,250.0 | 3,000.0 | 2.08× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 4,800.0 | 2.08× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 4,800.0 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| integer divmod | 3 elements, int64 | 551.7 | 264.8 | 2.08× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,230.0 | 590.0 | 2.08× faster |
| full like | 1,024 elements | 817.5 | 391.5 | 2.09× faster |
| linspace: dtype=float64 | 512 samples | 3,260.0 | 1,560.0 | 2.09× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 815.0 | 390.0 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,500.0 | 5,500.0 | 2.09× faster |
| Arguments: astype dtype | 8 × 3, float64 | 230.0 | 110.0 | 2.09× faster |
| logical and | 3 elements | 252.8 | 120.9 | 2.09× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,500.0 | 2,630.0 | 2.09× faster |
| atleast 2d | 1,024 elements | 392.0 | 187.0 | 2.10× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 3,100.0 | 2.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,000.0 | 2.10× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,800.0 | 6,085.0 | 2.10× faster |
| less equal | 1,024 elements | 582.3 | 276.6 | 2.11× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,370.0 | 1,600.0 | 2.11× faster |
| Output reuse: sign | 512 × 3, float64 | 990.0 | 470.0 | 2.11× faster |
| shape | 3 elements | 164.5 | 78.0 | 2.11× faster |
| greater equal | 1,024 elements | 586.1 | 276.9 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| less | 1,024 elements | 586.3 | 276.7 | 2.12× faster |
| repeat | 1,024 elements | 1,734.0 | 818.0 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 850.0 | 400.0 | 2.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 850.0 | 400.0 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 850.0 | 400.0 | 2.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 850.0 | 400.0 | 2.12× faster |
| operator.right shift | 1,024 elements | 540.8 | 254.4 | 2.13× faster |
| greater | 1,024 elements | 588.8 | 276.7 | 2.13× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,600.0 | 4,500.0 | 2.13× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,520.0 | 5,860.0 | 2.14× faster |
| integer operator.multiply | 1,024 elements, int64 | 781.4 | 365.6 | 2.14× faster |
| shape | 1,024 elements | 167.0 | 78.0 | 2.14× faster |
| integer operator.power | 3 elements, int64 | 259.0 | 120.8 | 2.14× faster |
| equal | 1,024 elements | 594.2 | 276.3 | 2.15× faster |
| around.decimals | 3 elements | 1,493.0 | 693.5 | 2.15× faster |
| atleast 2d | 3 elements | 399.5 | 185.5 | 2.15× faster |
| where(condition): 1d | 512 elements | 1,120.0 | 520.0 | 2.15× faster |
| ones like | 1,024 elements | 961.5 | 446.0 | 2.16× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 345.0 | 160.0 | 2.16× faster |
| expm1 | 1,024 elements | 2,961.0 | 1,372.5 | 2.16× faster |
| hypot | 3 elements | 251.6 | 116.6 | 2.16× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 3,800.0 | 2.16× faster |
| tan | 1,024 elements | 3,708.6 | 1,717.2 | 2.16× faster |
| Output reuse: sign | 8 × 3, float64 | 270.0 | 125.0 | 2.16× faster |
| Output reuse: vecdot | 8 × 3, float64 | 605.0 | 280.0 | 2.16× faster |
| result type | 1,024 elements | 143.4 | 66.2 | 2.17× faster |
| result type | 3 elements | 143.2 | 66.1 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 650.0 | 300.0 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 300.0 | 2.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 300.0 | 2.17× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,450.0 | 3,900.0 | 2.17× faster |
| Output reuse: negative | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| Output reuse: positive | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| Output reuse: floor | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| Output reuse: isnan | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| Output reuse: isinf | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| Array method: min | 1,024 elements | 488.6 | 225.1 | 2.17× faster |
| Output reuse: exp | 512 × 3, float64 | 3,235.0 | 1,490.0 | 2.17× faster |
| exp | 1,024 elements | 2,301.5 | 1,056.0 | 2.18× faster |
| integer operator.bitwise and | 3 elements, int64 | 261.8 | 120.1 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,050.0 | 2.19× faster |
| integer operator.bitwise or | 3 elements, int64 | 261.9 | 119.4 | 2.19× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 560.0 | 255.0 | 2.20× faster |
| integer add | 1,024 elements, int64 | 467.4 | 212.8 | 2.20× faster |
| copy | 1,024 elements | 508.5 | 231.5 | 2.20× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: power | 8 × 3, float64 | 550.0 | 250.0 | 2.20× faster |
| copysign | 3 elements | 276.5 | 125.5 | 2.20× faster |
| Array method: max | 1,024 elements | 493.5 | 223.9 | 2.20× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,930.0 | 875.0 | 2.21× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 640.0 | 290.0 | 2.21× faster |
| operator.left shift | 1,024 elements | 520.3 | 235.4 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| Output reuse: cos | 8 × 3, float64 | 310.0 | 140.0 | 2.21× faster |
| integer operator.not equal | 3 elements, int64 | 264.6 | 119.3 | 2.22× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,370.0 | 1,970.0 | 2.22× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 450.0 | 2.22× faster |
| integer operator.less equal | 3 elements, int64 | 263.0 | 118.1 | 2.23× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 246.3 | 110.6 | 2.23× faster |
| integer operator.greater equal | 3 elements, int64 | 265.3 | 119.1 | 2.23× faster |
| integer negative | 1,024 elements, int64 | 409.3 | 183.6 | 2.23× faster |
| integer operator.equal | 3 elements, int64 | 264.3 | 118.4 | 2.23× faster |
| operator.xor | 3 elements | 264.3 | 118.3 | 2.23× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 850.0 | 2.24× faster |
| integer operator.remainder | 3 elements, int64 | 264.7 | 118.4 | 2.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,950.0 | 870.0 | 2.24× faster |
| integer operator.less | 3 elements, int64 | 264.8 | 117.9 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 899.9 | 400.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| Output reuse: abs | 8 × 3, float64 | 270.0 | 120.0 | 2.25× faster |
| Output reuse: ceil | 8 × 3, float64 | 270.0 | 120.0 | 2.25× faster |
| Output reuse: add | 512 × 3, float64 | 630.0 | 280.0 | 2.25× faster |
| Output reuse: subtract | 512 × 3, float64 | 630.0 | 280.0 | 2.25× faster |
| Output reuse: multiply | 512 × 3, float64 | 630.0 | 280.0 | 2.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 399.9 | 2.25× faster |
| integer operator.greater | 3 elements, int64 | 266.7 | 118.3 | 2.25× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 970.0 | 430.0 | 2.26× faster |
| arctan | 1,024 elements | 3,588.0 | 1,588.0 | 2.26× faster |
| bool | scalar 1,024 | 178.5 | 79.0 | 2.26× faster |
| Output reuse: isfinite | 8 × 3, float64 | 260.0 | 115.0 | 2.26× faster |
| integer negative | 3 elements, int64 | 227.1 | 100.4 | 2.26× faster |
| sin | 3 elements | 236.5 | 104.5 | 2.26× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 750.0 | 2.27× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 340.0 | 150.0 | 2.27× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 150.0 | 2.27× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,970.0 | 1,310.0 | 2.27× faster |
| integer abs | 1,024 elements, int64 | 420.1 | 185.1 | 2.27× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,200.0 | 2,290.0 | 2.27× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 110.0 | 2.27× faster |
| integer positive | 1,024 elements, int64 | 420.7 | 184.7 | 2.28× faster |
| concatenate | 3 elements | 418.5 | 183.5 | 2.28× faster |
| arccos | 3 elements | 237.8 | 104.2 | 2.28× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 799.9 | 350.0 | 2.29× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,050.0 | 2.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 800.0 | 350.0 | 2.29× faster |
| tan | 3 elements | 235.3 | 102.8 | 2.29× faster |
| integer absolute | 1,024 elements, int64 | 423.6 | 185.0 | 2.29× faster |
| cos | 3 elements | 233.7 | 102.0 | 2.29× faster |
| Output reuse: cos | 512 × 3, float64 | 4,170.0 | 1,820.0 | 2.29× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,500.0 | 2,400.0 | 2.29× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,020.0 | 445.0 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 1,700.0 | 2.29× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Output reuse: divide | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,010.0 | 440.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 999.9 | 2.30× faster |
| bool | scalar 3 | 182.0 | 79.0 | 2.30× faster |
| Arguments: tobytes order | 8 × 3, float64 | 265.0 | 115.0 | 2.30× faster |
| linspace: retstep=True | 512 samples | 3,020.0 | 1,310.0 | 2.31× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,700.0 | 2,900.0 | 2.31× faster |
| logical not | 3 elements | 231.9 | 100.3 | 2.31× faster |
| cos | 1,024 elements | 2,837.8 | 1,227.2 | 2.31× faster |
| count nonzero | 3 elements | 217.5 | 94.0 | 2.31× faster |
| integer positive | 3 elements, int64 | 230.1 | 99.3 | 2.32× faster |
| Arguments: interp period | 512 elements | 10,805.0 | 4,660.0 | 2.32× faster |
| ceil | 1,024 elements | 417.2 | 179.9 | 2.32× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 4,950.0 | 2.32× faster |
| Output reuse: fmax | 8 × 3, float64 | 395.0 | 170.0 | 2.32× faster |
| integer maximum | 3 elements, int64 | 247.7 | 106.5 | 2.33× faster |
| integer minimum | 3 elements, int64 | 248.0 | 106.6 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,200.0 | 2.33× faster |
| in-place bitwise xor | 1,024 elements | 700.0 | 300.0 | 2.33× faster |
| Output reuse: fabs | 8 × 3, float64 | 280.0 | 120.0 | 2.33× faster |
| floor | 1,024 elements | 420.9 | 179.9 | 2.34× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,030.0 | 440.0 | 2.34× faster |
| positive | 3 elements | 232.2 | 99.1 | 2.34× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| integer absolute | 3 elements, int64 | 230.8 | 98.0 | 2.36× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,400.0 | 2.36× faster |
| bitwise not | 1,024 elements | 425.7 | 180.6 | 2.36× faster |
| Output reuse: sin | 8 × 3, float64 | 330.0 | 140.0 | 2.36× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,200.0 | 4,750.0 | 2.36× faster |
| integer abs | 3 elements, int64 | 231.5 | 98.1 | 2.36× faster |
| Output reuse: invert | 8 × 3, int64 | 260.0 | 110.0 | 2.36× faster |
| invert | 1,024 elements | 427.1 | 180.6 | 2.36× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 5,200.0 | 2.37× faster |
| bitwise not | 3 elements | 236.3 | 99.8 | 2.37× faster |
| concatenate | 1,024 elements | 882.5 | 372.0 | 2.37× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 5,100.0 | 2.37× faster |
| transpose | 16 × 64 | 288.5 | 121.5 | 2.37× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 950.0 | 400.0 | 2.38× faster |
| integer operator.add | 1,024 elements, int64 | 485.0 | 203.9 | 2.38× faster |
| bitwise invert | 3 elements | 237.0 | 99.6 | 2.38× faster |
| transpose | 1 × 3 | 288.0 | 121.0 | 2.38× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,530.0 | 5,250.0 | 2.39× faster |
| indices | 32 × 32 | 2,336.5 | 978.5 | 2.39× faster |
| invert | 3 elements | 236.0 | 98.8 | 2.39× faster |
| prod | 1,024 elements | 2,147.5 | 899.0 | 2.39× faster |
| bitwise invert | 1,024 elements | 431.2 | 180.5 | 2.39× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,300.0 | 6,400.0 | 2.39× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,300.0 | 6,400.0 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 2,300.0 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 2,300.0 | 2.39× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,350.0 | 6,400.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 250.0 | 2.40× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,900.0 | 6,200.0 | 2.40× faster |
| Array method: all | 1,024 elements | 1,132.4 | 470.8 | 2.41× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,400.0 | 6,400.0 | 2.41× faster |
| sign | 3 elements | 235.5 | 97.7 | 2.41× faster |
| minimum | 3 elements | 253.8 | 105.2 | 2.41× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,000.0 | 6,200.0 | 2.42× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 14,900.0 | 6,150.0 | 2.42× faster |
| maximum | 3 elements | 255.2 | 105.1 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 2,300.0 | 2.43× faster |
| integer operator.absolute | 1,024 elements, int64 | 434.3 | 178.3 | 2.44× faster |
| copy | 3 elements | 332.5 | 136.5 | 2.44× faster |
| Output reuse: add | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: subtract | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: multiply | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: copysign | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| integer operator.positive | 1,024 elements, int64 | 435.0 | 178.3 | 2.44× faster |
| linspace: dtype=bool | 512 samples | 3,710.0 | 1,520.0 | 2.44× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 14,900.0 | 6,100.0 | 2.44× faster |
| arcsin | 1,024 elements | 4,218.5 | 1,726.5 | 2.44× faster |
| Output reuse: right shift | 512 × 3, int64 | 660.0 | 270.0 | 2.44× faster |
| Arguments: index range | 512 × 3, float64 | 17,140.0 | 6,995.0 | 2.45× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| arccos | 1,024 elements | 4,331.5 | 1,763.4 | 2.46× faster |
| Output reuse: sum | 512 × 3, float64 | 4,080.0 | 1,660.0 | 2.46× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,170.0 | 2,510.0 | 2.46× faster |
| isclose | 1,024 elements | 10,590.0 | 4,307.0 | 2.46× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 3,700.0 | 2.46× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 650.0 | 2.46× faster |
| integer operator.negative | 1,024 elements, int64 | 432.3 | 175.1 | 2.47× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,050.0 | 2.48× faster |
| reshape | 1,024 elements | 452.0 | 182.5 | 2.48× faster |
| Output reuse: left shift | 512 × 3, int64 | 670.0 | 270.0 | 2.48× faster |
| Output reuse: fmin | 8 × 3, float64 | 410.0 | 165.0 | 2.48× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,020.0 | 410.0 | 2.49× faster |
| arange | 1,024 elements | 451.0 | 181.2 | 2.49× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 999.9 | 400.0 | 2.50× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 400.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,250.0 | 1,300.0 | 2.50× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 799.9 | 2.50× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,310.0 | 920.0 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,800.0 | 3,900.0 | 2.51× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,300.0 | 3,700.0 | 2.51× faster |
| pow | 3 elements | 269.1 | 106.8 | 2.52× faster |
| power | 3 elements | 269.5 | 106.9 | 2.52× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,700.0 | 2,650.0 | 2.53× faster |
| sqrt | 3 elements | 225.7 | 89.2 | 2.53× faster |
| normalize | 1,024 elements | 1,903.9 | 751.1 | 2.53× faster |
| remainder | 1,024 elements | 7,492.2 | 2,953.2 | 2.54× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,300.0 | 2.54× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 660.0 | 260.0 | 2.54× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 660.0 | 260.0 | 2.54× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 660.0 | 260.0 | 2.54× faster |
| unravel index | 3 elements | 507.0 | 199.5 | 2.54× faster |
| Output reuse: remainder | 8 × 3, float64 | 610.0 | 240.0 | 2.54× faster |
| abs | 3 elements | 234.8 | 92.0 | 2.55× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 899.9 | 2.56× faster |
| where | 1,024 elements | 1,108.3 | 433.3 | 2.56× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 293.0 | 114.5 | 2.56× faster |
| negative | 3 elements | 234.0 | 91.4 | 2.56× faster |
| 3D vector absolute value | pre-existing rows | 235.3 | 91.9 | 2.56× faster |
| absolute | 3 elements | 235.3 | 91.9 | 2.56× faster |
| mod | 1,024 elements | 7,503.4 | 2,924.1 | 2.57× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 350.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 350.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 350.0 | 2.57× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,100.0 | 4,300.0 | 2.58× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,200.0 | 3,950.0 | 2.58× faster |
| take | 1,024 elements | 2,458.5 | 952.0 | 2.58× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| logical or | 1,024 elements | 1,004.6 | 388.8 | 2.58× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,500.0 | 4,450.0 | 2.58× faster |
| add | 3 elements | 249.0 | 96.3 | 2.59× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 5,800.0 | 2.59× faster |
| column stack | 1,024 elements | 2,225.5 | 859.0 | 2.59× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,565.0 | 990.0 | 2.59× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 5,700.0 | 2.60× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,750.0 | 4,520.0 | 2.60× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 250.0 | 2.60× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 250.0 | 2.60× faster |
| integer operator.invert | 1,024 elements, int64 | 438.7 | 168.6 | 2.60× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,900.0 | 3,800.0 | 2.61× faster |
| integer power | 1,024 elements, int64 | 1,301.2 | 498.9 | 2.61× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,200.0 | 3,900.0 | 2.62× faster |
| linspace: dtype=int64 | 512 samples | 4,080.0 | 1,560.0 | 2.62× faster |
| integer pow | 1,024 elements, int64 | 1,296.9 | 495.7 | 2.62× faster |
| logical xor | 1,024 elements | 914.3 | 348.8 | 2.62× faster |
| Arguments: reshape copy | 512 × 3, float64 | 970.0 | 370.0 | 2.62× faster |
| intp | scalar 1,024 | 198.5 | 75.5 | 2.63× faster |
| Output reuse: sin | 512 × 3, float64 | 4,530.0 | 1,720.0 | 2.63× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,600.0 | 4,400.0 | 2.64× faster |
| fliplr | 1,024 elements | 261.5 | 99.0 | 2.64× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,100.0 | 4,200.0 | 2.64× faster |
| fliplr | 3 elements | 263.0 | 99.5 | 2.64× faster |
| int64 | scalar 3 | 198.5 | 75.0 | 2.65× faster |
| int64 | scalar 1,024 | 198.5 | 75.0 | 2.65× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,250.0 | 1,225.0 | 2.65× faster |
| squeeze | 1 × 3 | 247.0 | 93.0 | 2.66× faster |
| nonzero | 3 elements | 389.5 | 146.5 | 2.66× faster |
| integer operator.positive | 3 elements, int64 | 241.7 | 90.9 | 2.66× faster |
| 2D vector absolute value | pre-existing rows | 241.6 | 90.8 | 2.66× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 799.9 | 300.0 | 2.67× faster |
| variable-count repeat | 8 elements, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 2,400.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,200.0 | 2.67× faster |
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
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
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
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,425.0 | 2,780.0 | 2.67× faster |
| integer operator.negative | 3 elements, int64 | 242.7 | 90.7 | 2.68× faster |
| sinh | 1,024 elements | 4,919.5 | 1,832.0 | 2.69× faster |
| intp | scalar 3 | 201.5 | 75.0 | 2.69× faster |
| Array method: max | 3 elements | 373.2 | 138.9 | 2.69× faster |
| reshape | 3 elements | 465.5 | 173.0 | 2.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D vector unary plus | pre-existing rows | 243.7 | 90.5 | 2.69× faster |
| 2D vector addition | indexed row, tuple as right operand | 511.3 | 189.8 | 2.69× faster |
| 3D vector unary plus | pre-existing rows | 244.1 | 90.6 | 2.69× faster |
| Array method: prod | 3 elements | 446.5 | 165.5 | 2.70× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,160.0 | 2,650.0 | 2.70× faster |
| integer true divide | 1,024 elements, int64 | 1,694.4 | 627.0 | 2.70× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,400.0 | 2.71× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,250.0 | 1,200.0 | 2.71× faster |
| floor | 3 elements | 232.6 | 85.8 | 2.71× faster |
| Array method: min | 3 elements | 376.6 | 138.9 | 2.71× faster |
| integer divide | 1,024 elements, int64 | 1,700.6 | 626.6 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| ceil | 3 elements | 233.7 | 86.1 | 2.71× faster |
| integer remainder | 1,024 elements, int64 | 1,397.0 | 513.7 | 2.72× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,150.0 | 4,100.0 | 2.72× faster |
| integer operator.power | 1,024 elements, int64 | 1,317.4 | 484.2 | 2.72× faster |
| subtract | 3 elements | 248.8 | 91.4 | 2.72× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,450.0 | 900.0 | 2.72× faster |
| Arguments: tobytes order | 512 × 3, float64 | 980.0 | 360.0 | 2.72× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,350.0 | 2.72× faster |
| integer mod | 1,024 elements, int64 | 1,401.5 | 513.1 | 2.73× faster |
| multiply | 3 elements | 249.4 | 91.3 | 2.73× faster |
| array equiv | 3 elements | 1,068.0 | 390.5 | 2.73× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 514.0 | 187.7 | 2.74× faster |
| integer operator.absolute | 3 elements, int64 | 244.0 | 89.1 | 2.74× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 509.5 | 186.0 | 2.74× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 4,050.0 | 2.74× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,900.0 | 2,150.0 | 2.74× faster |
| frombuffer.offset | 3 elements | 329.5 | 120.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,650.0 | 600.0 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,650.0 | 600.0 | 2.75× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,400.0 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 800.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 800.0 | 2.75× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 550.0 | 200.0 | 2.75× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 509.4 | 184.8 | 2.76× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 3,300.0 | 2.76× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 5,100.0 | 2.76× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,350.0 | 850.0 | 2.76× faster |
| arange | 3 elements | 262.7 | 95.0 | 2.77× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,950.0 | 2,150.0 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,500.0 | 5,600.0 | 2.77× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 527.7 | 190.6 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,800.0 | 5,700.0 | 2.77× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,050.0 | 1,100.0 | 2.77× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 2,200.0 | 2.77× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,150.0 | 3,300.0 | 2.77× faster |
| Output reuse: clip | 8 × 3, float64 | 1,220.0 | 440.0 | 2.77× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| sum method: out | 8 × 4 × 3, float64 | 990.0 | 355.0 | 2.79× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,650.0 | 950.0 | 2.79× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,350.0 | 1,200.0 | 2.79× faster |
| linspace: endpoint=False | 512 samples | 2,820.0 | 1,010.0 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,650.0 | 5,600.0 | 2.79× faster |
| allclose | 1,024 elements | 11,745.5 | 4,199.5 | 2.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 250.0 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 250.0 | 2.80× faster |
| in-place bitwise and | 1,024 elements | 700.0 | 250.0 | 2.80× faster |
| Array method: sum | 1,024 elements | 574.0 | 204.6 | 2.81× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,050.0 | 1,800.0 | 2.81× faster |
| integer operator.invert | 3 elements, int64 | 250.6 | 89.3 | 2.81× faster |
| 3D vector addition | indexed row, tuple as right operand | 538.6 | 191.8 | 2.81× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,360.0 | 4,040.0 | 2.81× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,250.0 | 800.0 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,200.0 | 5,400.0 | 2.81× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,800.0 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,500.0 | 5,500.0 | 2.82× faster |
| unravel index | 1,024 elements | 1,943.5 | 689.5 | 2.82× faster |
| where(condition): 2d | 512 × 2 | 4,260.0 | 1,510.0 | 2.82× faster |
| diagonal | 32 × 32 | 458.5 | 162.5 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 850.0 | 2.82× faster |
| 2D vector addition | indexed row, tuple as left operand | 514.8 | 182.3 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,250.0 | 5,400.0 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,250.0 | 5,400.0 | 2.82× faster |
| Output reuse: var | 512 × 3, float64 | 13,110.0 | 4,640.0 | 2.83× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,702.5 | 602.2 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 850.0 | 300.0 | 2.83× faster |
| sign | 1,024 elements | 949.1 | 334.9 | 2.83× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 499.2 | 176.0 | 2.84× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,065.0 | 1,080.0 | 2.84× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,416.5 | 499.0 | 2.84× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,800.0 | 3,100.0 | 2.84× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 5,000.0 | 2.84× faster |
| diagonal | 1 × 3 | 462.5 | 162.5 | 2.85× faster |
| array equiv | 1,024 elements | 1,512.5 | 531.0 | 2.85× faster |
| empty like | 1,024 elements | 340.5 | 119.5 | 2.85× faster |
| log | 1,024 elements | 3,157.0 | 1,106.5 | 2.85× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 2,450.0 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 350.0 | 2.86× faster |
| Output reuse: equal | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| matmul | 1,024 elements | 907.6 | 317.5 | 2.86× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,260.0 | 4,635.0 | 2.86× faster |
| frombuffer.offset | 1,024 elements | 342.5 | 119.5 | 2.87× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 430.0 | 150.0 | 2.87× faster |
| 3D vector addition | indexed row, tuple as left operand | 534.4 | 186.3 | 2.87× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,100.0 | 2.87× faster |
| array equal | 3 elements | 890.0 | 310.0 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| Arguments: reshape copy | 8 × 3, float64 | 690.0 | 240.0 | 2.88× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 920.0 | 320.0 | 2.88× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,650.0 | 3,700.0 | 2.88× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,390.0 | 830.0 | 2.88× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 510.6 | 177.2 | 2.88× faster |
| log2 | 1,024 elements | 3,133.0 | 1,087.0 | 2.88× faster |
| array equal | 1,024 elements | 1,299.5 | 449.5 | 2.89× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 536.6 | 185.5 | 2.89× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 535.4 | 184.9 | 2.90× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,800.0 | 2,000.0 | 2.90× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,346.0 | 3,911.5 | 2.90× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,750.0 | 600.0 | 2.92× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,200.0 | 5,200.0 | 2.92× faster |
| 2D vector addition | existing row, tuple as right operand | 417.8 | 142.9 | 2.92× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| Output reuse: maximum | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| Output reuse: minimum | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| Output reuse: greater | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| outer | 1,024 elements | 7,212.5 | 2,461.5 | 2.93× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 552.4 | 188.5 | 2.93× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,200.0 | 2,450.0 | 2.94× faster |
| linalg.norm | 1,024 elements | 1,203.6 | 409.5 | 2.94× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 765.0 | 2.94× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 1,700.0 | 2.94× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,500.0 | 1,530.0 | 2.94× faster |
| diag | 32 elements | 964.5 | 327.5 | 2.95× faster |
| log1p | 1,024 elements | 4,854.0 | 1,647.5 | 2.95× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 560.0 | 190.0 | 2.95× faster |
| divmod | 3 elements | 576.6 | 195.1 | 2.96× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 530.1 | 179.3 | 2.96× faster |
| Output reuse: log | 512 × 3, float64 | 4,530.0 | 1,530.0 | 2.96× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 529.7 | 178.5 | 2.97× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,330.0 | 4,490.0 | 2.97× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,265.0 | 4,460.0 | 2.97× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,800.0 | 1,950.0 | 2.97× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,550.0 | 2,200.0 | 2.98× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,080.0 | 2,375.0 | 2.98× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,025.0 | 1,350.0 | 2.98× faster |
| Arguments: var correction | 512 × 3, float64 | 13,335.0 | 4,470.0 | 2.98× faster |
| variable-count repeat | 8 elements, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 200.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 700.0 | 3.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| in-place power | 3 elements | 300.0 | 100.0 | 3.00× faster |
| Arguments: index range | 8 × 3, float64 | 1,260.0 | 420.0 | 3.00× faster |
| Output reuse: greater equal | 8 × 3, float64 | 420.0 | 140.0 | 3.00× faster |
| Array method: astype | 1,024 elements | 637.1 | 211.7 | 3.01× faster |
| 3D vector addition | existing row, tuple as right operand | 435.8 | 144.6 | 3.01× faster |
| arctan2 | 1,024 elements | 8,661.2 | 2,866.3 | 3.02× faster |
| 3D vector addition | pre-existing rows | 261.3 | 86.0 | 3.04× faster |
| 2D vector addition | existing row, tuple as left operand | 410.8 | 135.2 | 3.04× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 412.2 | 135.6 | 3.04× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 2,300.0 | 3.04× faster |
| 2D vector subtraction | existing row, tuple as right operand | 425.5 | 139.8 | 3.04× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 422.4 | 138.7 | 3.05× faster |
| Output reuse: std | 512 × 3, float64 | 13,660.0 | 4,480.0 | 3.05× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 569.4 | 186.5 | 3.05× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 900.0 | 3.06× faster |
| clip | 1,024 elements | 1,948.9 | 637.7 | 3.06× faster |
| isneginf | 1,024 elements | 1,279.0 | 418.0 | 3.06× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,450.0 | 800.0 | 3.06× faster |
| 3D vector negation | pre-existing rows | 253.9 | 82.7 | 3.07× faster |
| 2D vector addition | pre-existing rows | 260.6 | 84.7 | 3.08× faster |
| Output reuse: not equal | 8 × 3, float64 | 400.0 | 130.0 | 3.08× faster |
| 2D vector negation | pre-existing rows | 251.7 | 81.8 | 3.08× faster |
| 2D vector subtraction | existing row, tuple as left operand | 419.1 | 136.0 | 3.08× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 730.0 | 3.08× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,200.0 | 3.08× faster |
| squared distance | 1,024 elements | 1,355.9 | 438.7 | 3.09× faster |
| Output reuse: logical not | 512 × 3, float64 | 835.0 | 270.0 | 3.09× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 410.7 | 132.8 | 3.09× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,320.0 | 750.0 | 3.09× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,100.0 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,000.0 | 3.10× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,815.0 | 585.0 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,900.0 | 1,900.0 | 3.11× faster |
| Output reuse: round | 512 × 3, float64 | 870.0 | 280.0 | 3.11× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,835.0 | 590.0 | 3.11× faster |
| Output reuse: less | 8 × 3, float64 | 405.0 | 130.0 | 3.12× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 780.0 | 250.0 | 3.12× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 800.0 | 3.12× faster |
| sort | 3 elements, non-monotonic | 596.0 | 190.0 | 3.14× faster |
| 3D vector subtraction | existing row, tuple as right operand | 446.5 | 142.3 | 3.14× faster |
| Array method: any | 3 elements | 768.0 | 244.5 | 3.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 700.0 | 3.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 700.0 | 3.14× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,510.0 | 480.0 | 3.15× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,070.0 | 340.0 | 3.15× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,675.0 | 1,485.0 | 3.15× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,670.0 | 530.0 | 3.15× faster |
| 3D vector component-wise multiplication | pre-existing rows | 260.9 | 82.6 | 3.16× faster |
| vstack | 1,024 elements | 1,894.0 | 599.5 | 3.16× faster |
| random.rand | 1,024 elements | 3,849.5 | 1,217.5 | 3.16× faster |
| 3D vector subtraction | pre-existing rows | 260.3 | 82.3 | 3.16× faster |
| diag | 3 elements | 737.0 | 233.0 | 3.16× faster |
| random.rand | 3 elements | 392.5 | 124.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 446.2 | 140.8 | 3.17× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,220.0 | 700.0 | 3.17× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 850.0 | 3.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 2,200.0 | 3.18× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,050.0 | 1,900.0 | 3.18× faster |
| trace | 32 × 32 | 725.5 | 227.5 | 3.19× faster |
| eye | 32 × 32 | 1,027.0 | 322.0 | 3.19× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 440.5 | 138.0 | 3.19× faster |
| Output reuse: less equal | 8 × 3, float64 | 415.0 | 130.0 | 3.19× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 250.0 | 3.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 250.0 | 3.20× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 800.0 | 250.0 | 3.20× faster |
| Arguments: searchsorted right | 8 elements | 640.0 | 200.0 | 3.20× faster |
| Output reuse: positive | 512 × 3, float64 | 800.0 | 250.0 | 3.20× faster |
| 3D vector subtraction | existing row, tuple as left operand | 444.3 | 138.5 | 3.21× faster |
| matmul | 3 elements | 472.1 | 147.1 | 3.21× faster |
| Arguments: fromiter count | 512 Python integers | 7,030.0 | 2,190.0 | 3.21× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,905.0 | 4,330.0 | 3.21× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,855.0 | 4,310.0 | 3.21× faster |
| 2D vector subtraction | pre-existing rows | 260.2 | 80.9 | 3.22× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,255.0 | 390.0 | 3.22× faster |
| Arguments: take clip | 8 × 3, float64 | 710.0 | 220.0 | 3.23× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,050.0 | 3.24× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 418.9 | 129.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 650.0 | 200.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 650.0 | 200.0 | 3.25× faster |
| 2D vector component-wise multiplication | pre-existing rows | 260.8 | 80.1 | 3.26× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,400.0 | 1,350.0 | 3.26× faster |
| Arguments: std correction | 512 × 3, float64 | 14,070.0 | 4,310.0 | 3.26× faster |
| determinant | 32 × 32 | 6,330.1 | 1,937.3 | 3.27× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 438.6 | 134.0 | 3.27× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 6,200.0 | 3.27× faster |
| inner | 1,024 elements | 948.5 | 289.5 | 3.28× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,900.0 | 1,800.0 | 3.28× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 6,100.0 | 3.28× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,330.0 | 710.0 | 3.28× faster |
| linalg.det | 32 × 32 | 6,369.6 | 1,938.7 | 3.29× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| Output reuse: hypot | 8 × 3, float64 | 460.0 | 140.0 | 3.29× faster |
| Output reuse: left shift | 8 × 3, int64 | 460.0 | 140.0 | 3.29× faster |
| integer true divide | 3 elements, int64 | 525.9 | 159.4 | 3.30× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,000.0 | 3.30× faster |
| count nonzero | 1,024 elements | 576.0 | 174.5 | 3.30× faster |
| Arguments: index tuple | 512 × 3, float64 | 925.0 | 280.0 | 3.30× faster |
| 3D vector addition | existing row, tuple as left operand | 451.9 | 136.7 | 3.31× faster |
| integer divide | 3 elements, int64 | 527.0 | 159.3 | 3.31× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,555.0 | 470.0 | 3.31× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,950.0 | 2,100.0 | 3.31× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,950.0 | 2,100.0 | 3.31× faster |
| fromiter | 1,024 elements | 13,613.5 | 4,099.5 | 3.32× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 450.0 | 3.33× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,000.0 | 3,900.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,070.0 | 2,120.0 | 3.33× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 441.8 | 132.1 | 3.34× faster |
| column stack | 3 elements | 1,248.0 | 372.5 | 3.35× faster |
| Arguments: index tuple | 8 × 3, float64 | 940.0 | 280.0 | 3.36× faster |
| Arguments: take wrap | 8 × 3, float64 | 740.0 | 220.0 | 3.36× faster |
| cumprod | 1,024 elements | 4,265.8 | 1,267.0 | 3.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,050.0 | 1,200.0 | 3.38× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| eye | 2 × 2 | 736.5 | 218.0 | 3.38× faster |
| diff | 1,024 elements | 1,559.0 | 461.0 | 3.38× faster |
| Arguments: unique equal nan | 512 elements | 7,645.0 | 2,260.0 | 3.38× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 440.0 | 130.0 | 3.38× faster |
| operator.matmul | 1,024 elements | 950.5 | 280.5 | 3.39× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,050.0 | 900.0 | 3.39× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,900.0 | 3,800.0 | 3.39× faster |
| vstack | 3 elements | 1,344.5 | 396.0 | 3.40× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,870.0 | 550.0 | 3.40× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 1,000.0 | 3.40× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| dot | 1,024 elements | 816.8 | 240.0 | 3.40× faster |
| trace | 1 × 3 | 704.0 | 206.5 | 3.41× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,270.0 | 370.0 | 3.43× faster |
| random.uniform | 1,024 elements | 4,650.5 | 1,354.0 | 3.43× faster |
| positive | 1,024 elements | 633.5 | 184.3 | 3.44× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,690.0 | 490.0 | 3.45× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 450.0 | 130.0 | 3.46× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 450.0 | 130.0 | 3.46× faster |
| Output reuse: right shift | 8 × 3, int64 | 450.0 | 130.0 | 3.46× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,600.0 | 750.0 | 3.47× faster |
| Output reuse: mean | 512 × 3, float64 | 5,270.0 | 1,520.0 | 3.47× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,235.0 | 1,220.0 | 3.47× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,150.0 | 900.0 | 3.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,150.0 | 900.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place left shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place right shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,620.0 | 1,320.0 | 3.50× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,960.0 | 1,130.0 | 3.50× faster |
| diff | 3 elements | 1,267.5 | 361.0 | 3.51× faster |
| rollaxis | 16 × 64 | 518.5 | 147.5 | 3.52× faster |
| rollaxis | 1 × 3 | 515.5 | 146.0 | 3.53× faster |
| sin | 1,024 elements | 4,100.9 | 1,160.3 | 3.53× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 2,600.0 | 3.54× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| meshgrid | two 32-element vectors | 7,048.5 | 1,986.5 | 3.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| Array protocol: iter | 3 int64 elements | 385.2 | 108.2 | 3.56× faster |
| vecdot | 3 elements | 443.5 | 124.5 | 3.56× faster |
| Arguments: astype dtype | 512 × 3, float64 | 895.0 | 250.0 | 3.58× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 750.0 | 3.60× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,000.0 | 3.60× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,450.0 | 2,900.0 | 3.60× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 258.0 | 71.5 | 3.61× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,500.0 | 2,900.0 | 3.62× faster |
| all | 1,024 elements | 1,559.6 | 430.4 | 3.62× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,800.0 | 1,600.0 | 3.62× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,800.0 | 1,600.0 | 3.62× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 1,100.0 | 3.64× faster |
| ravel multi index | 3 elements | 613.5 | 168.5 | 3.64× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 850.0 | 3.65× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 850.0 | 3.65× faster |
| Output reuse: prod | 512 × 3, float64 | 3,870.0 | 1,060.0 | 3.65× faster |
| arcsinh | 1,024 elements | 6,716.0 | 1,835.0 | 3.66× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 2,500.0 | 3.68× faster |
| stack | 1,024 elements | 1,891.7 | 513.1 | 3.69× faster |
| squared length | 1,024 elements | 851.9 | 230.6 | 3.69× faster |
| Array protocol: iter | 1,024 int64 elements | 19,377.0 | 5,243.2 | 3.70× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,740.0 | 470.0 | 3.70× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,820.0 | 2,650.0 | 3.71× faster |
| cross | 1,024 × 3 | 16,540.0 | 4,462.2 | 3.71× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,802.0 | 5,322.2 | 3.72× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 444.5 | 119.4 | 3.72× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 2,600.0 | 3.73× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,755.0 | 470.0 | 3.73× faster |
| integer operator.matmul | 3 elements, int64 | 468.3 | 124.9 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 750.0 | 200.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 750.0 | 200.0 | 3.75× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 750.0 | 200.0 | 3.75× faster |
| broadcast arrays | 1,024 elements | 834.0 | 222.0 | 3.76× faster |
| flatnonzero | 3 elements | 758.0 | 201.5 | 3.76× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 1,300.0 | 3.77× faster |
| broadcast arrays | 3 elements | 832.0 | 220.5 | 3.77× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,100.0 | 290.0 | 3.79× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,290.0 | 340.0 | 3.79× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,105.0 | 290.0 | 3.81× faster |
| argmax | 1,024 elements | 1,198.5 | 314.0 | 3.82× faster |
| moveaxis | 1 × 3 | 1,701.0 | 445.0 | 3.82× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,670.0 | 1,220.0 | 3.83× faster |
| take | 3 elements | 628.5 | 164.0 | 3.83× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| Arguments: take clip | 512 × 3, float64 | 3,720.0 | 970.0 | 3.84× faster |
| Output reuse: argmin | 8 × 3, float64 | 655.0 | 170.0 | 3.85× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,310.0 | 340.0 | 3.85× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,550.0 | 1,440.0 | 3.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,890.0 | 490.0 | 3.86× faster |
| identity | 32 × 32 | 1,344.0 | 348.0 | 3.86× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 580.0 | 150.0 | 3.87× faster |
| moveaxis | 16 × 64 | 1,738.5 | 449.5 | 3.87× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,465.0 | 1,670.0 | 3.87× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| isposinf | 1,024 elements | 1,618.5 | 417.5 | 3.88× faster |
| broadcast shapes | 1,024 elements | 801.0 | 206.5 | 3.88× faster |
| Output reuse: stack | 8 × 3, float64 | 1,610.0 | 415.0 | 3.88× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 855.0 | 220.0 | 3.89× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 900.0 | 3.89× faster |
| distance | 1,024 elements | 1,845.3 | 474.5 | 3.89× faster |
| degrees | 1,024 elements | 1,202.2 | 308.1 | 3.90× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 820.0 | 210.0 | 3.90× faster |
| rad2deg | 1,024 elements | 1,203.5 | 308.0 | 3.91× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 1,100.0 | 3.91× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,630.0 | 415.0 | 3.93× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,650.0 | 420.0 | 3.93× faster |
| Output reuse: argmax | 8 × 3, float64 | 670.0 | 170.0 | 3.94× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,550.0 | 900.0 | 3.94× faster |
| Array protocol: repr | 1,024 int64 elements | 15,936.0 | 4,025.8 | 3.96× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 2,500.0 | 3.96× faster |
| ix  | 1,024 elements | 1,459.8 | 367.3 | 3.97× faster |
| broadcast shapes | 3 elements | 827.0 | 207.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 350.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 900.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 200.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 200.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 200.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 350.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 900.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 800.0 | 200.0 | 4.00× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 880.0 | 220.0 | 4.00× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,340.0 | 1,330.0 | 4.02× faster |
| interp.unordered | 3 elements | 636.5 | 158.5 | 4.02× faster |
| integer operator.true divide | 3 elements, int64 | 539.1 | 134.2 | 4.02× faster |
| full like | 3 elements | 624.0 | 154.5 | 4.04× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 770.0 | 190.0 | 4.05× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,435.0 | 1,330.0 | 4.09× faster |
| ix  | 3 elements | 1,464.1 | 357.1 | 4.10× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,560.0 | 380.0 | 4.11× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| unique: return index | 512 elements | 13,585.0 | 3,290.0 | 4.13× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 750.0 | 4.13× faster |
| sin out | 512 elements | 2,730.0 | 660.0 | 4.14× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,450.0 | 350.0 | 4.14× faster |
| around | 1,024 elements | 887.0 | 214.0 | 4.14× faster |
| Arguments: full like shape | 8 × 3, float64 | 830.0 | 200.0 | 4.15× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,700.0 | 3,300.0 | 4.15× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 650.0 | 4.15× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 600.0 | 4.17× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| Arguments: ones like shape | 8 × 3, float64 | 835.0 | 200.0 | 4.17× faster |
| where | 3 elements | 487.4 | 116.5 | 4.18× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,810.0 | 430.0 | 4.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 900.0 | 4.22× faster |
| ptp | 1,024 elements | 1,587.0 | 375.5 | 4.23× faster |
| identity | 2 × 2 | 1,040.5 | 245.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| full | 3 elements | 480.5 | 113.0 | 4.25× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,130.0 | 500.0 | 4.26× faster |
| hypot | 1,024 elements | 3,039.7 | 712.7 | 4.27× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,110.0 | 260.0 | 4.27× faster |
| Array method: sum | 3 elements | 370.1 | 86.4 | 4.28× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,630.0 | 380.0 | 4.29× faster |
| vecdot | 1,024 elements | 891.0 | 207.5 | 4.29× faster |
| stack | 3 elements | 1,329.9 | 309.2 | 4.30× faster |
| searchsorted | 3 elements | 600.0 | 139.0 | 4.32× faster |
| inner | 3 elements | 518.0 | 120.0 | 4.32× faster |
| Array protocol: contains | 1,024 int64 elements | 1,121.8 | 259.8 | 4.32× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,210.0 | 510.0 | 4.33× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,600.0 | 600.0 | 4.33× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,735.0 | 400.0 | 4.34× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,760.0 | 405.0 | 4.35× faster |
| interp | 3 elements | 655.0 | 150.5 | 4.35× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 3,100.0 | 4.35× faster |
| log10 | 1,024 elements | 4,722.5 | 1,082.0 | 4.36× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 400.0 | 4.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,100.0 | 480.0 | 4.38× faster |
| cumsum | 1,024 elements | 4,414.0 | 1,008.0 | 4.38× faster |
| repeat | 3 elements | 595.0 | 135.0 | 4.41× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,370.0 | 310.0 | 4.42× faster |
| Array method: mean | 1,024 elements | 1,570.0 | 355.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,550.0 | 350.0 | 4.43× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,840.0 | 1,540.0 | 4.44× faster |
| 2D vector cross product | pre-existing rows | 314.1 | 69.8 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,350.0 | 300.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,350.0 | 300.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 900.0 | 200.0 | 4.50× faster |
| round | 1,024 elements | 818.1 | 181.4 | 4.51× faster |
| broadcast to | 3 elements | 1,499.0 | 330.5 | 4.54× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,450.0 | 6,920.0 | 4.54× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 550.0 | 4.55× faster |
| Array method: all | 3 elements | 636.8 | 140.0 | 4.55× faster |
| broadcast to | 1,024 elements | 1,506.0 | 330.5 | 4.56× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 600.0 | 4.58× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 500.0 | 4.60× faster |
| nansum | 1,024 elements, finite/NaN | 4,407.5 | 953.0 | 4.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 800.0 | 4.62× faster |
| hstack | 1,024 elements | 1,424.6 | 307.9 | 4.63× faster |
| operator.matmul | 3 elements | 511.5 | 110.5 | 4.63× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,840.0 | 6,000.0 | 4.64× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,215.0 | 6,940.0 | 4.64× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,630.0 | 350.0 | 4.66× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,570.0 | 550.0 | 4.67× faster |
| argmin | 3 elements | 669.5 | 143.0 | 4.68× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,580.0 | 550.0 | 4.69× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,210.0 | 470.0 | 4.70× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,560.0 | 330.0 | 4.73× faster |
| interp.unordered | 1,024 elements | 50,308.5 | 10,595.0 | 4.75× faster |
| ravel multi index | 1,024 elements | 3,650.5 | 767.0 | 4.76× faster |
| fabs | 1,024 elements | 1,540.5 | 323.5 | 4.76× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,300.0 | 900.0 | 4.78× faster |
| expand dims | 1,024 elements | 1,032.0 | 216.0 | 4.78× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,900.0 | 2,065.0 | 4.79× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 500.0 | 4.80× faster |
| std | 1,024 elements | 5,917.5 | 1,232.0 | 4.80× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,685.0 | 5,920.0 | 4.85× faster |
| argmax | 3 elements | 676.5 | 139.5 | 4.85× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 350.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 350.0 | 4.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,700.0 | 350.0 | 4.86× faster |
| Output reuse: stack | 512 × 3, float64 | 4,470.0 | 920.0 | 4.86× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,920.0 | 2,040.0 | 4.86× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,400.0 | 1,100.0 | 4.91× faster |
| Array method: any | 1,024 elements | 1,222.0 | 248.0 | 4.93× faster |
| zeros like: dtype=float | 512 elements | 890.0 | 180.0 | 4.94× faster |
| expand dims | 3 elements | 1,065.0 | 214.5 | 4.97× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,740.0 | 950.0 | 4.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,500.0 | 500.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 600.0 | 5.00× faster |
| zeros like: dtype=int | 512 elements | 900.0 | 180.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,000.0 | 200.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,000.0 | 200.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,500.0 | 1,100.0 | 5.00× faster |
| in-place floor divide | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place left shift | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place right shift | 3 elements | 500.0 | 100.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 299.9 | 5.00× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,560.0 | 310.0 | 5.03× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,920.0 | 580.0 | 5.03× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,460.0 | 290.0 | 5.03× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,175.0 | 5,000.0 | 5.04× faster |
| sum | 1,024 elements | 1,083.8 | 214.3 | 5.06× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,245.0 | 4,990.0 | 5.06× faster |
| meshgrid | two 3-element vectors | 6,349.0 | 1,254.0 | 5.06× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,470.0 | 290.0 | 5.07× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,235.0 | 440.0 | 5.08× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 350.0 | 5.14× faster |
| split | 1,024 elements | 4,245.5 | 825.5 | 5.14× faster |
| array split | 1,024 elements | 3,832.5 | 744.5 | 5.15× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,700.0 | 5.15× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 600.0 | 5.17× faster |
| zeros like | 1,024 elements | 856.7 | 165.7 | 5.17× faster |
| argsort | 3 elements, non-monotonic | 779.0 | 150.5 | 5.18× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 2,700.0 | 5.19× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 1,000.0 | 5.20× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,000.0 | 5.20× faster |
| Output reuse: amax | 8 × 3, float64 | 1,300.0 | 250.0 | 5.20× faster |
| around | 3 elements | 682.0 | 131.0 | 5.21× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,835.0 | 4,950.0 | 5.22× faster |
| Output reuse: amin | 8 × 3, float64 | 1,305.0 | 250.0 | 5.22× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,870.0 | 4,950.0 | 5.23× faster |
| nonzero | 1,024 elements | 2,985.5 | 570.0 | 5.24× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,650.0 | 5.25× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,560.0 | 1,060.0 | 5.25× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,100.0 | 400.0 | 5.25× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,200.0 | 800.0 | 5.25× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,500.0 | 5,020.0 | 5.28× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| amax | 1,024 elements | 972.9 | 184.0 | 5.29× faster |
| amin | 1,024 elements | 967.2 | 182.8 | 5.29× faster |
| zeros like: dtype=bool | 8 elements | 745.0 | 140.0 | 5.32× faster |
| 3D vector dot product | pre-existing rows | 382.4 | 71.7 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| Output reuse: round | 8 × 3, float64 | 640.0 | 120.0 | 5.33× faster |
| array | 1,024 elements | 20,997.5 | 3,931.2 | 5.34× faster |
| array split | 3 elements | 3,298.0 | 616.5 | 5.35× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,660.0 | 310.0 | 5.35× faster |
| zeros like: dtype=int | 8 elements | 750.0 | 140.0 | 5.36× faster |
| zeros like: dtype=float | 8 elements | 750.0 | 140.0 | 5.36× faster |
| flatnonzero | 1,024 elements | 3,336.0 | 622.5 | 5.36× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,950.0 | 2,600.0 | 5.37× faster |
| dot | 3 elements | 384.8 | 71.6 | 5.37× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,335.0 | 620.0 | 5.38× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 2,600.0 | 5.38× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,055.0 | 5,015.0 | 5.39× faster |
| split | 3 elements | 3,728.5 | 690.5 | 5.40× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,600.0 | 2,700.0 | 5.41× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,935.0 | 4,980.0 | 5.41× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,950.0 | 1,100.0 | 5.41× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,360.0 | 620.0 | 5.42× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,510.0 | 830.0 | 5.43× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,045.0 | 4,970.0 | 5.44× faster |
| 2D vector dot product | pre-existing rows | 382.6 | 70.3 | 5.44× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,400.0 | 440.0 | 5.45× faster |
| Array method: mean | 3 elements | 1,325.5 | 243.0 | 5.45× faster |
| interp | 1,024 elements | 4,791.5 | 877.5 | 5.46× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,300.0 | 2,600.0 | 5.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 600.0 | 5.50× faster |
| in-place mod | 3 elements | 550.0 | 100.0 | 5.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.1 | 2,600.0 | 5.54× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,280.0 | 590.0 | 5.56× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,600.0 | 5.58× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,900.0 | 520.0 | 5.58× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,550.0 | 2,600.0 | 5.60× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 250.0 | 5.60× faster |
| zeros like: dtype=bool | 512 elements | 840.0 | 150.0 | 5.60× faster |
| argwhere | 1,024 elements | 3,959.5 | 703.9 | 5.63× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,860.0 | 330.0 | 5.64× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,700.0 | 2,600.0 | 5.65× faster |
| argmin | 1,024 elements | 1,195.5 | 211.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 900.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,400.0 | 600.0 | 5.67× faster |
| deg2rad | 1,024 elements | 1,202.2 | 209.0 | 5.75× faster |
| Output reuse: logical and | 8 × 3, float64 | 950.0 | 165.0 | 5.76× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 900.0 | 5.78× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,600.0 | 450.0 | 5.78× faster |
| radians | 1,024 elements | 1,209.6 | 209.1 | 5.78× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 15,150.0 | 2,600.0 | 5.83× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,650.0 | 450.0 | 5.89× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 900.0 | 5.89× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 900.0 | 5.89× faster |
| bincount | 1,024 elements | 1,543.0 | 261.5 | 5.90× faster |
| Output reuse: radians | 512 × 3, float64 | 1,660.0 | 280.0 | 5.93× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 600.0 | 6.00× faster |
| in-place bitwise and | 3 elements | 600.0 | 100.0 | 6.00× faster |
| searchsorted | 1,024 elements | 9,633.0 | 1,589.0 | 6.06× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,610.0 | 430.0 | 6.07× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,050.0 | 500.0 | 6.10× faster |
| ones like | 3 elements | 768.5 | 125.5 | 6.12× faster |
| Output reuse: logical xor | 8 × 3, float64 | 920.0 | 150.0 | 6.13× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,105.0 | 180.0 | 6.14× faster |
| round | 3 elements | 596.1 | 96.7 | 6.16× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 600.0 | 6.17× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,480.0 | 240.0 | 6.17× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,550.0 | 410.0 | 6.22× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,275.0 | 365.0 | 6.23× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,060.0 | 170.0 | 6.24× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,150.0 | 500.0 | 6.30× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| Output reuse: logical or | 8 × 3, float64 | 950.0 | 150.0 | 6.33× faster |
| Arguments: unique options | 512 elements | 20,725.0 | 3,260.0 | 6.36× faster |
| random.randint | 1,024 elements | 8,239.5 | 1,294.5 | 6.37× faster |
| Output reuse: sum | 8 × 3, float64 | 1,210.0 | 190.0 | 6.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,315.0 | 360.0 | 6.43× faster |
| unique: return index, return counts, return inverse | 512 elements | 22,100.0 | 3,415.0 | 6.47× faster |
| Output reuse: prod | 8 × 3, float64 | 1,165.0 | 180.0 | 6.47× faster |
| Arguments: interp period | 8 elements | 5,760.0 | 880.0 | 6.55× faster |
| mean | 1,024 elements | 1,820.0 | 277.5 | 6.56× faster |
| prod | 3 elements | 893.0 | 136.0 | 6.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 500.0 | 6.60× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,800.0 | 270.0 | 6.67× faster |
| ones | 3 elements | 549.8 | 82.2 | 6.69× faster |
| isneginf | 3 elements | 856.5 | 128.0 | 6.69× faster |
| diagflat | 32 elements | 2,549.5 | 380.0 | 6.71× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 700.0 | 6.71× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 700.0 | 6.71× faster |
| unique: return index | 8 elements | 2,755.0 | 410.0 | 6.72× faster |
| Output reuse: take | 8 × 3, float64 | 1,010.0 | 150.0 | 6.73× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| ptp | 3 elements | 1,386.0 | 205.0 | 6.76× faster |
| tile | 1,024 elements | 2,170.0 | 319.5 | 6.79× faster |
| squared length | 3 elements | 422.5 | 61.9 | 6.83× faster |
| outer | 3 elements | 1,205.5 | 176.5 | 6.83× faster |
| cumsum | 3 elements | 886.5 | 129.0 | 6.87× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,690.0 | 390.0 | 6.90× faster |
| 3D vector squared length | pre-existing rows | 425.3 | 61.5 | 6.92× faster |
| Arguments: index memoryview | 8 × 3, float64 | 970.0 | 140.0 | 6.93× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 600.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 600.0 | 7.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 200.0 | 7.00× faster |
| 2D vector squared length | pre-existing rows | 425.8 | 60.4 | 7.05× faster |
| random.uniform | 3 elements | 1,084.0 | 152.0 | 7.13× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,150.0 | 300.0 | 7.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,150.0 | 300.0 | 7.17× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,225.0 | 170.0 | 7.21× faster |
| Output reuse: all | 8 × 3, float64 | 1,240.0 | 170.0 | 7.29× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,030.0 | 140.0 | 7.36× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 500.0 | 7.40× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 700.0 | 7.43× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 700.0 | 7.43× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,900.0 | 1,600.0 | 7.44× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 14,954.5 | 1,981.5 | 7.55× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,100.0 | 1,600.0 | 7.56× faster |
| zeros like | 3 elements | 679.6 | 89.7 | 7.58× faster |
| any | 3 elements | 1,176.0 | 155.0 | 7.59× faster |
| interp.periodic | 3 elements | 5,618.0 | 738.5 | 7.61× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,720.0 | 1,670.0 | 7.62× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,290.0 | 300.0 | 7.63× faster |
| hstack | 3 elements | 956.4 | 124.8 | 7.66× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,495.0 | 1,620.0 | 7.71× faster |
| Output reuse: any | 8 × 3, float64 | 1,235.0 | 160.0 | 7.72× faster |
| linspace: dtype=float64 | 8 samples | 2,780.0 | 360.0 | 7.72× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,550.0 | 200.0 | 7.75× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,535.0 | 1,615.0 | 7.76× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,570.0 | 330.0 | 7.79× faster |
| linspace: dtype=int64 | 8 samples | 3,210.0 | 410.0 | 7.83× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,595.0 | 330.0 | 7.86× faster |
| Output reuse: isneginf | 8 × 3, float64 | 865.0 | 110.0 | 7.86× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,180.0 | 150.0 | 7.87× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,550.0 | 450.0 | 7.89× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,970.0 | 375.0 | 7.92× faster |
| diagflat | 3 elements | 2,255.0 | 284.5 | 7.93× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| clip | 3 elements | 1,181.9 | 146.9 | 8.05× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,210.0 | 150.0 | 8.07× faster |
| isposinf | 3 elements | 1,039.0 | 127.5 | 8.15× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,320.0 | 160.0 | 8.25× faster |
| indices | 2 × 2 | 1,518.0 | 182.5 | 8.32× faster |
| linspace: dtype=bool | 8 samples | 3,000.0 | 360.0 | 8.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 300.0 | 8.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 300.0 | 8.33× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,110.0 | 250.0 | 8.44× faster |
| amin | 3 elements | 845.9 | 99.1 | 8.54× faster |
| amax | 3 elements | 848.5 | 99.3 | 8.54× faster |
| cumprod | 3 elements | 811.9 | 94.2 | 8.62× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,730.0 | 200.0 | 8.65× faster |
| Output reuse: take | 512 × 3, float64 | 3,460.0 | 400.0 | 8.65× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 300.0 | 8.67× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,740.0 | 200.0 | 8.70× faster |
| linspace: endpoint=False | 8 samples | 2,370.0 | 270.0 | 8.78× faster |
| 3D vector squared distance | pre-existing rows | 661.1 | 75.0 | 8.81× faster |
| squared distance | 3 elements | 669.3 | 75.0 | 8.92× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 400.0 | 9.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 400.0 | 9.00× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,190.0 | 240.0 | 9.12× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,200.0 | 240.0 | 9.17× faster |
| Output reuse: any | 512 × 3, float64 | 4,330.0 | 470.0 | 9.21× faster |
| linspace: retstep=True | 8 samples | 2,580.0 | 280.0 | 9.21× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 115.0 | 9.22× faster |
| 2D vector squared distance | pre-existing rows | 664.4 | 72.0 | 9.23× faster |
| linspace | 1,024 elements | 3,141.8 | 339.5 | 9.25× faster |
| sum | 3 elements | 870.1 | 94.0 | 9.26× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 700.0 | 9.29× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 200.0 | 9.50× faster |
| distance | 3 elements | 1,081.8 | 112.2 | 9.64× faster |
| 3D vector distance | pre-existing rows | 1,084.2 | 111.2 | 9.75× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,330.0 | 340.0 | 9.79× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 650.0 | 9.85× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| 2D vector distance | pre-existing rows | 1,072.2 | 108.7 | 9.86× faster |
| 3D vector length (norm) | pre-existing rows | 774.1 | 77.0 | 10.05× faster |
| linalg.norm | 3 elements | 778.7 | 77.1 | 10.10× faster |
| nansum | 3 elements, finite/NaN | 2,236.0 | 220.5 | 10.14× faster |
| mean | 3 elements | 1,592.0 | 155.5 | 10.24× faster |
| 2D vector length (norm) | pre-existing rows | 776.6 | 75.3 | 10.31× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,765.0 | 170.0 | 10.38× faster |
| any | 1,024 elements | 1,617.5 | 154.5 | 10.47× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 200.0 | 10.50× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 200.0 | 10.50× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,360.0 | 1,270.0 | 10.52× faster |
| determinant | 3 × 3 | 1,406.2 | 133.2 | 10.56× faster |
| all | 3 elements | 1,059.5 | 99.6 | 10.64× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,880.0 | 735.0 | 10.72× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 650.0 | 10.77× faster |
| linalg.det | 3 × 3 | 1,438.1 | 133.3 | 10.79× faster |
| roll | 1,024 elements | 4,614.5 | 422.0 | 10.93× faster |
| random.randint | 3 elements | 2,330.5 | 212.5 | 10.97× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,870.0 | 170.0 | 11.00× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,545.0 | 140.0 | 11.04× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,000.0 | 600.0 | 11.67× faster |
| Output reuse: mean | 8 × 3, float64 | 2,230.0 | 190.0 | 11.74× faster |
| tile | 3 elements | 1,651.5 | 138.5 | 11.92× faster |
| Output reuse: all | 512 × 3, float64 | 5,785.0 | 470.0 | 12.31× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 200.0 | 12.50× faster |
| nanmin | 3 elements, finite/NaN | 1,587.5 | 127.0 | 12.50× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,735.0 | 2,105.0 | 12.70× faster |
| unique: return counts | 8 elements | 4,835.0 | 380.0 | 12.72× faster |
| nanmax | 3 elements, finite/NaN | 1,632.0 | 127.5 | 12.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,450.0 | 500.0 | 12.90× faster |
| Output reuse: var | 8 × 3, float64 | 5,190.0 | 400.0 | 12.98× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 500.0 | 13.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 500.0 | 13.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 500.0 | 13.00× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,140.0 | 2,070.0 | 13.11× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,105.0 | 2,060.0 | 13.16× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,730.0 | 2,090.0 | 13.27× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,700.0 | 500.0 | 13.40× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,680.0 | 200.0 | 13.40× faster |
| argwhere | 3 elements | 1,328.4 | 99.1 | 13.40× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 200.0 | 13.50× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,910.0 | 140.0 | 13.64× faster |
| normalize | 3 elements | 1,197.7 | 87.6 | 13.67× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,345.0 | 610.0 | 13.68× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,200.0 | 450.0 | 13.78× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,550.0 | 400.0 | 13.88× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,000.0 | 500.0 | 14.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,050.0 | 500.0 | 14.10× faster |
| Output reuse: std | 8 × 3, float64 | 5,500.0 | 390.0 | 14.10× faster |
| 3D vector normalization | pre-existing rows | 1,233.8 | 86.9 | 14.20× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,700.0 | 400.0 | 14.25× faster |
| 2D vector normalization | pre-existing rows | 1,223.4 | 85.5 | 14.31× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,235.0 | 505.0 | 14.33× faster |
| Array protocol: contains | 3 int64 elements | 866.6 | 59.4 | 14.59× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,900.0 | 400.0 | 14.75× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 400.0 | 14.75× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,695.0 | 1,970.0 | 15.07× faster |
| linspace | 3 elements | 2,416.8 | 159.2 | 15.18× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,100.0 | 400.0 | 15.25× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 400.0 | 15.25× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 400.0 | 15.25× faster |
| random.seed | seed value | 1,427.5 | 93.0 | 15.35× faster |
| roll | 3 elements | 3,715.0 | 240.5 | 15.45× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,865.0 | 1,595.0 | 15.59× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,085.0 | 1,595.0 | 15.73× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,520.0 | 160.0 | 15.75× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,300.0 | 1,920.0 | 15.78× faster |
| Arguments: unique equal nan | 8 elements | 4,700.0 | 290.0 | 16.21× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,540.0 | 1,550.0 | 16.48× faster |
| Arguments: unique options | 8 elements | 8,225.0 | 495.0 | 16.62× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,780.0 | 1,540.0 | 16.74× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,225.0 | 1,960.0 | 16.95× faster |
| Arguments: var correction | 8 × 3, float64 | 5,270.0 | 310.0 | 17.00× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,410.0 | 310.0 | 17.45× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 34,045.0 | 1,930.0 | 17.64× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 400.0 | 17.75× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,255.0 | 290.0 | 18.12× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,650.0 | 300.0 | 18.83× faster |
| Arguments: std correction | 8 × 3, float64 | 5,580.0 | 290.0 | 19.24× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,590.0 | 290.0 | 19.28× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,040.0 | 840.0 | 21.48× faster |
| std | 3 elements | 5,020.5 | 192.0 | 26.15× faster |
| unique | 3 elements | 4,800.0 | 181.9 | 26.39× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,315.0 | 650.0 | 26.64× faster |
| unique | 1,024 elements | 12,325.5 | 422.2 | 29.19× faster |
| isclose | 3 elements | 8,031.0 | 267.5 | 30.02× faster |
| unique: axis=0, return index | 8 × 2 | 14,015.0 | 400.0 | 35.04× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 186,130.0 | 5,270.0 | 35.32× faster |
| unique: axis=0, return counts | 512 × 2 | 136,655.0 | 3,800.0 | 35.96× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,410.0 | 530.0 | 36.62× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 152,405.0 | 3,765.0 | 40.48× faster |
| unique: axis=0, return index | 512 × 2 | 145,120.0 | 3,465.0 | 41.88× faster |
| unique: axis=0, return counts | 8 × 2 | 16,060.0 | 380.0 | 42.26× faster |
| allclose | 3 elements | 9,003.5 | 168.5 | 53.43× faster |
| cross | 3 elements | 9,852.0 | 92.7 | 106.28× faster |
| 3D vector cross product | pre-existing rows | 9,829.5 | 92.4 | 106.38× faster |
| Array protocol: repr | 3 int64 elements | 11,354.5 | 81.8 | 138.81× faster |
| coplanar | 4 points | 12,265.0 | 65.0 | 188.69× faster |
| coplanar | 1,024 points | 756,988.5 | 1,236.0 | 612.45× faster |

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

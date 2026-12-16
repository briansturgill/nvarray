# nvarray full benchmark (arm64, windows)

**2026-12-16 05:23 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **3.00× faster** · Average nvarray vs NumPy: **4.86× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 3 elements | 76.5 | 79.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 77.0 | 79.5 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 79.0 | 81.5 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 80.0 | 82.0 | 1.02× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 51.4 | 51.6 | 1.00× slower |
| Array protocol: len | 1,024 int64 elements | 51.4 | 51.4 | same speed |
| Array method: tobytes | 1,024 elements | 197.9 | 191.5 | 1.03× faster |
| Arguments: array copy | 512 × 3, float64 | 105.0 | 100.0 | 1.05× faster |
| Array method: tobytes | 3 elements | 81.2 | 77.0 | 1.05× faster |
| Array method: tolist | 3 elements | 100.3 | 92.8 | 1.08× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,364.9 | 1,228.9 | 1.11× faster |
| Arguments: array copy | 8 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 55,616.5 | 48,896.5 | 1.14× faster |
| Array method: reshape | 1,024 elements | 137.5 | 119.7 | 1.15× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,195.0 | 43,645.0 | 1.15× faster |
| Array method: tolist | 1,024 elements | 11,614.0 | 10,005.9 | 1.16× faster |
| Array protocol: reversed | 3 int64 elements | 206.9 | 177.8 | 1.16× faster |
| Array method: transpose | 1,024 elements | 174.5 | 147.0 | 1.19× faster |
| Output reuse: isfinite | 512 × 3, float64 | 420.0 | 350.0 | 1.20× faster |
| Arguments: asarray copy | 8 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Output reuse: isinf | 512 × 3, float64 | 430.0 | 350.0 | 1.23× faster |
| Array method: transpose | 3 elements | 176.5 | 143.5 | 1.23× faster |
| Array method: tolist.rows | 3 × 3 float64 | 155.0 | 125.5 | 1.24× faster |
| Array method: reshape | 3 elements | 137.6 | 108.7 | 1.27× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,580.7 | 1,225.3 | 1.29× faster |
| Array method: ravel | 3 elements | 98.2 | 76.0 | 1.29× faster |
| Output reuse: isnan | 512 × 3, float64 | 440.0 | 340.0 | 1.29× faster |
| Array method: ravel | 1,024 elements | 98.1 | 75.8 | 1.29× faster |
| zeros | 1,024 elements | 229.3 | 171.1 | 1.34× faster |
| Output reuse: sqrt | 512 × 3, float64 | 780.0 | 580.0 | 1.34× faster |
| float64 | scalar 1,024 | 106.5 | 79.0 | 1.35× faster |
| float64 | scalar 3 | 106.5 | 78.5 | 1.36× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,207.0 | 37,655.0 | 1.36× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 111.0 | 81.0 | 1.37× faster |
| divide | 1,024 elements | 486.4 | 353.4 | 1.38× faster |
| true divide | 1,024 elements | 486.3 | 352.8 | 1.38× faster |
| isinf | 1,024 elements | 418.5 | 303.5 | 1.38× faster |
| isnan | 1,024 elements | 419.5 | 304.0 | 1.38× faster |
| iterable | 1,024 elements | 108.0 | 77.5 | 1.39× faster |
| Arguments: bincount weights | 512 elements | 1,060.0 | 760.0 | 1.39× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,790.0 | 4,150.0 | 1.40× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,810.0 | 4,150.0 | 1.40× faster |
| iterable | 3 elements | 108.5 | 77.5 | 1.40× faster |
| Output reuse: trunc | 512 × 3, float64 | 440.0 | 310.0 | 1.42× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.0 | 190.0 | 1.42× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 47,178.0 | 32,705.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,500.0 | 1.47× faster |
| maximum | 1,024 elements | 490.7 | 333.0 | 1.47× faster |
| integer not equal | 1,024 elements, int64 | 461.8 | 311.4 | 1.48× faster |
| nvarray | 1,024 elements | 229.6 | 154.7 | 1.48× faster |
| minimum | 1,024 elements | 498.2 | 332.9 | 1.50× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 450.0 | 300.0 | 1.50× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 800.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| nvarray | 3 elements | 119.4 | 79.4 | 1.50× faster |
| Output reuse: divmod | 8 × 3, float64 | 890.0 | 590.0 | 1.51× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,160.0 | 1,430.0 | 1.51× faster |
| zeros | 3 elements | 119.7 | 79.1 | 1.51× faster |
| fmax | 1,024 elements | 531.5 | 351.0 | 1.51× faster |
| remainder | 3 elements | 276.7 | 182.3 | 1.52× faster |
| mod | 3 elements | 277.3 | 182.1 | 1.52× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 1,050.0 | 1.52× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,000.0 | 1,300.0 | 1.54× faster |
| fmin | 1,024 elements | 537.0 | 348.5 | 1.54× faster |
| interp.periodic | 1,024 elements | 25,258.5 | 16,391.0 | 1.54× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,173.3 | 1,407.0 | 1.54× faster |
| empty | 3 elements | 119.9 | 77.6 | 1.55× faster |
| Arguments: empty like shape | 8 × 3, float64 | 280.0 | 180.0 | 1.56× faster |
| Output reuse: square | 8 × 3, float64 | 250.0 | 160.0 | 1.56× faster |
| fmin.different | 1,024 elements | 503.0 | 321.5 | 1.56× faster |
| integer less | 1,024 elements, int64 | 434.4 | 277.5 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| Output reuse: square | 512 × 3, float64 | 440.0 | 280.0 | 1.57× faster |
| trunc | 3 elements | 254.0 | 161.5 | 1.57× faster |
| integer greater | 1,024 elements, int64 | 435.1 | 275.6 | 1.58× faster |
| integer greater equal | 1,024 elements, int64 | 436.6 | 276.3 | 1.58× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,000.0 | 8,200.0 | 1.59× faster |
| pow | 1,024 elements | 6,822.4 | 4,302.4 | 1.59× faster |
| power | 1,024 elements | 6,825.5 | 4,302.5 | 1.59× faster |
| Output reuse: radians | 8 × 3, float64 | 270.0 | 170.0 | 1.59× faster |
| sqrt | 1,024 elements | 614.8 | 386.8 | 1.59× faster |
| integer less equal | 1,024 elements, int64 | 437.8 | 275.0 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,900.0 | 8,100.0 | 1.59× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,760.0 | 2,360.0 | 1.59× faster |
| abs | 1,024 elements | 413.8 | 259.7 | 1.59× faster |
| absolute | 1,024 elements | 413.8 | 259.7 | 1.59× faster |
| negative | 1,024 elements | 412.1 | 258.3 | 1.60× faster |
| square | 3 elements | 252.5 | 158.0 | 1.60× faster |
| integer equal | 1,024 elements, int64 | 439.6 | 274.5 | 1.60× faster |
| divide | 3 elements | 248.6 | 155.0 | 1.60× faster |
| true divide | 3 elements | 250.5 | 155.4 | 1.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| integer operator.not equal | 1,024 elements, int64 | 481.2 | 297.7 | 1.62× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,774.3 | 2,334.9 | 1.62× faster |
| Arguments: empty like shape | 512 × 3, float64 | 300.0 | 185.0 | 1.62× faster |
| around.decimals | 1,024 elements | 2,104.0 | 1,295.5 | 1.62× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,855.0 | 9,760.0 | 1.62× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,000.0 | 8,000.0 | 1.62× faster |
| Output reuse: trunc | 8 × 3, float64 | 260.0 | 160.0 | 1.62× faster |
| Output reuse: signbit | 512 × 3, float64 | 390.0 | 240.0 | 1.62× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,010.0 | 620.0 | 1.63× faster |
| Output reuse: rint | 512 × 3, float64 | 440.0 | 270.0 | 1.63× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,650.0 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,850.0 | 7,850.0 | 1.64× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,100.0 | 8,000.0 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,800.0 | 7,800.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| sqrt out | 512 elements | 460.0 | 280.0 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,760.0 | 9,580.0 | 1.65× faster |
| round.decimals | 1,024 elements | 2,123.5 | 1,287.5 | 1.65× faster |
| ndim | 3 elements | 152.5 | 92.0 | 1.66× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,850.0 | 9,540.0 | 1.66× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| ndim | 1,024 elements | 152.5 | 91.5 | 1.67× faster |
| logical not | 1,024 elements | 667.0 | 399.0 | 1.67× faster |
| frombuffer.writable | 3 elements | 171.0 | 101.5 | 1.68× faster |
| frombuffer.writable | 1,024 elements | 171.0 | 101.5 | 1.68× faster |
| Output reuse: minimum | 512 × 3, float64 | 895.0 | 530.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| sin out | 8 elements | 280.0 | 165.0 | 1.70× faster |
| Output reuse: maximum | 512 × 3, float64 | 900.0 | 530.0 | 1.70× faster |
| integer add | 3 elements, int64 | 254.2 | 149.6 | 1.70× faster |
| floor divide | 3 elements | 276.9 | 162.8 | 1.70× faster |
| fabs | 3 elements | 254.0 | 148.5 | 1.71× faster |
| empty | 1,024 elements | 141.0 | 82.4 | 1.71× faster |
| trunc | 1,024 elements | 447.0 | 261.0 | 1.71× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| Arguments: transpose axes | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| Output reuse: divide | 512 × 3, float64 | 670.0 | 390.0 | 1.72× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,290.0 | 750.0 | 1.72× faster |
| var | 1,024 elements | 5,536.0 | 3,218.5 | 1.72× faster |
| integer operator.greater equal | 1,024 elements, int64 | 452.1 | 262.3 | 1.72× faster |
| integer minimum | 1,024 elements, int64 | 505.5 | 293.2 | 1.72× faster |
| integer maximum | 1,024 elements, int64 | 506.4 | 293.4 | 1.73× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,520.0 | 880.0 | 1.73× faster |
| integer operator.greater | 1,024 elements, int64 | 452.2 | 261.6 | 1.73× faster |
| Output reuse: clip | 512 × 3, float64 | 2,250.0 | 1,300.0 | 1.73× faster |
| empty like | 3 elements | 205.5 | 117.5 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| where(condition): 1d | 8 elements | 280.0 | 160.0 | 1.75× faster |
| integer operator.equal | 1,024 elements, int64 | 457.9 | 261.3 | 1.75× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,300.0 | 1.75× faster |
| fmin | 3 elements | 283.5 | 161.5 | 1.76× faster |
| integer operator.less equal | 1,024 elements, int64 | 459.6 | 261.8 | 1.76× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,370.0 | 780.0 | 1.76× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,400.0 | 1.76× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,200.0 | 7,500.0 | 1.76× faster |
| Arguments: searchsorted right | 512 elements | 670.0 | 380.0 | 1.76× faster |
| Output reuse: exp | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| sinh | 3 elements | 256.0 | 145.0 | 1.77× faster |
| integer operator.less | 1,024 elements, int64 | 462.8 | 261.9 | 1.77× faster |
| Array protocol: unpickle | 3 int64 elements | 1,970.7 | 1,114.4 | 1.77× faster |
| Output reuse: amax | 512 × 3, float64 | 9,310.0 | 5,260.0 | 1.77× faster |
| array | 3 elements | 220.1 | 124.3 | 1.77× faster |
| integer subtract | 1,024 elements, int64 | 467.8 | 263.3 | 1.78× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 450.0 | 1.78× faster |
| add | 1,024 elements | 477.3 | 268.3 | 1.78× faster |
| left shift | 3 elements | 254.0 | 142.7 | 1.78× faster |
| ones | 1,024 elements | 733.1 | 410.8 | 1.78× faster |
| Output reuse: tan | 512 × 3, float64 | 4,570.0 | 2,560.0 | 1.79× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,400.0 | 7,500.0 | 1.79× faster |
| fmax | 3 elements | 289.5 | 162.0 | 1.79× faster |
| integer subtract | 3 elements, int64 | 253.5 | 141.5 | 1.79× faster |
| where(condition): 2d | 8 × 2 | 430.0 | 240.0 | 1.79× faster |
| arctan | 3 elements | 259.0 | 144.5 | 1.79× faster |
| floor divide | 1,024 elements | 7,498.1 | 4,167.2 | 1.80× faster |
| integer multiply | 3 elements, int64 | 255.2 | 141.8 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| Arguments: bincount weights | 8 elements | 360.0 | 200.0 | 1.80× faster |
| Output reuse: abs | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| Output reuse: floor | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| Output reuse: ceil | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| Array method: flatten | 3 elements | 165.3 | 91.6 | 1.80× faster |
| right shift | 3 elements | 254.7 | 140.9 | 1.81× faster |
| Array method: copy | 3 elements | 163.1 | 90.2 | 1.81× faster |
| Output reuse: not equal | 512 × 3, float64 | 760.0 | 420.0 | 1.81× faster |
| bitwise xor | 1,024 elements | 462.3 | 255.2 | 1.81× faster |
| Array method: prod | 1,024 elements | 1,687.0 | 927.5 | 1.82× faster |
| integer floor divide | 3 elements, int64 | 254.1 | 139.7 | 1.82× faster |
| Output reuse: greater equal | 512 × 3, float64 | 765.0 | 420.0 | 1.82× faster |
| Output reuse: log | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: log2 | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,500.0 | 7,400.0 | 1.82× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,350.0 | 7,300.0 | 1.83× faster |
| copysign | 1,024 elements | 712.0 | 389.0 | 1.83× faster |
| arcsinh | 3 elements | 271.0 | 148.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 550.0 | 300.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 550.0 | 300.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: expm1 | 8 × 3, float64 | 330.0 | 180.0 | 1.83× faster |
| Output reuse: arctan | 8 × 3, float64 | 330.0 | 180.0 | 1.83× faster |
| Output reuse: less | 512 × 3, float64 | 770.0 | 420.0 | 1.83× faster |
| Output reuse: less equal | 512 × 3, float64 | 770.0 | 420.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 599.9 | 1.83× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,665.0 | 8,535.0 | 1.84× faster |
| isfinite | 1,024 elements | 419.5 | 228.5 | 1.84× faster |
| multiply | 1,024 elements | 483.3 | 262.9 | 1.84× faster |
| subtract | 1,024 elements | 482.3 | 262.3 | 1.84× faster |
| integer power | 3 elements, int64 | 252.6 | 137.3 | 1.84× faster |
| bitwise or | 1,024 elements | 469.5 | 254.9 | 1.84× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 190.0 | 1.84× faster |
| var | 3 elements | 4,665.0 | 2,530.0 | 1.84× faster |
| bitwise and | 1,024 elements | 469.8 | 254.7 | 1.84× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,200.0 | 650.0 | 1.85× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,400.0 | 7,200.0 | 1.86× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,400.0 | 7,200.0 | 1.86× faster |
| square | 1,024 elements | 444.5 | 238.5 | 1.86× faster |
| integer pow | 3 elements, int64 | 254.0 | 136.2 | 1.86× faster |
| Output reuse: amin | 512 × 3, float64 | 9,290.0 | 4,970.0 | 1.87× faster |
| rint | 3 elements | 245.0 | 131.0 | 1.87× faster |
| fromiter | 3 elements | 403.5 | 215.5 | 1.87× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,600.0 | 1.88× faster |
| Output reuse: floor divide | 8 × 3, float64 | 600.0 | 320.0 | 1.88× faster |
| Output reuse: negative | 512 × 3, float64 | 450.0 | 240.0 | 1.88× faster |
| flip | 1,024 elements | 352.5 | 188.0 | 1.88× faster |
| size | 3 elements | 184.0 | 98.0 | 1.88× faster |
| size | 1,024 elements | 184.0 | 98.0 | 1.88× faster |
| Output reuse: equal | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| Output reuse: greater | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,150.0 | 7,000.0 | 1.88× faster |
| flip | 3 elements | 356.5 | 189.5 | 1.88× faster |
| expm1 | 3 elements | 255.0 | 135.5 | 1.88× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,200.0 | 7,000.0 | 1.89× faster |
| not equal | 1,024 elements | 585.5 | 310.2 | 1.89× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 900.0 | 1.89× faster |
| nanmax | 1,024 elements, finite/NaN | 1,752.0 | 927.5 | 1.89× faster |
| unique: return counts | 512 elements | 7,260.0 | 3,840.0 | 1.89× faster |
| Output reuse: log1p | 8 × 3, float64 | 360.0 | 190.0 | 1.89× faster |
| Output reuse: sinh | 8 × 3, float64 | 360.0 | 190.0 | 1.89× faster |
| arcsin | 3 elements | 267.5 | 141.0 | 1.90× faster |
| log1p | 3 elements | 260.0 | 137.0 | 1.90× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.0 | 300.0 | 1.90× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 950.0 | 499.9 | 1.90× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 950.0 | 499.9 | 1.90× faster |
| full | 1,024 elements | 668.0 | 351.0 | 1.90× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,340.0 | 4,375.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| log10 | 3 elements | 263.5 | 138.0 | 1.91× faster |
| isscalar | 1,024 elements | 433.0 | 226.0 | 1.92× faster |
| Output reuse: invert | 512 × 3, int64 | 460.0 | 240.0 | 1.92× faster |
| bitwise xor | 3 elements | 253.8 | 132.4 | 1.92× faster |
| fmin.different | 3 elements | 257.0 | 134.0 | 1.92× faster |
| bitwise and | 3 elements | 253.9 | 132.3 | 1.92× faster |
| Output reuse: power | 512 × 3, float64 | 10,110.0 | 5,260.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| integer mod | 3 elements, int64 | 253.7 | 131.8 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,350.0 | 1.93× faster |
| Arguments: fromiter count | 8 Python integers | 520.0 | 270.0 | 1.93× faster |
| signbit | 1,024 elements | 401.0 | 208.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,400.0 | 2,800.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,400.0 | 2,800.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 1,400.0 | 1.93× faster |
| integer remainder | 3 elements, int64 | 254.3 | 131.8 | 1.93× faster |
| bitwise or | 3 elements | 255.3 | 132.2 | 1.93× faster |
| exp | 3 elements | 254.0 | 131.5 | 1.93× faster |
| 3D vector component-wise division | pre-existing rows | 262.8 | 135.9 | 1.93× faster |
| integer operator.subtract | 1,024 elements, int64 | 479.4 | 247.9 | 1.93× faster |
| isscalar | 3 elements | 434.5 | 224.5 | 1.94× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,550.0 | 800.0 | 1.94× faster |
| divmod | 1,024 elements | 7,879.9 | 4,065.8 | 1.94× faster |
| nanmin | 1,024 elements, finite/NaN | 1,799.5 | 927.5 | 1.94× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,100.0 | 5,200.0 | 1.94× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 760.0 | 390.0 | 1.95× faster |
| Array method: flatten | 1,024 elements | 350.4 | 179.8 | 1.95× faster |
| integer greater | 3 elements, int64 | 255.9 | 130.9 | 1.95× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 920.0 | 470.0 | 1.96× faster |
| integer less | 3 elements, int64 | 254.9 | 130.2 | 1.96× faster |
| integer less equal | 3 elements, int64 | 254.3 | 129.8 | 1.96× faster |
| integer equal | 3 elements, int64 | 253.4 | 129.3 | 1.96× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,550.0 | 1,300.0 | 1.96× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,200.0 | 5,200.0 | 1.96× faster |
| logical xor | 3 elements | 255.6 | 130.2 | 1.96× faster |
| Array method: copy | 1,024 elements | 350.7 | 178.6 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,500.0 | 2,800.0 | 1.96× faster |
| log | 3 elements | 255.5 | 130.0 | 1.97× faster |
| integer greater equal | 3 elements, int64 | 256.0 | 130.1 | 1.97× faster |
| isinf | 3 elements | 249.0 | 126.5 | 1.97× faster |
| integer not equal | 3 elements, int64 | 255.3 | 129.7 | 1.97× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 315.0 | 160.0 | 1.97× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 4,200.0 | 1.98× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 4,250.0 | 1.98× faster |
| right shift | 1,024 elements | 516.6 | 261.2 | 1.98× faster |
| radians | 3 elements | 231.2 | 116.8 | 1.98× faster |
| log2 | 3 elements | 255.5 | 129.0 | 1.98× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,500.0 | 5,300.0 | 1.98× faster |
| 2D vector component-wise division | pre-existing rows | 263.3 | 132.9 | 1.98× faster |
| logical and | 1,024 elements | 999.0 | 503.9 | 1.98× faster |
| operator.xor | 1,024 elements | 481.6 | 242.0 | 1.99× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 482.6 | 242.0 | 1.99× faster |
| Array method: astype | 3 elements | 202.3 | 101.4 | 2.00× faster |
| signbit | 3 elements | 256.5 | 128.5 | 2.00× faster |
| deg2rad | 3 elements | 232.8 | 116.6 | 2.00× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 483.6 | 242.2 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,600.0 | 4,800.0 | 2.00× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,600.0 | 4,800.0 | 2.00× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 5,000.0 | 2.00× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,500.0 | 5,250.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| sqrt out | 8 elements | 240.0 | 120.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 250.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 200.0 | 2.00× faster |
| in-place power | 3 elements | 300.0 | 150.0 | 2.00× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 340.0 | 170.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 320.0 | 160.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: logical not | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 125.0 | 2.00× faster |
| Output reuse: fmax | 512 × 3, float64 | 800.0 | 400.0 | 2.00× faster |
| integer multiply | 1,024 elements, int64 | 764.2 | 380.8 | 2.01× faster |
| less | 3 elements | 263.7 | 131.4 | 2.01× faster |
| greater | 3 elements | 263.8 | 131.3 | 2.01× faster |
| integer operator.add | 3 elements, int64 | 266.4 | 132.5 | 2.01× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,050.0 | 3,000.0 | 2.02× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,900.0 | 4,900.0 | 2.02× faster |
| Output reuse: copysign | 512 × 3, float64 | 970.0 | 480.0 | 2.02× faster |
| not equal | 3 elements | 263.2 | 130.2 | 2.02× faster |
| rint | 1,024 elements | 437.0 | 216.0 | 2.02× faster |
| equal | 3 elements | 263.2 | 129.9 | 2.03× faster |
| logical or | 3 elements | 260.6 | 128.4 | 2.03× faster |
| less equal | 3 elements | 264.5 | 129.9 | 2.04× faster |
| greater equal | 3 elements | 265.8 | 130.3 | 2.04× faster |
| degrees | 3 elements | 232.8 | 114.0 | 2.04× faster |
| rad2deg | 3 elements | 232.8 | 114.0 | 2.04× faster |
| arctan2 | 3 elements | 275.3 | 134.6 | 2.05× faster |
| Array protocol: pickle | 3 int64 elements | 3,124.5 | 1,525.3 | 2.05× faster |
| isnan | 3 elements | 259.5 | 126.5 | 2.05× faster |
| frombuffer | 1,024 elements | 175.0 | 85.0 | 2.06× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 330.0 | 160.0 | 2.06× faster |
| isfinite | 3 elements | 261.5 | 126.5 | 2.07× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,820.0 | 880.0 | 2.07× faster |
| bincount | 3 elements | 267.0 | 129.0 | 2.07× faster |
| frombuffer | 3 elements | 175.0 | 84.5 | 2.07× faster |
| full like | 1,024 elements | 815.0 | 393.5 | 2.07× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 270.0 | 2.07× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| left shift | 1,024 elements | 505.3 | 243.1 | 2.08× faster |
| linspace: dtype=float64 | 512 samples | 3,250.0 | 1,560.0 | 2.08× faster |
| Output reuse: negative | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: positive | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: floor | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: ceil | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,490.0 | 2,630.0 | 2.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,550.0 | 1,700.0 | 2.09× faster |
| operator.divmod | 3 elements | 576.7 | 276.1 | 2.09× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,500.0 | 5,500.0 | 2.09× faster |
| integer operator.subtract | 3 elements, int64 | 265.8 | 127.1 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,050.0 | 2.10× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,230.0 | 3,925.0 | 2.10× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,360.0 | 1,600.0 | 2.10× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,780.0 | 6,080.0 | 2.10× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 820.0 | 390.0 | 2.10× faster |
| Output reuse: fmin | 512 × 3, float64 | 810.0 | 385.0 | 2.10× faster |
| operator.right shift | 1,024 elements | 530.0 | 251.9 | 2.10× faster |
| operator.left shift | 3 elements | 266.6 | 126.7 | 2.10× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| Output reuse: sign | 512 × 3, float64 | 990.0 | 470.0 | 2.11× faster |
| operator.floordiv | 3 elements | 266.1 | 126.2 | 2.11× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,750.0 | 3,200.0 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,350.0 | 2.11× faster |
| operator.right shift | 3 elements | 263.2 | 124.6 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| Output reuse: log10 | 8 × 3, float64 | 360.0 | 170.0 | 2.12× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,230.0 | 580.0 | 2.12× faster |
| shape | 3 elements | 165.5 | 78.0 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 850.0 | 400.0 | 2.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 850.0 | 400.0 | 2.12× faster |
| less equal | 1,024 elements | 584.5 | 274.7 | 2.13× faster |
| shape | 1,024 elements | 166.0 | 78.0 | 2.13× faster |
| less | 1,024 elements | 585.1 | 274.4 | 2.13× faster |
| greater equal | 1,024 elements | 588.6 | 275.9 | 2.13× faster |
| integer operator.multiply | 1,024 elements, int64 | 779.9 | 365.2 | 2.14× faster |
| around.decimals | 3 elements | 1,491.0 | 697.5 | 2.14× faster |
| repeat | 1,024 elements | 1,739.5 | 812.5 | 2.14× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,525.0 | 5,850.0 | 2.14× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 985.0 | 460.0 | 2.14× faster |
| where(condition): 1d | 512 elements | 1,135.0 | 530.0 | 2.14× faster |
| Output reuse: cos | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| equal | 1,024 elements | 588.3 | 274.5 | 2.14× faster |
| integer operator.multiply | 3 elements, int64 | 271.6 | 126.7 | 2.14× faster |
| copysign | 3 elements | 273.5 | 127.5 | 2.15× faster |
| greater | 1,024 elements | 590.0 | 274.6 | 2.15× faster |
| tan | 1,024 elements | 3,697.9 | 1,717.2 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 3,800.0 | 2.16× faster |
| expm1 | 1,024 elements | 2,959.0 | 1,371.0 | 2.16× faster |
| Output reuse: sign | 8 × 3, float64 | 270.0 | 125.0 | 2.16× faster |
| Output reuse: power | 8 × 3, float64 | 540.0 | 250.0 | 2.16× faster |
| logical and | 3 elements | 261.3 | 120.7 | 2.16× faster |
| Arguments: tobytes order | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| Output reuse: exp | 512 × 3, float64 | 3,230.0 | 1,490.0 | 2.17× faster |
| round.decimals | 3 elements | 1,515.5 | 699.0 | 2.17× faster |
| Array method: min | 1,024 elements | 493.1 | 227.4 | 2.17× faster |
| Output reuse: add | 512 × 3, float64 | 630.0 | 290.0 | 2.17× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 115.0 | 2.17× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 115.0 | 2.17× faster |
| Output reuse: subtract | 512 × 3, float64 | 620.0 | 285.0 | 2.18× faster |
| ones like | 1,024 elements | 959.5 | 440.5 | 2.18× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,050.0 | 1,400.0 | 2.18× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,500.0 | 3,900.0 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,550.0 | 3,000.0 | 2.18× faster |
| Output reuse: vecdot | 8 × 3, float64 | 590.0 | 270.0 | 2.19× faster |
| integer divmod | 3 elements, int64 | 568.2 | 260.0 | 2.19× faster |
| exp | 1,024 elements | 2,293.5 | 1,048.5 | 2.19× faster |
| result type | 3 elements | 143.6 | 65.6 | 2.19× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,050.0 | 2.19× faster |
| operator.left shift | 1,024 elements | 511.6 | 233.3 | 2.19× faster |
| result type | 1,024 elements | 143.4 | 65.3 | 2.20× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 150.0 | 2.20× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 242.3 | 110.0 | 2.20× faster |
| concatenate | 3 elements | 407.0 | 184.5 | 2.21× faster |
| integer operator.power | 3 elements, int64 | 266.4 | 120.6 | 2.21× faster |
| copy | 1,024 elements | 506.0 | 229.0 | 2.21× faster |
| integer add | 1,024 elements, int64 | 467.1 | 211.3 | 2.21× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,360.0 | 1,970.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,860.0 | 1,290.0 | 2.22× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 999.9 | 450.0 | 2.22× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 450.0 | 2.22× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,025.0 | 460.0 | 2.23× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,940.0 | 870.0 | 2.23× faster |
| operator.xor | 3 elements | 265.5 | 118.9 | 2.23× faster |
| Output reuse: divide | 8 × 3, float64 | 380.0 | 170.0 | 2.24× faster |
| hypot | 3 elements | 258.3 | 115.5 | 2.24× faster |
| squeeze | 1 × 16 × 64 | 239.5 | 107.0 | 2.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,250.0 | 2.24× faster |
| copy | 3 elements | 311.5 | 138.5 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 899.9 | 400.0 | 2.25× faster |
| variable-count repeat | 8 elements, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 630.0 | 280.0 | 2.25× faster |
| Output reuse: multiply | 512 × 3, float64 | 630.0 | 280.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 399.9 | 2.25× faster |
| integer operator.bitwise and | 3 elements, int64 | 267.8 | 118.9 | 2.25× faster |
| integer operator.remainder | 3 elements, int64 | 267.5 | 118.7 | 2.25× faster |
| integer negative | 1,024 elements, int64 | 409.9 | 181.8 | 2.25× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,015.0 | 450.0 | 2.26× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,190.0 | 2,300.0 | 2.26× faster |
| Array method: max | 1,024 elements | 506.5 | 224.2 | 2.26× faster |
| integer operator.bitwise or | 3 elements, int64 | 269.2 | 118.9 | 2.26× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 150.0 | 2.27× faster |
| integer positive | 1,024 elements, int64 | 413.8 | 182.5 | 2.27× faster |
| integer absolute | 1,024 elements, int64 | 421.8 | 186.0 | 2.27× faster |
| arctan | 1,024 elements | 3,583.5 | 1,578.5 | 2.27× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 110.0 | 2.27× faster |
| Arguments: interp period | 512 elements | 10,660.0 | 4,685.0 | 2.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,400.0 | 2,800.0 | 2.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 800.0 | 350.0 | 2.29× faster |
| Output reuse: sin | 8 × 3, float64 | 320.0 | 140.0 | 2.29× faster |
| Output reuse: fabs | 8 × 3, float64 | 275.0 | 120.0 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,700.0 | 2.29× faster |
| Output reuse: add | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Output reuse: subtract | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Output reuse: multiply | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Output reuse: cos | 512 × 3, float64 | 4,180.0 | 1,820.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| integer abs | 1,024 elements, int64 | 427.1 | 185.4 | 2.30× faster |
| invert | 1,024 elements | 416.9 | 180.8 | 2.31× faster |
| cos | 1,024 elements | 2,830.1 | 1,224.8 | 2.31× faster |
| bitwise invert | 1,024 elements | 418.0 | 180.8 | 2.31× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 370.0 | 160.0 | 2.31× faster |
| integer operator.less | 3 elements, int64 | 269.9 | 116.5 | 2.32× faster |
| integer operator.not equal | 3 elements, int64 | 269.7 | 116.4 | 2.32× faster |
| integer operator.less equal | 3 elements, int64 | 268.8 | 116.0 | 2.32× faster |
| tan | 3 elements | 240.0 | 103.5 | 2.32× faster |
| arccos | 3 elements | 240.7 | 103.8 | 2.32× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,250.0 | 2.32× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 1,250.0 | 2.32× faster |
| integer operator.equal | 3 elements, int64 | 270.1 | 116.4 | 2.32× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 5,300.0 | 2.32× faster |
| ceil | 1,024 elements | 416.1 | 179.2 | 2.32× faster |
| bitwise not | 1,024 elements | 420.8 | 180.9 | 2.33× faster |
| integer operator.greater | 3 elements, int64 | 270.8 | 116.4 | 2.33× faster |
| bool | scalar 1,024 | 178.0 | 76.5 | 2.33× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 5,200.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 700.0 | 300.0 | 2.33× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,600.0 | 2,400.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 700.0 | 300.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 300.0 | 2.33× faster |
| count nonzero | 3 elements | 221.0 | 94.5 | 2.34× faster |
| floor | 1,024 elements | 419.0 | 179.1 | 2.34× faster |
| cos | 3 elements | 235.7 | 100.7 | 2.34× faster |
| integer negative | 3 elements, int64 | 233.8 | 99.8 | 2.34× faster |
| integer operator.greater equal | 3 elements, int64 | 272.7 | 116.4 | 2.34× faster |
| sin | 3 elements | 242.0 | 103.1 | 2.35× faster |
| linspace: retstep=True | 512 samples | 3,055.0 | 1,300.0 | 2.35× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 850.0 | 2.35× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,650.0 | 2,400.0 | 2.35× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 990.0 | 420.0 | 2.36× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,700.0 | 2.36× faster |
| concatenate | 1,024 elements | 869.5 | 368.0 | 2.36× faster |
| Output reuse: isnan | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| Output reuse: isinf | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| Output reuse: isfinite | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| bitwise invert | 3 elements | 234.3 | 99.1 | 2.36× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,950.0 | 4,200.0 | 2.37× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,200.0 | 4,300.0 | 2.37× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| bitwise not | 3 elements | 235.4 | 99.1 | 2.38× faster |
| integer operator.add | 1,024 elements, int64 | 480.6 | 202.1 | 2.38× faster |
| logical not | 3 elements | 236.5 | 99.4 | 2.38× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,500.0 | 5,250.0 | 2.38× faster |
| invert | 3 elements | 235.6 | 98.9 | 2.38× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,300.0 | 2.38× faster |
| prod | 1,024 elements | 2,142.0 | 898.0 | 2.39× faster |
| integer positive | 3 elements, int64 | 235.0 | 98.5 | 2.39× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.0 | 6,400.0 | 2.39× faster |
| Arguments: index range | 512 × 3, float64 | 17,190.0 | 7,180.0 | 2.39× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 4,800.0 | 2.40× faster |
| positive | 3 elements | 236.1 | 98.5 | 2.40× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,350.0 | 6,400.0 | 2.40× faster |
| integer minimum | 3 elements, int64 | 252.9 | 105.4 | 2.40× faster |
| Arguments: astype dtype | 8 × 3, float64 | 240.0 | 100.0 | 2.40× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,400.0 | 6,400.0 | 2.41× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,400.0 | 6,400.0 | 2.41× faster |
| sign | 3 elements | 239.5 | 99.4 | 2.41× faster |
| bool | scalar 3 | 183.5 | 76.0 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,900.0 | 4,100.0 | 2.41× faster |
| integer maximum | 3 elements, int64 | 254.1 | 105.1 | 2.42× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,000.0 | 6,200.0 | 2.42× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,000.0 | 6,200.0 | 2.42× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,000.0 | 6,200.0 | 2.42× faster |
| integer absolute | 3 elements, int64 | 236.7 | 97.6 | 2.43× faster |
| reshape | 1,024 elements | 447.5 | 184.5 | 2.43× faster |
| integer operator.negative | 1,024 elements, int64 | 424.8 | 175.1 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| integer abs | 3 elements, int64 | 237.6 | 97.8 | 2.43× faster |
| Array method: all | 1,024 elements | 1,138.7 | 468.7 | 2.43× faster |
| where | 1,024 elements | 1,096.4 | 451.2 | 2.43× faster |
| Output reuse: copysign | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| integer operator.positive | 1,024 elements, int64 | 431.0 | 176.8 | 2.44× faster |
| indices | 32 × 32 | 2,382.0 | 977.0 | 2.44× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 2,250.0 | 2.44× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 2,250.0 | 2.44× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 660.0 | 270.0 | 2.44× faster |
| integer operator.absolute | 1,024 elements, int64 | 435.6 | 178.2 | 2.44× faster |
| Output reuse: sum | 512 × 3, float64 | 4,060.0 | 1,660.0 | 2.45× faster |
| arcsin | 1,024 elements | 4,211.0 | 1,721.5 | 2.45× faster |
| isclose | 1,024 elements | 10,560.0 | 4,313.5 | 2.45× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,100.0 | 6,150.0 | 2.46× faster |
| linspace: dtype=bool | 512 samples | 3,715.0 | 1,510.0 | 2.46× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 650.0 | 2.46× faster |
| Output reuse: right shift | 512 × 3, int64 | 665.0 | 270.0 | 2.46× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,010.0 | 410.0 | 2.46× faster |
| minimum | 3 elements | 261.5 | 106.1 | 2.46× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,270.0 | 920.0 | 2.47× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,170.0 | 2,500.0 | 2.47× faster |
| Output reuse: fmax | 8 × 3, float64 | 395.0 | 160.0 | 2.47× faster |
| maximum | 3 elements | 260.7 | 105.3 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,200.0 | 4,100.0 | 2.49× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,200.0 | 4,500.0 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,450.0 | 4,600.0 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,600.0 | 4,650.0 | 2.49× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 400.0 | 2.50× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 300.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise and | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Output reuse: fmin | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Output reuse: left shift | 512 × 3, int64 | 675.0 | 270.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,300.0 | 4,500.0 | 2.51× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,300.0 | 3,700.0 | 2.51× faster |
| mod | 1,024 elements | 7,500.7 | 2,983.1 | 2.51× faster |
| arccos | 1,024 elements | 4,436.5 | 1,762.8 | 2.52× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,550.0 | 2,600.0 | 2.52× faster |
| Output reuse: remainder | 8 × 3, float64 | 605.0 | 240.0 | 2.52× faster |
| arange | 1,024 elements | 458.0 | 181.4 | 2.52× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,400.0 | 950.0 | 2.53× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 3,600.0 | 2.53× faster |
| remainder | 1,024 elements | 7,530.6 | 2,966.9 | 2.54× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 660.0 | 260.0 | 2.54× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 660.0 | 260.0 | 2.54× faster |
| normalize | 1,024 elements | 1,876.5 | 738.1 | 2.54× faster |
| operator.divmod | 1,024 elements | 1,953.9 | 768.1 | 2.54× faster |
| abs | 3 elements | 237.4 | 93.3 | 2.54× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,100.0 | 2.55× faster |
| take | 1,024 elements | 2,451.0 | 961.5 | 2.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 3D vector absolute value | pre-existing rows | 239.0 | 93.5 | 2.56× faster |
| unravel index | 3 elements | 516.5 | 202.0 | 2.56× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 550.0 | 215.0 | 2.56× faster |
| integer operator.invert | 1,024 elements, int64 | 435.3 | 169.6 | 2.57× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 350.0 | 2.57× faster |
| absolute | 3 elements | 240.2 | 93.3 | 2.57× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,550.0 | 990.0 | 2.58× faster |
| integer divmod | 1,024 elements, int64 | 1,932.7 | 749.5 | 2.58× faster |
| integer power | 1,024 elements, int64 | 1,290.4 | 497.8 | 2.59× faster |
| atleast 1d | 3 elements | 229.5 | 88.5 | 2.59× faster |
| pow | 3 elements | 275.5 | 106.2 | 2.59× faster |
| sqrt | 3 elements | 230.7 | 88.8 | 2.60× faster |
| power | 3 elements | 275.8 | 106.1 | 2.60× faster |
| 2D vector absolute value | pre-existing rows | 241.0 | 92.4 | 2.61× faster |
| logical or | 1,024 elements | 998.9 | 382.5 | 2.61× faster |
| linspace: dtype=int64 | 512 samples | 4,050.0 | 1,550.0 | 2.61× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 302.5 | 115.5 | 2.62× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,750.0 | 4,480.0 | 2.62× faster |
| column stack | 1,024 elements | 2,272.5 | 865.0 | 2.63× faster |
| logical xor | 1,024 elements | 910.3 | 346.3 | 2.63× faster |
| integer pow | 1,024 elements, int64 | 1,290.8 | 490.6 | 2.63× faster |
| Output reuse: sin | 512 × 3, float64 | 4,530.0 | 1,720.0 | 2.63× faster |
| transpose | 16 × 64 | 282.0 | 106.5 | 2.65× faster |
| atleast 1d | 1,024 elements | 232.0 | 87.5 | 2.65× faster |
| variable-count repeat | 8 elements, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| variable-count repeat | 8 elements, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 2,400.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| Arguments: tobytes order | 512 × 3, float64 | 960.0 | 360.0 | 2.67× faster |
| negative | 3 elements | 238.2 | 89.3 | 2.67× faster |
| transpose | 1 × 3 | 284.5 | 106.5 | 2.67× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,240.0 | 1,210.0 | 2.68× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 5,600.0 | 2.68× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,450.0 | 2,400.0 | 2.69× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,450.0 | 2,400.0 | 2.69× faster |
| integer true divide | 1,024 elements, int64 | 1,665.7 | 618.7 | 2.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| integer divide | 1,024 elements, int64 | 1,666.7 | 618.8 | 2.69× faster |
| sinh | 1,024 elements | 4,921.5 | 1,826.5 | 2.69× faster |
| add | 3 elements | 257.2 | 95.3 | 2.70× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,170.0 | 2,650.0 | 2.71× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,100.0 | 2.71× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 4,100.0 | 2.71× faster |
| reshape | 3 elements | 472.5 | 174.5 | 2.71× faster |
| integer floor divide | 1,024 elements, int64 | 1,395.3 | 514.9 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| Array method: max | 3 elements | 380.4 | 139.8 | 2.72× faster |
| sum method: out | 8 × 4 × 3, float64 | 980.0 | 360.0 | 2.72× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,350.0 | 2.72× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 2,200.0 | 2.73× faster |
| ceil | 3 elements | 235.2 | 86.2 | 2.73× faster |
| Array method: min | 3 elements | 380.2 | 139.3 | 2.73× faster |
| integer remainder | 1,024 elements, int64 | 1,394.9 | 510.8 | 2.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 950.0 | 2.74× faster |
| integer operator.power | 1,024 elements, int64 | 1,305.5 | 476.6 | 2.74× faster |
| Array method: prod | 3 elements | 442.5 | 161.5 | 2.74× faster |
| floor | 3 elements | 235.1 | 85.8 | 2.74× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 5,400.0 | 2.74× faster |
| intp | scalar 3 | 204.5 | 74.5 | 2.74× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,650.0 | 600.0 | 2.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 800.0 | 2.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| in-place floor divide | 3 elements | 550.0 | 200.0 | 2.75× faster |
| Arguments: reshape copy | 512 × 3, float64 | 990.0 | 360.0 | 2.75× faster |
| integer operator.positive | 3 elements, int64 | 246.7 | 89.6 | 2.75× faster |
| int64 | scalar 1,024 | 208.0 | 75.5 | 2.75× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 3,300.0 | 2.76× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,455.0 | 2,700.0 | 2.76× faster |
| int64 | scalar 3 | 207.5 | 75.0 | 2.77× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 430.0 | 155.0 | 2.77× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,345.0 | 4,085.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| integer operator.invert | 3 elements, int64 | 250.6 | 90.2 | 2.78× faster |
| 3D vector unary plus | pre-existing rows | 248.5 | 89.3 | 2.78× faster |
| operator.floordiv | 1,024 elements | 1,412.5 | 507.0 | 2.79× faster |
| integer mod | 1,024 elements, int64 | 1,393.4 | 500.1 | 2.79× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 920.0 | 330.0 | 2.79× faster |
| empty like | 1,024 elements | 325.0 | 116.5 | 2.79× faster |
| nonzero | 3 elements | 391.0 | 140.0 | 2.79× faster |
| subtract | 3 elements | 255.8 | 91.5 | 2.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 250.0 | 2.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 250.0 | 2.80× faster |
| intp | scalar 1,024 | 210.0 | 75.0 | 2.80× faster |
| multiply | 3 elements | 255.5 | 91.2 | 2.80× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,685.5 | 601.4 | 2.80× faster |
| 2D vector unary plus | pre-existing rows | 250.3 | 89.3 | 2.80× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,250.0 | 3,300.0 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,700.0 | 5,600.0 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,700.0 | 5,600.0 | 2.80× faster |
| integer operator.negative | 3 elements, int64 | 251.2 | 89.6 | 2.80× faster |
| arange | 3 elements | 266.3 | 94.6 | 2.82× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 5,000.0 | 2.82× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,406.2 | 498.5 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,800.0 | 5,600.0 | 2.82× faster |
| sign | 1,024 elements | 943.4 | 334.2 | 2.82× faster |
| linspace: endpoint=False | 512 samples | 2,830.0 | 1,000.0 | 2.83× faster |
| Array method: sum | 1,024 elements | 579.9 | 204.8 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,300.0 | 5,400.0 | 2.83× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,950.0 | 2,100.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 850.0 | 300.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 850.0 | 300.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 850.0 | 300.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 850.0 | 300.0 | 2.83× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,060.0 | 1,080.0 | 2.83× faster |
| frombuffer.offset | 3 elements | 338.0 | 119.0 | 2.84× faster |
| allclose | 1,024 elements | 11,957.5 | 4,206.5 | 2.84× faster |
| unravel index | 1,024 elements | 1,942.0 | 683.0 | 2.84× faster |
| array equiv | 1,024 elements | 1,425.5 | 501.0 | 2.85× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,700.0 | 2,000.0 | 2.85× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,400.0 | 5,400.0 | 2.85× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,400.0 | 5,400.0 | 2.85× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,700.0 | 5,500.0 | 2.85× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,000.0 | 2,100.0 | 2.86× faster |
| Output reuse: minimum | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Output reuse: less | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 699.9 | 2.86× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,300.0 | 5,000.0 | 2.86× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,200.0 | 2.86× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,300.0 | 2,200.0 | 2.86× faster |
| integer operator.absolute | 3 elements, int64 | 250.0 | 87.3 | 2.86× faster |
| diag | 32 elements | 961.0 | 335.0 | 2.87× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,350.0 | 5,350.0 | 2.87× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,100.0 | 2.87× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,100.0 | 2.87× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,226.5 | 3,909.0 | 2.87× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,360.0 | 820.0 | 2.88× faster |
| frombuffer.offset | 1,024 elements | 342.5 | 119.0 | 2.88× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,050.0 | 2,100.0 | 2.88× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| diagonal | 1 × 3 | 459.5 | 159.0 | 2.89× faster |
| matmul | 1,024 elements | 900.9 | 311.7 | 2.89× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 3,700.0 | 2.89× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,700.0 | 2.89× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 525.6 | 181.4 | 2.90× faster |
| log2 | 1,024 elements | 3,112.0 | 1,074.0 | 2.90× faster |
| Array method: any | 3 elements | 732.0 | 252.5 | 2.90× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,800.0 | 2,000.0 | 2.90× faster |
| Output reuse: var | 512 × 3, float64 | 13,340.0 | 4,600.0 | 2.90× faster |
| 2D vector addition | indexed row, tuple as right operand | 530.0 | 182.4 | 2.91× faster |
| array equiv | 3 elements | 1,040.5 | 358.0 | 2.91× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,480.0 | 1,540.0 | 2.91× faster |
| log | 1,024 elements | 3,141.5 | 1,079.0 | 2.91× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 600.0 | 2.92× faster |
| fliplr | 1,024 elements | 267.5 | 91.5 | 2.92× faster |
| array equal | 1,024 elements | 1,289.5 | 441.0 | 2.92× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,395.0 | 4,570.0 | 2.93× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,350.0 | 800.0 | 2.94× faster |
| 2D vector addition | indexed row, tuple as left operand | 515.5 | 175.4 | 2.94× faster |
| linalg.norm | 1,024 elements | 1,206.0 | 410.2 | 2.94× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 1,700.0 | 2.94× faster |
| fliplr | 3 elements | 266.5 | 90.5 | 2.94× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 560.0 | 190.0 | 2.95× faster |
| divmod | 3 elements | 574.3 | 194.8 | 2.95× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,950.0 | 1,000.0 | 2.95× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,050.0 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,200.0 | 2,100.0 | 2.95× faster |
| Output reuse: log | 512 × 3, float64 | 4,520.0 | 1,530.0 | 2.95× faster |
| 3D vector addition | indexed row, tuple as right operand | 545.4 | 184.4 | 2.96× faster |
| outer | 1,024 elements | 7,240.5 | 2,446.5 | 2.96× faster |
| Output reuse: maximum | 8 × 3, float64 | 400.0 | 135.0 | 2.96× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,060.0 | 2,380.0 | 2.97× faster |
| log1p | 1,024 elements | 4,851.0 | 1,634.0 | 2.97× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,800.0 | 1,950.0 | 2.97× faster |
| Arguments: index range | 8 × 3, float64 | 1,250.0 | 420.0 | 2.98× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,150.0 | 2.98× faster |
| diagonal | 32 × 32 | 475.0 | 159.5 | 2.98× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,850.0 | 2,300.0 | 2.98× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 530.3 | 177.8 | 2.98× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 549.0 | 183.7 | 2.99× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,340.0 | 4,460.0 | 2.99× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,415.0 | 4,480.0 | 2.99× faster |
| atleast 2d | 1,024 elements | 401.5 | 134.0 | 3.00× faster |
| where(condition): 2d | 512 × 2 | 4,495.0 | 1,500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 899.9 | 300.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 899.9 | 300.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,950.0 | 650.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,650.0 | 550.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 300.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 300.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 300.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 300.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 300.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 300.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 300.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 300.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 300.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 300.0 | 3.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 300.0 | 3.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 100.0 | 3.00× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 750.0 | 250.0 | 3.00× faster |
| Arguments: reshape copy | 8 × 3, float64 | 690.0 | 230.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,600.1 | 2,200.0 | 3.00× faster |
| array equal | 3 elements | 894.0 | 297.5 | 3.01× faster |
| atleast 2d | 3 elements | 405.0 | 134.5 | 3.01× faster |
| clip | 1,024 elements | 1,919.8 | 636.4 | 3.02× faster |
| Arguments: var correction | 512 × 3, float64 | 13,510.0 | 4,470.0 | 3.02× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,040.0 | 1,335.0 | 3.03× faster |
| squeeze | 1 × 3 | 250.0 | 82.5 | 3.03× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 530.6 | 174.9 | 3.03× faster |
| arctan2 | 1,024 elements | 8,660.3 | 2,853.9 | 3.03× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 532.8 | 175.4 | 3.04× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 547.7 | 179.5 | 3.05× faster |
| Array method: astype | 1,024 elements | 630.3 | 206.5 | 3.05× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 552.0 | 180.8 | 3.05× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,620.0 | 530.0 | 3.06× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 522.4 | 170.8 | 3.06× faster |
| 2D vector addition | existing row, tuple as right operand | 418.9 | 136.4 | 3.07× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| Output reuse: not equal | 8 × 3, float64 | 400.0 | 130.0 | 3.08× faster |
| Output reuse: greater | 8 × 3, float64 | 400.0 | 130.0 | 3.08× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 519.2 | 168.6 | 3.08× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 554.9 | 180.0 | 3.08× faster |
| sort | 3 elements, non-monotonic | 567.0 | 183.5 | 3.09× faster |
| 3D vector addition | indexed row, tuple as left operand | 547.7 | 177.2 | 3.09× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 1,100.0 | 3.09× faster |
| 3D vector negation | pre-existing rows | 255.7 | 82.7 | 3.09× faster |
| isneginf | 1,024 elements | 1,277.0 | 412.5 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,000.0 | 3.10× faster |
| Output reuse: clip | 8 × 3, float64 | 1,240.0 | 400.0 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,900.0 | 1,900.0 | 3.11× faster |
| Output reuse: std | 512 × 3, float64 | 13,850.0 | 4,460.0 | 3.11× faster |
| Output reuse: round | 512 × 3, float64 | 870.0 | 280.0 | 3.11× faster |
| random.rand | 1,024 elements | 3,776.0 | 1,214.5 | 3.11× faster |
| 3D vector addition | existing row, tuple as right operand | 440.8 | 141.7 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| Output reuse: logical not | 512 × 3, float64 | 840.0 | 270.0 | 3.11× faster |
| squared distance | 1,024 elements | 1,356.5 | 435.6 | 3.11× faster |
| 3D vector addition | pre-existing rows | 267.6 | 85.8 | 3.12× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 700.0 | 3.14× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,150.0 | 999.9 | 3.15× faster |
| Output reuse: equal | 8 × 3, float64 | 410.0 | 130.0 | 3.15× faster |
| Output reuse: less equal | 8 × 3, float64 | 410.0 | 130.0 | 3.15× faster |
| Output reuse: greater equal | 8 × 3, float64 | 410.0 | 130.0 | 3.15× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,240.0 | 710.0 | 3.15× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,210.0 | 700.0 | 3.16× faster |
| vstack | 1,024 elements | 1,874.5 | 592.5 | 3.16× faster |
| 2D vector negation | pre-existing rows | 258.5 | 81.7 | 3.16× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,650.0 | 2,100.0 | 3.17× faster |
| 2D vector subtraction | existing row, tuple as right operand | 424.5 | 134.0 | 3.17× faster |
| diag | 3 elements | 737.0 | 232.5 | 3.17× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 546.6 | 172.4 | 3.17× faster |
| 2D vector addition | pre-existing rows | 267.3 | 84.3 | 3.17× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,080.0 | 340.0 | 3.18× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 546.1 | 171.7 | 3.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,700.0 | 2,100.0 | 3.19× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,330.0 | 730.0 | 3.19× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,820.0 | 570.0 | 3.19× faster |
| eye | 32 × 32 | 1,016.5 | 318.0 | 3.20× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,670.0 | 1,460.0 | 3.20× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 500.0 | 3.20× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 250.0 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 250.0 | 3.20× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 570.0 | 3.21× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,750.0 | 2,100.0 | 3.21× faster |
| 2D vector addition | existing row, tuple as left operand | 419.1 | 129.9 | 3.23× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,550.0 | 1,100.0 | 3.23× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,260.0 | 700.0 | 3.23× faster |
| 3D vector subtraction | pre-existing rows | 266.8 | 82.6 | 3.23× faster |
| Arguments: fromiter count | 512 Python integers | 7,050.0 | 2,180.0 | 3.23× faster |
| 2D vector subtraction | existing row, tuple as left operand | 423.3 | 130.4 | 3.25× faster |
| random.rand | 3 elements | 400.0 | 123.0 | 3.25× faster |
| determinant | 32 × 32 | 6,415.3 | 1,970.5 | 3.26× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 432.8 | 132.8 | 3.26× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,400.0 | 1,350.0 | 3.26× faster |
| linalg.det | 32 × 32 | 6,417.6 | 1,966.7 | 3.26× faster |
| Output reuse: positive | 512 × 3, float64 | 800.0 | 245.0 | 3.27× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,060.0 | 4,305.0 | 3.27× faster |
| trace | 32 × 32 | 712.0 | 218.0 | 3.27× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,250.0 | 6,200.0 | 3.27× faster |
| 3D vector subtraction | existing row, tuple as right operand | 445.1 | 136.0 | 3.27× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,190.0 | 4,320.0 | 3.28× faster |
| Arguments: std correction | 512 × 3, float64 | 14,180.0 | 4,310.0 | 3.29× faster |
| Arguments: searchsorted right | 8 elements | 660.0 | 200.0 | 3.30× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,950.0 | 1,800.0 | 3.31× faster |
| matmul | 3 elements | 474.7 | 143.5 | 3.31× faster |
| 2D vector subtraction | pre-existing rows | 268.7 | 81.2 | 3.31× faster |
| fromiter | 1,024 elements | 13,622.0 | 4,101.5 | 3.32× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,300.0 | 4,000.0 | 3.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 450.0 | 3.33× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 6,000.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| in-place bitwise or | 3 elements | 500.0 | 150.0 | 3.33× faster |
| Arguments: take clip | 8 × 3, float64 | 700.0 | 210.0 | 3.33× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,050.0 | 2,110.0 | 3.34× faster |
| eye | 2 × 2 | 731.0 | 218.5 | 3.35× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,540.0 | 460.0 | 3.35× faster |
| 3D vector component-wise multiplication | pre-existing rows | 273.0 | 81.5 | 3.35× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 435.5 | 129.5 | 3.36× faster |
| operator.matmul | 1,024 elements | 933.5 | 277.5 | 3.36× faster |
| 3D vector addition | existing row, tuple as left operand | 444.7 | 132.1 | 3.37× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 950.0 | 3.37× faster |
| Output reuse: hypot | 8 × 3, float64 | 455.0 | 135.0 | 3.37× faster |
| dot | 1,024 elements | 810.1 | 240.2 | 3.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,050.0 | 1,200.0 | 3.38× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 799.9 | 3.38× faster |
| 2D vector component-wise multiplication | pre-existing rows | 271.4 | 80.2 | 3.38× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,200.0 | 3,900.0 | 3.38× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 440.0 | 130.0 | 3.38× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 424.9 | 125.4 | 3.39× faster |
| count nonzero | 1,024 elements | 591.5 | 174.5 | 3.39× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 458.1 | 135.0 | 3.39× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,345.0 | 690.0 | 3.40× faster |
| cumprod | 1,024 elements | 4,305.3 | 1,266.8 | 3.40× faster |
| random.uniform | 1,024 elements | 4,592.0 | 1,351.0 | 3.40× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| Arguments: index tuple | 8 × 3, float64 | 920.0 | 270.0 | 3.41× faster |
| Arguments: index tuple | 512 × 3, float64 | 920.0 | 270.0 | 3.41× faster |
| 3D vector subtraction | existing row, tuple as left operand | 451.1 | 132.3 | 3.41× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 449.1 | 131.7 | 3.41× faster |
| Arguments: unique equal nan | 512 elements | 7,760.0 | 2,270.0 | 3.42× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,050.0 | 3.43× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 700.0 | 3.43× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 420.3 | 122.4 | 3.43× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,585.0 | 460.0 | 3.45× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 450.0 | 130.0 | 3.46× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 450.0 | 130.0 | 3.46× faster |
| Output reuse: left shift | 8 × 3, int64 | 450.0 | 130.0 | 3.46× faster |
| Output reuse: right shift | 8 × 3, int64 | 450.0 | 130.0 | 3.46× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,250.0 | 360.0 | 3.47× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 950.0 | 3.47× faster |
| positive | 1,024 elements | 635.0 | 182.4 | 3.48× faster |
| diff | 3 elements | 1,307.5 | 375.5 | 3.48× faster |
| vecdot | 3 elements | 434.0 | 124.5 | 3.49× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,255.0 | 360.0 | 3.49× faster |
| column stack | 3 elements | 1,299.5 | 372.0 | 3.49× faster |
| integer true divide | 3 elements, int64 | 526.0 | 150.4 | 3.50× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,150.0 | 900.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,600.0 | 1,600.0 | 3.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise and | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise xor | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place left shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place right shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 480.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 799.9 | 3.50× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,220.0 | 1,205.0 | 3.50× faster |
| inner | 1,024 elements | 970.5 | 277.0 | 3.50× faster |
| integer divide | 3 elements, int64 | 526.0 | 150.1 | 3.50× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,605.0 | 1,310.0 | 3.52× faster |
| vstack | 3 elements | 1,394.5 | 396.5 | 3.52× faster |
| Output reuse: mean | 512 × 3, float64 | 5,320.0 | 1,510.0 | 3.52× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,400.0 | 2,950.0 | 3.53× faster |
| trace | 1 × 3 | 693.5 | 196.5 | 3.53× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,000.0 | 1,700.0 | 3.53× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 449.6 | 127.3 | 3.53× faster |
| sin | 1,024 elements | 4,095.4 | 1,158.7 | 3.53× faster |
| diff | 1,024 elements | 1,576.5 | 445.0 | 3.54× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,920.0 | 540.0 | 3.56× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 443.3 | 124.2 | 3.57× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,750.0 | 490.0 | 3.57× faster |
| cross | 1,024 × 3 | 16,847.5 | 4,713.3 | 3.57× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 899.9 | 250.0 | 3.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 250.0 | 3.60× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 250.0 | 3.60× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 250.0 | 3.60× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 250.0 | 3.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,000.0 | 3.60× faster |
| Arguments: take wrap | 8 × 3, float64 | 720.0 | 200.0 | 3.60× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,980.0 | 1,100.0 | 3.62× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,500.0 | 2,900.0 | 3.62× faster |
| Output reuse: prod | 512 × 3, float64 | 3,840.0 | 1,060.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 1,350.0 | 3.63× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 447.8 | 123.3 | 3.63× faster |
| ravel multi index | 3 elements | 631.0 | 172.5 | 3.66× faster |
| arcsinh | 1,024 elements | 6,709.0 | 1,832.0 | 3.66× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,760.0 | 480.0 | 3.67× faster |
| Array protocol: iter | 1,024 int64 elements | 19,294.0 | 5,232.3 | 3.69× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,950.0 | 800.0 | 3.69× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,810.0 | 2,660.0 | 3.69× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,626.5 | 5,303.2 | 3.70× faster |
| squared length | 1,024 elements | 858.2 | 231.7 | 3.70× faster |
| take | 3 elements | 622.5 | 168.0 | 3.71× faster |
| Output reuse: argmin | 8 × 3, float64 | 630.0 | 170.0 | 3.71× faster |
| meshgrid | two 32-element vectors | 7,097.5 | 1,914.0 | 3.71× faster |
| Arguments: astype dtype | 512 × 3, float64 | 890.0 | 240.0 | 3.71× faster |
| Array protocol: iter | 3 int64 elements | 384.0 | 103.5 | 3.71× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,600.0 | 700.0 | 3.71× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 1,050.0 | 3.71× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,342.4 | 361.4 | 3.71× faster |
| all | 1,024 elements | 1,596.4 | 428.2 | 3.73× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 268.0 | 71.5 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 750.0 | 200.0 | 3.75× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 750.0 | 200.0 | 3.75× faster |
| Output reuse: argmax | 8 × 3, float64 | 640.0 | 170.0 | 3.76× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 1,300.0 | 3.77× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,470.0 | 920.0 | 3.77× faster |
| Arguments: ones like shape | 8 × 3, float64 | 830.0 | 220.0 | 3.77× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,650.0 | 700.0 | 3.79× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,700.0 | 1,500.0 | 3.80× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 950.0 | 250.0 | 3.80× faster |
| distance | 1,024 elements | 1,803.3 | 474.5 | 3.80× faster |
| rollaxis | 1 × 3 | 511.5 | 134.5 | 3.80× faster |
| stack | 1,024 elements | 1,904.9 | 497.0 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| where | 3 elements | 485.7 | 126.7 | 3.83× faster |
| rollaxis | 16 × 64 | 516.5 | 134.5 | 3.84× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,310.0 | 340.0 | 3.85× faster |
| Arguments: take clip | 512 × 3, float64 | 3,700.0 | 960.0 | 3.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 810.0 | 210.0 | 3.86× faster |
| Arguments: full like shape | 8 × 3, float64 | 810.0 | 210.0 | 3.86× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,670.0 | 1,210.0 | 3.86× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,560.0 | 1,440.0 | 3.86× faster |
| integer operator.matmul | 3 elements, int64 | 471.2 | 122.0 | 3.86× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,250.0 | 1,100.0 | 3.86× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,415.0 | 1,660.0 | 3.86× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,280.0 | 330.0 | 3.88× faster |
| identity | 32 × 32 | 1,338.0 | 344.5 | 3.88× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,640.0 | 420.0 | 3.90× faster |
| rad2deg | 1,024 elements | 1,195.8 | 305.5 | 3.91× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,350.0 | 600.0 | 3.92× faster |
| degrees | 1,024 elements | 1,196.4 | 305.4 | 3.92× faster |
| broadcast arrays | 3 elements | 823.0 | 210.0 | 3.92× faster |
| argmax | 1,024 elements | 1,229.0 | 313.5 | 3.92× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,650.0 | 420.0 | 3.93× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,150.0 | 800.0 | 3.94× faster |
| Output reuse: stack | 8 × 3, float64 | 1,595.0 | 405.0 | 3.94× faster |
| interp.unordered | 1,024 elements | 41,934.5 | 10,633.0 | 3.94× faster |
| full like | 3 elements | 620.5 | 157.0 | 3.95× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,110.0 | 280.0 | 3.96× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,110.0 | 280.0 | 3.96× faster |
| broadcast arrays | 1,024 elements | 829.5 | 209.0 | 3.97× faster |
| isposinf | 1,024 elements | 1,644.0 | 412.5 | 3.99× faster |
| integer operator.true divide | 3 elements, int64 | 535.1 | 133.8 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 799.9 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 799.9 | 200.0 | 4.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 900.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 200.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 250.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 800.0 | 200.0 | 4.00× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,890.0 | 470.0 | 4.02× faster |
| interp.unordered | 3 elements | 637.5 | 158.0 | 4.03× faster |
| unique: return index | 512 elements | 13,140.0 | 3,250.0 | 4.04× faster |
| Array protocol: repr | 1,024 int64 elements | 16,195.0 | 3,998.8 | 4.05× faster |
| flatnonzero | 3 elements | 772.5 | 190.5 | 4.06× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,360.0 | 1,320.0 | 4.06× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,590.0 | 390.0 | 4.08× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,445.0 | 1,330.0 | 4.09× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 860.0 | 210.0 | 4.10× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 900.0 | 4.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 900.0 | 4.11× faster |
| ix  | 1,024 elements | 1,481.3 | 359.8 | 4.12× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,650.0 | 400.0 | 4.12× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| sin out | 512 elements | 2,730.0 | 660.0 | 4.14× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 870.0 | 210.0 | 4.14× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 580.0 | 140.0 | 4.14× faster |
| broadcast shapes | 1,024 elements | 824.5 | 199.0 | 4.14× faster |
| moveaxis | 1 × 3 | 1,728.0 | 416.5 | 4.15× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,800.0 | 3,300.0 | 4.18× faster |
| ix  | 3 elements | 1,455.1 | 347.3 | 4.19× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| moveaxis | 16 × 64 | 1,749.0 | 416.0 | 4.20× faster |
| cumsum | 1,024 elements | 4,231.0 | 1,001.5 | 4.22× faster |
| full | 3 elements | 484.5 | 114.5 | 4.23× faster |
| broadcast shapes | 3 elements | 846.0 | 199.5 | 4.24× faster |
| Array protocol: contains | 1,024 int64 elements | 1,101.7 | 259.6 | 4.24× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 850.0 | 200.0 | 4.25× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 850.0 | 200.0 | 4.25× faster |
| ptp | 1,024 elements | 1,572.5 | 370.0 | 4.25× faster |
| hypot | 1,024 elements | 3,030.2 | 712.3 | 4.25× faster |
| identity | 2 × 2 | 1,041.0 | 244.5 | 4.26× faster |
| vecdot | 1,024 elements | 881.5 | 207.0 | 4.26× faster |
| around | 1,024 elements | 886.0 | 208.0 | 4.26× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,800.0 | 420.0 | 4.29× faster |
| interp | 3 elements | 656.0 | 152.5 | 4.30× faster |
| searchsorted | 3 elements | 603.0 | 140.0 | 4.31× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 600.0 | 4.33× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 780.0 | 180.0 | 4.33× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,130.0 | 260.0 | 4.35× faster |
| Array method: sum | 3 elements | 379.6 | 87.3 | 4.35× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 3,100.0 | 4.35× faster |
| log10 | 1,024 elements | 4,711.0 | 1,077.0 | 4.37× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| Array method: mean | 1,024 elements | 1,555.5 | 355.5 | 4.38× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,195.0 | 500.0 | 4.39× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,625.0 | 370.0 | 4.39× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 500.0 | 4.40× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.0 | 480.0 | 4.42× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,550.0 | 350.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| argmax | 3 elements | 679.0 | 153.0 | 4.44× faster |
| stack | 3 elements | 1,354.6 | 304.4 | 4.45× faster |
| operator.matmul | 3 elements | 486.0 | 109.0 | 4.46× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,825.0 | 1,530.0 | 4.46× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 650.0 | 4.46× faster |
| 2D vector cross product | pre-existing rows | 313.9 | 70.2 | 4.47× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,350.0 | 300.0 | 4.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 200.0 | 4.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 200.0 | 4.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 200.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 400.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 900.0 | 200.0 | 4.50× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.0 | 470.0 | 4.51× faster |
| hstack | 1,024 elements | 1,427.9 | 316.4 | 4.51× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,070.0 | 6,880.0 | 4.52× faster |
| round | 1,024 elements | 818.4 | 180.9 | 4.52× faster |
| repeat | 3 elements | 588.5 | 130.0 | 4.53× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,770.0 | 390.0 | 4.54× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,480.0 | 6,895.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| nansum | 1,024 elements, finite/NaN | 4,377.0 | 952.5 | 4.60× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,750.0 | 380.0 | 4.61× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 650.0 | 4.62× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,800.0 | 6,000.0 | 4.63× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,390.0 | 300.0 | 4.63× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| Array method: all | 3 elements | 638.1 | 136.5 | 4.67× faster |
| ravel multi index | 1,024 elements | 3,672.5 | 780.0 | 4.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,180.0 | 460.0 | 4.74× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,560.0 | 540.0 | 4.74× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,570.0 | 540.0 | 4.76× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,620.0 | 340.0 | 4.76× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,525.0 | 320.0 | 4.77× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,890.0 | 2,070.0 | 4.78× faster |
| std | 1,024 elements | 5,928.5 | 1,240.5 | 4.78× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,530.0 | 5,935.0 | 4.81× faster |
| Array method: any | 1,024 elements | 1,213.5 | 251.5 | 4.83× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 350.0 | 4.86× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,890.0 | 2,030.0 | 4.87× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,400.0 | 900.0 | 4.89× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,200.0 | 450.0 | 4.89× faster |
| fabs | 1,024 elements | 1,537.0 | 312.5 | 4.92× faster |
| Output reuse: round | 8 × 3, float64 | 640.0 | 130.0 | 4.92× faster |
| zeros like: dtype=int | 512 elements | 890.0 | 180.0 | 4.94× faster |
| zeros like: dtype=float | 512 elements | 890.0 | 180.0 | 4.94× faster |
| Output reuse: stack | 512 × 3, float64 | 4,455.0 | 900.0 | 4.95× faster |
| argmin | 3 elements | 668.5 | 135.0 | 4.95× faster |
| inner | 3 elements | 532.0 | 106.5 | 5.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,550.0 | 310.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,000.0 | 200.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,500.0 | 1,100.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place left shift | 3 elements | 500.0 | 100.0 | 5.00× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,145.0 | 5,000.0 | 5.03× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,755.0 | 945.0 | 5.03× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,205.0 | 5,000.0 | 5.04× faster |
| nonzero | 1,024 elements | 2,967.5 | 586.5 | 5.06× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,230.0 | 440.0 | 5.07× faster |
| sum | 1,024 elements | 1,074.8 | 211.8 | 5.07× faster |
| expand dims | 1,024 elements | 1,063.5 | 208.5 | 5.10× faster |
| zeros like | 1,024 elements | 847.0 | 165.6 | 5.11× faster |
| expand dims | 3 elements | 1,072.5 | 209.5 | 5.12× faster |
| zeros like: dtype=bool | 512 elements | 820.0 | 160.0 | 5.12× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,440.0 | 280.0 | 5.14× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 6,700.0 | 1,300.0 | 5.15× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,495.0 | 1,060.0 | 5.18× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,835.0 | 4,970.0 | 5.20× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 1,000.0 | 5.20× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,600.0 | 500.0 | 5.20× faster |
| argsort | 3 elements, non-monotonic | 781.0 | 150.0 | 5.21× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,920.0 | 560.0 | 5.21× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,460.0 | 280.0 | 5.21× faster |
| flatnonzero | 1,024 elements | 3,365.0 | 642.5 | 5.24× faster |
| Output reuse: amin | 8 × 3, float64 | 1,310.0 | 250.0 | 5.24× faster |
| Output reuse: amax | 8 × 3, float64 | 1,310.0 | 250.0 | 5.24× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,925.0 | 4,940.0 | 5.25× faster |
| broadcast to | 1,024 elements | 1,520.0 | 288.0 | 5.28× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| zeros like: dtype=float | 8 elements | 740.0 | 140.0 | 5.29× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,540.0 | 5,020.0 | 5.29× faster |
| broadcast to | 3 elements | 1,515.5 | 286.0 | 5.30× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,650.0 | 500.0 | 5.30× faster |
| 3D vector dot product | pre-existing rows | 382.5 | 72.0 | 5.31× faster |
| amin | 1,024 elements | 970.6 | 182.3 | 5.32× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,690.0 | 5,010.0 | 5.33× faster |
| array | 1,024 elements | 21,007.0 | 3,941.0 | 5.33× faster |
| amax | 1,024 elements | 972.5 | 182.4 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,600.0 | 300.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,600.0 | 300.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,600.0 | 300.0 | 5.33× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,350.0 | 1,000.0 | 5.35× faster |
| zeros like: dtype=bool | 8 elements | 750.0 | 140.0 | 5.36× faster |
| meshgrid | two 3-element vectors | 6,469.0 | 1,207.5 | 5.36× faster |
| dot | 3 elements | 389.3 | 72.5 | 5.37× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.38× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,880.0 | 4,970.0 | 5.41× faster |
| 2D vector dot product | pre-existing rows | 383.7 | 70.8 | 5.42× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| around | 3 elements | 676.0 | 124.5 | 5.43× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,395.0 | 625.0 | 5.43× faster |
| interp | 1,024 elements | 4,780.0 | 876.0 | 5.46× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,120.0 | 4,970.0 | 5.46× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,100.0 | 1,300.0 | 5.46× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,500.0 | 820.0 | 5.49× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,650.0 | 300.0 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,650.0 | 300.0 | 5.50× faster |
| zeros like: dtype=int | 8 elements | 770.0 | 140.0 | 5.50× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,420.0 | 620.0 | 5.52× faster |
| split | 1,024 elements | 4,239.5 | 763.0 | 5.56× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,670.0 | 300.0 | 5.57× faster |
| array split | 1,024 elements | 3,860.0 | 691.5 | 5.58× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 6,700.0 | 1,200.0 | 5.58× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 6,700.0 | 1,200.0 | 5.58× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 6,700.0 | 1,200.0 | 5.58× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 6,700.0 | 1,200.0 | 5.58× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 6,700.0 | 1,200.0 | 5.58× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 7,350.0 | 1,300.0 | 5.65× faster |
| Array method: mean | 3 elements | 1,342.0 | 237.0 | 5.66× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| split | 3 elements | 3,660.0 | 644.5 | 5.68× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,100.0 | 1,250.0 | 5.68× faster |
| argwhere | 1,024 elements | 3,986.5 | 701.1 | 5.69× faster |
| Output reuse: radians | 512 × 3, float64 | 1,650.0 | 290.0 | 5.69× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 14,800.0 | 2,600.0 | 5.69× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,400.0 | 420.0 | 5.71× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 1,050.0 | 5.71× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,300.0 | 2,500.0 | 5.72× faster |
| array split | 3 elements | 3,287.5 | 572.0 | 5.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,450.0 | 600.0 | 5.75× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,700.0 | 2,550.0 | 5.76× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 7,500.0 | 1,300.0 | 5.77× faster |
| radians | 1,024 elements | 1,195.9 | 207.1 | 5.77× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 900.0 | 5.78× faster |
| deg2rad | 1,024 elements | 1,197.5 | 206.8 | 5.79× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,500.0 | 5.80× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,860.0 | 320.0 | 5.81× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 600.0 | 5.83× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,050.0 | 1,200.0 | 5.88× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 900.0 | 5.89× faster |
| bincount | 1,024 elements | 1,539.5 | 260.5 | 5.91× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,100.0 | 1,200.0 | 5.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,100.0 | 1,200.0 | 5.92× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,300.0 | 1,400.0 | 5.93× faster |
| argmin | 1,024 elements | 1,204.5 | 203.0 | 5.93× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,910.0 | 490.0 | 5.94× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 850.0 | 6.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 850.0 | 6.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 7,200.0 | 1,200.0 | 6.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,200.0 | 1,200.0 | 6.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,200.0 | 1,200.0 | 6.00× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,280.0 | 380.0 | 6.00× faster |
| in-place mod | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place right shift | 3 elements | 600.0 | 100.0 | 6.00× faster |
| Output reuse: logical and | 8 × 3, float64 | 960.0 | 160.0 | 6.00× faster |
| searchsorted | 1,024 elements | 9,548.5 | 1,584.0 | 6.03× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 8,500.0 | 1,400.0 | 6.07× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 8,500.0 | 1,400.0 | 6.07× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,830.0 | 3,400.0 | 6.13× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,650.0 | 430.0 | 6.16× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,050.0 | 1,300.0 | 6.19× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 7,500.0 | 1,200.0 | 6.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 7,500.0 | 1,200.0 | 6.25× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 7,500.0 | 1,200.0 | 6.25× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 7,500.0 | 1,200.0 | 6.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,750.0 | 600.0 | 6.25× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,070.0 | 170.0 | 6.29× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,150.0 | 500.0 | 6.30× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,150.0 | 500.0 | 6.30× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,340.0 | 530.0 | 6.30× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,270.0 | 360.0 | 6.31× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 8,850.0 | 1,400.0 | 6.32× faster |
| round | 3 elements | 612.0 | 96.8 | 6.32× faster |
| Arguments: unique options | 512 elements | 20,755.0 | 3,280.0 | 6.33× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 7,600.0 | 1,200.0 | 6.33× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 7,600.0 | 1,200.0 | 6.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 7,600.0 | 1,200.0 | 6.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| Output reuse: prod | 8 × 3, float64 | 1,140.0 | 180.0 | 6.33× faster |
| ones like | 3 elements | 774.0 | 122.0 | 6.34× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 8,900.0 | 1,400.0 | 6.36× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 250.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 7,700.0 | 1,200.0 | 6.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 7,700.0 | 1,200.0 | 6.42× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 7,700.0 | 1,200.0 | 6.42× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 7,700.0 | 1,200.0 | 6.42× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 7,700.0 | 1,200.0 | 6.42× faster |
| random.randint | 1,024 elements | 8,092.0 | 1,259.5 | 6.42× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,570.0 | 400.0 | 6.42× faster |
| ptp | 3 elements | 1,321.0 | 205.5 | 6.43× faster |
| Output reuse: sum | 8 × 3, float64 | 1,190.0 | 185.0 | 6.43× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,100.0 | 1,100.0 | 6.45× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,100.0 | 1,100.0 | 6.45× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 7,750.0 | 1,200.0 | 6.46× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 7,800.0 | 1,200.0 | 6.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 7,800.0 | 1,200.0 | 6.50× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 7,800.0 | 1,200.0 | 6.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 7,800.0 | 1,200.0 | 6.50× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 7,800.0 | 1,200.0 | 6.50× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 7,800.0 | 1,200.0 | 6.50× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 7,800.0 | 1,200.0 | 6.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 7,800.0 | 1,200.0 | 6.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 7,800.0 | 1,200.0 | 6.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 7,800.0 | 1,200.0 | 6.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 7,800.0 | 1,200.0 | 6.50× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,040.0 | 160.0 | 6.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,300.0 | 350.0 | 6.57× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 7,900.0 | 1,200.0 | 6.58× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 7,900.0 | 1,200.0 | 6.58× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 7,900.0 | 1,200.0 | 6.58× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 500.0 | 6.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 500.0 | 6.60× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 7,950.0 | 1,200.0 | 6.62× faster |
| ones | 3 elements | 550.0 | 82.7 | 6.65× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 8,000.0 | 1,200.0 | 6.67× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 8,000.0 | 1,200.0 | 6.67× faster |
| diagflat | 32 elements | 2,554.0 | 383.0 | 6.67× faster |
| unique: return index | 8 elements | 2,735.0 | 410.0 | 6.67× faster |
| 3D vector squared length | pre-existing rows | 426.7 | 63.9 | 6.68× faster |
| prod | 3 elements | 896.0 | 134.0 | 6.69× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,700.0 | 1,300.0 | 6.69× faster |
| squared length | 3 elements | 428.6 | 63.9 | 6.71× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 700.0 | 6.71× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 700.0 | 6.71× faster |
| Output reuse: logical xor | 8 × 3, float64 | 940.0 | 140.0 | 6.71× faster |
| Output reuse: any | 8 × 3, float64 | 1,210.0 | 180.0 | 6.72× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,100.0 | 1,200.0 | 6.75× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,100.0 | 1,200.0 | 6.75× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 8,100.0 | 1,200.0 | 6.75× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 8,100.0 | 1,200.0 | 6.75× faster |
| Arguments: interp period | 8 elements | 5,875.0 | 870.0 | 6.75× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,490.0 | 220.0 | 6.77× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,150.0 | 1,200.0 | 6.79× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 6,800.0 | 1,000.0 | 6.80× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 6,800.1 | 1,000.0 | 6.80× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,200.0 | 1,200.0 | 6.83× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,200.0 | 1,200.0 | 6.83× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,200.0 | 1,200.0 | 6.83× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,200.0 | 1,200.0 | 6.83× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,200.0 | 1,200.0 | 6.83× faster |
| mean | 1,024 elements | 1,819.5 | 265.5 | 6.85× faster |
| Output reuse: logical or | 8 × 3, float64 | 960.0 | 140.0 | 6.86× faster |
| 2D vector squared length | pre-existing rows | 429.3 | 62.5 | 6.87× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,618.5 | 1,981.0 | 6.87× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,250.0 | 1,200.0 | 6.88× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,250.0 | 1,200.0 | 6.88× faster |
| isneginf | 3 elements | 827.0 | 119.5 | 6.92× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,770.0 | 400.0 | 6.92× faster |
| random.uniform | 3 elements | 1,063.5 | 153.0 | 6.95× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 600.0 | 7.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,500.0 | 499.9 | 7.00× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,830.0 | 260.0 | 7.04× faster |
| cumsum | 3 elements | 880.0 | 124.5 | 7.07× faster |
| outer | 3 elements | 1,224.5 | 172.5 | 7.10× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 19,200.0 | 2,700.0 | 7.11× faster |
| Output reuse: all | 8 × 3, float64 | 1,210.0 | 170.0 | 7.12× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,300.0 | 600.0 | 7.17× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 19,400.0 | 2,700.0 | 7.19× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 19,400.0 | 2,700.0 | 7.19× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 19,400.0 | 2,700.0 | 7.19× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,050.0 | 2,650.0 | 7.19× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 500.0 | 7.20× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 19,500.0 | 2,700.0 | 7.22× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 19,500.0 | 2,700.0 | 7.22× faster |
| tile | 1,024 elements | 2,229.5 | 308.0 | 7.24× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 8,000.0 | 1,100.0 | 7.27× faster |
| Output reuse: take | 8 × 3, float64 | 1,020.0 | 140.0 | 7.29× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,000.0 | 2,600.0 | 7.31× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,200.0 | 300.0 | 7.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 300.0 | 7.33× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 19,100.0 | 2,600.0 | 7.35× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,100.0 | 2,600.0 | 7.35× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,150.0 | 700.0 | 7.36× faster |
| Arguments: index memoryview | 8 × 3, float64 | 960.0 | 130.0 | 7.38× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 500.0 | 7.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 500.0 | 7.40× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,850.0 | 1,600.0 | 7.41× faster |
| any | 3 elements | 1,161.0 | 156.5 | 7.42× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,120.0 | 150.0 | 7.47× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 700.0 | 7.57× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,700.0 | 2,600.0 | 7.58× faster |
| zeros like | 3 elements | 680.4 | 89.7 | 7.59× faster |
| interp.periodic | 3 elements | 5,611.0 | 739.0 | 7.59× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,230.0 | 160.0 | 7.69× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,690.0 | 1,650.0 | 7.69× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,310.0 | 300.0 | 7.70× faster |
| linspace: dtype=float64 | 8 samples | 2,780.0 | 360.0 | 7.72× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,550.0 | 200.0 | 7.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,550.0 | 200.0 | 7.75× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,400.0 | 2,500.0 | 7.76× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,490.0 | 1,600.0 | 7.81× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,200.0 | 1,050.0 | 7.81× faster |
| Output reuse: isneginf | 8 × 3, float64 | 860.0 | 110.0 | 7.82× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,600.0 | 330.0 | 7.88× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,025.0 | 130.0 | 7.88× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,900.0 | 1,000.0 | 7.90× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,900.0 | 1,500.0 | 7.93× faster |
| hstack | 3 elements | 975.7 | 122.7 | 7.95× faster |
| diagflat | 3 elements | 2,244.5 | 282.0 | 7.96× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,630.0 | 330.0 | 7.97× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 200.0 | 8.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,200.0 | 900.0 | 8.00× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,565.0 | 1,570.0 | 8.00× faster |
| linspace: dtype=int64 | 8 samples | 3,220.0 | 400.0 | 8.05× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,900.0 | 360.0 | 8.06× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 8,100.0 | 999.9 | 8.10× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,300.0 | 1,000.0 | 8.30× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 300.0 | 8.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 300.0 | 8.33× faster |
| clip | 3 elements | 1,219.3 | 146.3 | 8.33× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,100.0 | 250.0 | 8.40× faster |
| cumprod | 3 elements | 795.9 | 94.3 | 8.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,550.0 | 300.0 | 8.50× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,290.0 | 150.0 | 8.60× faster |
| amax | 3 elements | 852.2 | 99.0 | 8.61× faster |
| amin | 3 elements | 853.0 | 98.9 | 8.62× faster |
| Output reuse: take | 512 × 3, float64 | 3,450.0 | 400.0 | 8.62× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,210.0 | 140.0 | 8.64× faster |
| linspace: dtype=bool | 8 samples | 2,980.0 | 340.0 | 8.76× faster |
| indices | 2 × 2 | 1,585.5 | 179.0 | 8.86× faster |
| linspace: endpoint=False | 8 samples | 2,405.0 | 270.0 | 8.91× faster |
| isposinf | 3 elements | 1,068.5 | 119.5 | 8.94× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 8,100.0 | 900.0 | 9.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 8,150.0 | 900.0 | 9.06× faster |
| 3D vector squared distance | pre-existing rows | 681.2 | 75.0 | 9.08× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,730.0 | 190.0 | 9.11× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 699.9 | 9.14× faster |
| squared distance | 3 elements | 687.9 | 75.1 | 9.16× faster |
| Output reuse: any | 512 × 3, float64 | 4,315.0 | 470.0 | 9.18× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 700.0 | 9.29× faster |
| sum | 3 elements | 876.1 | 94.2 | 9.30× faster |
| linspace | 1,024 elements | 3,149.3 | 338.6 | 9.30× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,770.0 | 190.0 | 9.32× faster |
| roll | 1,024 elements | 3,945.0 | 421.0 | 9.37× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 8,000.0 | 850.0 | 9.41× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 700.0 | 9.43× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,175.0 | 230.0 | 9.46× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 200.0 | 9.50× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,190.0 | 230.0 | 9.52× faster |
| 2D vector squared distance | pre-existing rows | 688.2 | 72.0 | 9.56× faster |
| linspace: retstep=True | 8 samples | 2,590.0 | 270.0 | 9.59× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,075.0 | 110.0 | 9.77× faster |
| distance | 3 elements | 1,099.2 | 110.8 | 9.92× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,895.0 | 790.0 | 9.99× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,000.0 | 900.0 | 10.00× faster |
| Output reuse: all | 512 × 3, float64 | 4,600.0 | 460.0 | 10.00× faster |
| 3D vector distance | pre-existing rows | 1,108.3 | 110.8 | 10.00× faster |
| 3D vector length (norm) | pre-existing rows | 781.7 | 77.4 | 10.10× faster |
| linalg.norm | 3 elements | 783.7 | 77.5 | 10.11× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 8,100.0 | 800.0 | 10.12× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,605.0 | 2,610.0 | 10.19× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,365.0 | 330.0 | 10.20× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,665.0 | 2,610.0 | 10.22× faster |
| 2D vector length (norm) | pre-existing rows | 778.9 | 75.8 | 10.28× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,750.0 | 170.0 | 10.29× faster |
| nansum | 3 elements, finite/NaN | 2,281.0 | 221.0 | 10.32× faster |
| 2D vector distance | pre-existing rows | 1,108.0 | 107.2 | 10.34× faster |
| any | 1,024 elements | 1,623.5 | 155.5 | 10.44× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,060.0 | 2,580.0 | 10.49× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,100.0 | 2,580.0 | 10.50× faster |
| determinant | 3 × 3 | 1,407.6 | 133.6 | 10.54× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,370.0 | 1,260.0 | 10.61× faster |
| linalg.det | 3 × 3 | 1,417.8 | 133.6 | 10.61× faster |
| mean | 3 elements | 1,579.5 | 147.5 | 10.71× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 7,500.0 | 700.0 | 10.71× faster |
| random.randint | 3 elements | 2,348.0 | 212.5 | 11.05× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,890.0 | 170.0 | 11.12× faster |
| all | 3 elements | 1,091.9 | 97.6 | 11.19× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 6,800.0 | 600.0 | 11.33× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 6,800.0 | 600.0 | 11.33× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,850.0 | 600.0 | 11.42× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 600.0 | 11.50× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 600.0 | 11.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 600.0 | 11.50× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,875.0 | 2,105.0 | 11.82× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,100.0 | 600.0 | 11.83× faster |
| Output reuse: mean | 8 × 3, float64 | 2,260.0 | 190.0 | 11.89× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,030.0 | 2,100.0 | 11.92× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,100.0 | 500.0 | 12.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,150.0 | 500.0 | 12.30× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,400.0 | 600.0 | 12.33× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,565.0 | 2,070.0 | 12.35× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,200.0 | 500.0 | 12.40× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,550.0 | 125.0 | 12.40× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,760.0 | 2,060.0 | 12.50× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,300.0 | 500.0 | 12.60× faster |
| unique: return counts | 8 elements | 4,820.0 | 380.0 | 12.68× faster |
| nanmin | 3 elements, finite/NaN | 1,620.5 | 126.5 | 12.81× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 7,700.0 | 600.0 | 12.83× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 7,800.0 | 600.0 | 13.00× faster |
| nanmax | 3 elements, finite/NaN | 1,589.5 | 121.5 | 13.08× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,600.0 | 500.0 | 13.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,600.0 | 500.0 | 13.20× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,300.0 | 400.0 | 13.25× faster |
| tile | 3 elements | 1,719.0 | 129.0 | 13.33× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,880.0 | 140.0 | 13.43× faster |
| Output reuse: var | 8 × 3, float64 | 5,240.0 | 390.0 | 13.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 200.0 | 13.50× faster |
| normalize | 3 elements | 1,208.9 | 88.7 | 13.63× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,500.0 | 400.0 | 13.75× faster |
| Output reuse: std | 8 × 3, float64 | 5,560.0 | 400.0 | 13.90× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,680.0 | 190.0 | 14.11× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,345.0 | 590.0 | 14.14× faster |
| 3D vector normalization | pre-existing rows | 1,253.7 | 88.3 | 14.20× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 400.0 | 14.25× faster |
| argwhere | 3 elements | 1,353.9 | 94.3 | 14.36× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,800.0 | 400.0 | 14.50× faster |
| 2D vector normalization | pre-existing rows | 1,249.7 | 85.5 | 14.62× faster |
| Array protocol: contains | 3 int64 elements | 870.4 | 59.5 | 14.63× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 7,350.0 | 500.0 | 14.70× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 400.0 | 15.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,000.0 | 600.0 | 15.00× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,275.0 | 480.0 | 15.16× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,100.0 | 400.0 | 15.25× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,100.0 | 400.0 | 15.25× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,605.0 | 1,940.0 | 15.26× faster |
| linspace | 3 elements | 2,437.5 | 158.0 | 15.43× faster |
| random.seed | seed value | 1,431.5 | 92.5 | 15.48× faster |
| roll | 3 elements | 3,621.0 | 233.0 | 15.54× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,515.0 | 160.0 | 15.72× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,380.0 | 1,910.0 | 15.91× faster |
| Arguments: unique options | 8 elements | 8,315.0 | 500.0 | 16.63× faster |
| Arguments: unique equal nan | 8 elements | 4,700.0 | 280.0 | 16.79× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,145.0 | 1,950.0 | 17.00× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,750.0 | 1,910.0 | 17.67× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,500.0 | 310.0 | 17.74× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,285.0 | 290.0 | 18.22× faster |
| Arguments: var correction | 8 × 3, float64 | 5,330.0 | 290.0 | 18.38× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,620.0 | 300.0 | 18.73× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,730.0 | 300.0 | 19.10× faster |
| Arguments: std correction | 8 × 3, float64 | 5,660.0 | 290.0 | 19.52× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 300.0 | 20.00× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,030.0 | 820.0 | 21.99× faster |
| std | 3 elements | 4,987.0 | 197.0 | 25.31× faster |
| unique | 3 elements | 4,700.0 | 179.1 | 26.24× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,535.0 | 630.0 | 27.83× faster |
| unique | 1,024 elements | 12,303.0 | 427.7 | 28.77× faster |
| isclose | 3 elements | 8,102.5 | 262.5 | 30.87× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 6,800.0 | 200.0 | 34.00× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 187,180.0 | 5,250.0 | 35.65× faster |
| unique: axis=0, return counts | 512 × 2 | 135,910.0 | 3,760.0 | 36.15× faster |
| unique: axis=0, return index | 8 × 2 | 14,145.0 | 380.0 | 37.22× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 7,500.0 | 200.0 | 37.50× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 7,500.0 | 200.0 | 37.50× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,850.0 | 510.0 | 38.92× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 153,445.0 | 3,720.0 | 41.25× faster |
| unique: axis=0, return counts | 8 × 2 | 16,120.0 | 380.0 | 42.42× faster |
| unique: axis=0, return index | 512 × 2 | 145,575.0 | 3,430.0 | 42.44× faster |
| allclose | 3 elements | 8,987.0 | 167.5 | 53.65× faster |
| 3D vector cross product | pre-existing rows | 9,822.0 | 92.4 | 106.30× faster |
| cross | 3 elements | 9,895.5 | 92.1 | 107.44× faster |
| Array protocol: repr | 3 int64 elements | 11,635.5 | 81.6 | 142.59× faster |
| coplanar | 4 points | 12,347.5 | 63.5 | 194.45× faster |
| coplanar | 1,024 points | 739,351.0 | 988.5 | 747.95× faster |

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

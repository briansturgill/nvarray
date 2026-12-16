# nvarray full benchmark (arm64, windows)

**2026-12-16 04:13 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1989/1997**
Median nvarray vs NumPy: **2.80× faster** · Average nvarray vs NumPy: **4.54× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 77.0 | 82.0 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 76.5 | 81.0 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 77.0 | 80.5 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 77.0 | 79.5 | 1.03× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 51.4 | 51.6 | 1.00× slower |
| Arguments: array copy | 8 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 51.9 | 51.4 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 197.1 | 191.2 | 1.03× faster |
| Arguments: array copy | 512 × 3, float64 | 105.0 | 100.0 | 1.05× faster |
| Array method: tolist | 3 elements | 100.2 | 93.0 | 1.08× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Array method: tobytes | 3 elements | 84.5 | 76.7 | 1.10× faster |
| Array method: reshape | 1,024 elements | 137.2 | 120.0 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,352.6 | 1,180.0 | 1.15× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 55,440.0 | 48,226.5 | 1.15× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,055.0 | 43,325.0 | 1.16× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 95.0 | 1.16× faster |
| Array method: tolist | 1,024 elements | 11,705.5 | 10,086.5 | 1.16× faster |
| Array method: transpose | 1,024 elements | 172.5 | 145.5 | 1.19× faster |
| Array protocol: reversed | 3 int64 elements | 212.9 | 177.8 | 1.20× faster |
| Output reuse: isfinite | 512 × 3, float64 | 420.0 | 350.0 | 1.20× faster |
| Array method: transpose | 3 elements | 174.0 | 145.0 | 1.20× faster |
| Output reuse: isnan | 512 × 3, float64 | 430.0 | 350.0 | 1.23× faster |
| Output reuse: isinf | 512 × 3, float64 | 430.0 | 350.0 | 1.23× faster |
| Array method: tolist.rows | 3 × 3 float64 | 156.0 | 126.0 | 1.24× faster |
| Array method: reshape | 3 elements | 137.4 | 110.1 | 1.25× faster |
| Array method: ravel | 3 elements | 97.7 | 75.8 | 1.29× faster |
| Array method: ravel | 1,024 elements | 97.6 | 75.7 | 1.29× faster |
| float64 | scalar 1,024 | 103.5 | 78.5 | 1.32× faster |
| Output reuse: sqrt | 512 × 3, float64 | 770.0 | 580.0 | 1.33× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,558.5 | 1,170.1 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,346.8 | 1,004.4 | 1.34× faster |
| integer divmod | 1,024 elements, int64 | 1,926.1 | 1,433.5 | 1.34× faster |
| operator.divmod | 1,024 elements | 1,956.2 | 1,454.8 | 1.34× faster |
| add | 3 elements | 251.0 | 186.1 | 1.35× faster |
| float64 | scalar 3 | 106.0 | 78.5 | 1.35× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,095.5 | 37,500.0 | 1.36× faster |
| isinf | 1,024 elements | 424.0 | 311.0 | 1.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,500.0 | 1,100.0 | 1.36× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 112.0 | 82.0 | 1.37× faster |
| Output reuse: degrees | 8 × 3, float64 | 260.0 | 190.0 | 1.37× faster |
| pow | 3 elements | 276.0 | 200.8 | 1.37× faster |
| subtract | 3 elements | 249.1 | 180.6 | 1.38× faster |
| isnan | 1,024 elements | 419.5 | 304.0 | 1.38× faster |
| power | 3 elements | 276.1 | 200.0 | 1.38× faster |
| true divide | 1,024 elements | 494.2 | 355.7 | 1.39× faster |
| iterable | 3 elements | 108.0 | 77.5 | 1.39× faster |
| divide | 1,024 elements | 495.0 | 355.0 | 1.39× faster |
| iterable | 1,024 elements | 109.5 | 78.0 | 1.40× faster |
| integer floor divide | 1,024 elements, int64 | 1,409.7 | 1,002.9 | 1.41× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,870.0 | 4,170.0 | 1.41× faster |
| multiply | 3 elements | 254.6 | 180.8 | 1.41× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,880.0 | 4,170.0 | 1.41× faster |
| zeros | 1,024 elements | 231.1 | 163.7 | 1.41× faster |
| integer maximum | 1,024 elements, int64 | 515.7 | 364.8 | 1.41× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 46,519.0 | 32,704.5 | 1.42× faster |
| integer minimum | 1,024 elements, int64 | 521.8 | 364.8 | 1.43× faster |
| Arguments: bincount weights | 512 elements | 1,060.0 | 740.0 | 1.43× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,205.9 | 1,533.4 | 1.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| operator.floordiv | 1,024 elements | 1,427.6 | 985.5 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| remainder | 3 elements | 269.7 | 184.2 | 1.46× faster |
| mod | 3 elements | 270.3 | 184.3 | 1.47× faster |
| minimum | 1,024 elements | 499.6 | 339.6 | 1.47× faster |
| maximum | 1,024 elements | 500.5 | 339.5 | 1.47× faster |
| integer not equal | 1,024 elements, int64 | 463.0 | 313.8 | 1.48× faster |
| fmin | 1,024 elements | 523.0 | 351.5 | 1.49× faster |
| fmax | 1,024 elements | 523.5 | 351.0 | 1.49× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| in-place power | 3 elements | 300.0 | 200.0 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 270.0 | 180.0 | 1.50× faster |
| Output reuse: trunc | 512 × 3, float64 | 450.0 | 300.0 | 1.50× faster |
| nvarray | 1,024 elements | 231.6 | 154.2 | 1.50× faster |
| frombuffer.writable | 3 elements | 156.0 | 103.5 | 1.51× faster |
| Output reuse: divmod | 8 × 3, float64 | 890.0 | 590.0 | 1.51× faster |
| fmin.different | 1,024 elements | 490.5 | 324.0 | 1.51× faster |
| zeros | 3 elements | 119.7 | 78.7 | 1.52× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,500.0 | 1.53× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 975.0 | 635.0 | 1.54× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,180.0 | 1,415.0 | 1.54× faster |
| interp.periodic | 1,024 elements | 25,333.5 | 16,401.5 | 1.54× faster |
| nvarray | 3 elements | 121.3 | 78.5 | 1.55× faster |
| empty | 3 elements | 120.1 | 77.4 | 1.55× faster |
| sin out | 8 elements | 280.0 | 180.0 | 1.56× faster |
| integer equal | 1,024 elements, int64 | 437.8 | 281.4 | 1.56× faster |
| trunc | 3 elements | 253.0 | 162.5 | 1.56× faster |
| square | 3 elements | 251.0 | 161.0 | 1.56× faster |
| divide | 3 elements | 243.7 | 156.3 | 1.56× faster |
| true divide | 3 elements | 243.1 | 155.9 | 1.56× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,770.0 | 2,410.0 | 1.56× faster |
| 3D vector addition | pre-existing rows | 262.9 | 167.8 | 1.57× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,700.0 | 8,100.0 | 1.57× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,700.0 | 8,100.0 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 440.0 | 280.0 | 1.57× faster |
| integer less equal | 1,024 elements, int64 | 440.6 | 280.0 | 1.57× faster |
| 3D vector subtraction | pre-existing rows | 261.8 | 166.2 | 1.58× faster |
| frombuffer.writable | 1,024 elements | 163.5 | 103.5 | 1.58× faster |
| 2D vector addition | pre-existing rows | 262.5 | 166.0 | 1.58× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,000.0 | 8,200.0 | 1.59× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,050.0 | 8,200.0 | 1.59× faster |
| negative | 1,024 elements | 413.1 | 259.5 | 1.59× faster |
| power | 1,024 elements | 6,845.9 | 4,296.9 | 1.59× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,720.0 | 9,860.0 | 1.59× faster |
| pow | 1,024 elements | 6,853.7 | 4,293.5 | 1.60× faster |
| 3D vector component-wise multiplication | pre-existing rows | 261.4 | 163.6 | 1.60× faster |
| 2D vector subtraction | pre-existing rows | 261.4 | 163.6 | 1.60× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,695.0 | 9,810.0 | 1.60× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| abs | 1,024 elements | 414.9 | 259.2 | 1.60× faster |
| sqrt | 1,024 elements | 620.4 | 387.5 | 1.60× faster |
| around.decimals | 1,024 elements | 2,086.5 | 1,301.0 | 1.60× faster |
| integer greater | 1,024 elements, int64 | 442.0 | 275.3 | 1.61× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 450.0 | 280.0 | 1.61× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 450.0 | 280.0 | 1.61× faster |
| integer less | 1,024 elements, int64 | 444.9 | 276.7 | 1.61× faster |
| integer greater equal | 1,024 elements, int64 | 446.0 | 277.3 | 1.61× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 660.0 | 410.0 | 1.61× faster |
| absolute | 1,024 elements | 417.9 | 258.9 | 1.61× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D vector component-wise multiplication | pre-existing rows | 260.9 | 161.4 | 1.62× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,940.0 | 9,840.0 | 1.62× faster |
| Output reuse: round | 512 × 3, float64 | 860.0 | 530.0 | 1.62× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 800.0 | 1.62× faster |
| integer operator.not equal | 1,024 elements, int64 | 483.6 | 297.6 | 1.62× faster |
| Output reuse: radians | 8 × 3, float64 | 260.0 | 160.0 | 1.62× faster |
| Output reuse: square | 8 × 3, float64 | 260.0 | 160.0 | 1.62× faster |
| ndim | 1,024 elements | 152.0 | 93.5 | 1.63× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,850.0 | 7,900.0 | 1.63× faster |
| ndim | 3 elements | 151.5 | 93.0 | 1.63× faster |
| Output reuse: rint | 512 × 3, float64 | 440.0 | 270.0 | 1.63× faster |
| Output reuse: square | 512 × 3, float64 | 440.0 | 270.0 | 1.63× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 670.0 | 410.0 | 1.63× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 670.0 | 410.0 | 1.63× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,750.0 | 7,800.0 | 1.63× faster |
| floor divide | 3 elements | 269.9 | 164.8 | 1.64× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,875.1 | 2,364.7 | 1.64× faster |
| Arguments: empty like shape | 512 × 3, float64 | 295.0 | 180.0 | 1.64× faster |
| frombuffer | 1,024 elements | 164.0 | 100.0 | 1.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,150.0 | 700.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| frombuffer | 3 elements | 165.0 | 100.0 | 1.65× faster |
| round.decimals | 1,024 elements | 2,102.5 | 1,272.0 | 1.65× faster |
| logical not | 1,024 elements | 663.7 | 398.9 | 1.66× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| sqrt out | 512 elements | 450.0 | 270.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: trunc | 8 × 3, float64 | 250.0 | 150.0 | 1.67× faster |
| Output reuse: signbit | 512 × 3, float64 | 400.0 | 240.0 | 1.67× faster |
| trunc | 1,024 elements | 442.5 | 265.0 | 1.67× faster |
| empty | 1,024 elements | 142.9 | 85.4 | 1.67× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,250.0 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,250.0 | 1.68× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,280.0 | 760.0 | 1.68× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,600.0 | 1.69× faster |
| Output reuse: clip | 512 × 3, float64 | 2,245.0 | 1,330.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| copysign | 3 elements | 273.0 | 161.0 | 1.70× faster |
| integer add | 3 elements, int64 | 247.8 | 146.1 | 1.70× faster |
| Output reuse: minimum | 512 × 3, float64 | 900.0 | 530.0 | 1.70× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 850.0 | 500.0 | 1.70× faster |
| fabs | 3 elements | 262.0 | 154.0 | 1.70× faster |
| Output reuse: exp | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| Output reuse: maximum | 512 × 3, float64 | 905.0 | 530.0 | 1.71× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,520.0 | 890.0 | 1.71× faster |
| integer operator.equal | 1,024 elements, int64 | 455.2 | 266.2 | 1.71× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| Array protocol: unpickle | 3 int64 elements | 1,922.6 | 1,121.1 | 1.71× faster |
| Output reuse: divide | 512 × 3, float64 | 670.0 | 390.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| ones | 1,024 elements | 714.6 | 414.7 | 1.72× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,500.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,400.0 | 7,700.0 | 1.74× faster |
| var | 3 elements | 4,608.0 | 2,646.0 | 1.74× faster |
| fmin | 3 elements | 283.5 | 162.5 | 1.74× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,750.0 | 7,300.0 | 1.75× faster |
| var | 1,024 elements | 5,499.0 | 3,147.0 | 1.75× faster |
| left shift | 3 elements | 246.9 | 141.2 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,150.0 | 1,800.0 | 1.75× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,300.0 | 7,600.0 | 1.75× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,300.0 | 1.75× faster |
| flip | 1,024 elements | 342.5 | 195.0 | 1.76× faster |
| empty like | 3 elements | 206.5 | 117.5 | 1.76× faster |
| integer operator.less equal | 1,024 elements, int64 | 459.4 | 260.8 | 1.76× faster |
| fmax | 3 elements | 284.5 | 161.5 | 1.76× faster |
| Arguments: transpose axes | 512 × 3, float64 | 370.0 | 210.0 | 1.76× faster |
| Output reuse: amax | 512 × 3, float64 | 9,270.0 | 5,260.0 | 1.76× faster |
| Output reuse: log | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| right shift | 3 elements | 246.5 | 139.5 | 1.77× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,800.0 | 7,200.0 | 1.78× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 450.0 | 1.78× faster |
| Arguments: fromiter count | 8 Python integers | 480.0 | 270.0 | 1.78× faster |
| integer multiply | 3 elements, int64 | 248.1 | 139.5 | 1.78× faster |
| square | 1,024 elements | 434.0 | 244.0 | 1.78× faster |
| array | 3 elements | 219.9 | 123.5 | 1.78× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,000.0 | 7,300.0 | 1.78× faster |
| Output reuse: tan | 512 × 3, float64 | 4,560.0 | 2,560.0 | 1.78× faster |
| Arguments: searchsorted right | 512 elements | 660.0 | 370.0 | 1.78× faster |
| integer operator.greater equal | 1,024 elements, int64 | 463.9 | 260.0 | 1.78× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| flip | 3 elements | 343.0 | 192.0 | 1.79× faster |
| fromiter | 3 elements | 379.0 | 212.0 | 1.79× faster |
| integer operator.less | 1,024 elements, int64 | 468.1 | 261.6 | 1.79× faster |
| Output reuse: arcsin | 8 × 3, float64 | 340.0 | 190.0 | 1.79× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,150.0 | 1,200.0 | 1.79× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,300.0 | 7,400.0 | 1.80× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,300.0 | 7,400.0 | 1.80× faster |
| atleast 1d | 3 elements | 227.5 | 126.5 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| where(condition): 1d | 8 elements | 270.0 | 150.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| Arguments: transpose axes | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| Output reuse: floor | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| Output reuse: ceil | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| integer floor divide | 3 elements, int64 | 252.9 | 140.1 | 1.81× faster |
| integer operator.greater | 1,024 elements, int64 | 469.9 | 260.3 | 1.81× faster |
| Output reuse: expm1 | 8 × 3, float64 | 325.0 | 180.0 | 1.81× faster |
| atleast 1d | 1,024 elements | 227.5 | 126.0 | 1.81× faster |
| arcsinh | 3 elements | 266.5 | 147.5 | 1.81× faster |
| rint | 3 elements | 240.5 | 133.0 | 1.81× faster |
| floor divide | 1,024 elements | 7,503.7 | 4,147.1 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,600.0 | 1.81× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,360.0 | 750.0 | 1.81× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,800.0 | 7,050.0 | 1.82× faster |
| arcsin | 3 elements | 257.0 | 141.5 | 1.82× faster |
| isfinite | 1,024 elements | 417.0 | 229.5 | 1.82× faster |
| Array method: flatten | 3 elements | 166.7 | 91.5 | 1.82× faster |
| Array method: prod | 1,024 elements | 1,686.0 | 925.0 | 1.82× faster |
| Output reuse: log2 | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| integer subtract | 1,024 elements, int64 | 475.0 | 260.0 | 1.83× faster |
| Array method: copy | 3 elements | 166.1 | 90.9 | 1.83× faster |
| integer subtract | 3 elements, int64 | 252.8 | 137.9 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 550.0 | 300.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| Output reuse: greater | 512 × 3, float64 | 770.0 | 420.0 | 1.83× faster |
| arctan | 3 elements | 257.0 | 140.0 | 1.84× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,855.0 | 8,605.0 | 1.84× faster |
| expm1 | 3 elements | 255.5 | 138.5 | 1.84× faster |
| Output reuse: sinh | 8 × 3, float64 | 360.0 | 195.0 | 1.85× faster |
| exp | 3 elements | 253.0 | 137.0 | 1.85× faster |
| sinh | 3 elements | 265.5 | 143.5 | 1.85× faster |
| size | 3 elements | 181.5 | 98.0 | 1.85× faster |
| size | 1,024 elements | 181.0 | 97.5 | 1.86× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,400.0 | 1.86× faster |
| Output reuse: not equal | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| degrees | 3 elements | 226.8 | 122.1 | 1.86× faster |
| rad2deg | 3 elements | 226.8 | 122.1 | 1.86× faster |
| add | 1,024 elements | 492.2 | 264.8 | 1.86× faster |
| copysign | 1,024 elements | 717.0 | 383.5 | 1.87× faster |
| log1p | 3 elements | 262.0 | 140.0 | 1.87× faster |
| Output reuse: amin | 512 × 3, float64 | 9,290.0 | 4,960.0 | 1.87× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,600.0 | 1.88× faster |
| Output reuse: abs | 512 × 3, float64 | 450.0 | 240.0 | 1.88× faster |
| Output reuse: negative | 512 × 3, float64 | 450.0 | 240.0 | 1.88× faster |
| Output reuse: equal | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| Output reuse: less equal | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| 3D vector component-wise division | pre-existing rows | 256.4 | 136.4 | 1.88× faster |
| isinf | 3 elements | 252.0 | 134.0 | 1.88× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| full | 1,024 elements | 662.5 | 351.5 | 1.88× faster |
| unique: return counts | 512 elements | 7,240.0 | 3,840.0 | 1.89× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 330.0 | 175.0 | 1.89× faster |
| fmin.different | 3 elements | 256.5 | 136.0 | 1.89× faster |
| bitwise xor | 1,024 elements | 474.1 | 251.2 | 1.89× faster |
| Output reuse: arctan | 8 × 3, float64 | 340.0 | 180.0 | 1.89× faster |
| log10 | 3 elements | 259.0 | 137.0 | 1.89× faster |
| bitwise or | 1,024 elements | 479.8 | 253.3 | 1.89× faster |
| Output reuse: log1p | 8 × 3, float64 | 360.0 | 190.0 | 1.89× faster |
| signbit | 1,024 elements | 392.5 | 207.0 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.0 | 300.0 | 1.90× faster |
| nanmax | 1,024 elements, finite/NaN | 1,752.0 | 922.0 | 1.90× faster |
| not equal | 1,024 elements | 590.1 | 310.2 | 1.90× faster |
| Output reuse: less | 512 × 3, float64 | 780.0 | 410.0 | 1.90× faster |
| Output reuse: greater equal | 512 × 3, float64 | 780.0 | 410.0 | 1.90× faster |
| Output reuse: floor divide | 8 × 3, float64 | 610.0 | 320.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| log2 | 3 elements | 252.0 | 132.0 | 1.91× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,350.0 | 4,370.0 | 1.91× faster |
| bitwise and | 1,024 elements | 483.0 | 252.7 | 1.91× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,530.0 | 800.0 | 1.91× faster |
| subtract | 1,024 elements | 493.9 | 258.1 | 1.91× faster |
| Array method: astype | 3 elements | 202.1 | 105.5 | 1.92× faster |
| nanmin | 1,024 elements, finite/NaN | 1,771.5 | 924.5 | 1.92× faster |
| Output reuse: invert | 512 × 3, int64 | 460.0 | 240.0 | 1.92× faster |
| integer equal | 3 elements, int64 | 248.1 | 129.4 | 1.92× faster |
| multiply | 1,024 elements | 496.3 | 258.7 | 1.92× faster |
| 2D vector component-wise division | pre-existing rows | 256.9 | 133.9 | 1.92× faster |
| log | 3 elements | 250.5 | 130.5 | 1.92× faster |
| integer mod | 3 elements, int64 | 254.0 | 132.3 | 1.92× faster |
| integer less equal | 3 elements, int64 | 254.4 | 132.5 | 1.92× faster |
| integer not equal | 3 elements, int64 | 249.1 | 129.6 | 1.92× faster |
| integer remainder | 3 elements, int64 | 254.0 | 132.1 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 750.0 | 390.0 | 1.92× faster |
| Output reuse: positive | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| logical xor | 3 elements | 249.3 | 129.6 | 1.92× faster |
| less equal | 3 elements | 257.2 | 133.5 | 1.93× faster |
| Output reuse: power | 512 × 3, float64 | 10,140.0 | 5,260.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| bitwise xor | 3 elements | 249.6 | 129.4 | 1.93× faster |
| logical or | 3 elements | 253.9 | 131.6 | 1.93× faster |
| deg2rad | 3 elements | 227.2 | 117.6 | 1.93× faster |
| radians | 3 elements | 227.2 | 117.6 | 1.93× faster |
| integer power | 3 elements, int64 | 252.4 | 130.5 | 1.93× faster |
| bitwise or | 3 elements | 252.4 | 130.4 | 1.94× faster |
| integer pow | 3 elements, int64 | 252.2 | 130.0 | 1.94× faster |
| bitwise and | 3 elements | 252.0 | 129.8 | 1.94× faster |
| divmod | 1,024 elements | 7,900.4 | 4,055.6 | 1.95× faster |
| signbit | 3 elements | 248.5 | 127.5 | 1.95× faster |
| isscalar | 3 elements | 429.0 | 220.0 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,150.0 | 1,100.0 | 1.95× faster |
| where(condition): 2d | 8 × 2 | 450.0 | 230.0 | 1.96× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 900.0 | 460.0 | 1.96× faster |
| integer less | 3 elements, int64 | 253.5 | 129.4 | 1.96× faster |
| integer greater equal | 3 elements, int64 | 256.2 | 130.6 | 1.96× faster |
| less | 3 elements | 255.1 | 130.0 | 1.96× faster |
| equal | 3 elements | 256.9 | 130.9 | 1.96× faster |
| integer greater | 3 elements, int64 | 257.0 | 130.9 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,500.0 | 2,800.0 | 1.96× faster |
| not equal | 3 elements | 256.6 | 130.6 | 1.96× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,500.0 | 4,300.0 | 1.98× faster |
| isscalar | 1,024 elements | 433.0 | 219.0 | 1.98× faster |
| greater | 3 elements | 258.7 | 130.7 | 1.98× faster |
| greater equal | 3 elements | 259.3 | 130.8 | 1.98× faster |
| Array method: flatten | 1,024 elements | 354.8 | 178.8 | 1.98× faster |
| rint | 1,024 elements | 431.5 | 216.5 | 1.99× faster |
| arctan2 | 3 elements | 269.3 | 135.1 | 1.99× faster |
| logical and | 1,024 elements | 1,007.2 | 504.3 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,500.0 | 2,750.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 450.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 350.0 | 2.00× faster |
| sqrt out | 8 elements | 240.0 | 120.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 150.0 | 2.00× faster |
| Arguments: bincount weights | 8 elements | 360.0 | 180.0 | 2.00× faster |
| Output reuse: logical not | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: copysign | 512 × 3, float64 | 950.0 | 475.0 | 2.00× faster |
| isfinite | 3 elements | 257.5 | 128.0 | 2.01× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,510.0 | 1,740.0 | 2.02× faster |
| Output reuse: concatenate | 8 × 3, float64 | 545.0 | 270.0 | 2.02× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,600.0 | 5,250.0 | 2.02× faster |
| integer pow | 1,024 elements, int64 | 1,304.5 | 643.8 | 2.03× faster |
| integer operator.add | 3 elements, int64 | 260.5 | 128.1 | 2.03× faster |
| integer power | 1,024 elements, int64 | 1,308.3 | 643.2 | 2.03× faster |
| bincount | 3 elements | 268.5 | 132.0 | 2.03× faster |
| right shift | 1,024 elements | 530.7 | 260.8 | 2.03× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,500.0 | 2,700.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,500.0 | 2,700.0 | 2.04× faster |
| integer multiply | 1,024 elements, int64 | 768.8 | 377.4 | 2.04× faster |
| isnan | 3 elements | 258.0 | 126.5 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 4,900.0 | 2.04× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,450.0 | 1,200.0 | 2.04× faster |
| integer operator.subtract | 1,024 elements, int64 | 500.5 | 244.7 | 2.05× faster |
| operator.left shift | 3 elements | 259.9 | 126.5 | 2.05× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,500.0 | 2.05× faster |
| operator.xor | 1,024 elements | 494.7 | 240.7 | 2.06× faster |
| Array method: copy | 1,024 elements | 365.9 | 178.0 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,700.0 | 2.06× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 499.3 | 242.3 | 2.06× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,100.0 | 4,900.0 | 2.06× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 498.9 | 241.7 | 2.06× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 320.0 | 155.0 | 2.06× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,200.0 | 3,000.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 310.0 | 150.0 | 2.07× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,750.0 | 5,200.0 | 2.07× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,250.0 | 4,950.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| Output reuse: cos | 8 × 3, float64 | 290.0 | 140.0 | 2.07× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 4,000.0 | 2.08× faster |
| Output reuse: fmax | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,870.0 | 900.0 | 2.08× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.0 | 5,000.0 | 2.08× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,160.0 | 3,920.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| Output reuse: abs | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: floor | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 120.0 | 2.08× faster |
| full like | 1,024 elements | 818.5 | 392.5 | 2.09× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,490.0 | 2,630.0 | 2.09× faster |
| integer operator.power | 1,024 elements, int64 | 1,317.4 | 630.8 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,600.0 | 5,550.0 | 2.09× faster |
| diagonal | 1 × 3 | 473.5 | 226.5 | 2.09× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,900.0 | 3,300.0 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| Arguments: astype dtype | 8 × 3, float64 | 230.0 | 110.0 | 2.09× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,350.0 | 1,600.0 | 2.09× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,050.0 | 2.10× faster |
| operator.right shift | 3 elements | 260.6 | 124.3 | 2.10× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 3,100.0 | 2.10× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,650.0 | 4,600.0 | 2.10× faster |
| left shift | 1,024 elements | 507.9 | 242.0 | 2.10× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 810.0 | 385.0 | 2.10× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| Output reuse: fmin | 512 × 3, float64 | 800.0 | 380.0 | 2.11× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,800.0 | 6,080.0 | 2.11× faster |
| Output reuse: sign | 512 × 3, float64 | 990.0 | 470.0 | 2.11× faster |
| Array protocol: pickle | 3 int64 elements | 3,261.2 | 1,547.2 | 2.11× faster |
| integer divmod | 3 elements, int64 | 556.9 | 264.2 | 2.11× faster |
| repeat | 1,024 elements | 1,715.0 | 813.5 | 2.11× faster |
| Output reuse: vecdot | 8 × 3, float64 | 580.0 | 275.0 | 2.11× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,600.0 | 4,550.0 | 2.11× faster |
| logical and | 3 elements | 254.1 | 120.4 | 2.11× faster |
| less equal | 1,024 elements | 589.8 | 279.3 | 2.11× faster |
| linspace: dtype=float64 | 512 samples | 3,300.0 | 1,560.0 | 2.12× faster |
| shape | 3 elements | 165.0 | 78.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| Output reuse: log10 | 8 × 3, float64 | 360.0 | 170.0 | 2.12× faster |
| shape | 1,024 elements | 165.5 | 78.0 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 800.0 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 800.0 | 2.12× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 850.0 | 400.0 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 850.0 | 400.0 | 2.12× faster |
| result type | 3 elements | 144.6 | 68.0 | 2.13× faster |
| operator.divmod | 3 elements | 598.1 | 281.2 | 2.13× faster |
| result type | 1,024 elements | 144.3 | 67.8 | 2.13× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 155.0 | 2.13× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 810.0 | 380.0 | 2.13× faster |
| operator.floordiv | 3 elements | 267.3 | 125.2 | 2.13× faster |
| greater equal | 1,024 elements | 591.4 | 276.9 | 2.14× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,520.0 | 5,860.0 | 2.14× faster |
| integer operator.multiply | 3 elements, int64 | 261.6 | 122.2 | 2.14× faster |
| less | 1,024 elements | 588.6 | 274.6 | 2.14× faster |
| equal | 1,024 elements | 589.1 | 274.8 | 2.14× faster |
| integer operator.subtract | 3 elements, int64 | 265.6 | 123.6 | 2.15× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 560.0 | 260.0 | 2.15× faster |
| ones like | 1,024 elements | 952.0 | 442.0 | 2.15× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 3,800.0 | 2.16× faster |
| greater | 1,024 elements | 593.2 | 274.3 | 2.16× faster |
| expm1 | 1,024 elements | 2,968.5 | 1,372.0 | 2.16× faster |
| integer operator.multiply | 1,024 elements, int64 | 779.4 | 360.2 | 2.16× faster |
| operator.right shift | 1,024 elements | 544.8 | 251.7 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 650.0 | 300.0 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,235.0 | 570.0 | 2.17× faster |
| Output reuse: negative | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| Output reuse: isfinite | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| exp | 1,024 elements | 2,288.0 | 1,056.0 | 2.17× faster |
| Output reuse: exp | 512 × 3, float64 | 3,230.0 | 1,490.0 | 2.17× faster |
| tan | 1,024 elements | 3,730.1 | 1,718.2 | 2.17× faster |
| Array method: max | 1,024 elements | 488.4 | 224.9 | 2.17× faster |
| hypot | 3 elements | 252.4 | 116.2 | 2.17× faster |
| Output reuse: ceil | 8 × 3, float64 | 250.0 | 115.0 | 2.17× faster |
| Output reuse: isnan | 8 × 3, float64 | 250.0 | 115.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,500.0 | 3,900.0 | 2.18× faster |
| diagonal | 32 × 32 | 488.5 | 224.0 | 2.18× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,100.0 | 2.18× faster |
| copy | 1,024 elements | 504.0 | 231.0 | 2.18× faster |
| integer operator.bitwise and | 3 elements, int64 | 263.9 | 120.9 | 2.18× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 240.2 | 110.0 | 2.18× faster |
| around.decimals | 3 elements | 1,452.5 | 665.0 | 2.18× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 520.0 | 2.19× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 615.0 | 280.0 | 2.20× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| Arguments: full like shape | 512 × 3, float64 | 990.0 | 450.0 | 2.20× faster |
| Output reuse: power | 8 × 3, float64 | 550.0 | 250.0 | 2.20× faster |
| operator.xor | 3 elements | 261.7 | 118.8 | 2.20× faster |
| round.decimals | 3 elements | 1,428.5 | 647.5 | 2.21× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,360.0 | 1,970.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| Output reuse: add | 512 × 3, float64 | 620.0 | 280.0 | 2.21× faster |
| integer operator.bitwise or | 3 elements, int64 | 265.9 | 120.0 | 2.22× faster |
| integer add | 1,024 elements, int64 | 471.1 | 212.2 | 2.22× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 450.0 | 2.22× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 450.0 | 2.22× faster |
| squeeze | 1 × 16 × 64 | 240.0 | 108.0 | 2.22× faster |
| integer negative | 1,024 elements, int64 | 405.0 | 182.2 | 2.22× faster |
| Array method: min | 1,024 elements | 497.5 | 223.4 | 2.23× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,300.0 | 2.23× faster |
| Output reuse: multiply | 512 × 3, float64 | 625.0 | 280.0 | 2.23× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,970.0 | 1,330.0 | 2.23× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 850.0 | 2.24× faster |
| integer operator.power | 3 elements, int64 | 264.7 | 118.2 | 2.24× faster |
| integer operator.remainder | 3 elements, int64 | 265.9 | 118.7 | 2.24× faster |
| integer absolute | 1,024 elements, int64 | 416.1 | 185.5 | 2.24× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,010.0 | 450.0 | 2.24× faster |
| integer positive | 1,024 elements, int64 | 417.8 | 185.7 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 990.0 | 440.0 | 2.25× faster |
| Output reuse: sign | 8 × 3, float64 | 270.0 | 120.0 | 2.25× faster |
| integer abs | 1,024 elements, int64 | 417.8 | 185.6 | 2.25× faster |
| tan | 3 elements | 235.3 | 104.5 | 2.25× faster |
| floor | 1,024 elements | 409.0 | 181.4 | 2.25× faster |
| minimum | 3 elements | 253.5 | 112.3 | 2.26× faster |
| operator.left shift | 1,024 elements | 526.4 | 233.1 | 2.26× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,965.0 | 870.0 | 2.26× faster |
| sin | 3 elements | 235.7 | 104.3 | 2.26× faster |
| maximum | 3 elements | 253.8 | 112.3 | 2.26× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,190.0 | 2,290.0 | 2.27× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 150.0 | 2.27× faster |
| arctan | 1,024 elements | 3,579.5 | 1,579.0 | 2.27× faster |
| cos | 3 elements | 231.5 | 101.9 | 2.27× faster |
| integer operator.equal | 3 elements, int64 | 263.4 | 115.9 | 2.27× faster |
| Arguments: tobytes order | 8 × 3, float64 | 250.0 | 110.0 | 2.27× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 110.0 | 2.27× faster |
| arccos | 3 elements | 236.6 | 103.9 | 2.28× faster |
| ceil | 1,024 elements | 412.7 | 180.8 | 2.28× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,050.0 | 2.29× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,050.0 | 2.29× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 350.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 350.0 | 2.29× faster |
| Output reuse: sin | 8 × 3, float64 | 320.0 | 140.0 | 2.29× faster |
| Output reuse: cos | 512 × 3, float64 | 4,160.0 | 1,820.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 699.9 | 2.29× faster |
| invert | 1,024 elements | 416.4 | 181.9 | 2.29× faster |
| integer operator.not equal | 3 elements, int64 | 264.5 | 115.5 | 2.29× faster |
| Output reuse: fabs | 8 × 3, float64 | 275.0 | 120.0 | 2.29× faster |
| bitwise not | 1,024 elements | 416.3 | 181.6 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,700.0 | 2.29× faster |
| logical not | 3 elements | 230.5 | 100.4 | 2.30× faster |
| bitwise invert | 1,024 elements | 418.3 | 182.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| bitwise invert | 3 elements | 228.3 | 99.1 | 2.30× faster |
| integer negative | 3 elements, int64 | 229.8 | 99.5 | 2.31× faster |
| cos | 1,024 elements | 2,835.5 | 1,227.4 | 2.31× faster |
| Arguments: interp period | 512 elements | 10,840.0 | 4,690.0 | 2.31× faster |
| atleast 2d | 1,024 elements | 400.5 | 173.0 | 2.32× faster |
| bitwise not | 3 elements | 229.7 | 99.2 | 2.32× faster |
| integer operator.less equal | 3 elements, int64 | 267.9 | 115.4 | 2.32× faster |
| linspace: retstep=True | 512 samples | 3,045.0 | 1,310.0 | 2.32× faster |
| positive | 3 elements | 232.7 | 100.1 | 2.32× faster |
| invert | 3 elements | 230.7 | 99.1 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 699.9 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,200.0 | 4,800.0 | 2.33× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 980.0 | 420.0 | 2.33× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 700.0 | 300.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 300.0 | 2.33× faster |
| Output reuse: subtract | 512 × 3, float64 | 630.0 | 270.0 | 2.33× faster |
| integer positive | 3 elements, int64 | 231.9 | 99.3 | 2.34× faster |
| count nonzero | 3 elements | 218.0 | 93.0 | 2.34× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 4,900.0 | 2.35× faster |
| atleast 2d | 3 elements | 407.5 | 173.5 | 2.35× faster |
| integer abs | 3 elements, int64 | 228.7 | 97.3 | 2.35× faster |
| copy | 3 elements | 323.5 | 137.5 | 2.35× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,000.0 | 5,100.0 | 2.35× faster |
| integer operator.less | 3 elements, int64 | 272.0 | 115.6 | 2.35× faster |
| integer operator.greater | 3 elements, int64 | 272.0 | 115.4 | 2.36× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| integer absolute | 3 elements, int64 | 229.2 | 97.2 | 2.36× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 1,650.0 | 2.36× faster |
| Output reuse: isinf | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 5,200.0 | 2.37× faster |
| Array method: all | 1,024 elements | 1,137.4 | 480.8 | 2.37× faster |
| indices | 32 × 32 | 2,316.5 | 979.0 | 2.37× faster |
| integer operator.greater equal | 3 elements, int64 | 273.9 | 115.7 | 2.37× faster |
| integer operator.add | 1,024 elements, int64 | 476.2 | 201.1 | 2.37× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,480.0 | 5,260.0 | 2.37× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,600.0 | 2,350.0 | 2.38× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,500.0 | 6,500.0 | 2.38× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 370.0 | 155.0 | 2.39× faster |
| prod | 1,024 elements | 2,141.5 | 897.0 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 2,300.0 | 2.39× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,700.0 | 2,800.0 | 2.39× faster |
| sign | 3 elements | 234.4 | 97.7 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 250.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 250.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 600.0 | 250.0 | 2.40× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,000.0 | 2.40× faster |
| concatenate | 1,024 elements | 890.5 | 370.5 | 2.40× faster |
| concatenate | 3 elements | 440.0 | 183.0 | 2.40× faster |
| integer operator.positive | 1,024 elements, int64 | 424.4 | 175.9 | 2.41× faster |
| integer operator.absolute | 1,024 elements, int64 | 432.4 | 179.2 | 2.41× faster |
| integer operator.negative | 1,024 elements, int64 | 419.9 | 174.0 | 2.41× faster |
| bool | scalar 1,024 | 183.5 | 76.0 | 2.41× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,250.0 | 6,300.0 | 2.42× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 400.0 | 165.0 | 2.42× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,050.0 | 6,200.0 | 2.43× faster |
| arange | 1,024 elements | 445.0 | 183.3 | 2.43× faster |
| arccos | 1,024 elements | 4,281.4 | 1,763.2 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 850.0 | 350.0 | 2.43× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 700.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,600.0 | 2,300.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 2,300.0 | 2.43× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,100.0 | 6,200.0 | 2.44× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,600.0 | 6,400.0 | 2.44× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,600.0 | 6,400.0 | 2.44× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,950.0 | 800.0 | 2.44× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: add | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: subtract | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: multiply | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: divide | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: fmax | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: copysign | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| mod | 1,024 elements | 7,603.0 | 3,118.0 | 2.44× faster |
| integer maximum | 3 elements, int64 | 247.4 | 101.3 | 2.44× faster |
| integer minimum | 3 elements, int64 | 248.0 | 101.5 | 2.44× faster |
| Output reuse: sum | 512 × 3, float64 | 4,060.0 | 1,660.0 | 2.45× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,450.0 | 6,300.0 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,300.0 | 4,200.0 | 2.45× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,700.0 | 6,400.0 | 2.45× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| Arguments: index range | 512 × 3, float64 | 17,145.0 | 6,980.0 | 2.46× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,160.0 | 2,500.0 | 2.46× faster |
| bool | scalar 3 | 187.5 | 76.0 | 2.47× faster |
| reshape | 1,024 elements | 443.0 | 179.5 | 2.47× faster |
| Output reuse: fmin | 8 × 3, float64 | 395.0 | 160.0 | 2.47× faster |
| isclose | 1,024 elements | 10,587.5 | 4,286.0 | 2.47× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 850.0 | 2.47× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,400.0 | 3,800.0 | 2.47× faster |
| linspace: dtype=bool | 512 samples | 3,760.0 | 1,520.0 | 2.47× faster |
| Output reuse: round | 8 × 3, float64 | 620.0 | 250.0 | 2.48× faster |
| unravel index | 3 elements | 497.5 | 200.0 | 2.49× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,290.0 | 920.0 | 2.49× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 499.9 | 200.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| in-place mod | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise or | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place left shift | 3 elements | 500.0 | 200.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,300.0 | 4,100.0 | 2.51× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,030.0 | 410.0 | 2.51× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,600.0 | 4,600.0 | 2.52× faster |
| arcsin | 1,024 elements | 4,354.0 | 1,725.5 | 2.52× faster |
| where | 1,024 elements | 1,091.7 | 432.1 | 2.53× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 3,600.0 | 2.53× faster |
| Output reuse: left shift | 512 × 3, int64 | 660.0 | 260.0 | 2.54× faster |
| Output reuse: right shift | 512 × 3, int64 | 660.0 | 260.0 | 2.54× faster |
| sqrt | 3 elements | 226.2 | 88.8 | 2.55× faster |
| integer operator.invert | 1,024 elements, int64 | 430.9 | 169.0 | 2.55× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 899.9 | 2.56× faster |
| take | 1,024 elements | 2,448.0 | 955.5 | 2.56× faster |
| remainder | 1,024 elements | 7,768.0 | 3,020.9 | 2.57× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,900.0 | 3,850.0 | 2.57× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| normalize | 1,024 elements | 1,906.1 | 740.7 | 2.57× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,200.0 | 4,350.0 | 2.57× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,700.0 | 2,600.0 | 2.58× faster |
| transpose | 16 × 64 | 281.0 | 109.0 | 2.58× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,555.0 | 990.0 | 2.58× faster |
| absolute | 3 elements | 236.5 | 91.5 | 2.58× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 850.0 | 2.59× faster |
| abs | 3 elements | 237.1 | 91.6 | 2.59× faster |
| column stack | 1,024 elements | 2,256.5 | 868.0 | 2.60× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,700.0 | 4,500.0 | 2.60× faster |
| transpose | 1 × 3 | 283.5 | 109.0 | 2.60× faster |
| 3D vector absolute value | pre-existing rows | 238.1 | 91.5 | 2.60× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,650.0 | 1,400.0 | 2.61× faster |
| negative | 3 elements | 233.1 | 89.4 | 2.61× faster |
| Output reuse: remainder | 8 × 3, float64 | 600.0 | 230.0 | 2.61× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,310.0 | 2,800.0 | 2.61× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,250.0 | 4,300.0 | 2.62× faster |
| integer operator.positive | 3 elements, int64 | 239.1 | 91.3 | 2.62× faster |
| logical or | 1,024 elements | 1,008.9 | 384.1 | 2.63× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 300.0 | 114.0 | 2.63× faster |
| intp | scalar 3 | 197.5 | 75.0 | 2.63× faster |
| Output reuse: sin | 512 × 3, float64 | 4,530.0 | 1,720.0 | 2.63× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,840.0 | 4,490.0 | 2.64× faster |
| Arguments: reshape copy | 512 × 3, float64 | 950.0 | 360.0 | 2.64× faster |
| linspace: dtype=int64 | 512 samples | 4,120.0 | 1,560.0 | 2.64× faster |
| logical xor | 1,024 elements | 917.7 | 346.9 | 2.65× faster |
| intp | scalar 1,024 | 198.5 | 75.0 | 2.65× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 3,700.0 | 2.65× faster |
| int64 | scalar 3 | 198.5 | 74.5 | 2.66× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 799.9 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 799.9 | 300.0 | 2.67× faster |
| variable-count repeat | 8 elements, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 750.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| floor | 3 elements | 228.7 | 85.7 | 2.67× faster |
| 3D vector unary plus | pre-existing rows | 242.6 | 90.8 | 2.67× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 5,500.0 | 2.67× faster |
| 2D vector unary plus | pre-existing rows | 243.7 | 90.9 | 2.68× faster |
| 2D vector absolute value | pre-existing rows | 243.3 | 90.7 | 2.68× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,220.0 | 1,200.0 | 2.68× faster |
| ceil | 3 elements | 231.3 | 86.1 | 2.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| integer operator.negative | 3 elements, int64 | 241.0 | 89.5 | 2.69× faster |
| Arguments: tobytes order | 512 × 3, float64 | 970.0 | 360.0 | 2.69× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,100.0 | 5,600.0 | 2.70× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,150.0 | 2,650.0 | 2.70× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| sinh | 1,024 elements | 4,927.5 | 1,823.5 | 2.70× faster |
| Array method: min | 3 elements | 374.3 | 138.3 | 2.71× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,100.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| Array method: max | 3 elements | 374.9 | 137.6 | 2.72× faster |
| integer operator.invert | 3 elements, int64 | 243.3 | 89.2 | 2.73× faster |
| empty like | 1,024 elements | 320.5 | 117.5 | 2.73× faster |
| integer operator.absolute | 3 elements, int64 | 242.9 | 88.9 | 2.73× faster |
| integer remainder | 1,024 elements, int64 | 1,403.0 | 511.5 | 2.74× faster |
| Array method: prod | 3 elements | 439.0 | 160.0 | 2.74× faster |
| arange | 3 elements | 260.4 | 94.9 | 2.74× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,400.0 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 800.0 | 2.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| int64 | scalar 1,024 | 205.0 | 74.5 | 2.75× faster |
| integer divide | 1,024 elements, int64 | 1,702.9 | 618.6 | 2.75× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 3,300.0 | 2.76× faster |
| integer true divide | 1,024 elements, int64 | 1,712.1 | 618.6 | 2.77× faster |
| unravel index | 1,024 elements | 1,881.5 | 679.5 | 2.77× faster |
| sum method: out | 8 × 4 × 3, float64 | 970.0 | 350.0 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,800.0 | 5,700.0 | 2.77× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 2,200.0 | 2.77× faster |
| integer mod | 1,024 elements, int64 | 1,411.0 | 508.8 | 2.77× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,340.0 | 4,080.0 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,850.0 | 5,700.0 | 2.78× faster |
| frombuffer.offset | 1,024 elements | 331.0 | 119.0 | 2.78× faster |
| Array method: sum | 1,024 elements | 573.6 | 206.0 | 2.78× faster |
| Output reuse: minimum | 8 × 3, float64 | 390.0 | 140.0 | 2.79× faster |
| Output reuse: equal | 8 × 3, float64 | 390.0 | 140.0 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,050.0 | 5,400.0 | 2.79× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,300.0 | 2.79× faster |
| nonzero | 3 elements | 396.0 | 142.0 | 2.79× faster |
| 2D vector addition | indexed row, tuple as right operand | 496.4 | 178.0 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,900.0 | 5,700.0 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,400.0 | 5,500.0 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,400.0 | 5,500.0 | 2.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 250.0 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 250.0 | 2.80× faster |
| allclose | 1,024 elements | 11,792.5 | 4,207.5 | 2.80× faster |
| reshape | 3 elements | 474.5 | 169.0 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,450.0 | 5,500.0 | 2.81× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 3,800.0 | 2.82× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,800.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,300.0 | 2.83× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,300.0 | 2.83× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,300.0 | 2.83× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,850.0 | 5,600.0 | 2.83× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,300.0 | 5,050.0 | 2.83× faster |
| sign | 1,024 elements | 943.5 | 333.1 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,950.0 | 2,100.0 | 2.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 850.0 | 300.0 | 2.83× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,418.9 | 500.7 | 2.83× faster |
| linspace: endpoint=False | 512 samples | 2,835.0 | 1,000.0 | 2.83× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,070.0 | 1,080.0 | 2.84× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 3,900.0 | 2.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,300.0 | 2.85× faster |
| frombuffer.offset | 3 elements | 339.0 | 119.0 | 2.85× faster |
| clip | 1,024 elements | 1,933.1 | 677.3 | 2.85× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,000.0 | 350.0 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,400.0 | 840.0 | 2.86× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 514.0 | 179.1 | 2.87× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,724.0 | 600.7 | 2.87× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,100.0 | 2.87× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 506.3 | 176.3 | 2.87× faster |
| divmod | 3 elements | 563.3 | 196.1 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 508.9 | 176.9 | 2.88× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,900.0 | 1,700.0 | 2.88× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,335.0 | 4,625.0 | 2.88× faster |
| log2 | 1,024 elements | 3,114.0 | 1,077.5 | 2.89× faster |
| Output reuse: var | 512 × 3, float64 | 13,385.0 | 4,620.0 | 2.90× faster |
| fliplr | 3 elements | 269.5 | 93.0 | 2.90× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,050.0 | 1,050.0 | 2.90× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,336.5 | 3,902.5 | 2.90× faster |
| log | 1,024 elements | 3,128.5 | 1,076.5 | 2.91× faster |
| linalg.norm | 1,024 elements | 1,200.9 | 413.2 | 2.91× faster |
| fliplr | 1,024 elements | 270.5 | 93.0 | 2.91× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 600.0 | 2.92× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| array equal | 1,024 elements | 1,287.5 | 441.0 | 2.92× faster |
| array equiv | 3 elements | 1,042.0 | 356.5 | 2.92× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,480.0 | 1,530.0 | 2.93× faster |
| Output reuse: not equal | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| Output reuse: less equal | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,350.0 | 2.94× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 4,800.0 | 2.94× faster |
| outer | 1,024 elements | 7,201.5 | 2,450.5 | 2.94× faster |
| matmul | 1,024 elements | 921.0 | 313.1 | 2.94× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 514.0 | 174.4 | 2.95× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 560.0 | 190.0 | 2.95× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,000.0 | 3,050.0 | 2.95× faster |
| Output reuse: log | 512 × 3, float64 | 4,515.0 | 1,530.0 | 2.95× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,550.0 | 1,200.0 | 2.96× faster |
| log1p | 1,024 elements | 4,856.0 | 1,641.0 | 2.96× faster |
| 2D vector addition | indexed row, tuple as left operand | 515.0 | 173.8 | 2.96× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 536.8 | 180.8 | 2.97× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 533.8 | 179.4 | 2.98× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,150.0 | 2.98× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,070.0 | 2,375.0 | 2.98× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,550.0 | 2,200.0 | 2.98× faster |
| 3D vector negation | pre-existing rows | 246.2 | 82.6 | 2.98× faster |
| squeeze | 1 × 3 | 246.5 | 82.5 | 2.99× faster |
| 3D vector addition | indexed row, tuple as right operand | 538.2 | 180.1 | 2.99× faster |
| where(condition): 2d | 512 × 2 | 4,495.0 | 1,500.0 | 3.00× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 507.7 | 169.3 | 3.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 899.9 | 300.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 300.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 300.0 | 3.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 100.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.1 | 2,300.0 | 3.00× faster |
| array equal | 3 elements | 896.0 | 298.5 | 3.00× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 511.5 | 170.3 | 3.00× faster |
| diag | 32 elements | 984.5 | 327.5 | 3.01× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,030.0 | 1,340.0 | 3.01× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 538.4 | 178.2 | 3.02× faster |
| Array method: astype | 1,024 elements | 631.3 | 208.9 | 3.02× faster |
| Array method: any | 3 elements | 730.0 | 241.5 | 3.02× faster |
| array equiv | 1,024 elements | 1,498.5 | 494.5 | 3.03× faster |
| arctan2 | 1,024 elements | 8,668.1 | 2,859.4 | 3.03× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,490.0 | 4,450.0 | 3.03× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 940.0 | 310.0 | 3.03× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,590.0 | 4,480.0 | 3.03× faster |
| 2D vector negation | pre-existing rows | 248.1 | 81.7 | 3.04× faster |
| Output reuse: greater | 8 × 3, float64 | 410.0 | 135.0 | 3.04× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 2,300.0 | 3.04× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| Arguments: index range | 8 × 3, float64 | 1,250.0 | 410.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 2,000.0 | 3.05× faster |
| Arguments: var correction | 512 × 3, float64 | 13,635.0 | 4,470.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,800.0 | 1,900.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,800.0 | 1,900.0 | 3.05× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 540.5 | 176.7 | 3.06× faster |
| squared distance | 1,024 elements | 1,343.6 | 438.3 | 3.07× faster |
| Arguments: reshape copy | 8 × 3, float64 | 690.0 | 225.0 | 3.07× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 430.0 | 140.0 | 3.07× faster |
| Output reuse: clip | 8 × 3, float64 | 1,230.0 | 400.0 | 3.08× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| Output reuse: maximum | 8 × 3, float64 | 400.0 | 130.0 | 3.08× faster |
| 3D vector addition | indexed row, tuple as left operand | 541.2 | 175.6 | 3.08× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 535.0 | 173.1 | 3.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| Output reuse: std | 512 × 3, float64 | 13,830.0 | 4,470.0 | 3.09× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,100.0 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| vstack | 1,024 elements | 1,865.5 | 597.0 | 3.12× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 800.0 | 3.12× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,220.0 | 710.0 | 3.13× faster |
| isneginf | 1,024 elements | 1,296.5 | 414.5 | 3.13× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,950.0 | 1,900.0 | 3.13× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 537.8 | 171.6 | 3.13× faster |
| 2D vector subtraction | existing row, tuple as right operand | 414.8 | 132.3 | 3.14× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.1 | 2,200.0 | 3.14× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.1 | 2,200.0 | 3.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 700.0 | 3.14× faster |
| Output reuse: less | 8 × 3, float64 | 410.0 | 130.0 | 3.15× faster |
| Output reuse: greater equal | 8 × 3, float64 | 410.0 | 130.0 | 3.15× faster |
| random.rand | 1,024 elements | 3,835.5 | 1,215.0 | 3.16× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 790.0 | 250.0 | 3.16× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,650.0 | 1,470.0 | 3.16× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 950.0 | 300.0 | 3.17× faster |
| 2D vector addition | existing row, tuple as right operand | 421.1 | 132.8 | 3.17× faster |
| eye | 32 × 32 | 1,013.5 | 319.5 | 3.17× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,050.0 | 1,900.0 | 3.18× faster |
| diag | 3 elements | 742.0 | 233.0 | 3.18× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,100.0 | 1,600.0 | 3.19× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,690.0 | 530.0 | 3.19× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 250.0 | 3.20× faster |
| Arguments: searchsorted right | 8 elements | 640.0 | 200.0 | 3.20× faster |
| Output reuse: logical not | 512 × 3, float64 | 850.0 | 265.0 | 3.21× faster |
| random.rand | 3 elements | 393.0 | 122.5 | 3.21× faster |
| sort | 3 elements, non-monotonic | 592.0 | 184.5 | 3.21× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,150.0 | 3.21× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,060.0 | 330.0 | 3.21× faster |
| Output reuse: hypot | 8 × 3, float64 | 450.0 | 140.0 | 3.21× faster |
| Arguments: fromiter count | 512 Python integers | 7,020.0 | 2,180.0 | 3.22× faster |
| 2D vector subtraction | existing row, tuple as left operand | 423.0 | 131.3 | 3.22× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,290.0 | 710.0 | 3.23× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,360.0 | 730.0 | 3.23× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 421.1 | 129.9 | 3.24× faster |
| 3D vector addition | existing row, tuple as right operand | 445.9 | 137.3 | 3.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 650.0 | 200.0 | 3.25× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,020.0 | 4,310.0 | 3.25× faster |
| trace | 32 × 32 | 706.0 | 217.0 | 3.25× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,055.0 | 4,320.0 | 3.25× faster |
| 2D vector addition | existing row, tuple as left operand | 422.1 | 129.7 | 3.25× faster |
| Arguments: std correction | 512 × 3, float64 | 14,035.0 | 4,310.0 | 3.26× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,840.0 | 565.0 | 3.26× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,050.0 | 4,000.0 | 3.26× faster |
| 3D vector subtraction | existing row, tuple as right operand | 438.3 | 134.3 | 3.26× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 6,200.0 | 3.27× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,100.0 | 4,000.0 | 3.27× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,540.0 | 470.0 | 3.28× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,100.0 | 3.29× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,840.0 | 560.0 | 3.29× faster |
| determinant | 32 × 32 | 6,373.2 | 1,937.8 | 3.29× faster |
| Output reuse: positive | 512 × 3, float64 | 790.0 | 240.0 | 3.29× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 418.4 | 127.1 | 3.29× faster |
| linalg.det | 32 × 32 | 6,375.3 | 1,935.7 | 3.29× faster |
| matmul | 3 elements | 475.7 | 144.3 | 3.30× faster |
| eye | 2 × 2 | 707.5 | 214.5 | 3.30× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,420.0 | 1,340.0 | 3.30× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 424.8 | 128.5 | 3.31× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,320.0 | 700.0 | 3.31× faster |
| fromiter | 1,024 elements | 13,607.5 | 4,088.5 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 999.9 | 300.0 | 3.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 999.9 | 300.0 | 3.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 6,000.0 | 3.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| in-place right shift | 3 elements | 500.0 | 150.0 | 3.33× faster |
| Arguments: take clip | 8 × 3, float64 | 700.0 | 210.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 299.9 | 3.33× faster |
| operator.matmul | 1,024 elements | 932.5 | 279.0 | 3.34× faster |
| count nonzero | 1,024 elements | 585.0 | 174.0 | 3.36× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 950.0 | 3.37× faster |
| cumprod | 1,024 elements | 4,271.7 | 1,267.2 | 3.37× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 444.5 | 131.8 | 3.37× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| Output reuse: left shift | 8 × 3, int64 | 440.0 | 130.0 | 3.38× faster |
| Output reuse: right shift | 8 × 3, int64 | 440.0 | 130.0 | 3.38× faster |
| 3D vector subtraction | existing row, tuple as left operand | 451.0 | 133.2 | 3.39× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,050.0 | 900.0 | 3.39× faster |
| dot | 1,024 elements | 814.9 | 240.4 | 3.39× faster |
| random.uniform | 1,024 elements | 4,592.5 | 1,352.5 | 3.40× faster |
| column stack | 3 elements | 1,265.5 | 372.5 | 3.40× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 1,000.0 | 3.40× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| Arguments: index tuple | 8 × 3, float64 | 920.0 | 270.0 | 3.41× faster |
| inner | 1,024 elements | 949.0 | 278.5 | 3.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| Arguments: take wrap | 8 × 3, float64 | 720.0 | 210.0 | 3.43× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,580.0 | 460.0 | 3.43× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 448.6 | 130.6 | 3.43× faster |
| positive | 1,024 elements | 639.1 | 186.0 | 3.44× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 444.9 | 129.4 | 3.44× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,375.0 | 690.0 | 3.44× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 420.5 | 122.0 | 3.45× faster |
| vstack | 3 elements | 1,368.5 | 397.0 | 3.45× faster |
| Arguments: unique equal nan | 512 elements | 7,775.0 | 2,255.0 | 3.45× faster |
| Output reuse: mean | 512 × 3, float64 | 5,250.0 | 1,520.0 | 3.45× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,100.0 | 3.45× faster |
| 3D vector addition | existing row, tuple as left operand | 452.4 | 130.9 | 3.46× faster |
| diff | 1,024 elements | 1,534.5 | 442.5 | 3.47× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,250.0 | 360.0 | 3.47× faster |
| Arguments: index tuple | 512 × 3, float64 | 940.0 | 270.0 | 3.48× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,610.0 | 1,320.0 | 3.49× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 800.0 | 3.50× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise and | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise xor | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place left shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place right shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 480.0 | 3.50× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,000.0 | 1,700.0 | 3.53× faster |
| integer divide | 3 elements, int64 | 528.1 | 149.5 | 3.53× faster |
| vecdot | 3 elements | 438.5 | 124.0 | 3.54× faster |
| sin | 1,024 elements | 4,103.3 | 1,159.9 | 3.54× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 2,600.0 | 3.54× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,260.0 | 1,200.0 | 3.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 450.0 | 3.56× faster |
| trace | 1 × 3 | 697.5 | 196.0 | 3.56× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,890.0 | 530.0 | 3.57× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,300.0 | 2,600.0 | 3.58× faster |
| Arguments: astype dtype | 512 × 3, float64 | 895.0 | 250.0 | 3.58× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 445.3 | 124.2 | 3.59× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,850.0 | 1,350.0 | 3.59× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 999.9 | 3.60× faster |
| cross | 1,024 × 3 | 18,542.0 | 5,146.3 | 3.60× faster |
| integer true divide | 3 elements, int64 | 542.1 | 150.3 | 3.61× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,970.0 | 1,100.0 | 3.61× faster |
| diff | 3 elements | 1,285.0 | 356.0 | 3.61× faster |
| ravel multi index | 3 elements | 606.5 | 168.0 | 3.61× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,265.0 | 350.0 | 3.61× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,500.0 | 2,900.0 | 3.62× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,800.0 | 1,600.0 | 3.62× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,125.0 | 1,960.0 | 3.64× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 1,100.0 | 3.64× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,550.0 | 2,900.0 | 3.64× faster |
| all | 1,024 elements | 1,582.5 | 432.4 | 3.66× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 600.0 | 3.67× faster |
| stack | 1,024 elements | 1,847.9 | 503.9 | 3.67× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 440.5 | 120.0 | 3.67× faster |
| arcsinh | 1,024 elements | 6,709.5 | 1,826.0 | 3.67× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,730.0 | 470.0 | 3.68× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,805.0 | 2,660.0 | 3.69× faster |
| Array protocol: iter | 1,024 int64 elements | 19,297.0 | 5,234.6 | 3.69× faster |
| squared length | 1,024 elements | 850.8 | 230.4 | 3.69× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,636.0 | 5,310.1 | 3.70× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,740.0 | 470.0 | 3.70× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 261.0 | 70.5 | 3.70× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,600.0 | 700.0 | 3.71× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 1,050.0 | 3.71× faster |
| integer operator.matmul | 3 elements, int64 | 463.8 | 124.8 | 3.72× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,950.0 | 1,600.0 | 3.72× faster |
| Array protocol: iter | 3 int64 elements | 386.3 | 103.5 | 3.73× faster |
| rollaxis | 1 × 3 | 505.5 | 135.0 | 3.74× faster |
| meshgrid | two 32-element vectors | 6,917.0 | 1,845.5 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 750.0 | 200.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 750.0 | 200.0 | 3.75× faster |
| take | 3 elements | 623.0 | 165.5 | 3.76× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 850.0 | 3.76× faster |
| Output reuse: argmin | 8 × 3, float64 | 640.0 | 170.0 | 3.76× faster |
| Output reuse: argmax | 8 × 3, float64 | 640.0 | 170.0 | 3.76× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 1,300.0 | 3.77× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 2,550.0 | 3.80× faster |
| rollaxis | 16 × 64 | 515.0 | 135.0 | 3.81× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,650.0 | 430.0 | 3.84× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,565.0 | 1,450.0 | 3.84× faster |
| interp.unordered | 1,024 elements | 42,937.0 | 11,153.0 | 3.85× faster |
| Arguments: take clip | 512 × 3, float64 | 3,680.0 | 955.0 | 3.85× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,665.0 | 1,210.0 | 3.86× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| Arguments: full like shape | 8 × 3, float64 | 810.0 | 210.0 | 3.86× faster |
| isposinf | 1,024 elements | 1,589.5 | 412.0 | 3.86× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 580.0 | 150.0 | 3.87× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,475.0 | 1,670.0 | 3.88× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,280.0 | 330.0 | 3.88× faster |
| identity | 32 × 32 | 1,329.0 | 342.5 | 3.88× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,630.0 | 420.0 | 3.88× faster |
| argmax | 1,024 elements | 1,202.5 | 309.5 | 3.89× faster |
| degrees | 1,024 elements | 1,202.6 | 309.4 | 3.89× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,500.0 | 900.0 | 3.89× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 900.0 | 3.89× faster |
| rad2deg | 1,024 elements | 1,202.4 | 308.6 | 3.90× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 1,100.0 | 3.91× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,330.0 | 340.0 | 3.91× faster |
| broadcast arrays | 1,024 elements | 831.5 | 212.5 | 3.91× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,880.0 | 480.0 | 3.92× faster |
| flatnonzero | 3 elements | 756.0 | 192.0 | 3.94× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,850.0 | 2,500.0 | 3.94× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,105.0 | 280.0 | 3.95× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,110.0 | 280.0 | 3.96× faster |
| broadcast arrays | 3 elements | 827.0 | 208.5 | 3.97× faster |
| Array protocol: repr | 1,024 int64 elements | 15,915.0 | 3,999.9 | 3.98× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 900.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 350.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 450.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 800.0 | 200.0 | 4.00× faster |
| in-place bitwise xor | 3 elements | 600.0 | 150.0 | 4.00× faster |
| unique: return index | 512 elements | 13,130.0 | 3,270.0 | 4.02× faster |
| full like | 3 elements | 626.5 | 156.0 | 4.02× faster |
| moveaxis | 1 × 3 | 1,680.0 | 417.5 | 4.02× faster |
| Output reuse: stack | 8 × 3, float64 | 1,615.0 | 400.0 | 4.04× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 810.0 | 200.0 | 4.05× faster |
| interp.unordered | 3 elements | 642.0 | 158.5 | 4.05× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,350.0 | 1,320.0 | 4.05× faster |
| broadcast shapes | 3 elements | 797.0 | 196.5 | 4.06× faster |
| broadcast shapes | 1,024 elements | 790.5 | 194.5 | 4.06× faster |
| distance | 1,024 elements | 1,976.5 | 484.9 | 4.08× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 860.0 | 210.0 | 4.10× faster |
| moveaxis | 16 × 64 | 1,707.0 | 415.5 | 4.11× faster |
| ix  | 1,024 elements | 1,479.7 | 359.7 | 4.11× faster |
| around | 1,024 elements | 871.0 | 211.5 | 4.12× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,565.0 | 380.0 | 4.12× faster |
| sin out | 512 elements | 2,720.0 | 660.0 | 4.12× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,440.0 | 1,320.0 | 4.12× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,650.0 | 400.0 | 4.12× faster |
| integer operator.true divide | 3 elements, int64 | 552.0 | 133.8 | 4.13× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 870.0 | 210.0 | 4.14× faster |
| Arguments: ones like shape | 8 × 3, float64 | 830.0 | 200.0 | 4.15× faster |
| where | 3 elements | 490.9 | 117.9 | 4.16× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,750.0 | 3,300.0 | 4.17× faster |
| ix  | 3 elements | 1,465.6 | 351.7 | 4.17× faster |
| full | 3 elements | 481.5 | 115.5 | 4.17× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| vecdot | 1,024 elements | 878.0 | 209.0 | 4.20× faster |
| cumsum | 1,024 elements | 4,255.5 | 1,008.0 | 4.22× faster |
| ptp | 1,024 elements | 1,540.5 | 364.5 | 4.23× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 850.0 | 4.24× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,550.0 | 600.0 | 4.25× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 770.0 | 180.0 | 4.28× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 699.9 | 4.29× faster |
| stack | 3 elements | 1,349.3 | 314.0 | 4.30× faster |
| searchsorted | 3 elements | 595.5 | 138.5 | 4.30× faster |
| hypot | 1,024 elements | 3,179.3 | 738.9 | 4.30× faster |
| identity | 2 × 2 | 1,034.0 | 240.0 | 4.31× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| Array method: sum | 3 elements | 379.3 | 87.5 | 4.33× faster |
| interp | 3 elements | 657.0 | 151.5 | 4.34× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 3,100.0 | 4.35× faster |
| repeat | 3 elements | 571.0 | 131.0 | 4.36× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,090.0 | 250.0 | 4.36× faster |
| Array protocol: contains | 1,024 int64 elements | 1,132.5 | 259.4 | 4.37× faster |
| log10 | 1,024 elements | 4,707.0 | 1,073.0 | 4.39× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,800.0 | 410.0 | 4.39× faster |
| Array method: mean | 1,024 elements | 1,556.5 | 353.5 | 4.40× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,650.0 | 600.0 | 4.42× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,210.0 | 500.0 | 4.42× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,550.0 | 350.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D vector cross product | pre-existing rows | 314.1 | 70.9 | 4.43× faster |
| round | 1,024 elements | 811.3 | 182.3 | 4.45× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,155.0 | 6,995.0 | 4.45× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.0 | 480.0 | 4.46× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,820.0 | 1,525.0 | 4.47× faster |
| operator.matmul | 3 elements | 496.5 | 110.5 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 899.9 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 899.9 | 200.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 600.0 | 4.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 900.0 | 200.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 900.0 | 200.0 | 4.50× faster |
| Array method: all | 3 elements | 638.4 | 140.6 | 4.54× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,460.0 | 6,925.0 | 4.54× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,820.0 | 6,120.0 | 4.55× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,640.0 | 360.0 | 4.56× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,770.0 | 385.0 | 4.60× faster |
| nansum | 1,024 elements, finite/NaN | 4,393.0 | 955.0 | 4.60× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.0 | 460.0 | 4.61× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,770.0 | 380.0 | 4.66× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,200.0 | 900.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,380.0 | 295.0 | 4.68× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,560.0 | 545.0 | 4.70× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| inner | 3 elements | 514.5 | 109.0 | 4.72× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 550.0 | 4.73× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| std | 1,024 elements | 5,847.5 | 1,230.5 | 4.75× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,570.0 | 540.0 | 4.76× faster |
| hstack | 1,024 elements | 1,506.6 | 316.2 | 4.76× faster |
| fabs | 1,024 elements | 1,534.5 | 322.0 | 4.77× faster |
| ravel multi index | 1,024 elements | 3,661.0 | 767.0 | 4.77× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,300.0 | 900.0 | 4.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,350.0 | 700.0 | 4.79× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,610.0 | 5,965.0 | 4.80× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,930.0 | 2,060.0 | 4.82× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,640.0 | 340.0 | 4.82× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,700.0 | 350.0 | 4.86× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,920.0 | 2,035.0 | 4.87× faster |
| Output reuse: prod | 512 × 3, float64 | 5,245.0 | 1,070.0 | 4.90× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,570.0 | 320.0 | 4.91× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 650.0 | 4.92× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,220.0 | 450.0 | 4.93× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,230.0 | 450.0 | 4.96× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,720.0 | 950.0 | 4.97× faster |
| Array method: any | 1,024 elements | 1,198.5 | 241.0 | 4.97× faster |
| argmax | 3 elements | 679.5 | 136.0 | 5.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,000.0 | 200.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,500.0 | 1,100.0 | 5.00× faster |
| in-place floor divide | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 100.0 | 5.00× faster |
| sum | 1,024 elements | 1,079.6 | 215.3 | 5.01× faster |
| expand dims | 1,024 elements | 1,036.0 | 206.0 | 5.03× faster |
| Output reuse: stack | 512 × 3, float64 | 4,480.0 | 890.0 | 5.03× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,210.0 | 5,000.0 | 5.04× faster |
| expand dims | 3 elements | 1,042.0 | 206.5 | 5.05× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,215.0 | 4,995.0 | 5.05× faster |
| argmin | 3 elements | 661.5 | 129.5 | 5.11× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,915.0 | 570.0 | 5.11× faster |
| Output reuse: amax | 8 × 3, float64 | 1,280.0 | 250.0 | 5.12× faster |
| broadcast to | 1,024 elements | 1,469.5 | 286.0 | 5.14× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,700.0 | 5.15× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,700.0 | 5.15× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,550.0 | 300.0 | 5.17× faster |
| zeros like: dtype=float | 512 elements | 880.0 | 170.0 | 5.18× faster |
| around | 3 elements | 663.5 | 128.0 | 5.18× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 2,700.0 | 5.19× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 2,700.0 | 5.19× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,510.0 | 1,060.0 | 5.20× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 1,000.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,860.0 | 4,970.0 | 5.20× faster |
| nonzero | 1,024 elements | 2,957.5 | 568.0 | 5.21× faster |
| zeros like: dtype=bool | 8 elements | 730.0 | 140.0 | 5.21× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,460.0 | 280.0 | 5.21× faster |
| argsort | 3 elements, non-monotonic | 769.5 | 147.5 | 5.22× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,880.0 | 4,950.0 | 5.23× faster |
| zeros like: dtype=int | 512 elements | 890.0 | 170.0 | 5.24× faster |
| meshgrid | two 3-element vectors | 6,270.5 | 1,197.5 | 5.24× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,100.0 | 400.0 | 5.25× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 400.0 | 5.25× faster |
| broadcast to | 3 elements | 1,516.0 | 288.0 | 5.26× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,590.0 | 5,020.0 | 5.30× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,590.0 | 300.0 | 5.30× faster |
| amax | 1,024 elements | 969.8 | 182.8 | 5.31× faster |
| dot | 3 elements | 386.0 | 72.6 | 5.32× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,490.0 | 280.0 | 5.32× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 600.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,600.0 | 300.0 | 5.33× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,360.0 | 630.0 | 5.33× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,720.0 | 5,000.0 | 5.34× faster |
| flatnonzero | 1,024 elements | 3,335.5 | 623.5 | 5.35× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,320.0 | 620.0 | 5.35× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,750.0 | 700.0 | 5.36× faster |
| zeros like | 1,024 elements | 890.9 | 166.2 | 5.36× faster |
| 3D vector dot product | pre-existing rows | 387.9 | 72.3 | 5.37× faster |
| Output reuse: amin | 8 × 3, float64 | 1,290.0 | 240.0 | 5.38× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,885.0 | 5,000.0 | 5.38× faster |
| array | 1,024 elements | 21,269.5 | 3,950.3 | 5.38× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 2,600.0 | 5.38× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,600.0 | 2,700.0 | 5.41× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,250.0 | 599.9 | 5.42× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,500.0 | 830.0 | 5.42× faster |
| 2D vector dot product | pre-existing rows | 385.8 | 71.1 | 5.43× faster |
| interp | 1,024 elements | 4,776.0 | 877.5 | 5.44× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 1,100.0 | 5.45× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,280.0 | 4,975.0 | 5.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,500.0 | 1,000.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| array split | 1,024 elements | 3,817.5 | 693.0 | 5.51× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,350.0 | 2,600.0 | 5.52× faster |
| amin | 1,024 elements | 1,017.5 | 184.1 | 5.53× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,600.0 | 5.58× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,600.0 | 5.58× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,600.0 | 5.58× faster |
| split | 1,024 elements | 4,278.5 | 764.0 | 5.60× faster |
| zeros like: dtype=float | 8 elements | 730.0 | 130.0 | 5.62× faster |
| array split | 3 elements | 3,212.0 | 572.0 | 5.62× faster |
| split | 3 elements | 3,649.0 | 646.5 | 5.64× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,700.0 | 2,600.0 | 5.65× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| Array method: mean | 3 elements | 1,309.0 | 231.0 | 5.67× faster |
| zeros like: dtype=int | 8 elements | 740.0 | 130.0 | 5.69× faster |
| argwhere | 1,024 elements | 4,063.1 | 711.9 | 5.71× faster |
| zeros like: dtype=bool | 512 elements | 800.0 | 140.0 | 5.71× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,150.0 | 900.0 | 5.72× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,410.0 | 420.0 | 5.74× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,900.0 | 505.0 | 5.74× faster |
| radians | 1,024 elements | 1,200.5 | 208.9 | 5.75× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 400.0 | 5.75× faster |
| deg2rad | 1,024 elements | 1,200.7 | 208.1 | 5.77× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 900.0 | 5.78× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,860.0 | 320.0 | 5.81× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,690.0 | 290.0 | 5.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,750.0 | 300.0 | 5.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 600.0 | 5.83× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 15,200.0 | 2,600.0 | 5.85× faster |
| Output reuse: logical and | 8 × 3, float64 | 940.0 | 160.0 | 5.88× faster |
| Output reuse: radians | 512 × 3, float64 | 1,645.0 | 280.0 | 5.88× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 900.0 | 5.89× faster |
| bincount | 1,024 elements | 1,542.5 | 260.5 | 5.92× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| searchsorted | 1,024 elements | 9,608.0 | 1,577.5 | 6.09× faster |
| round | 3 elements | 601.0 | 97.9 | 6.14× faster |
| argmin | 1,024 elements | 1,193.0 | 193.5 | 6.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,850.0 | 300.0 | 6.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 600.0 | 6.17× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,600.0 | 420.0 | 6.19× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,290.0 | 530.0 | 6.21× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,135.0 | 3,400.0 | 6.22× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,550.0 | 410.0 | 6.22× faster |
| ones like | 3 elements | 756.0 | 121.5 | 6.22× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,500.0 | 400.0 | 6.25× faster |
| Output reuse: logical xor | 8 × 3, float64 | 940.0 | 150.0 | 6.27× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,150.0 | 500.0 | 6.30× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,040.0 | 165.0 | 6.30× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,455.0 | 230.0 | 6.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 300.0 | 6.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,080.0 | 170.0 | 6.35× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,290.0 | 360.0 | 6.36× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 800.0 | 6.38× faster |
| Arguments: unique options | 512 elements | 20,790.0 | 3,260.0 | 6.38× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,270.0 | 355.0 | 6.39× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| Output reuse: prod | 8 × 3, float64 | 1,160.0 | 180.0 | 6.44× faster |
| random.randint | 1,024 elements | 8,121.0 | 1,260.0 | 6.45× faster |
| ones | 3 elements | 529.2 | 81.3 | 6.51× faster |
| unique: return index | 8 elements | 2,740.0 | 420.0 | 6.52× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,770.0 | 270.0 | 6.56× faster |
| prod | 3 elements | 876.5 | 133.5 | 6.57× faster |
| Output reuse: logical or | 8 × 3, float64 | 920.0 | 140.0 | 6.57× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 500.0 | 6.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 500.0 | 6.60× faster |
| Output reuse: sum | 8 × 3, float64 | 1,195.0 | 180.0 | 6.64× faster |
| Arguments: interp period | 8 elements | 5,925.0 | 885.0 | 6.69× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 700.0 | 6.71× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| squared length | 3 elements | 424.0 | 62.5 | 6.78× faster |
| 3D vector squared length | pre-existing rows | 421.3 | 62.1 | 6.78× faster |
| cumsum | 3 elements | 887.5 | 130.5 | 6.80× faster |
| isneginf | 3 elements | 843.0 | 123.5 | 6.83× faster |
| ptp | 3 elements | 1,330.5 | 194.5 | 6.84× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 700.0 | 6.86× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,671.5 | 1,984.5 | 6.89× faster |
| mean | 1,024 elements | 1,825.0 | 264.5 | 6.90× faster |
| diagflat | 32 elements | 2,597.5 | 375.0 | 6.93× faster |
| 2D vector squared length | pre-existing rows | 423.5 | 61.0 | 6.94× faster |
| outer | 3 elements | 1,197.0 | 172.0 | 6.96× faster |
| random.uniform | 3 elements | 1,048.5 | 150.5 | 6.97× faster |
| tile | 1,024 elements | 2,179.0 | 312.0 | 6.98× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 600.0 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 600.0 | 7.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 300.0 | 7.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,500.0 | 500.0 | 7.00× faster |
| Arguments: index memoryview | 8 × 3, float64 | 980.0 | 140.0 | 7.00× faster |
| Output reuse: take | 8 × 3, float64 | 990.0 | 140.0 | 7.07× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,720.0 | 380.0 | 7.16× faster |
| Output reuse: all | 8 × 3, float64 | 1,220.0 | 170.0 | 7.18× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 700.0 | 7.29× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,020.0 | 140.0 | 7.29× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 300.0 | 7.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 500.0 | 7.40× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 700.0 | 7.43× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,900.0 | 1,600.0 | 7.44× faster |
| any | 3 elements | 1,143.0 | 153.5 | 7.45× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,210.0 | 160.0 | 7.56× faster |
| Output reuse: any | 8 × 3, float64 | 1,215.0 | 160.0 | 7.59× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,590.0 | 340.0 | 7.62× faster |
| interp.periodic | 3 elements | 5,588.0 | 733.5 | 7.62× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,290.0 | 300.0 | 7.63× faster |
| zeros like | 3 elements | 700.7 | 91.4 | 7.67× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,235.0 | 160.0 | 7.72× faster |
| clip | 3 elements | 1,164.0 | 150.7 | 7.72× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,900.0 | 375.0 | 7.73× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,000.0 | 1,550.0 | 7.74× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,550.0 | 200.0 | 7.75× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,560.0 | 330.0 | 7.76× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,740.0 | 1,640.0 | 7.77× faster |
| hstack | 3 elements | 973.8 | 125.3 | 7.77× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,475.0 | 1,605.0 | 7.77× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,410.0 | 1,595.0 | 7.78× faster |
| linspace: dtype=float64 | 8 samples | 2,810.0 | 360.0 | 7.81× faster |
| Output reuse: isneginf | 8 × 3, float64 | 860.0 | 110.0 | 7.82× faster |
| diagflat | 3 elements | 2,223.5 | 284.0 | 7.83× faster |
| linspace: dtype=int64 | 8 samples | 3,230.0 | 410.0 | 7.88× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,190.0 | 145.0 | 8.21× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 300.0 | 8.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 300.0 | 8.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 300.0 | 8.33× faster |
| amin | 3 elements | 848.8 | 101.7 | 8.35× faster |
| Output reuse: take | 512 × 3, float64 | 3,450.0 | 410.0 | 8.41× faster |
| cumprod | 3 elements | 811.7 | 96.2 | 8.44× faster |
| amax | 3 elements | 845.6 | 99.1 | 8.53× faster |
| linspace: dtype=bool | 8 samples | 3,000.0 | 350.0 | 8.57× faster |
| isposinf | 3 elements | 1,025.5 | 119.5 | 8.58× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,295.0 | 150.0 | 8.63× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,100.0 | 240.0 | 8.75× faster |
| 3D vector squared distance | pre-existing rows | 662.9 | 75.6 | 8.77× faster |
| indices | 2 × 2 | 1,549.5 | 176.0 | 8.80× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,765.0 | 200.0 | 8.82× faster |
| squared distance | 3 elements | 668.0 | 75.6 | 8.84× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,770.0 | 200.0 | 8.85× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 300.0 | 9.00× faster |
| roll | 1,024 elements | 3,859.5 | 427.5 | 9.03× faster |
| linspace: retstep=True | 8 samples | 2,590.0 | 285.0 | 9.09× faster |
| distance | 3 elements | 1,145.2 | 125.7 | 9.11× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| 2D vector squared distance | pre-existing rows | 667.8 | 72.5 | 9.21× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,450.0 | 699.9 | 9.22× faster |
| sum | 3 elements | 876.5 | 95.0 | 9.23× faster |
| Output reuse: any | 512 × 3, float64 | 4,340.0 | 470.0 | 9.23× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 400.0 | 9.25× faster |
| linspace: endpoint=False | 8 samples | 2,410.0 | 260.0 | 9.27× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 699.9 | 9.29× faster |
| linspace | 1,024 elements | 3,199.3 | 339.9 | 9.41× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 700.0 | 9.43× faster |
| 3D vector distance | pre-existing rows | 1,073.0 | 113.1 | 9.49× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 400.0 | 9.50× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,220.0 | 230.0 | 9.65× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,220.0 | 230.0 | 9.65× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,070.0 | 110.0 | 9.73× faster |
| 2D vector distance | pre-existing rows | 1,075.7 | 109.5 | 9.82× faster |
| 3D vector length (norm) | pre-existing rows | 770.4 | 78.1 | 9.86× faster |
| linalg.norm | 3 elements | 776.9 | 78.1 | 9.95× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,300.0 | 330.0 | 10.00× faster |
| Output reuse: all | 512 × 3, float64 | 4,610.0 | 460.0 | 10.02× faster |
| 2D vector length (norm) | pre-existing rows | 774.1 | 76.3 | 10.15× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,760.0 | 170.0 | 10.35× faster |
| nansum | 3 elements, finite/NaN | 2,242.0 | 216.5 | 10.36× faster |
| determinant | 3 × 3 | 1,411.7 | 134.3 | 10.51× faster |
| any | 1,024 elements | 1,627.5 | 154.0 | 10.57× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,330.0 | 1,260.0 | 10.58× faster |
| all | 3 elements | 1,062.3 | 99.7 | 10.65× faster |
| linalg.det | 3 × 3 | 1,438.6 | 134.1 | 10.73× faster |
| mean | 3 elements | 1,548.5 | 144.0 | 10.75× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,875.0 | 170.0 | 11.03× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,010.0 | 720.0 | 11.12× faster |
| random.randint | 3 elements | 2,344.0 | 210.5 | 11.14× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 600.0 | 11.50× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 600.0 | 11.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 600.0 | 11.50× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,950.0 | 600.0 | 11.58× faster |
| Output reuse: mean | 8 × 3, float64 | 2,220.0 | 190.0 | 11.68× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,545.0 | 130.0 | 11.88× faster |
| tile | 3 elements | 1,654.0 | 133.0 | 12.44× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,635.0 | 2,135.0 | 12.48× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 200.0 | 12.50× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,010.0 | 2,140.0 | 12.62× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,645.0 | 2,100.0 | 12.69× faster |
| nanmin | 3 elements, finite/NaN | 1,620.5 | 125.5 | 12.91× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,135.0 | 2,095.0 | 12.95× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 500.0 | 13.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 500.0 | 13.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 500.0 | 13.00× faster |
| unique: return counts | 8 elements | 4,810.0 | 370.0 | 13.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| nanmax | 3 elements, finite/NaN | 1,592.0 | 120.5 | 13.21× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,000.0 | 450.0 | 13.33× faster |
| Output reuse: var | 8 × 3, float64 | 5,300.0 | 390.0 | 13.59× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,450.0 | 400.0 | 13.62× faster |
| argwhere | 3 elements | 1,328.9 | 97.4 | 13.64× faster |
| normalize | 3 elements | 1,195.4 | 87.3 | 13.69× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,245.0 | 600.0 | 13.74× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,930.0 | 140.0 | 13.79× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 500.0 | 13.80× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 500.0 | 13.80× faster |
| Output reuse: std | 8 × 3, float64 | 5,530.0 | 400.0 | 13.82× faster |
| 3D vector normalization | pre-existing rows | 1,217.5 | 87.2 | 13.96× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,600.0 | 400.0 | 14.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 500.0 | 14.00× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,680.0 | 190.0 | 14.11× faster |
| 2D vector normalization | pre-existing rows | 1,222.2 | 85.5 | 14.29× faster |
| roll | 3 elements | 3,498.5 | 241.0 | 14.52× faster |
| Array protocol: contains | 3 int64 elements | 877.1 | 59.2 | 14.82× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 399.9 | 15.00× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,615.0 | 1,970.0 | 15.03× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,050.0 | 400.0 | 15.12× faster |
| linspace | 3 elements | 2,452.4 | 160.9 | 15.24× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 400.0 | 15.25× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,325.0 | 480.0 | 15.26× faster |
| random.seed | seed value | 1,423.0 | 93.0 | 15.30× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,345.0 | 1,965.0 | 15.44× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,200.0 | 400.0 | 15.50× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,040.0 | 1,610.0 | 15.55× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,900.0 | 1,595.0 | 15.61× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,500.0 | 155.0 | 16.13× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,655.0 | 1,585.0 | 16.19× faster |
| Arguments: unique equal nan | 8 elements | 4,720.0 | 290.0 | 16.28× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,800.0 | 350.0 | 16.57× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,780.0 | 1,550.0 | 16.63× faster |
| Arguments: unique options | 8 elements | 8,250.0 | 490.0 | 16.84× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,295.0 | 1,970.0 | 16.90× faster |
| Arguments: var correction | 8 × 3, float64 | 5,300.0 | 305.0 | 17.38× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,665.0 | 1,930.0 | 17.44× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,465.0 | 310.0 | 17.63× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,300.0 | 290.0 | 18.28× faster |
| Arguments: std correction | 8 × 3, float64 | 5,605.0 | 290.0 | 19.33× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,620.0 | 280.0 | 20.07× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,715.0 | 280.0 | 20.41× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,020.0 | 830.0 | 21.71× faster |
| std | 3 elements | 4,895.0 | 195.5 | 25.04× faster |
| unique | 3 elements | 4,700.0 | 177.7 | 26.45× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,270.0 | 640.0 | 26.98× faster |
| unique | 1,024 elements | 12,372.0 | 428.1 | 28.90× faster |
| isclose | 3 elements | 8,017.0 | 251.0 | 31.94× faster |
| unique: axis=0, return index | 8 × 2 | 13,970.0 | 390.0 | 35.82× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 187,635.0 | 5,225.0 | 35.91× faster |
| unique: axis=0, return counts | 512 × 2 | 136,375.0 | 3,775.0 | 36.13× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,550.0 | 510.0 | 38.33× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 153,335.0 | 3,740.0 | 41.00× faster |
| unique: axis=0, return index | 512 × 2 | 145,695.0 | 3,455.0 | 42.17× faster |
| unique: axis=0, return counts | 8 × 2 | 16,055.0 | 380.0 | 42.25× faster |
| allclose | 3 elements | 9,164.0 | 168.0 | 54.55× faster |
| 3D vector cross product | pre-existing rows | 9,813.5 | 92.5 | 106.09× faster |
| cross | 3 elements | 10,621.0 | 96.0 | 110.64× faster |
| Array protocol: repr | 3 int64 elements | 11,319.0 | 81.7 | 138.54× faster |
| coplanar | 4 points | 12,290.5 | 65.0 | 189.08× faster |
| coplanar | 1,024 points | 745,479.0 | 988.0 | 754.53× faster |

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

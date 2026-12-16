# nvarray full benchmark (arm64, windows)

**2026-12-16 08:09 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1989/1997**
Median nvarray vs NumPy: **3.00× faster** · Average nvarray vs NumPy: **4.65× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 76.5 | 84.0 | 1.10× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 76.5 | 84.0 | 1.10× slower |
| asarray **NumPy wins** | 1,024 elements | 76.5 | 83.5 | 1.09× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 76.5 | 83.5 | 1.09× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.4 | 51.7 | 1.01× slower |
| Array protocol: len | 3 int64 elements | 51.2 | 51.2 | same speed |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: array copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: array copy | 8 × 3, float64 | 105.0 | 100.0 | 1.05× faster |
| Arguments: asarray copy | 512 × 3, float64 | 105.0 | 100.0 | 1.05× faster |
| Array method: tobytes | 3 elements | 81.2 | 77.0 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 201.9 | 191.3 | 1.06× faster |
| Array method: tolist | 3 elements | 100.9 | 92.2 | 1.09× faster |
| Array method: reshape | 1,024 elements | 136.7 | 120.1 | 1.14× faster |
| Array method: tolist | 1,024 elements | 11,593.0 | 10,065.5 | 1.15× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 55,897.5 | 48,482.0 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,423.5 | 1,229.5 | 1.16× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 95.0 | 1.16× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,417.0 | 43,269.0 | 1.17× faster |
| Array method: transpose | 1,024 elements | 171.5 | 143.0 | 1.20× faster |
| Output reuse: isfinite | 512 × 3, float64 | 420.0 | 350.0 | 1.20× faster |
| Array method: tolist.rows | 3 × 3 float64 | 156.0 | 129.5 | 1.20× faster |
| Array protocol: reversed | 3 int64 elements | 214.1 | 177.2 | 1.21× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Output reuse: isnan | 512 × 3, float64 | 430.0 | 350.0 | 1.23× faster |
| Output reuse: isinf | 512 × 3, float64 | 430.0 | 350.0 | 1.23× faster |
| Array method: transpose | 3 elements | 175.5 | 142.5 | 1.23× faster |
| Array method: reshape | 3 elements | 137.4 | 109.1 | 1.26× faster |
| Array method: ravel | 1,024 elements | 97.4 | 77.3 | 1.26× faster |
| Array method: ravel | 3 elements | 97.5 | 77.2 | 1.26× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,627.9 | 1,233.0 | 1.32× faster |
| float64 | scalar 1,024 | 105.0 | 78.5 | 1.34× faster |
| float64 | scalar 3 | 105.5 | 78.5 | 1.34× faster |
| Output reuse: sqrt | 512 × 3, float64 | 780.0 | 580.0 | 1.34× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 50,988.5 | 37,542.5 | 1.36× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 112.0 | 82.0 | 1.37× faster |
| iterable | 3 elements | 108.0 | 77.5 | 1.39× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,820.0 | 4,160.0 | 1.40× faster |
| iterable | 1,024 elements | 108.5 | 77.5 | 1.40× faster |
| zeros | 1,024 elements | 229.8 | 162.5 | 1.41× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 46,708.0 | 32,409.5 | 1.44× faster |
| remainder | 3 elements | 268.2 | 185.1 | 1.45× faster |
| mod | 3 elements | 268.4 | 184.5 | 1.45× faster |
| integer add | 1,024 elements, int64 | 461.7 | 313.4 | 1.47× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,830.0 | 3,950.0 | 1.48× faster |
| true divide | 3 elements | 242.2 | 163.1 | 1.48× faster |
| zeros | 3 elements | 119.5 | 80.4 | 1.49× faster |
| divide | 3 elements | 242.8 | 163.3 | 1.49× faster |
| nvarray | 1,024 elements | 230.0 | 154.0 | 1.49× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 800.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| fmax | 1,024 elements | 525.0 | 348.5 | 1.51× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,272.3 | 1,506.0 | 1.51× faster |
| fmin.different | 1,024 elements | 491.0 | 323.0 | 1.52× faster |
| fmin | 1,024 elements | 533.5 | 348.0 | 1.53× faster |
| nvarray | 3 elements | 119.9 | 78.2 | 1.53× faster |
| empty | 3 elements | 119.8 | 78.1 | 1.53× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,000.0 | 1,300.0 | 1.54× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 1,300.0 | 1.54× faster |
| interp.periodic | 1,024 elements | 25,322.5 | 16,388.5 | 1.55× faster |
| Output reuse: square | 8 × 3, float64 | 250.0 | 160.0 | 1.56× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 6,050.0 | 1.57× faster |
| integer operator.add | 1,024 elements, int64 | 478.3 | 303.4 | 1.58× faster |
| abs | 1,024 elements | 411.1 | 260.5 | 1.58× faster |
| absolute | 1,024 elements | 412.5 | 261.2 | 1.58× faster |
| trunc | 3 elements | 256.0 | 162.0 | 1.58× faster |
| negative | 1,024 elements | 408.7 | 258.6 | 1.58× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,250.0 | 5,850.0 | 1.58× faster |
| sqrt | 1,024 elements | 613.0 | 386.9 | 1.58× faster |
| copysign | 3 elements | 281.0 | 177.0 | 1.59× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| Arguments: empty like shape | 8 × 3, float64 | 270.0 | 170.0 | 1.59× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,937.2 | 2,430.6 | 1.62× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,750.0 | 9,690.0 | 1.63× faster |
| Output reuse: rint | 512 × 3, float64 | 440.0 | 270.0 | 1.63× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,670.0 | 9,600.0 | 1.63× faster |
| floor divide | 3 elements | 269.0 | 163.8 | 1.64× faster |
| sqrt out | 512 elements | 460.0 | 280.0 | 1.64× faster |
| integer add | 3 elements, int64 | 247.6 | 150.5 | 1.65× faster |
| ndim | 1,024 elements | 152.5 | 92.5 | 1.65× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,880.0 | 9,620.0 | 1.65× faster |
| sin out | 8 elements | 290.0 | 175.0 | 1.66× faster |
| integer minimum | 1,024 elements, int64 | 505.3 | 304.3 | 1.66× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: square | 512 × 3, float64 | 450.0 | 270.0 | 1.67× faster |
| integer maximum | 1,024 elements, int64 | 505.4 | 303.2 | 1.67× faster |
| ndim | 3 elements | 153.5 | 92.0 | 1.67× faster |
| Output reuse: clip | 512 × 3, float64 | 2,240.0 | 1,340.0 | 1.67× faster |
| Output reuse: minimum | 512 × 3, float64 | 890.0 | 530.0 | 1.68× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,100.0 | 650.0 | 1.69× faster |
| empty | 1,024 elements | 141.4 | 83.5 | 1.69× faster |
| integer not equal | 1,024 elements, int64 | 453.2 | 266.9 | 1.70× faster |
| logical not | 1,024 elements | 668.2 | 393.1 | 1.70× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 850.0 | 500.0 | 1.70× faster |
| left shift | 3 elements | 246.1 | 144.5 | 1.70× faster |
| Output reuse: exp | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,050.0 | 1,200.0 | 1.71× faster |
| array | 3 elements | 218.9 | 128.1 | 1.71× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| ones | 1,024 elements | 708.6 | 413.0 | 1.72× faster |
| Output reuse: maximum | 512 × 3, float64 | 910.0 | 530.0 | 1.72× faster |
| Output reuse: divide | 512 × 3, float64 | 670.0 | 390.0 | 1.72× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,290.0 | 750.0 | 1.72× faster |
| integer subtract | 3 elements, int64 | 246.8 | 143.3 | 1.72× faster |
| integer less equal | 1,024 elements, int64 | 425.0 | 246.6 | 1.72× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,520.0 | 880.0 | 1.73× faster |
| integer less | 1,024 elements, int64 | 426.8 | 246.7 | 1.73× faster |
| frombuffer.writable | 1,024 elements | 163.5 | 94.5 | 1.73× faster |
| integer equal | 1,024 elements, int64 | 426.0 | 245.9 | 1.73× faster |
| integer multiply | 3 elements, int64 | 248.3 | 143.2 | 1.73× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,340.0 | 770.0 | 1.74× faster |
| integer greater equal | 1,024 elements, int64 | 431.0 | 246.8 | 1.75× faster |
| right shift | 3 elements | 246.4 | 141.0 | 1.75× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 350.0 | 200.0 | 1.75× faster |
| integer subtract | 1,024 elements, int64 | 463.9 | 264.8 | 1.75× faster |
| empty like | 3 elements | 205.0 | 117.0 | 1.75× faster |
| frombuffer.writable | 3 elements | 167.0 | 95.0 | 1.76× faster |
| integer greater | 1,024 elements, int64 | 433.0 | 246.2 | 1.76× faster |
| fmax | 3 elements | 284.5 | 161.5 | 1.76× faster |
| Output reuse: amax | 512 × 3, float64 | 9,265.0 | 5,255.0 | 1.76× faster |
| Arguments: searchsorted right | 512 elements | 670.0 | 380.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| Arguments: empty like shape | 512 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: log2 | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| fabs | 3 elements | 262.5 | 148.5 | 1.77× faster |
| Array protocol: unpickle | 3 int64 elements | 1,988.5 | 1,124.4 | 1.77× faster |
| integer floor divide | 3 elements, int64 | 247.8 | 139.6 | 1.78× faster |
| Arguments: fromiter count | 8 Python integers | 480.0 | 270.0 | 1.78× faster |
| Output reuse: expm1 | 8 × 3, float64 | 320.0 | 180.0 | 1.78× faster |
| fmin | 3 elements | 286.5 | 160.5 | 1.79× faster |
| Output reuse: tan | 512 × 3, float64 | 4,580.0 | 2,560.0 | 1.79× faster |
| Output reuse: arctan | 8 × 3, float64 | 340.0 | 190.0 | 1.79× faster |
| Array method: flatten | 3 elements | 164.0 | 91.3 | 1.80× faster |
| 3D vector component-wise division | pre-existing rows | 256.7 | 142.8 | 1.80× faster |
| Array method: copy | 3 elements | 162.9 | 90.6 | 1.80× faster |
| add | 1,024 elements | 483.7 | 268.9 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 899.9 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| Output reuse: radians | 8 × 3, float64 | 270.0 | 150.0 | 1.80× faster |
| Output reuse: floor | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| Output reuse: ceil | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| integer power | 3 elements, int64 | 247.4 | 137.1 | 1.80× faster |
| bitwise and | 1,024 elements | 465.4 | 257.7 | 1.81× faster |
| bitwise xor | 1,024 elements | 464.9 | 256.9 | 1.81× faster |
| integer pow | 3 elements, int64 | 247.4 | 136.6 | 1.81× faster |
| Array method: prod | 1,024 elements | 1,709.5 | 943.5 | 1.81× faster |
| Output reuse: signbit | 512 × 3, float64 | 400.0 | 220.0 | 1.82× faster |
| copysign | 1,024 elements | 710.0 | 390.5 | 1.82× faster |
| unique: return counts | 512 elements | 7,220.0 | 3,965.0 | 1.82× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: log | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| subtract | 1,024 elements | 480.6 | 263.2 | 1.83× faster |
| floor divide | 1,024 elements | 7,514.6 | 4,114.6 | 1.83× faster |
| Output reuse: divmod | 8 × 3, float64 | 895.0 | 490.0 | 1.83× faster |
| bitwise or | 1,024 elements | 471.8 | 258.3 | 1.83× faster |
| multiply | 1,024 elements | 481.7 | 263.4 | 1.83× faster |
| square | 3 elements | 258.0 | 141.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 330.0 | 180.0 | 1.83× faster |
| Output reuse: negative | 512 × 3, float64 | 440.0 | 240.0 | 1.83× faster |
| Output reuse: trunc | 512 × 3, float64 | 440.0 | 240.0 | 1.83× faster |
| fromiter | 3 elements | 390.5 | 212.5 | 1.84× faster |
| 2D vector component-wise division | pre-existing rows | 257.7 | 140.1 | 1.84× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 190.0 | 1.84× faster |
| arcsinh | 3 elements | 273.0 | 148.0 | 1.84× faster |
| Output reuse: sinh | 8 × 3, float64 | 360.0 | 195.0 | 1.85× faster |
| integer operator.not equal | 1,024 elements, int64 | 468.4 | 253.4 | 1.85× faster |
| sinh | 3 elements | 269.0 | 145.5 | 1.85× faster |
| bitwise xor | 3 elements | 249.0 | 134.5 | 1.85× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,400.0 | 1.86× faster |
| bitwise and | 3 elements | 250.9 | 135.1 | 1.86× faster |
| bitwise or | 3 elements | 251.4 | 135.3 | 1.86× faster |
| trunc | 1,024 elements | 448.0 | 241.0 | 1.86× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.0 | 145.0 | 1.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,050.0 | 1,100.0 | 1.86× faster |
| Output reuse: amin | 512 × 3, float64 | 9,290.0 | 4,970.0 | 1.87× faster |
| arctan | 3 elements | 261.0 | 139.5 | 1.87× faster |
| size | 3 elements | 183.5 | 98.0 | 1.87× faster |
| integer mod | 3 elements, int64 | 248.0 | 132.4 | 1.87× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 900.0 | 480.0 | 1.88× faster |
| Output reuse: abs | 512 × 3, float64 | 450.0 | 240.0 | 1.88× faster |
| integer operator.less | 1,024 elements, int64 | 437.8 | 233.2 | 1.88× faster |
| Output reuse: equal | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| Output reuse: not equal | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| Output reuse: greater | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| Output reuse: greater equal | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| integer remainder | 3 elements, int64 | 248.8 | 132.4 | 1.88× faster |
| logical xor | 3 elements | 247.6 | 131.7 | 1.88× faster |
| size | 1,024 elements | 184.5 | 98.0 | 1.88× faster |
| rint | 3 elements | 250.0 | 132.5 | 1.89× faster |
| integer operator.equal | 1,024 elements, int64 | 441.3 | 233.8 | 1.89× faster |
| Array method: copy | 1,024 elements | 335.5 | 177.7 | 1.89× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,499.9 | 4,500.0 | 1.89× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 900.0 | 1.89× faster |
| arcsin | 3 elements | 264.5 | 140.0 | 1.89× faster |
| nanmax | 1,024 elements, finite/NaN | 1,745.0 | 921.0 | 1.89× faster |
| Output reuse: log1p | 8 × 3, float64 | 360.0 | 190.0 | 1.89× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,320.0 | 4,390.0 | 1.90× faster |
| fmin.different | 3 elements | 256.5 | 135.0 | 1.90× faster |
| integer operator.less equal | 1,024 elements, int64 | 444.2 | 233.7 | 1.90× faster |
| integer less equal | 3 elements, int64 | 249.0 | 130.9 | 1.90× faster |
| Output reuse: less | 512 × 3, float64 | 780.0 | 410.0 | 1.90× faster |
| Output reuse: less equal | 512 × 3, float64 | 780.0 | 410.0 | 1.90× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| integer operator.subtract | 1,024 elements, int64 | 474.9 | 248.6 | 1.91× faster |
| integer not equal | 3 elements, int64 | 247.9 | 129.7 | 1.91× faster |
| isnan | 1,024 elements | 426.5 | 223.0 | 1.91× faster |
| integer operator.greater equal | 1,024 elements, int64 | 445.6 | 232.8 | 1.91× faster |
| integer equal | 3 elements, int64 | 248.6 | 129.8 | 1.92× faster |
| integer greater equal | 3 elements, int64 | 250.2 | 130.6 | 1.92× faster |
| integer less | 3 elements, int64 | 248.9 | 129.9 | 1.92× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| frombuffer | 3 elements | 167.0 | 87.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| sqrt out | 8 elements | 250.0 | 130.0 | 1.92× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,300.0 | 5,350.0 | 1.93× faster |
| log1p | 3 elements | 265.0 | 137.5 | 1.93× faster |
| true divide | 1,024 elements | 482.9 | 250.4 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,400.0 | 2,800.0 | 1.93× faster |
| Output reuse: power | 512 × 3, float64 | 10,130.0 | 5,250.0 | 1.93× faster |
| divide | 1,024 elements | 483.0 | 250.2 | 1.93× faster |
| logical or | 3 elements | 252.6 | 130.8 | 1.93× faster |
| full | 1,024 elements | 674.5 | 349.0 | 1.93× faster |
| integer operator.greater | 1,024 elements, int64 | 452.1 | 233.7 | 1.93× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,510.0 | 780.0 | 1.94× faster |
| frombuffer | 1,024 elements | 166.5 | 86.0 | 1.94× faster |
| isinf | 1,024 elements | 433.0 | 223.5 | 1.94× faster |
| integer greater | 3 elements, int64 | 251.8 | 129.7 | 1.94× faster |
| Arguments: bincount weights | 512 elements | 1,070.0 | 550.0 | 1.95× faster |
| exp | 3 elements | 257.0 | 132.0 | 1.95× faster |
| Arguments: bincount weights | 8 elements | 370.0 | 190.0 | 1.95× faster |
| less equal | 3 elements | 256.2 | 131.4 | 1.95× faster |
| Array method: sum | 1,024 elements | 570.4 | 292.5 | 1.95× faster |
| Output reuse: sign | 512 × 3, float64 | 995.0 | 510.0 | 1.95× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 4,300.0 | 1.95× faster |
| divmod | 1,024 elements | 7,874.4 | 4,030.6 | 1.95× faster |
| greater equal | 3 elements | 257.5 | 131.8 | 1.95× faster |
| expm1 | 3 elements | 265.0 | 135.5 | 1.96× faster |
| less | 3 elements | 254.7 | 130.2 | 1.96× faster |
| isscalar | 1,024 elements | 430.5 | 220.0 | 1.96× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,350.0 | 1,200.0 | 1.96× faster |
| isscalar | 3 elements | 432.0 | 220.5 | 1.96× faster |
| equal | 3 elements | 255.7 | 130.5 | 1.96× faster |
| log10 | 3 elements | 267.5 | 136.5 | 1.96× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,450.0 | 1,250.0 | 1.96× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 590.0 | 300.0 | 1.97× faster |
| logical and | 1,024 elements | 998.2 | 507.4 | 1.97× faster |
| not equal | 3 elements | 256.0 | 130.1 | 1.97× faster |
| Output reuse: floor divide | 8 × 3, float64 | 610.0 | 310.0 | 1.97× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 479.0 | 243.4 | 1.97× faster |
| minimum | 1,024 elements | 489.1 | 248.0 | 1.97× faster |
| integer operator.add | 3 elements, int64 | 260.0 | 131.8 | 1.97× faster |
| arctan2 | 3 elements | 267.7 | 135.7 | 1.97× faster |
| operator.xor | 1,024 elements | 481.6 | 243.8 | 1.98× faster |
| right shift | 1,024 elements | 516.0 | 260.9 | 1.98× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,900.0 | 5,000.0 | 1.98× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,500.0 | 5,300.0 | 1.98× faster |
| greater | 3 elements | 257.9 | 130.1 | 1.98× faster |
| Array method: astype | 3 elements | 203.1 | 102.4 | 1.98× faster |
| nanmin | 1,024 elements, finite/NaN | 1,830.0 | 922.0 | 1.98× faster |
| integer multiply | 1,024 elements, int64 | 759.8 | 382.7 | 1.99× faster |
| Array method: flatten | 1,024 elements | 354.8 | 178.7 | 1.99× faster |
| log | 3 elements | 256.5 | 129.0 | 1.99× faster |
| Array protocol: pickle | 3 int64 elements | 3,164.3 | 1,590.7 | 1.99× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,400.0 | 2,700.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,400.0 | 2,700.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,400.0 | 2,700.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,200.0 | 5,100.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 250.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 200.0 | 2.00× faster |
| Output reuse: logical not | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: copysign | 512 × 3, float64 | 960.0 | 480.0 | 2.00× faster |
| deg2rad | 3 elements | 230.1 | 115.0 | 2.00× faster |
| square | 1,024 elements | 443.5 | 221.5 | 2.00× faster |
| operator.left shift | 3 elements | 259.4 | 129.5 | 2.00× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 489.8 | 244.4 | 2.00× faster |
| radians | 3 elements | 230.6 | 115.0 | 2.01× faster |
| log2 | 3 elements | 260.0 | 129.5 | 2.01× faster |
| maximum | 1,024 elements | 493.4 | 245.6 | 2.01× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,050.0 | 5,000.0 | 2.01× faster |
| around.decimals | 3 elements | 1,396.5 | 693.0 | 2.02× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,700.0 | 5,300.0 | 2.02× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,000.0 | 2,950.0 | 2.03× faster |
| Output reuse: vecdot | 8 × 3, float64 | 570.0 | 280.0 | 2.04× faster |
| where(condition): 1d | 8 elements | 265.0 | 130.0 | 2.04× faster |
| integer operator.subtract | 3 elements, int64 | 258.8 | 126.8 | 2.04× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,450.0 | 1,200.0 | 2.04× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,600.0 | 4,700.0 | 2.04× faster |
| Output reuse: invert | 512 × 3, int64 | 470.0 | 230.0 | 2.04× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,250.0 | 1,100.0 | 2.05× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,100.0 | 2.05× faster |
| rint | 1,024 elements | 440.0 | 215.0 | 2.05× faster |
| operator.divmod | 3 elements | 577.4 | 282.1 | 2.05× faster |
| integer operator.multiply | 3 elements, int64 | 259.3 | 126.6 | 2.05× faster |
| operator.right shift | 3 elements | 259.1 | 126.4 | 2.05× faster |
| round.decimals | 3 elements | 1,424.0 | 694.5 | 2.05× faster |
| isfinite | 1,024 elements | 418.5 | 203.5 | 2.06× faster |
| Output reuse: power | 8 × 3, float64 | 535.0 | 260.0 | 2.06× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,700.0 | 4,700.0 | 2.06× faster |
| Output reuse: fmin | 512 × 3, float64 | 805.0 | 390.0 | 2.06× faster |
| integer divmod | 3 elements, int64 | 549.6 | 265.8 | 2.07× faster |
| bincount | 3 elements | 270.0 | 130.5 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| left shift | 1,024 elements | 502.0 | 242.2 | 2.07× faster |
| degrees | 3 elements | 227.3 | 109.6 | 2.07× faster |
| full like | 1,024 elements | 807.0 | 389.0 | 2.07× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 4,000.0 | 2.08× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| Output reuse: fmax | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,490.0 | 2,640.0 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: floor | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: ceil | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,195.0 | 3,930.0 | 2.09× faster |
| operator.floordiv | 3 elements | 259.9 | 124.5 | 2.09× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,500.0 | 5,500.0 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,100.0 | 2.09× faster |
| Arguments: astype dtype | 8 × 3, float64 | 230.0 | 110.0 | 2.09× faster |
| rad2deg | 3 elements | 229.3 | 109.6 | 2.09× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,050.0 | 2.10× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 3,100.0 | 2.10× faster |
| operator.right shift | 1,024 elements | 529.8 | 252.6 | 2.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,350.0 | 5,400.0 | 2.10× faster |
| shape | 3 elements | 165.0 | 78.5 | 2.10× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,850.0 | 880.0 | 2.10× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 820.0 | 390.0 | 2.10× faster |
| linspace: dtype=float64 | 512 samples | 3,260.0 | 1,550.0 | 2.10× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,010.0 | 480.0 | 2.10× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,370.0 | 1,600.0 | 2.11× faster |
| logical and | 3 elements | 252.8 | 119.9 | 2.11× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,750.0 | 3,200.0 | 2.11× faster |
| shape | 1,024 elements | 166.0 | 78.5 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| Output reuse: log10 | 8 × 3, float64 | 360.0 | 170.0 | 2.12× faster |
| hypot | 3 elements | 251.5 | 118.7 | 2.12× faster |
| integer operator.multiply | 1,024 elements, int64 | 774.9 | 365.6 | 2.12× faster |
| ones like | 1,024 elements | 938.5 | 442.0 | 2.12× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,550.0 | 1,200.0 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 850.0 | 400.0 | 2.12× faster |
| signbit | 1,024 elements | 398.5 | 187.5 | 2.13× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,190.0 | 1,030.0 | 2.13× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 155.0 | 2.13× faster |
| integer minimum | 3 elements, int64 | 248.7 | 116.8 | 2.13× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,780.0 | 5,990.0 | 2.13× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,510.0 | 5,860.0 | 2.13× faster |
| integer maximum | 3 elements, int64 | 247.6 | 115.6 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| where(condition): 2d | 8 × 2 | 450.0 | 210.0 | 2.14× faster |
| Output reuse: cos | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 530.0 | 2.15× faster |
| integer operator.power | 3 elements, int64 | 259.9 | 120.8 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 3,800.0 | 2.16× faster |
| integer operator.bitwise or | 3 elements, int64 | 264.0 | 122.0 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 650.0 | 300.0 | 2.17× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 300.0 | 2.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| Output reuse: abs | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| Output reuse: positive | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| Output reuse: sign | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| Output reuse: exp | 512 × 3, float64 | 3,230.0 | 1,490.0 | 2.17× faster |
| copy | 1,024 elements | 500.0 | 230.5 | 2.17× faster |
| Output reuse: negative | 8 × 3, float64 | 250.0 | 115.0 | 2.17× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 115.0 | 2.17× faster |
| integer operator.bitwise and | 3 elements, int64 | 263.2 | 121.0 | 2.18× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,240.0 | 570.0 | 2.18× faster |
| operator.xor | 3 elements | 260.8 | 119.8 | 2.18× faster |
| expm1 | 1,024 elements | 2,974.0 | 1,365.5 | 2.18× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,920.0 | 880.0 | 2.18× faster |
| arccos | 3 elements | 236.5 | 108.2 | 2.19× faster |
| operator.left shift | 1,024 elements | 511.9 | 233.7 | 2.19× faster |
| exp | 1,024 elements | 2,300.0 | 1,049.5 | 2.19× faster |
| tan | 1,024 elements | 3,768.5 | 1,716.5 | 2.20× faster |
| integer operator.remainder | 3 elements, int64 | 260.4 | 118.5 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| Array method: max | 1,024 elements | 494.2 | 224.5 | 2.20× faster |
| result type | 1,024 elements | 143.2 | 64.9 | 2.21× faster |
| minimum | 3 elements | 252.8 | 114.5 | 2.21× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 240.9 | 109.1 | 2.21× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,200.0 | 2.21× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,200.0 | 2.21× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,200.0 | 2.21× faster |
| result type | 3 elements | 143.1 | 64.8 | 2.21× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,360.0 | 1,970.0 | 2.21× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,900.0 | 1,310.0 | 2.21× faster |
| integer abs | 1,024 elements, int64 | 415.1 | 187.5 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| integer negative | 1,024 elements, int64 | 401.4 | 181.2 | 2.22× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,000.0 | 450.0 | 2.22× faster |
| Output reuse: concatenate | 8 × 3, float64 | 600.0 | 270.0 | 2.22× faster |
| maximum | 3 elements | 252.9 | 113.7 | 2.22× faster |
| integer absolute | 1,024 elements, int64 | 418.3 | 188.0 | 2.23× faster |
| isfinite | 3 elements | 259.5 | 116.5 | 2.23× faster |
| Output reuse: multiply | 512 × 3, float64 | 625.0 | 280.0 | 2.23× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,700.0 | 2.24× faster |
| squeeze | 1 × 16 × 64 | 240.5 | 107.5 | 2.24× faster |
| integer operator.equal | 3 elements, int64 | 262.7 | 117.4 | 2.24× faster |
| integer operator.less equal | 3 elements, int64 | 262.6 | 117.1 | 2.24× faster |
| integer operator.not equal | 3 elements, int64 | 263.6 | 117.4 | 2.25× faster |
| not equal | 1,024 elements | 586.3 | 260.9 | 2.25× faster |
| sin | 3 elements | 238.0 | 105.9 | 2.25× faster |
| isinf | 3 elements | 262.0 | 116.5 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 899.9 | 400.0 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 800.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 990.0 | 440.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 450.0 | 200.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 990.0 | 440.0 | 2.25× faster |
| cos | 3 elements | 230.8 | 102.5 | 2.25× faster |
| integer operator.less | 3 elements, int64 | 263.7 | 117.1 | 2.25× faster |
| Array method: min | 1,024 elements | 504.7 | 224.0 | 2.25× faster |
| integer positive | 1,024 elements, int64 | 411.1 | 181.8 | 2.26× faster |
| integer operator.greater equal | 3 elements, int64 | 265.6 | 117.2 | 2.27× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,190.0 | 2,290.0 | 2.27× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 150.0 | 2.27× faster |
| tan | 3 elements | 235.3 | 103.8 | 2.27× faster |
| arctan | 1,024 elements | 3,583.0 | 1,580.5 | 2.27× faster |
| integer operator.greater | 3 elements, int64 | 265.5 | 117.0 | 2.27× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,100.0 | 2.27× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 750.0 | 330.0 | 2.27× faster |
| Output reuse: trunc | 8 × 3, float64 | 250.0 | 110.0 | 2.27× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 110.0 | 2.27× faster |
| Output reuse: isinf | 8 × 3, float64 | 250.0 | 110.0 | 2.27× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 110.0 | 2.27× faster |
| floor | 1,024 elements | 408.5 | 179.5 | 2.28× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,350.0 | 4,100.0 | 2.28× faster |
| integer absolute | 3 elements, int64 | 229.3 | 100.5 | 2.28× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 5,300.0 | 2.28× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,300.0 | 6,700.0 | 2.28× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.0 | 6,700.0 | 2.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 700.0 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 700.0 | 2.29× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,400.0 | 2,800.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 700.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,600.0 | 700.0 | 2.29× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 350.0 | 2.29× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 320.0 | 140.0 | 2.29× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 320.0 | 140.0 | 2.29× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 640.0 | 280.0 | 2.29× faster |
| Output reuse: sin | 8 × 3, float64 | 320.0 | 140.0 | 2.29× faster |
| ceil | 1,024 elements | 411.1 | 179.8 | 2.29× faster |
| Output reuse: add | 512 × 3, float64 | 630.0 | 275.0 | 2.29× faster |
| Output reuse: cos | 512 × 3, float64 | 4,170.0 | 1,820.0 | 2.29× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| signbit | 3 elements | 260.5 | 113.5 | 2.30× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,350.0 | 2.30× faster |
| integer abs | 3 elements, int64 | 231.0 | 100.5 | 2.30× faster |
| bitwise not | 1,024 elements | 415.8 | 180.8 | 2.30× faster |
| Arguments: interp period | 512 elements | 10,740.0 | 4,670.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| copy | 3 elements | 322.0 | 140.0 | 2.30× faster |
| integer negative | 3 elements, int64 | 228.6 | 99.3 | 2.30× faster |
| where | 1,024 elements | 1,101.6 | 478.5 | 2.30× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 14,850.0 | 6,450.0 | 2.30× faster |
| bitwise invert | 1,024 elements | 416.9 | 180.7 | 2.31× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,300.0 | 2.31× faster |
| cos | 1,024 elements | 2,835.3 | 1,228.0 | 2.31× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,250.0 | 6,600.1 | 2.31× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,800.0 | 2.31× faster |
| concatenate | 3 elements | 424.5 | 183.5 | 2.31× faster |
| count nonzero | 3 elements | 217.5 | 94.0 | 2.31× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,400.0 | 6,650.0 | 2.32× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,020.0 | 440.0 | 2.32× faster |
| Output reuse: isfinite | 8 × 3, float64 | 255.0 | 110.0 | 2.32× faster |
| round.decimals | 1,024 elements | 2,072.0 | 893.5 | 2.32× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,250.0 | 2.32× faster |
| invert | 1,024 elements | 419.3 | 180.7 | 2.32× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 5,300.0 | 2.32× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 360.0 | 155.0 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,100.0 | 6,500.0 | 2.32× faster |
| bitwise not | 3 elements | 229.9 | 98.7 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,700.0 | 6,300.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 900.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 700.0 | 300.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 300.0 | 2.33× faster |
| in-place power | 1,024 elements | 700.0 | 300.0 | 2.33× faster |
| Output reuse: fabs | 8 × 3, float64 | 280.0 | 120.0 | 2.33× faster |
| Output reuse: subtract | 512 × 3, float64 | 630.0 | 270.0 | 2.33× faster |
| sign | 3 elements | 236.2 | 101.2 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 299.9 | 2.33× faster |
| invert | 3 elements | 230.5 | 98.7 | 2.34× faster |
| integer positive | 3 elements, int64 | 230.5 | 98.7 | 2.34× faster |
| bool | scalar 1,024 | 181.0 | 77.5 | 2.34× faster |
| concatenate | 1,024 elements | 863.0 | 369.5 | 2.34× faster |
| isnan | 3 elements | 270.0 | 115.5 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,000.0 | 6,400.0 | 2.34× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 4,900.0 | 2.35× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,150.0 | 2.35× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| bitwise invert | 3 elements | 232.2 | 98.4 | 2.36× faster |
| integer operator.absolute | 1,024 elements, int64 | 430.1 | 182.1 | 2.36× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 3,850.0 | 2.36× faster |
| Arguments: tobytes order | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| Output reuse: isnan | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| integer operator.negative | 1,024 elements, int64 | 418.0 | 176.5 | 2.37× faster |
| linspace: retstep=True | 512 samples | 3,080.0 | 1,300.0 | 2.37× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| Output reuse: subtract | 8 × 3, float64 | 380.0 | 160.0 | 2.38× faster |
| Output reuse: divide | 8 × 3, float64 | 380.0 | 160.0 | 2.38× faster |
| bool | scalar 3 | 183.0 | 77.0 | 2.38× faster |
| positive | 3 elements | 233.2 | 98.0 | 2.38× faster |
| around.decimals | 1,024 elements | 2,070.0 | 868.5 | 2.38× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,515.0 | 5,250.0 | 2.38× faster |
| prod | 1,024 elements | 2,131.0 | 893.0 | 2.39× faster |
| indices | 32 × 32 | 2,330.5 | 975.5 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,500.0 | 2,300.0 | 2.39× faster |
| Array method: all | 1,024 elements | 1,129.8 | 471.8 | 2.39× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 250.0 | 2.40× faster |
| Arguments: transpose axes | 8 × 3, float64 | 360.0 | 150.0 | 2.40× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 150.0 | 2.40× faster |
| integer operator.positive | 1,024 elements, int64 | 424.9 | 176.8 | 2.40× faster |
| Output reuse: sum | 512 × 3, float64 | 4,025.0 | 1,670.0 | 2.41× faster |
| arccos | 1,024 elements | 4,264.6 | 1,768.4 | 2.41× faster |
| less | 1,024 elements | 581.4 | 241.0 | 2.41× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| arange | 1,024 elements | 443.6 | 183.3 | 2.42× faster |
| equal | 1,024 elements | 584.8 | 241.5 | 2.42× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,300.0 | 2,600.0 | 2.42× faster |
| less equal | 1,024 elements | 587.5 | 242.4 | 2.42× faster |
| greater | 1,024 elements | 585.5 | 241.2 | 2.43× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| greater equal | 1,024 elements | 587.4 | 241.7 | 2.43× faster |
| reshape | 1,024 elements | 445.0 | 183.0 | 2.43× faster |
| Output reuse: add | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: multiply | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: fmax | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| arcsin | 1,024 elements | 4,219.0 | 1,728.5 | 2.44× faster |
| logical not | 3 elements | 232.4 | 94.9 | 2.45× faster |
| operator.divmod | 1,024 elements | 1,914.9 | 781.2 | 2.45× faster |
| Arguments: index range | 512 × 3, float64 | 17,160.0 | 7,000.0 | 2.45× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,400.0 | 2,200.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| pow | 1,024 elements | 6,828.6 | 2,781.6 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,200.0 | 4,150.0 | 2.46× faster |
| isclose | 1,024 elements | 10,552.5 | 4,292.0 | 2.46× faster |
| power | 1,024 elements | 6,836.1 | 2,780.2 | 2.46× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 650.0 | 2.46× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,160.0 | 2,500.0 | 2.46× faster |
| linspace: dtype=bool | 512 samples | 3,725.0 | 1,510.0 | 2.47× faster |
| abs | 3 elements | 233.9 | 94.4 | 2.48× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 410.0 | 165.0 | 2.48× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,290.0 | 920.0 | 2.49× faster |
| 3D vector absolute value | pre-existing rows | 233.8 | 93.9 | 2.49× faster |
| sqrt | 3 elements | 227.6 | 91.3 | 2.49× faster |
| absolute | 3 elements | 235.1 | 94.3 | 2.49× faster |
| unravel index | 3 elements | 511.0 | 204.5 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 2,200.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,500.0 | 2,200.0 | 2.50× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 300.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise and | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Output reuse: fmin | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| 2D vector absolute value | pre-existing rows | 233.7 | 93.2 | 2.51× faster |
| pow | 3 elements | 267.6 | 106.5 | 2.51× faster |
| power | 3 elements | 268.2 | 106.6 | 2.52× faster |
| integer operator.invert | 1,024 elements, int64 | 429.9 | 170.7 | 2.52× faster |
| integer divmod | 1,024 elements, int64 | 1,909.4 | 757.2 | 2.52× faster |
| mod | 1,024 elements | 7,495.5 | 2,972.0 | 2.52× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,010.0 | 400.0 | 2.52× faster |
| remainder | 1,024 elements | 7,493.7 | 2,967.3 | 2.53× faster |
| atleast 1d | 1,024 elements | 227.5 | 90.0 | 2.53× faster |
| Array method: prod | 3 elements | 445.0 | 176.0 | 2.53× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,300.0 | 2.54× faster |
| atleast 1d | 3 elements | 230.0 | 90.5 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,500.0 | 4,500.0 | 2.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 3,900.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| take | 1,024 elements | 2,476.5 | 962.0 | 2.57× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,300.0 | 4,000.0 | 2.58× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 670.0 | 260.0 | 2.58× faster |
| Output reuse: left shift | 512 × 3, int64 | 670.0 | 260.0 | 2.58× faster |
| Output reuse: right shift | 512 × 3, int64 | 670.0 | 260.0 | 2.58× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,600.0 | 4,500.0 | 2.58× faster |
| column stack | 1,024 elements | 2,262.5 | 876.5 | 2.58× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,560.0 | 990.0 | 2.59× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,055.0 | 1,180.0 | 2.59× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 570.0 | 220.0 | 2.59× faster |
| normalize | 1,024 elements | 1,918.6 | 739.5 | 2.59× faster |
| nonzero | 3 elements | 391.0 | 150.5 | 2.60× faster |
| Output reuse: copysign | 8 × 3, float64 | 390.0 | 150.0 | 2.60× faster |
| add | 3 elements | 248.1 | 95.4 | 2.60× faster |
| transpose | 16 × 64 | 278.5 | 107.0 | 2.60× faster |
| linspace: dtype=int64 | 512 samples | 4,050.0 | 1,555.0 | 2.60× faster |
| Output reuse: remainder | 8 × 3, float64 | 600.0 | 230.0 | 2.61× faster |
| integer pow | 1,024 elements, int64 | 1,289.7 | 494.1 | 2.61× faster |
| negative | 3 elements | 234.4 | 89.8 | 2.61× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,240.0 | 1,240.0 | 2.61× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,250.0 | 4,300.0 | 2.62× faster |
| integer power | 1,024 elements, int64 | 1,290.5 | 492.9 | 2.62× faster |
| reshape | 3 elements | 446.5 | 170.5 | 2.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,200.0 | 2.62× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,200.0 | 2.62× faster |
| int64 | scalar 3 | 197.5 | 75.0 | 2.63× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,200.0 | 4,250.0 | 2.64× faster |
| Output reuse: sin | 512 × 3, float64 | 4,540.0 | 1,720.0 | 2.64× faster |
| integer operator.absolute | 3 elements, int64 | 244.1 | 92.4 | 2.64× faster |
| int64 | scalar 1,024 | 198.5 | 75.0 | 2.65× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,800.0 | 3,700.0 | 2.65× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,500.0 | 5,850.0 | 2.65× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 665.0 | 250.0 | 2.66× faster |
| intp | scalar 3 | 199.5 | 75.0 | 2.66× faster |
| intp | scalar 1,024 | 198.5 | 74.5 | 2.66× faster |
| integer operator.negative | 3 elements, int64 | 241.4 | 90.6 | 2.66× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 799.9 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 799.9 | 300.0 | 2.67× faster |
| variable-count repeat | 8 elements, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| variable-count repeat | 8 elements, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 750.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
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
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| ceil | 3 elements | 230.7 | 86.5 | 2.67× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 304.5 | 114.0 | 2.67× faster |
| integer divide | 1,024 elements, int64 | 1,676.4 | 626.7 | 2.67× faster |
| integer true divide | 1,024 elements, int64 | 1,680.6 | 627.7 | 2.68× faster |
| transpose | 1 × 3 | 286.5 | 107.0 | 2.68× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 5,600.0 | 2.68× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 670.0 | 250.0 | 2.68× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,000.0 | 4,100.0 | 2.68× faster |
| floor | 3 elements | 232.6 | 86.6 | 2.69× faster |
| frombuffer.offset | 3 elements | 332.5 | 123.5 | 2.69× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,650.0 | 5,800.0 | 2.70× faster |
| sinh | 1,024 elements | 4,925.0 | 1,824.5 | 2.70× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,155.0 | 2,650.0 | 2.70× faster |
| integer operator.invert | 3 elements, int64 | 243.5 | 90.1 | 2.70× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,100.0 | 2.71× faster |
| integer floor divide | 1,024 elements, int64 | 1,394.6 | 515.1 | 2.71× faster |
| arange | 3 elements | 258.6 | 95.5 | 2.71× faster |
| Array method: max | 3 elements | 376.4 | 138.9 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,200.0 | 5,600.0 | 2.71× faster |
| integer operator.positive | 3 elements, int64 | 242.2 | 89.2 | 2.72× faster |
| subtract | 3 elements | 249.0 | 91.6 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,500.0 | 5,700.0 | 2.72× faster |
| Array method: min | 3 elements | 377.2 | 138.6 | 2.72× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,450.0 | 900.0 | 2.72× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.1 | 5,400.0 | 2.72× faster |
| frombuffer.offset | 1,024 elements | 335.0 | 122.5 | 2.73× faster |
| multiply | 3 elements | 249.2 | 90.9 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,500.0 | 5,650.0 | 2.74× faster |
| 2D vector unary plus | pre-existing rows | 244.4 | 88.9 | 2.75× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,650.0 | 600.0 | 2.75× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 800.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| Arguments: reshape copy | 512 × 3, float64 | 990.0 | 360.0 | 2.75× faster |
| integer mod | 1,024 elements, int64 | 1,393.4 | 506.4 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,000.0 | 5,450.0 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,150.0 | 5,500.0 | 2.75× faster |
| integer remainder | 1,024 elements, int64 | 1,395.7 | 505.7 | 2.76× faster |
| Arguments: tobytes order | 512 × 3, float64 | 980.0 | 355.0 | 2.76× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 1,700.0 | 2.76× faster |
| 3D vector unary plus | pre-existing rows | 246.2 | 88.9 | 2.77× faster |
| sum method: out | 8 × 4 × 3, float64 | 970.0 | 350.0 | 2.77× faster |
| operator.floordiv | 1,024 elements | 1,408.8 | 507.9 | 2.77× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,340.0 | 4,080.0 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,300.0 | 5,500.0 | 2.78× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,693.8 | 608.7 | 2.78× faster |
| 2D vector addition | indexed row, tuple as right operand | 505.6 | 181.5 | 2.79× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| Output reuse: maximum | 8 × 3, float64 | 390.0 | 140.0 | 2.79× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,300.0 | 2.79× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,300.0 | 2.79× faster |
| integer operator.power | 1,024 elements, int64 | 1,307.9 | 468.1 | 2.79× faster |
| allclose | 1,024 elements | 11,758.5 | 4,207.0 | 2.79× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,300.0 | 4,400.0 | 2.80× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 509.0 | 180.7 | 2.82× faster |
| sign | 1,024 elements | 943.3 | 334.3 | 2.82× faster |
| Output reuse: var | 512 × 3, float64 | 13,080.0 | 4,620.0 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,550.0 | 900.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 850.0 | 300.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 850.0 | 300.0 | 2.83× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 508.0 | 179.1 | 2.84× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 5,000.0 | 2.84× faster |
| linspace: endpoint=False | 512 samples | 2,840.0 | 1,000.0 | 2.84× faster |
| where(condition): 2d | 512 × 2 | 4,275.0 | 1,505.0 | 2.84× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,500.0 | 4,400.0 | 2.84× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,407.5 | 494.8 | 2.84× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,650.0 | 2.85× faster |
| divmod | 3 elements | 568.0 | 199.3 | 2.85× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 3,750.0 | 2.85× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,340.0 | 820.0 | 2.85× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,850.0 | 3,800.0 | 2.86× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,000.0 | 350.0 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 350.0 | 2.86× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 504.3 | 176.4 | 2.86× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,100.0 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 800.0 | 2.88× faster |
| 3D vector addition | indexed row, tuple as right operand | 529.3 | 183.8 | 2.88× faster |
| unravel index | 1,024 elements | 1,961.0 | 680.0 | 2.88× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| Arguments: index range | 8 × 3, float64 | 1,245.0 | 430.0 | 2.90× faster |
| matmul | 1,024 elements | 898.2 | 310.0 | 2.90× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,200.0 | 4,900.0 | 2.90× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,000.0 | 3,100.0 | 2.90× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 506.4 | 174.4 | 2.90× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,336.5 | 3,899.5 | 2.91× faster |
| array equiv | 3 elements | 1,073.0 | 369.0 | 2.91× faster |
| log2 | 1,024 elements | 3,127.0 | 1,075.0 | 2.91× faster |
| atleast 2d | 3 elements | 390.0 | 134.0 | 2.91× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 532.7 | 182.9 | 2.91× faster |
| diagonal | 1 × 3 | 467.5 | 160.5 | 2.91× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,200.0 | 2.92× faster |
| empty like | 1,024 elements | 332.5 | 114.0 | 2.92× faster |
| fliplr | 3 elements | 264.0 | 90.5 | 2.92× faster |
| diagonal | 32 × 32 | 469.0 | 160.5 | 2.92× faster |
| log | 1,024 elements | 3,137.5 | 1,073.5 | 2.92× faster |
| linalg.norm | 1,024 elements | 1,200.1 | 410.4 | 2.92× faster |
| diag | 32 elements | 957.0 | 327.0 | 2.93× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 532.0 | 181.5 | 2.93× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,485.0 | 1,530.0 | 2.93× faster |
| outer | 1,024 elements | 7,236.0 | 2,465.0 | 2.94× faster |
| 2D vector addition | indexed row, tuple as left operand | 512.3 | 174.4 | 2.94× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,800.0 | 4,350.0 | 2.94× faster |
| array equal | 3 elements | 882.0 | 299.0 | 2.95× faster |
| 3D vector negation | pre-existing rows | 244.6 | 82.9 | 2.95× faster |
| Arguments: var correction | 512 × 3, float64 | 13,230.0 | 4,480.0 | 2.95× faster |
| Output reuse: log | 512 × 3, float64 | 4,520.0 | 1,530.0 | 2.95× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,160.0 | 4,450.0 | 2.96× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,310.0 | 4,500.0 | 2.96× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,570.0 | 530.0 | 2.96× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 920.0 | 310.0 | 2.97× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,050.0 | 1,700.0 | 2.97× faster |
| log1p | 1,024 elements | 4,852.5 | 1,633.5 | 2.97× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 565.0 | 190.0 | 2.97× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,070.0 | 2,370.0 | 2.98× faster |
| 3D vector addition | indexed row, tuple as left operand | 527.1 | 176.1 | 2.99× faster |
| Output reuse: cumprod | 512 × 3, float64 | 3,985.0 | 1,330.0 | 3.00× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 533.8 | 178.1 | 3.00× faster |
| clip | 1,024 elements | 1,912.9 | 637.9 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 200.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 500.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 200.0 | 3.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 900.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 700.0 | 3.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 800.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 100.0 | 3.00× faster |
| in-place power | 3 elements | 300.0 | 100.0 | 3.00× faster |
| in-place bitwise or | 3 elements | 600.0 | 200.0 | 3.00× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,020.0 | 1,340.0 | 3.00× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 532.3 | 177.1 | 3.01× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,800.0 | 4,250.0 | 3.01× faster |
| squeeze | 1 × 3 | 249.0 | 82.5 | 3.02× faster |
| atleast 2d | 1,024 elements | 401.5 | 133.0 | 3.02× faster |
| fliplr | 1,024 elements | 270.5 | 89.5 | 3.02× faster |
| Output reuse: clip | 8 × 3, float64 | 1,240.0 | 410.0 | 3.02× faster |
| arctan2 | 1,024 elements | 8,659.9 | 2,858.8 | 3.03× faster |
| logical or | 1,024 elements | 998.1 | 328.3 | 3.04× faster |
| 2D vector negation | pre-existing rows | 249.6 | 82.0 | 3.04× faster |
| Arguments: reshape copy | 8 × 3, float64 | 685.0 | 225.0 | 3.04× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| squared distance | 1,024 elements | 1,336.1 | 438.4 | 3.05× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,100.0 | 2,000.0 | 3.05× faster |
| 3D vector addition | pre-existing rows | 261.6 | 85.6 | 3.06× faster |
| Array method: astype | 1,024 elements | 631.1 | 206.5 | 3.06× faster |
| Output reuse: std | 512 × 3, float64 | 13,710.0 | 4,470.0 | 3.07× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 1,950.0 | 3.08× faster |
| Output reuse: minimum | 8 × 3, float64 | 400.0 | 130.0 | 3.08× faster |
| Output reuse: less equal | 8 × 3, float64 | 400.0 | 130.0 | 3.08× faster |
| Output reuse: greater | 8 × 3, float64 | 400.0 | 130.0 | 3.08× faster |
| 2D vector addition | existing row, tuple as right operand | 420.1 | 136.2 | 3.08× faster |
| 2D vector subtraction | existing row, tuple as right operand | 413.4 | 134.0 | 3.09× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,500.0 | 4,050.0 | 3.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| Output reuse: round | 512 × 3, float64 | 850.0 | 275.0 | 3.09× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D vector addition | pre-existing rows | 262.0 | 84.5 | 3.10× faster |
| Array method: any | 3 elements | 729.0 | 234.5 | 3.11× faster |
| sort | 3 elements, non-monotonic | 567.5 | 182.5 | 3.11× faster |
| array equiv | 1,024 elements | 1,480.5 | 476.0 | 3.11× faster |
| flip | 1,024 elements | 350.0 | 112.5 | 3.11× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,245.0 | 720.0 | 3.12× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 535.7 | 171.8 | 3.12× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,810.0 | 580.0 | 3.12× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,310.0 | 740.0 | 3.12× faster |
| random.rand | 1,024 elements | 3,796.5 | 1,214.5 | 3.13× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,100.0 | 1,950.0 | 3.13× faster |
| logical xor | 1,024 elements | 908.9 | 290.5 | 3.13× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,950.0 | 1,900.0 | 3.13× faster |
| array equal | 1,024 elements | 1,290.0 | 411.0 | 3.14× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,230.0 | 710.0 | 3.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 700.0 | 3.14× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 440.0 | 140.0 | 3.14× faster |
| diag | 3 elements | 734.5 | 233.5 | 3.15× faster |
| flip | 3 elements | 352.5 | 112.0 | 3.15× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,795.0 | 570.0 | 3.15× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,300.0 | 2,000.0 | 3.15× faster |
| Output reuse: equal | 8 × 3, float64 | 410.0 | 130.0 | 3.15× faster |
| Output reuse: not equal | 8 × 3, float64 | 410.0 | 130.0 | 3.15× faster |
| Output reuse: less | 8 × 3, float64 | 410.0 | 130.0 | 3.15× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,670.0 | 1,480.0 | 3.16× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,000.0 | 1,900.0 | 3.16× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,000.0 | 1,900.0 | 3.16× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,950.0 | 2,200.0 | 3.16× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 790.0 | 250.0 | 3.16× faster |
| 3D vector subtraction | pre-existing rows | 260.4 | 82.4 | 3.16× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 950.0 | 300.0 | 3.17× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 537.9 | 169.8 | 3.17× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,550.0 | 1,750.0 | 3.17× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 420.6 | 132.5 | 3.17× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,700.0 | 4,000.0 | 3.17× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,100.0 | 1,600.0 | 3.19× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,745.0 | 4,310.0 | 3.19× faster |
| Output reuse: logical not | 512 × 3, float64 | 830.0 | 260.0 | 3.19× faster |
| eye | 32 × 32 | 1,025.0 | 321.0 | 3.19× faster |
| Arguments: std correction | 512 × 3, float64 | 13,785.0 | 4,315.0 | 3.19× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,205.0 | 690.0 | 3.20× faster |
| 2D vector addition | existing row, tuple as left operand | 413.3 | 129.2 | 3.20× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,600.0 | 1,750.0 | 3.20× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 250.0 | 3.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 250.0 | 3.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 250.0 | 3.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 250.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 750.0 | 3.20× faster |
| vstack | 1,024 elements | 1,919.5 | 599.5 | 3.20× faster |
| 3D vector component-wise multiplication | pre-existing rows | 261.5 | 81.6 | 3.20× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,500.0 | 3,900.0 | 3.21× faster |
| Arguments: fromiter count | 512 Python integers | 7,020.0 | 2,190.0 | 3.21× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,090.0 | 340.0 | 3.21× faster |
| 2D vector subtraction | existing row, tuple as left operand | 418.8 | 130.5 | 3.21× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 413.5 | 128.8 | 3.21× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,100.0 | 1,900.0 | 3.21× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,855.0 | 4,310.0 | 3.21× faster |
| 2D vector subtraction | pre-existing rows | 260.6 | 80.9 | 3.22× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,580.0 | 490.0 | 3.22× faster |
| Output reuse: positive | 512 × 3, float64 | 790.0 | 245.0 | 3.22× faster |
| matmul | 3 elements | 458.6 | 142.2 | 3.23× faster |
| determinant | 32 × 32 | 6,326.1 | 1,960.9 | 3.23× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 563.3 | 174.6 | 3.23× faster |
| Output reuse: greater equal | 8 × 3, float64 | 420.0 | 130.0 | 3.23× faster |
| 3D vector addition | existing row, tuple as right operand | 444.3 | 137.4 | 3.23× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,950.0 | 4,000.0 | 3.24× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 557.6 | 172.0 | 3.24× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 200.0 | 3.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 200.0 | 3.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 200.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 650.0 | 200.0 | 3.25× faster |
| 2D vector component-wise multiplication | pre-existing rows | 260.6 | 80.0 | 3.26× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,200.0 | 6,200.0 | 3.26× faster |
| linalg.det | 32 × 32 | 6,345.9 | 1,938.9 | 3.27× faster |
| Arguments: searchsorted right | 8 elements | 655.0 | 200.0 | 3.27× faster |
| 3D vector subtraction | existing row, tuple as right operand | 446.7 | 136.2 | 3.28× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,800.0 | 3,900.0 | 3.28× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,100.0 | 3.29× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,300.0 | 700.0 | 3.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 700.0 | 3.29× faster |
| trace | 32 × 32 | 721.5 | 219.5 | 3.29× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,405.0 | 1,340.0 | 3.29× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 410.9 | 124.9 | 3.29× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 420.6 | 127.8 | 3.29× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,950.0 | 1,200.0 | 3.29× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 445.8 | 135.2 | 3.30× faster |
| integer true divide | 3 elements, int64 | 523.2 | 158.6 | 3.30× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,000.0 | 3.30× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,520.0 | 460.0 | 3.30× faster |
| 3D vector subtraction | existing row, tuple as left operand | 437.8 | 132.4 | 3.31× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,900.0 | 3,900.0 | 3.31× faster |
| integer divide | 3 elements, int64 | 525.5 | 158.6 | 3.31× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,300.0 | 1,900.0 | 3.32× faster |
| Arguments: index tuple | 512 × 3, float64 | 930.0 | 280.0 | 3.32× faster |
| fromiter | 1,024 elements | 13,612.5 | 4,093.0 | 3.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,500.0 | 1,950.0 | 3.33× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 6,000.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| Arguments: take clip | 8 × 3, float64 | 700.0 | 210.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 299.9 | 3.33× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,050.0 | 2,110.0 | 3.34× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,700.0 | 3,800.0 | 3.34× faster |
| 3D vector addition | existing row, tuple as left operand | 436.8 | 130.5 | 3.35× faster |
| eye | 2 × 2 | 734.0 | 219.0 | 3.35× faster |
| count nonzero | 1,024 elements | 576.5 | 172.0 | 3.35× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,700.0 | 1,700.0 | 3.35× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,700.0 | 1,700.0 | 3.35× faster |
| Arguments: index tuple | 8 × 3, float64 | 940.0 | 280.0 | 3.36× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,100.0 | 3,900.0 | 3.36× faster |
| random.uniform | 1,024 elements | 4,549.0 | 1,354.0 | 3.36× faster |
| cumprod | 1,024 elements | 4,254.4 | 1,266.2 | 3.36× faster |
| operator.matmul | 1,024 elements | 939.0 | 279.0 | 3.37× faster |
| repeat | 1,024 elements | 1,718.5 | 510.5 | 3.37× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,800.0 | 3,800.0 | 3.37× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,855.0 | 550.0 | 3.37× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| column stack | 3 elements | 1,274.5 | 377.5 | 3.38× faster |
| dot | 1,024 elements | 812.3 | 240.1 | 3.38× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,200.0 | 3,900.0 | 3.38× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 440.0 | 130.0 | 3.38× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 439.3 | 129.5 | 3.39× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 850.0 | 250.0 | 3.40× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,225.0 | 360.0 | 3.40× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,150.0 | 2,100.0 | 3.40× faster |
| Arguments: unique equal nan | 512 elements | 7,730.0 | 2,270.0 | 3.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,000.0 | 3,800.0 | 3.42× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 448.4 | 130.8 | 3.43× faster |
| inner | 1,024 elements | 952.0 | 276.5 | 3.44× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| Output reuse: mean | 512 × 3, float64 | 5,240.0 | 1,520.0 | 3.45× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,450.0 | 1,000.0 | 3.45× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,150.0 | 3,800.0 | 3.46× faster |
| random.rand | 3 elements | 417.0 | 120.5 | 3.46× faster |
| Output reuse: hypot | 8 × 3, float64 | 450.0 | 130.0 | 3.46× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 450.0 | 130.0 | 3.46× faster |
| Output reuse: right shift | 8 × 3, int64 | 450.0 | 130.0 | 3.46× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,900.0 | 1,700.0 | 3.47× faster |
| positive | 1,024 elements | 634.8 | 182.3 | 3.48× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 441.9 | 126.8 | 3.49× faster |
| diff | 1,024 elements | 1,534.0 | 439.5 | 3.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,150.0 | 900.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,600.0 | 1,600.0 | 3.50× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,950.0 | 1,700.0 | 3.50× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 350.0 | 100.0 | 3.50× faster |
| in-place bitwise and | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise xor | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place left shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place right shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| Arguments: take wrap | 8 × 3, float64 | 700.0 | 200.0 | 3.50× faster |
| vstack | 3 elements | 1,377.5 | 393.0 | 3.51× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,685.0 | 480.0 | 3.51× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 440.0 | 125.0 | 3.52× faster |
| trace | 1 × 3 | 689.0 | 195.5 | 3.52× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,700.0 | 1,900.0 | 3.53× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,240.0 | 1,200.0 | 3.53× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 2,600.0 | 3.54× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 2,600.0 | 3.54× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,750.0 | 1,900.0 | 3.55× faster |
| meshgrid | two 32-element vectors | 6,951.0 | 1,956.0 | 3.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,280.0 | 360.0 | 3.56× faster |
| all | 1,024 elements | 1,554.4 | 436.0 | 3.57× faster |
| sin | 1,024 elements | 4,143.0 | 1,160.6 | 3.57× faster |
| Output reuse: prod | 512 × 3, float64 | 3,840.0 | 1,070.0 | 3.59× faster |
| sum | 1,024 elements | 1,079.5 | 300.5 | 3.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,000.0 | 3.60× faster |
| Output reuse: left shift | 8 × 3, int64 | 450.0 | 125.0 | 3.60× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,250.0 | 900.0 | 3.61× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,600.0 | 1,550.0 | 3.61× faster |
| take | 3 elements | 618.5 | 171.0 | 3.62× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,500.0 | 2,900.0 | 3.62× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,480.0 | 960.0 | 3.62× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,700.0 | 2,950.0 | 3.63× faster |
| diff | 3 elements | 1,286.0 | 354.5 | 3.63× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,955.0 | 1,090.0 | 3.63× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 1,350.0 | 3.63× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 1,100.0 | 3.64× faster |
| ravel multi index | 3 elements | 618.0 | 169.5 | 3.65× faster |
| where | 3 elements | 490.2 | 134.2 | 3.65× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 600.0 | 3.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 600.0 | 3.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 600.0 | 3.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 600.0 | 3.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 600.0 | 3.67× faster |
| Arguments: astype dtype | 512 × 3, float64 | 880.0 | 240.0 | 3.67× faster |
| Array protocol: iter | 1,024 int64 elements | 19,224.0 | 5,232.0 | 3.67× faster |
| isneginf | 1,024 elements | 1,280.5 | 348.5 | 3.67× faster |
| arcsinh | 1,024 elements | 6,714.5 | 1,824.5 | 3.68× faster |
| stack | 1,024 elements | 1,828.2 | 496.3 | 3.68× faster |
| cross | 1,024 × 3 | 16,503.0 | 4,461.2 | 3.70× faster |
| squared length | 1,024 elements | 852.5 | 230.3 | 3.70× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,810.0 | 2,650.0 | 3.70× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,636.0 | 5,304.0 | 3.70× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,740.0 | 470.0 | 3.70× faster |
| vecdot | 3 elements | 454.5 | 122.5 | 3.71× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,600.0 | 700.0 | 3.71× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 444.5 | 119.4 | 3.72× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,750.0 | 470.0 | 3.72× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,345.7 | 361.1 | 3.73× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 2,600.0 | 3.73× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 750.0 | 3.73× faster |
| Array protocol: iter | 3 int64 elements | 385.3 | 103.2 | 3.73× faster |
| distance | 1,024 elements | 1,784.7 | 477.4 | 3.74× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,500.0 | 1,470.0 | 3.74× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 399.9 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 399.9 | 3.75× faster |
| flatnonzero | 3 elements | 752.5 | 200.5 | 3.75× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,280.0 | 340.0 | 3.76× faster |
| Output reuse: argmin | 8 × 3, float64 | 640.0 | 170.0 | 3.76× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 1,300.0 | 3.77× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 266.5 | 70.5 | 3.78× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,340.0 | 1,670.0 | 3.80× faster |
| integer operator.true divide | 3 elements, int64 | 536.9 | 141.4 | 3.80× faster |
| unique: return index | 512 elements | 12,980.0 | 3,410.0 | 3.81× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 2,600.0 | 3.81× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,300.0 | 340.0 | 3.82× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,680.0 | 1,220.0 | 3.84× faster |
| integer operator.matmul | 3 elements, int64 | 471.5 | 122.3 | 3.86× faster |
| rollaxis | 16 × 64 | 511.0 | 132.5 | 3.86× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,250.0 | 1,100.0 | 3.86× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 850.0 | 220.0 | 3.86× faster |
| rollaxis | 1 × 3 | 512.0 | 132.5 | 3.86× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| Output reuse: argmax | 8 × 3, float64 | 660.0 | 170.0 | 3.88× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 900.0 | 3.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 900.0 | 3.89× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 900.0 | 3.89× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 899.9 | 3.89× faster |
| Arguments: take clip | 512 × 3, float64 | 3,700.0 | 950.0 | 3.89× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,870.0 | 480.0 | 3.90× faster |
| identity | 32 × 32 | 1,348.0 | 345.0 | 3.91× faster |
| argmax | 1,024 elements | 1,203.0 | 307.5 | 3.91× faster |
| broadcast arrays | 3 elements | 825.5 | 210.5 | 3.92× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,150.0 | 800.0 | 3.94× faster |
| ix  | 1,024 elements | 1,463.1 | 371.3 | 3.94× faster |
| broadcast arrays | 1,024 elements | 835.5 | 212.0 | 3.94× faster |
| Array protocol: repr | 1,024 int64 elements | 15,731.0 | 3,985.3 | 3.95× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,560.0 | 395.0 | 3.95× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 200.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 900.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 200.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 200.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 350.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 350.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 800.0 | 200.0 | 4.00× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 760.0 | 190.0 | 4.00× faster |
| interp.unordered | 3 elements | 633.5 | 158.0 | 4.01× faster |
| Output reuse: stack | 8 × 3, float64 | 1,610.0 | 400.0 | 4.03× faster |
| moveaxis | 16 × 64 | 1,711.0 | 424.0 | 4.04× faster |
| moveaxis | 1 × 3 | 1,704.0 | 422.0 | 4.04× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 810.0 | 200.0 | 4.05× faster |
| Arguments: ones like shape | 8 × 3, float64 | 810.0 | 200.0 | 4.05× faster |
| Arguments: full like shape | 8 × 3, float64 | 810.0 | 200.0 | 4.05× faster |
| Array method: mean | 1,024 elements | 1,550.0 | 381.0 | 4.07× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,850.0 | 700.0 | 4.07× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,850.0 | 700.0 | 4.07× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,850.0 | 700.0 | 4.07× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,140.0 | 280.0 | 4.07× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,650.0 | 405.0 | 4.07× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,390.0 | 1,320.0 | 4.08× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 860.0 | 210.0 | 4.10× faster |
| full like | 3 elements | 623.5 | 152.0 | 4.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 900.0 | 4.11× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,650.0 | 400.0 | 4.12× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,135.0 | 275.0 | 4.13× faster |
| rad2deg | 1,024 elements | 1,200.3 | 290.8 | 4.13× faster |
| broadcast shapes | 1,024 elements | 810.5 | 196.0 | 4.14× faster |
| broadcast shapes | 3 elements | 821.0 | 198.5 | 4.14× faster |
| sin out | 512 elements | 2,730.0 | 660.0 | 4.14× faster |
| ix  | 3 elements | 1,461.9 | 353.0 | 4.14× faster |
| degrees | 1,024 elements | 1,197.2 | 289.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 580.0 | 140.0 | 4.14× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,490.0 | 1,320.0 | 4.16× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 600.0 | 4.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,750.0 | 900.0 | 4.17× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,800.0 | 3,300.0 | 4.18× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,780.0 | 425.0 | 4.19× faster |
| around | 1,024 elements | 873.0 | 208.0 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| ptp | 1,024 elements | 1,547.0 | 368.0 | 4.20× faster |
| hypot | 1,024 elements | 3,026.7 | 713.5 | 4.24× faster |
| cumsum | 1,024 elements | 4,251.5 | 1,001.5 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 800.0 | 4.25× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 800.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 850.0 | 200.0 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 850.0 | 200.0 | 4.25× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,550.0 | 600.0 | 4.25× faster |
| Array method: sum | 3 elements | 369.3 | 86.6 | 4.26× faster |
| vecdot | 1,024 elements | 886.0 | 207.0 | 4.28× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,500.0 | 350.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 650.0 | 4.31× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,120.0 | 260.0 | 4.31× faster |
| identity | 2 × 2 | 1,049.0 | 243.0 | 4.32× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.0 | 490.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| repeat | 3 elements | 565.5 | 130.5 | 4.33× faster |
| searchsorted | 3 elements | 596.5 | 137.5 | 4.34× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 3,100.0 | 4.35× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,050.0 | 700.0 | 4.36× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,180.0 | 500.0 | 4.36× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 550.0 | 4.36× faster |
| interp | 3 elements | 659.0 | 151.0 | 4.36× faster |
| Array protocol: contains | 1,024 int64 elements | 1,133.1 | 259.6 | 4.36× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| log10 | 1,024 elements | 4,709.5 | 1,075.5 | 4.38× faster |
| stack | 3 elements | 1,363.4 | 311.0 | 4.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 500.0 | 4.40× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,760.0 | 400.0 | 4.40× faster |
| full | 3 elements | 498.0 | 113.0 | 4.41× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,650.0 | 600.0 | 4.42× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,635.0 | 370.0 | 4.42× faster |
| round | 1,024 elements | 814.8 | 184.1 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| hstack | 1,024 elements | 1,419.8 | 319.9 | 4.44× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 650.0 | 4.46× faster |
| 2D vector cross product | pre-existing rows | 312.9 | 70.1 | 4.46× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,830.0 | 1,530.0 | 4.46× faster |
| nansum | 1,024 elements, finite/NaN | 4,346.5 | 972.5 | 4.47× faster |
| operator.matmul | 3 elements | 494.5 | 110.5 | 4.48× faster |
| Array method: all | 3 elements | 632.0 | 141.1 | 4.48× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,060.0 | 6,920.0 | 4.49× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 600.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 800.0 | 4.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 800.0 | 4.50× faster |
| interp.unordered | 1,024 elements | 47,841.5 | 10,583.0 | 4.52× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,130.0 | 470.0 | 4.53× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,400.0 | 6,880.0 | 4.56× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,370.0 | 300.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 500.0 | 4.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 500.0 | 4.60× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,750.0 | 380.0 | 4.61× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,770.0 | 5,995.0 | 4.63× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,185.0 | 470.0 | 4.65× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,580.0 | 550.0 | 4.69× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 550.0 | 4.73× faster |
| isposinf | 1,024 elements | 1,643.5 | 346.0 | 4.75× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,620.0 | 340.0 | 4.76× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,525.0 | 320.0 | 4.77× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,580.0 | 540.0 | 4.78× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,880.0 | 2,060.0 | 4.80× faster |
| ravel multi index | 1,024 elements | 3,683.0 | 767.5 | 4.80× faster |
| inner | 3 elements | 519.0 | 108.0 | 4.81× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,515.0 | 5,930.0 | 4.81× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,540.0 | 320.0 | 4.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,450.0 | 300.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,890.0 | 2,030.0 | 4.87× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,610.0 | 330.0 | 4.88× faster |
| fabs | 1,024 elements | 1,541.0 | 315.0 | 4.89× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,400.0 | 1,100.0 | 4.91× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,400.0 | 1,100.0 | 4.91× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,500.0 | 500.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 600.0 | 5.00× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,200.0 | 440.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,000.0 | 200.0 | 5.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 100.0 | 5.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 100.0 | 5.00× faster |
| in-place floor divide | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place mod | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place right shift | 3 elements | 500.0 | 100.0 | 5.00× faster |
| expand dims | 3 elements | 1,020.0 | 204.0 | 5.00× faster |
| argmin | 3 elements | 667.5 | 133.5 | 5.00× faster |
| nonzero | 1,024 elements | 2,961.5 | 590.0 | 5.02× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,770.0 | 950.0 | 5.02× faster |
| array | 1,024 elements | 20,999.5 | 4,179.8 | 5.02× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,150.0 | 5,000.0 | 5.03× faster |
| Output reuse: stack | 512 × 3, float64 | 4,480.0 | 890.0 | 5.03× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,200.0 | 4,980.0 | 5.06× faster |
| Output reuse: amax | 8 × 3, float64 | 1,270.0 | 250.0 | 5.08× faster |
| broadcast to | 3 elements | 1,472.0 | 289.5 | 5.08× faster |
| expand dims | 1,024 elements | 1,045.5 | 205.5 | 5.09× faster |
| argmax | 3 elements | 677.5 | 133.0 | 5.09× faster |
| Array method: any | 1,024 elements | 1,200.5 | 235.5 | 5.10× faster |
| broadcast to | 1,024 elements | 1,486.0 | 291.5 | 5.10× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,440.0 | 280.0 | 5.14× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,700.0 | 5.15× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,950.0 | 2,700.0 | 5.17× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,950.0 | 2,700.0 | 5.17× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 600.0 | 5.17× faster |
| zeros like: dtype=int | 512 elements | 880.0 | 170.0 | 5.18× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,450.0 | 280.0 | 5.18× faster |
| zeros like | 1,024 elements | 862.9 | 166.5 | 5.18× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,905.0 | 560.0 | 5.19× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,815.0 | 4,970.0 | 5.19× faster |
| meshgrid | two 3-element vectors | 6,270.5 | 1,206.0 | 5.20× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,520.0 | 1,060.0 | 5.21× faster |
| Output reuse: round | 8 × 3, float64 | 625.0 | 120.0 | 5.21× faster |
| around | 3 elements | 660.0 | 126.5 | 5.22× faster |
| Output reuse: amin | 8 × 3, float64 | 1,280.0 | 245.0 | 5.22× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,870.0 | 4,940.0 | 5.24× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,650.0 | 5.25× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,100.0 | 400.0 | 5.25× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,100.0 | 400.0 | 5.25× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,100.0 | 400.0 | 5.25× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,200.0 | 800.0 | 5.25× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,200.0 | 800.0 | 5.25× faster |
| amin | 1,024 elements | 970.1 | 183.6 | 5.28× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,525.0 | 5,020.0 | 5.28× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| zeros like: dtype=bool | 8 elements | 740.0 | 140.0 | 5.29× faster |
| amax | 1,024 elements | 970.1 | 183.1 | 5.30× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,800.0 | 2,600.0 | 5.31× faster |
| flatnonzero | 1,024 elements | 3,333.0 | 627.0 | 5.32× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,685.0 | 5,010.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 2,700.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,600.0 | 300.0 | 5.33× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.1 | 2,700.0 | 5.33× faster |
| dot | 3 elements | 383.2 | 71.7 | 5.34× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,375.0 | 630.0 | 5.36× faster |
| 3D vector dot product | pre-existing rows | 382.8 | 71.4 | 5.36× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,700.0 | 5.37× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,895.0 | 4,980.0 | 5.40× faster |
| argsort | 3 elements, non-monotonic | 789.5 | 146.0 | 5.41× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,250.0 | 600.0 | 5.42× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,100.0 | 2,600.0 | 5.42× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,510.0 | 830.0 | 5.43× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,850.0 | 340.0 | 5.44× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,090.0 | 4,970.0 | 5.45× faster |
| 2D vector dot product | pre-existing rows | 387.1 | 70.8 | 5.47× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,390.0 | 620.0 | 5.47× faster |
| Array method: mean | 3 elements | 1,313.0 | 240.0 | 5.47× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,645.0 | 300.0 | 5.48× faster |
| interp | 1,024 elements | 4,802.0 | 875.0 | 5.49× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,650.0 | 300.0 | 5.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,300.1 | 2,600.0 | 5.50× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,370.0 | 430.0 | 5.51× faster |
| array split | 1,024 elements | 3,868.0 | 701.5 | 5.51× faster |
| array split | 3 elements | 3,239.5 | 585.0 | 5.54× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,770.0 | 680.0 | 5.54× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,000.0 | 900.0 | 5.56× faster |
| zeros like: dtype=float | 512 elements | 890.0 | 160.0 | 5.56× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,600.0 | 5.58× faster |
| split | 1,024 elements | 4,317.0 | 772.0 | 5.59× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 250.0 | 5.60× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,050.0 | 900.0 | 5.61× faster |
| split | 3 elements | 3,698.5 | 655.0 | 5.65× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,700.0 | 2,600.0 | 5.65× faster |
| argwhere | 1,024 elements | 3,965.0 | 701.0 | 5.66× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,830.0 | 500.0 | 5.66× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 900.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| zeros like: dtype=bool | 512 elements | 800.0 | 140.0 | 5.71× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 1,050.0 | 5.71× faster |
| zeros like: dtype=float | 8 elements | 750.0 | 130.0 | 5.77× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 900.0 | 5.78× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 600.0 | 5.83× faster |
| radians | 1,024 elements | 1,196.5 | 204.9 | 5.84× faster |
| deg2rad | 1,024 elements | 1,196.9 | 204.7 | 5.85× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,555.0 | 435.0 | 5.87× faster |
| Output reuse: radians | 512 × 3, float64 | 1,650.0 | 280.0 | 5.89× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,250.0 | 380.0 | 5.92× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,120.0 | 3,565.0 | 5.92× faster |
| bincount | 1,024 elements | 1,549.5 | 261.5 | 5.93× faster |
| argmin | 1,024 elements | 1,199.0 | 202.0 | 5.94× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 450.0 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 600.0 | 6.00× faster |
| in-place left shift | 3 elements | 600.0 | 100.0 | 6.00× faster |
| round | 3 elements | 603.3 | 100.4 | 6.01× faster |
| mean | 1,024 elements | 1,789.0 | 294.5 | 6.07× faster |
| searchsorted | 1,024 elements | 9,609.5 | 1,580.0 | 6.08× faster |
| ones like | 3 elements | 739.5 | 121.5 | 6.09× faster |
| Arguments: unique options | 512 elements | 20,685.0 | 3,390.0 | 6.10× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,500.0 | 900.0 | 6.11× faster |
| unique: return index | 8 elements | 2,695.0 | 440.0 | 6.13× faster |
| Output reuse: logical and | 8 × 3, float64 | 920.0 | 150.0 | 6.13× faster |
| Output reuse: sum | 8 × 3, float64 | 1,170.0 | 190.0 | 6.16× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,220.0 | 360.0 | 6.17× faster |
| zeros like: dtype=int | 8 elements | 740.0 | 120.0 | 6.17× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,050.0 | 170.0 | 6.18× faster |
| var | 1,024 elements | 5,457.0 | 883.5 | 6.18× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,540.0 | 410.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,290.0 | 530.0 | 6.21× faster |
| Arguments: interp period | 8 elements | 5,785.0 | 930.0 | 6.22× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 800.0 | 6.25× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,500.0 | 400.0 | 6.25× faster |
| ones | 3 elements | 523.3 | 83.3 | 6.28× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,150.0 | 500.0 | 6.30× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| Output reuse: prod | 8 × 3, float64 | 1,140.0 | 180.0 | 6.33× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,465.0 | 230.0 | 6.37× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 750.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,090.0 | 170.0 | 6.41× faster |
| random.randint | 1,024 elements | 8,179.0 | 1,262.0 | 6.48× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,300.0 | 200.0 | 6.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,300.0 | 200.0 | 6.50× faster |
| Output reuse: logical xor | 8 × 3, float64 | 910.0 | 140.0 | 6.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 500.0 | 6.60× faster |
| Output reuse: take | 8 × 3, float64 | 990.0 | 150.0 | 6.60× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,300.0 | 650.0 | 6.62× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,670.0 | 2,360.0 | 6.64× faster |
| diagflat | 32 elements | 2,519.5 | 378.0 | 6.67× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,800.0 | 270.0 | 6.67× faster |
| Output reuse: logical or | 8 × 3, float64 | 935.0 | 140.0 | 6.68× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 700.0 | 6.71× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 400.0 | 6.75× faster |
| squared length | 3 elements | 419.9 | 62.0 | 6.77× faster |
| outer | 3 elements | 1,207.5 | 178.0 | 6.78× faster |
| ptp | 3 elements | 1,326.5 | 194.5 | 6.82× faster |
| prod | 3 elements | 879.5 | 128.5 | 6.84× faster |
| 3D vector squared length | pre-existing rows | 422.3 | 61.7 | 6.84× faster |
| random.uniform | 3 elements | 1,060.5 | 153.0 | 6.93× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,720.0 | 390.0 | 6.97× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| Output reuse: all | 8 × 3, float64 | 1,190.0 | 170.0 | 7.00× faster |
| 2D vector squared length | pre-existing rows | 423.7 | 60.5 | 7.00× faster |
| cumsum | 3 elements | 879.5 | 125.0 | 7.04× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,947.0 | 1,976.5 | 7.06× faster |
| tile | 1,024 elements | 2,195.0 | 309.5 | 7.09× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,550.0 | 500.0 | 7.10× faster |
| Output reuse: any | 8 × 3, float64 | 1,215.0 | 170.0 | 7.15× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,600.0 | 500.0 | 7.20× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,050.0 | 700.0 | 7.21× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,050.0 | 700.0 | 7.21× faster |
| std | 1,024 elements | 5,850.0 | 807.5 | 7.24× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,090.0 | 150.0 | 7.27× faster |
| isneginf | 3 elements | 835.5 | 113.5 | 7.36× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,800.0 | 1,600.0 | 7.38× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 500.0 | 7.40× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| zeros like | 3 elements | 679.5 | 90.2 | 7.53× faster |
| interp.periodic | 3 elements | 5,607.5 | 743.0 | 7.55× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,020.0 | 135.0 | 7.56× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,210.0 | 160.0 | 7.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,800.0 | 500.0 | 7.60× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,585.0 | 340.0 | 7.60× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,290.0 | 300.0 | 7.63× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,000.0 | 130.0 | 7.69× faster |
| Output reuse: isneginf | 8 × 3, float64 | 850.0 | 110.0 | 7.73× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,760.0 | 1,650.0 | 7.73× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,470.0 | 1,610.0 | 7.75× faster |
| diagflat | 3 elements | 2,171.5 | 280.0 | 7.76× faster |
| any | 3 elements | 1,175.5 | 151.5 | 7.76× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,455.0 | 1,600.0 | 7.78× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,570.0 | 330.0 | 7.79× faster |
| clip | 3 elements | 1,184.5 | 150.1 | 7.89× faster |
| linspace: dtype=int64 | 8 samples | 3,220.0 | 405.0 | 7.95× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,950.0 | 370.0 | 7.97× faster |
| hstack | 3 elements | 993.0 | 123.7 | 8.03× faster |
| linspace: dtype=float64 | 8 samples | 2,795.0 | 345.0 | 8.10× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,200.0 | 1,500.0 | 8.13× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 300.0 | 8.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 300.0 | 8.33× faster |
| amax | 3 elements | 837.8 | 99.9 | 8.39× faster |
| amin | 3 elements | 840.5 | 100.2 | 8.39× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 500.0 | 8.40× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,180.0 | 140.0 | 8.43× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,400.0 | 400.0 | 8.50× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,715.0 | 200.0 | 8.58× faster |
| Output reuse: take | 512 × 3, float64 | 3,430.0 | 400.0 | 8.58× faster |
| cumprod | 3 elements | 817.2 | 95.2 | 8.58× faster |
| indices | 2 × 2 | 1,541.5 | 178.0 | 8.66× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 300.0 | 8.67× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,310.0 | 150.0 | 8.73× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,050.0 | 120.0 | 8.75× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,100.0 | 240.0 | 8.75× faster |
| squared distance | 3 elements | 661.8 | 75.0 | 8.82× faster |
| linspace: dtype=bool | 8 samples | 3,010.0 | 340.0 | 8.85× faster |
| 3D vector squared distance | pre-existing rows | 668.6 | 75.2 | 8.89× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,800.0 | 200.0 | 9.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 400.0 | 9.00× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,710.0 | 190.0 | 9.00× faster |
| sum | 3 elements | 862.0 | 94.8 | 9.09× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,270.0 | 1,450.0 | 9.15× faster |
| linspace: endpoint=False | 8 samples | 2,390.0 | 260.0 | 9.19× faster |
| linspace: retstep=True | 8 samples | 2,590.0 | 280.0 | 9.25× faster |
| 2D vector squared distance | pre-existing rows | 668.6 | 72.1 | 9.27× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,180.0 | 235.0 | 9.28× faster |
| roll | 1,024 elements | 3,853.0 | 415.0 | 9.28× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 700.0 | 9.29× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,190.0 | 235.0 | 9.32× faster |
| Output reuse: any | 512 × 3, float64 | 4,310.0 | 460.0 | 9.37× faster |
| linspace | 1,024 elements | 3,163.8 | 336.7 | 9.40× faster |
| distance | 3 elements | 1,075.3 | 111.7 | 9.63× faster |
| 3D vector distance | pre-existing rows | 1,075.7 | 111.5 | 9.65× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 700.0 | 9.71× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,325.0 | 340.0 | 9.78× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| 2D vector distance | pre-existing rows | 1,080.5 | 109.4 | 9.88× faster |
| isposinf | 3 elements | 1,093.5 | 110.5 | 9.90× faster |
| Output reuse: all | 512 × 3, float64 | 4,590.0 | 460.0 | 9.98× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 200.0 | 10.00× faster |
| nansum | 3 elements, finite/NaN | 2,208.5 | 219.5 | 10.06× faster |
| linalg.norm | 3 elements | 768.1 | 76.3 | 10.07× faster |
| mean | 3 elements | 1,545.0 | 153.0 | 10.10× faster |
| 3D vector length (norm) | pre-existing rows | 775.4 | 76.3 | 10.16× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,100.0 | 300.0 | 10.33× faster |
| determinant | 3 × 3 | 1,380.1 | 133.5 | 10.34× faster |
| all | 3 elements | 1,062.6 | 102.5 | 10.37× faster |
| 2D vector length (norm) | pre-existing rows | 777.9 | 74.5 | 10.44× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,730.0 | 165.0 | 10.48× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 200.0 | 10.50× faster |
| linalg.det | 3 × 3 | 1,420.0 | 133.8 | 10.61× faster |
| any | 1,024 elements | 1,616.5 | 152.0 | 10.63× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 300.0 | 10.67× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,900.0 | 740.0 | 10.68× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,835.0 | 170.0 | 10.79× faster |
| random.randint | 3 elements | 2,351.0 | 213.0 | 11.04× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 600.0 | 11.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 600.0 | 11.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,800.0 | 500.0 | 11.60× faster |
| Output reuse: mean | 8 × 3, float64 | 2,220.0 | 190.0 | 11.68× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,540.0 | 130.0 | 11.85× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,050.0 | 500.0 | 12.10× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,370.0 | 1,100.0 | 12.15× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,100.0 | 500.0 | 12.20× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,450.0 | 200.0 | 12.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,150.0 | 500.0 | 12.30× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,200.0 | 500.0 | 12.40× faster |
| unique: return counts | 8 elements | 4,765.0 | 380.0 | 12.54× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,610.0 | 2,100.0 | 12.67× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,595.0 | 2,090.0 | 12.72× faster |
| Output reuse: var | 8 × 3, float64 | 5,230.0 | 410.0 | 12.76× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,500.0 | 500.0 | 13.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,500.0 | 500.0 | 13.00× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,030.0 | 2,065.0 | 13.09× faster |
| tile | 3 elements | 1,708.5 | 130.0 | 13.14× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 26,990.0 | 2,050.0 | 13.17× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,600.0 | 500.0 | 13.20× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,260.0 | 620.0 | 13.32× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,030.0 | 900.0 | 13.37× faster |
| nanmax | 3 elements, finite/NaN | 1,589.5 | 118.0 | 13.47× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,400.0 | 400.0 | 13.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,750.0 | 500.0 | 13.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 200.0 | 13.50× faster |
| normalize | 3 elements | 1,228.8 | 90.8 | 13.53× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,100.0 | 450.0 | 13.56× faster |
| nanmin | 3 elements, finite/NaN | 1,620.5 | 119.5 | 13.56× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,900.0 | 140.0 | 13.57× faster |
| 3D vector normalization | pre-existing rows | 1,260.9 | 92.6 | 13.62× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,500.0 | 400.0 | 13.75× faster |
| 2D vector normalization | pre-existing rows | 1,269.7 | 92.1 | 13.79× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,620.0 | 190.0 | 13.79× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,550.0 | 400.0 | 13.88× faster |
| Output reuse: std | 8 × 3, float64 | 5,475.0 | 390.0 | 14.04× faster |
| argwhere | 3 elements | 1,330.0 | 94.2 | 14.12× faster |
| roll | 3 elements | 3,486.0 | 239.0 | 14.59× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 400.0 | 14.75× faster |
| Array protocol: contains | 3 int64 elements | 884.0 | 59.1 | 14.96× faster |
| Arguments: unique options | 8 elements | 8,220.0 | 540.0 | 15.22× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,635.0 | 1,940.0 | 15.28× faster |
| linspace | 3 elements | 2,429.1 | 157.4 | 15.43× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,200.0 | 400.0 | 15.50× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,300.0 | 470.0 | 15.53× faster |
| random.seed | seed value | 1,431.0 | 92.0 | 15.55× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,290.0 | 1,935.0 | 15.65× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,840.0 | 1,580.0 | 15.72× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 24,990.0 | 1,570.0 | 15.92× faster |
| Arguments: unique equal nan | 8 elements | 4,670.0 | 290.0 | 16.10× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,500.0 | 1,570.0 | 16.24× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,430.0 | 330.0 | 16.45× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,695.0 | 1,550.0 | 16.58× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,500.0 | 150.0 | 16.67× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,300.0 | 430.0 | 16.98× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,200.0 | 1,950.0 | 17.03× faster |
| Arguments: var correction | 8 × 3, float64 | 5,280.0 | 310.0 | 17.03× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 350.0 | 17.14× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,560.0 | 1,920.0 | 17.48× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,270.0 | 285.0 | 18.49× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,710.0 | 300.0 | 19.03× faster |
| Arguments: std correction | 8 × 3, float64 | 5,580.0 | 290.0 | 19.24× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,595.0 | 290.0 | 19.29× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,000.0 | 825.0 | 21.82× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,350.0 | 670.0 | 25.90× faster |
| unique | 3 elements | 5,100.0 | 180.0 | 28.33× faster |
| unique | 1,024 elements | 12,338.5 | 414.9 | 29.74× faster |
| isclose | 3 elements | 7,968.5 | 252.0 | 31.62× faster |
| std | 3 elements | 4,897.0 | 154.5 | 31.70× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 186,435.0 | 5,220.0 | 35.72× faster |
| var | 3 elements | 4,609.5 | 125.5 | 36.73× faster |
| unique: axis=0, return index | 8 × 2 | 14,085.0 | 380.0 | 37.07× faster |
| unique: axis=0, return counts | 512 × 2 | 135,875.0 | 3,665.0 | 37.07× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,695.0 | 520.0 | 37.88× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 152,915.0 | 3,775.0 | 40.51× faster |
| unique: axis=0, return index | 512 × 2 | 145,630.0 | 3,460.0 | 42.09× faster |
| unique: axis=0, return counts | 8 × 2 | 16,005.0 | 380.0 | 42.12× faster |
| allclose | 3 elements | 9,044.5 | 169.5 | 53.36× faster |
| 3D vector cross product | pre-existing rows | 9,700.0 | 92.7 | 104.64× faster |
| cross | 3 elements | 9,789.0 | 92.9 | 105.37× faster |
| Array protocol: repr | 3 int64 elements | 11,231.5 | 82.1 | 136.80× faster |
| coplanar | 4 points | 12,250.0 | 64.0 | 191.41× faster |
| coplanar | 1,024 points | 740,452.0 | 985.0 | 751.73× faster |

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

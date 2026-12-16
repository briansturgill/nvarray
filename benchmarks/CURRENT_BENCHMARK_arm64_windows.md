# nvarray full benchmark (arm64, windows)

**2026-12-16 07:47 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1992/1997**
Median nvarray vs NumPy: **2.84× faster** · Average nvarray vs NumPy: **4.47× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 76.5 | 85.0 | 1.11× slower |
| asarray **NumPy wins** | 3 elements | 77.0 | 85.5 | 1.11× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 76.5 | 80.0 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 77.0 | 79.5 | 1.03× slower |
| Array protocol: len | 3 int64 elements | 51.3 | 51.3 | same speed |
| Array protocol: len | 1,024 int64 elements | 51.6 | 51.3 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 197.4 | 191.0 | 1.03× faster |
| Arguments: array copy | 512 × 3, float64 | 115.0 | 110.0 | 1.05× faster |
| Array method: tobytes | 3 elements | 81.2 | 77.0 | 1.05× faster |
| Array method: tolist | 3 elements | 100.7 | 94.5 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 120.0 | 110.0 | 1.09× faster |
| Arguments: asarray copy | 8 × 3, float64 | 120.0 | 110.0 | 1.09× faster |
| Arguments: asarray copy | 512 × 3, float64 | 120.0 | 110.0 | 1.09× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,336.7 | 1,213.3 | 1.10× faster |
| Array method: reshape | 1,024 elements | 137.5 | 119.6 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 206.2 | 179.1 | 1.15× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 55,694.0 | 48,261.5 | 1.15× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,375.5 | 43,638.0 | 1.15× faster |
| Array method: tolist | 1,024 elements | 11,617.0 | 9,885.3 | 1.18× faster |
| Arguments: astype copy | 512 × 3, float64 | 130.0 | 110.0 | 1.18× faster |
| Output reuse: isinf | 512 × 3, float64 | 440.0 | 370.0 | 1.19× faster |
| Output reuse: isfinite | 512 × 3, float64 | 430.0 | 360.0 | 1.19× faster |
| Arguments: astype copy | 8 × 3, float64 | 120.0 | 100.0 | 1.20× faster |
| Array method: transpose | 1,024 elements | 172.0 | 142.0 | 1.21× faster |
| Output reuse: isnan | 512 × 3, float64 | 440.0 | 360.0 | 1.22× faster |
| Array method: transpose | 3 elements | 179.0 | 144.0 | 1.24× faster |
| Array method: tolist.rows | 3 × 3 float64 | 155.5 | 125.0 | 1.24× faster |
| Output reuse: sqrt | 512 × 3, float64 | 780.0 | 620.0 | 1.26× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,538.1 | 1,219.3 | 1.26× faster |
| Array method: reshape | 3 elements | 137.0 | 108.6 | 1.26× faster |
| Array method: ravel | 3 elements | 97.4 | 76.7 | 1.27× faster |
| Array method: ravel | 1,024 elements | 97.5 | 76.7 | 1.27× faster |
| float64 | scalar 3 | 107.0 | 80.5 | 1.33× faster |
| float64 | scalar 1,024 | 107.0 | 80.5 | 1.33× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,351.0 | 37,993.0 | 1.35× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 111.0 | 81.5 | 1.36× faster |
| iterable | 1,024 elements | 108.0 | 78.0 | 1.38× faster |
| Arguments: bincount weights | 512 elements | 1,060.0 | 760.0 | 1.39× faster |
| iterable | 3 elements | 108.5 | 77.5 | 1.40× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,840.0 | 4,170.0 | 1.40× faster |
| zeros | 1,024 elements | 231.1 | 162.6 | 1.42× faster |
| Output reuse: trunc | 512 × 3, float64 | 455.0 | 320.0 | 1.42× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 47,082.5 | 32,751.5 | 1.44× faster |
| Output reuse: square | 8 × 3, float64 | 260.0 | 180.0 | 1.44× faster |
| remainder | 3 elements | 270.3 | 185.4 | 1.46× faster |
| mod | 3 elements | 270.6 | 185.1 | 1.46× faster |
| fmin | 1,024 elements | 517.5 | 352.5 | 1.47× faster |
| true divide | 3 elements | 243.8 | 165.6 | 1.47× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,855.0 | 3,970.0 | 1.47× faster |
| sin out | 8 elements | 295.0 | 200.0 | 1.48× faster |
| divide | 3 elements | 243.6 | 165.0 | 1.48× faster |
| integer add | 1,024 elements, int64 | 467.1 | 315.4 | 1.48× faster |
| fmax | 1,024 elements | 526.5 | 355.5 | 1.48× faster |
| Output reuse: trunc | 8 × 3, float64 | 260.0 | 175.0 | 1.49× faster |
| nvarray | 1,024 elements | 230.9 | 155.2 | 1.49× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 800.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| Output reuse: exp | 8 × 3, float64 | 300.0 | 200.0 | 1.50× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,215.1 | 1,472.7 | 1.50× faster |
| nvarray | 3 elements | 119.7 | 79.4 | 1.51× faster |
| sqrt out | 512 elements | 460.0 | 305.0 | 1.51× faster |
| zeros | 3 elements | 119.8 | 79.2 | 1.51× faster |
| empty | 3 elements | 120.4 | 79.4 | 1.52× faster |
| fmin.different | 1,024 elements | 499.0 | 326.5 | 1.53× faster |
| Output reuse: square | 512 × 3, float64 | 460.0 | 300.0 | 1.53× faster |
| negative | 1,024 elements | 405.3 | 261.5 | 1.55× faster |
| interp.periodic | 1,024 elements | 25,397.5 | 16,380.0 | 1.55× faster |
| Output reuse: rint | 512 × 3, float64 | 450.0 | 290.0 | 1.55× faster |
| Arguments: empty like shape | 8 × 3, float64 | 280.0 | 180.0 | 1.56× faster |
| sqrt out | 8 elements | 250.0 | 160.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: expm1 | 8 × 3, float64 | 330.0 | 210.0 | 1.57× faster |
| integer operator.add | 1,024 elements, int64 | 481.1 | 304.6 | 1.58× faster |
| sqrt | 1,024 elements | 614.6 | 388.9 | 1.58× faster |
| trunc | 3 elements | 259.5 | 164.0 | 1.58× faster |
| abs | 1,024 elements | 415.7 | 262.1 | 1.59× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| Output reuse: log | 8 × 3, float64 | 320.0 | 200.0 | 1.60× faster |
| Output reuse: log2 | 8 × 3, float64 | 320.0 | 200.0 | 1.60× faster |
| absolute | 1,024 elements | 422.6 | 262.3 | 1.61× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,620.0 | 9,630.0 | 1.62× faster |
| fabs | 3 elements | 249.0 | 153.0 | 1.63× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,875.0 | 9,720.0 | 1.63× faster |
| ndim | 1,024 elements | 152.0 | 93.0 | 1.63× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,710.0 | 9,600.0 | 1.64× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,812.9 | 2,325.8 | 1.64× faster |
| Output reuse: floor | 512 × 3, float64 | 460.0 | 280.0 | 1.64× faster |
| ndim | 3 elements | 153.0 | 93.0 | 1.65× faster |
| Output reuse: degrees | 8 × 3, float64 | 280.0 | 170.0 | 1.65× faster |
| integer add | 3 elements, int64 | 250.4 | 151.6 | 1.65× faster |
| Output reuse: maximum | 512 × 3, float64 | 910.0 | 550.0 | 1.65× faster |
| floor divide | 3 elements | 272.1 | 164.1 | 1.66× faster |
| Output reuse: arctan | 8 × 3, float64 | 340.0 | 205.0 | 1.66× faster |
| Output reuse: divide | 512 × 3, float64 | 680.0 | 410.0 | 1.66× faster |
| Output reuse: sinh | 8 × 3, float64 | 365.0 | 220.0 | 1.66× faster |
| trunc | 1,024 elements | 440.0 | 264.5 | 1.66× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| Output reuse: ceil | 512 × 3, float64 | 450.0 | 270.0 | 1.67× faster |
| empty | 1,024 elements | 141.6 | 84.7 | 1.67× faster |
| Arguments: empty like shape | 512 × 3, float64 | 310.0 | 185.0 | 1.68× faster |
| integer minimum | 1,024 elements, int64 | 510.2 | 303.1 | 1.68× faster |
| Output reuse: minimum | 512 × 3, float64 | 910.0 | 540.0 | 1.69× faster |
| Output reuse: clip | 512 × 3, float64 | 2,260.0 | 1,340.0 | 1.69× faster |
| Output reuse: sign | 8 × 3, float64 | 270.0 | 160.0 | 1.69× faster |
| integer maximum | 1,024 elements, int64 | 513.8 | 303.6 | 1.69× faster |
| integer not equal | 1,024 elements, int64 | 454.0 | 267.6 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,200.0 | 700.0 | 1.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,200.0 | 700.0 | 1.71× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| Output reuse: arcsin | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| logical not | 1,024 elements | 663.4 | 385.5 | 1.72× faster |
| integer subtract | 3 elements, int64 | 248.7 | 144.4 | 1.72× faster |
| fmax | 3 elements | 282.5 | 164.0 | 1.72× faster |
| fromiter | 3 elements | 369.0 | 214.0 | 1.72× faster |
| integer equal | 1,024 elements, int64 | 425.9 | 246.7 | 1.73× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,330.0 | 770.0 | 1.73× faster |
| integer less | 1,024 elements, int64 | 427.0 | 246.8 | 1.73× faster |
| Output reuse: negative | 512 × 3, float64 | 450.0 | 260.0 | 1.73× faster |
| fmin | 3 elements | 286.5 | 165.5 | 1.73× faster |
| integer greater equal | 1,024 elements, int64 | 429.6 | 247.9 | 1.73× faster |
| Output reuse: sqrt | 8 × 3, float64 | 260.0 | 150.0 | 1.73× faster |
| integer multiply | 3 elements, int64 | 250.3 | 144.4 | 1.73× faster |
| empty like | 3 elements | 205.5 | 118.5 | 1.73× faster |
| ones | 1,024 elements | 714.4 | 411.6 | 1.74× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 5,300.0 | 1.74× faster |
| Output reuse: signbit | 512 × 3, float64 | 400.0 | 230.0 | 1.74× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,360.0 | 780.0 | 1.74× faster |
| Arguments: searchsorted right | 512 elements | 680.0 | 390.0 | 1.74× faster |
| integer floor divide | 3 elements, int64 | 250.8 | 143.7 | 1.75× faster |
| isnan | 1,024 elements | 420.0 | 240.5 | 1.75× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 700.0 | 400.0 | 1.75× faster |
| Output reuse: radians | 8 × 3, float64 | 280.0 | 160.0 | 1.75× faster |
| Output reuse: abs | 512 × 3, float64 | 455.0 | 260.0 | 1.75× faster |
| bitwise xor | 1,024 elements | 458.7 | 261.9 | 1.75× faster |
| integer greater | 1,024 elements, int64 | 433.2 | 247.3 | 1.75× faster |
| integer less equal | 1,024 elements, int64 | 430.8 | 245.9 | 1.75× faster |
| isinf | 1,024 elements | 423.5 | 241.0 | 1.76× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,530.0 | 870.0 | 1.76× faster |
| Output reuse: amax | 512 × 3, float64 | 9,270.0 | 5,270.0 | 1.76× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,400.0 | 1.76× faster |
| left shift | 3 elements | 247.4 | 140.6 | 1.76× faster |
| Output reuse: log1p | 8 × 3, float64 | 370.0 | 210.0 | 1.76× faster |
| integer subtract | 1,024 elements, int64 | 469.3 | 266.3 | 1.76× faster |
| Output reuse: tan | 512 × 3, float64 | 4,570.0 | 2,590.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 450.0 | 1.78× faster |
| Arguments: fromiter count | 8 Python integers | 480.0 | 270.0 | 1.78× faster |
| Output reuse: divmod | 8 × 3, float64 | 890.0 | 500.0 | 1.78× faster |
| frombuffer.writable | 3 elements | 162.0 | 91.0 | 1.78× faster |
| array | 3 elements | 220.4 | 123.5 | 1.78× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 1,400.0 | 1.79× faster |
| square | 3 elements | 254.5 | 142.5 | 1.79× faster |
| unique: return counts | 512 elements | 7,235.0 | 4,050.0 | 1.79× faster |
| add | 1,024 elements | 483.1 | 270.2 | 1.79× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 340.0 | 190.0 | 1.79× faster |
| Output reuse: tan | 8 × 3, float64 | 340.0 | 190.0 | 1.79× faster |
| Array protocol: unpickle | 3 int64 elements | 1,940.4 | 1,083.9 | 1.79× faster |
| right shift | 3 elements | 249.2 | 139.1 | 1.79× faster |
| Array method: flatten | 3 elements | 164.8 | 91.9 | 1.79× faster |
| Output reuse: floor divide | 8 × 3, float64 | 610.0 | 340.0 | 1.79× faster |
| size | 1,024 elements | 179.5 | 100.0 | 1.79× faster |
| integer pow | 3 elements, int64 | 248.7 | 138.3 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 899.9 | 500.0 | 1.80× faster |
| 3D vector component-wise division | pre-existing rows | 257.2 | 142.9 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| Output reuse: log10 | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| Output reuse: ceil | 8 × 3, float64 | 270.0 | 150.0 | 1.80× faster |
| size | 3 elements | 180.0 | 100.0 | 1.80× faster |
| Output reuse: greater equal | 512 × 3, float64 | 775.0 | 430.0 | 1.80× faster |
| integer power | 3 elements, int64 | 249.1 | 138.1 | 1.80× faster |
| Output reuse: amin | 512 × 3, float64 | 9,280.0 | 5,130.0 | 1.81× faster |
| floor divide | 1,024 elements | 7,492.5 | 4,136.5 | 1.81× faster |
| Array method: copy | 3 elements | 163.4 | 90.2 | 1.81× faster |
| bitwise and | 1,024 elements | 464.8 | 255.9 | 1.82× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 400.0 | 220.0 | 1.82× faster |
| sinh | 3 elements | 260.0 | 143.0 | 1.82× faster |
| Array method: prod | 1,024 elements | 1,687.5 | 928.0 | 1.82× faster |
| frombuffer.writable | 1,024 elements | 166.5 | 91.5 | 1.82× faster |
| Output reuse: rint | 8 × 3, float64 | 255.0 | 140.0 | 1.82× faster |
| Output reuse: cos | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| bitwise or | 1,024 elements | 469.6 | 257.1 | 1.83× faster |
| arcsinh | 3 elements | 274.0 | 150.0 | 1.83× faster |
| subtract | 1,024 elements | 486.5 | 266.3 | 1.83× faster |
| 2D vector component-wise division | pre-existing rows | 256.8 | 140.3 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 330.0 | 180.0 | 1.83× faster |
| Output reuse: greater | 512 × 3, float64 | 780.0 | 425.0 | 1.84× faster |
| arctan | 3 elements | 262.5 | 143.0 | 1.84× faster |
| multiply | 1,024 elements | 489.2 | 265.1 | 1.85× faster |
| Output reuse: sign | 512 × 3, float64 | 1,000.0 | 540.0 | 1.85× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 760.0 | 410.0 | 1.85× faster |
| expm1 | 3 elements | 256.0 | 138.0 | 1.86× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,400.0 | 1.86× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 910.0 | 490.0 | 1.86× faster |
| Output reuse: negative | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: floor | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: equal | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| Output reuse: less | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| Output reuse: less equal | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| integer mod | 3 elements, int64 | 249.7 | 134.4 | 1.86× faster |
| copysign | 1,024 elements | 724.0 | 389.5 | 1.86× faster |
| integer remainder | 3 elements, int64 | 250.3 | 134.2 | 1.87× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,900.0 | 5,300.0 | 1.87× faster |
| fmin.different | 3 elements | 258.0 | 138.0 | 1.87× faster |
| logical xor | 3 elements | 249.9 | 133.3 | 1.87× faster |
| bitwise xor | 3 elements | 250.1 | 133.4 | 1.87× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,500.0 | 5,600.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,600.0 | 1.88× faster |
| Arguments: bincount weights | 8 elements | 375.0 | 200.0 | 1.88× faster |
| integer operator.not equal | 1,024 elements, int64 | 471.4 | 251.4 | 1.88× faster |
| Array method: copy | 1,024 elements | 334.5 | 178.3 | 1.88× faster |
| bitwise and | 3 elements | 249.0 | 132.6 | 1.88× faster |
| rint | 3 elements | 250.0 | 133.0 | 1.88× faster |
| Output reuse: invert | 512 × 3, int64 | 470.0 | 250.0 | 1.88× faster |
| log1p | 3 elements | 259.5 | 138.0 | 1.88× faster |
| Output reuse: not equal | 512 × 3, float64 | 790.0 | 420.0 | 1.88× faster |
| arcsin | 3 elements | 268.5 | 142.5 | 1.88× faster |
| integer operator.less equal | 1,024 elements, int64 | 440.2 | 233.1 | 1.89× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 900.0 | 1.89× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,600.0 | 5,600.0 | 1.89× faster |
| Output reuse: abs | 8 × 3, float64 | 265.0 | 140.0 | 1.89× faster |
| bitwise or | 3 elements | 251.3 | 132.7 | 1.89× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,330.0 | 4,390.0 | 1.90× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,500.0 | 5,000.0 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 590.0 | 310.0 | 1.90× faster |
| integer operator.less | 1,024 elements, int64 | 442.4 | 232.4 | 1.90× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 5,200.0 | 1.90× faster |
| nanmax | 1,024 elements, finite/NaN | 1,753.0 | 920.5 | 1.90× faster |
| integer operator.greater equal | 1,024 elements, int64 | 443.3 | 232.7 | 1.91× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,100.0 | 5,300.0 | 1.91× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,100.0 | 5,300.0 | 1.91× faster |
| logical or | 3 elements | 253.9 | 133.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| full | 1,024 elements | 671.5 | 351.5 | 1.91× faster |
| integer operator.equal | 1,024 elements, int64 | 445.3 | 232.7 | 1.91× faster |
| frombuffer | 3 elements | 167.5 | 87.5 | 1.91× faster |
| frombuffer | 1,024 elements | 167.5 | 87.5 | 1.91× faster |
| integer equal | 3 elements, int64 | 248.8 | 129.9 | 1.92× faster |
| integer less equal | 3 elements, int64 | 249.8 | 130.4 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| integer not equal | 3 elements, int64 | 249.7 | 130.2 | 1.92× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,400.0 | 4,900.0 | 1.92× faster |
| radians | 3 elements | 227.7 | 118.6 | 1.92× faster |
| deg2rad | 3 elements | 227.8 | 118.6 | 1.92× faster |
| exp | 3 elements | 256.5 | 133.5 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,520.0 | 790.0 | 1.92× faster |
| Output reuse: power | 512 × 3, float64 | 10,130.0 | 5,260.0 | 1.93× faster |
| integer less | 3 elements, int64 | 249.9 | 129.7 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,400.0 | 2,800.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,400.0 | 2,800.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,400.0 | 2,800.0 | 1.93× faster |
| Output reuse: positive | 8 × 3, float64 | 270.0 | 140.0 | 1.93× faster |
| Output reuse: logical not | 8 × 3, float64 | 270.0 | 140.0 | 1.93× faster |
| integer greater equal | 3 elements, int64 | 251.5 | 130.4 | 1.93× faster |
| integer operator.greater | 1,024 elements, int64 | 447.7 | 232.0 | 1.93× faster |
| integer greater | 3 elements, int64 | 252.8 | 131.0 | 1.93× faster |
| integer operator.subtract | 1,024 elements, int64 | 483.5 | 250.2 | 1.93× faster |
| divide | 1,024 elements | 488.4 | 252.3 | 1.94× faster |
| log2 | 3 elements | 253.0 | 130.5 | 1.94× faster |
| true divide | 1,024 elements | 487.0 | 251.0 | 1.94× faster |
| Output reuse: sin | 8 × 3, float64 | 330.0 | 170.0 | 1.94× faster |
| isscalar | 3 elements | 436.0 | 224.5 | 1.94× faster |
| Output reuse: arccos | 8 × 3, float64 | 350.0 | 180.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,450.0 | 2,800.0 | 1.95× faster |
| operator.xor | 1,024 elements | 471.4 | 241.8 | 1.95× faster |
| Output reuse: copysign | 512 × 3, float64 | 975.0 | 500.0 | 1.95× faster |
| integer operator.add | 3 elements, int64 | 260.6 | 133.6 | 1.95× faster |
| log10 | 3 elements | 264.5 | 135.5 | 1.95× faster |
| Array method: astype | 3 elements | 202.0 | 103.4 | 1.95× faster |
| less | 3 elements | 254.9 | 130.3 | 1.96× faster |
| divmod | 1,024 elements | 7,911.8 | 4,041.4 | 1.96× faster |
| minimum | 1,024 elements | 486.1 | 248.3 | 1.96× faster |
| greater | 3 elements | 257.2 | 131.3 | 1.96× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,550.0 | 1,300.0 | 1.96× faster |
| less equal | 3 elements | 257.7 | 131.3 | 1.96× faster |
| Array method: flatten | 1,024 elements | 354.7 | 180.4 | 1.97× faster |
| not equal | 3 elements | 256.5 | 130.4 | 1.97× faster |
| maximum | 1,024 elements | 485.2 | 246.3 | 1.97× faster |
| right shift | 1,024 elements | 517.8 | 262.8 | 1.97× faster |
| rad2deg | 3 elements | 227.3 | 115.2 | 1.97× faster |
| equal | 3 elements | 256.7 | 130.1 | 1.97× faster |
| degrees | 3 elements | 227.2 | 115.0 | 1.98× faster |
| nanmin | 1,024 elements, finite/NaN | 1,824.0 | 923.0 | 1.98× faster |
| square | 1,024 elements | 442.5 | 223.5 | 1.98× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 482.8 | 243.5 | 1.98× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 479.0 | 241.5 | 1.98× faster |
| logical and | 1,024 elements | 1,003.9 | 505.7 | 1.99× faster |
| arctan2 | 3 elements | 269.7 | 135.6 | 1.99× faster |
| integer multiply | 1,024 elements, int64 | 766.4 | 384.7 | 1.99× faster |
| greater equal | 3 elements | 260.4 | 130.6 | 1.99× faster |
| log | 3 elements | 255.5 | 128.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 999.9 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,150.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 4,200.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 450.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 200.0 | 2.00× faster |
| in-place power | 3 elements | 300.0 | 150.0 | 2.00× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 820.0 | 410.0 | 2.00× faster |
| Output reuse: isfinite | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: signbit | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: vecdot | 8 × 3, float64 | 580.0 | 290.0 | 2.00× faster |
| Output reuse: invert | 8 × 3, int64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: fmax | 512 × 3, float64 | 820.0 | 410.0 | 2.00× faster |
| bincount | 3 elements | 262.5 | 130.5 | 2.01× faster |
| integer operator.subtract | 3 elements, int64 | 258.4 | 128.3 | 2.01× faster |
| operator.divmod | 3 elements | 571.6 | 283.1 | 2.02× faster |
| rint | 1,024 elements | 437.5 | 216.5 | 2.02× faster |
| round.decimals | 3 elements | 1,441.5 | 713.0 | 2.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 4,100.0 | 2.02× faster |
| around.decimals | 3 elements | 1,444.5 | 713.5 | 2.02× faster |
| integer operator.multiply | 3 elements, int64 | 261.0 | 128.9 | 2.02× faster |
| Output reuse: fmin | 512 × 3, float64 | 810.0 | 400.0 | 2.02× faster |
| isscalar | 1,024 elements | 432.0 | 213.0 | 2.03× faster |
| isfinite | 1,024 elements | 413.0 | 203.5 | 2.03× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,700.1 | 3,300.0 | 2.03× faster |
| Array protocol: pickle | 3 int64 elements | 3,090.7 | 1,518.3 | 2.04× faster |
| Output reuse: power | 8 × 3, float64 | 550.0 | 270.0 | 2.04× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,000.0 | 490.0 | 2.04× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 840.0 | 410.0 | 2.05× faster |
| operator.floordiv | 3 elements | 260.6 | 127.1 | 2.05× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,860.0 | 905.0 | 2.06× faster |
| operator.left shift | 3 elements | 258.4 | 125.5 | 2.06× faster |
| logical and | 3 elements | 253.3 | 122.9 | 2.06× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,550.0 | 5,600.0 | 2.06× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,495.0 | 2,660.0 | 2.07× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,200.0 | 3,000.0 | 2.07× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,145.0 | 3,940.0 | 2.07× faster |
| Output reuse: fabs | 8 × 3, float64 | 290.0 | 140.0 | 2.07× faster |
| signbit | 1,024 elements | 405.5 | 195.5 | 2.07× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| Output reuse: isnan | 8 × 3, float64 | 270.0 | 130.0 | 2.08× faster |
| Output reuse: isinf | 8 × 3, float64 | 270.0 | 130.0 | 2.08× faster |
| integer operator.multiply | 1,024 elements, int64 | 774.3 | 372.6 | 2.08× faster |
| left shift | 1,024 elements | 506.0 | 243.4 | 2.08× faster |
| shape | 1,024 elements | 164.5 | 79.0 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,100.0 | 2.09× faster |
| Arguments: astype dtype | 8 × 3, float64 | 230.0 | 110.0 | 2.09× faster |
| integer divmod | 3 elements, int64 | 556.9 | 265.9 | 2.09× faster |
| operator.right shift | 3 elements | 259.6 | 123.9 | 2.10× faster |
| linspace: dtype=float64 | 512 samples | 3,270.0 | 1,560.0 | 2.10× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 3,100.0 | 2.10× faster |
| full like | 1,024 elements | 824.0 | 392.5 | 2.10× faster |
| Output reuse: add | 512 × 3, float64 | 630.0 | 300.0 | 2.10× faster |
| Output reuse: subtract | 512 × 3, float64 | 630.0 | 300.0 | 2.10× faster |
| shape | 3 elements | 166.0 | 79.0 | 2.10× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,390.0 | 1,610.0 | 2.11× faster |
| Output reuse: concatenate | 8 × 3, float64 | 580.0 | 275.0 | 2.11× faster |
| operator.right shift | 1,024 elements | 537.6 | 254.3 | 2.11× faster |
| integer operator.power | 3 elements, int64 | 258.5 | 122.2 | 2.12× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,200.0 | 1,040.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,230.0 | 580.0 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 800.0 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 800.0 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 850.0 | 400.0 | 2.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 850.0 | 400.0 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 850.0 | 400.0 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 850.0 | 400.0 | 2.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 850.0 | 400.0 | 2.12× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,775.0 | 6,000.0 | 2.13× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,530.0 | 5,880.0 | 2.13× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,300.0 | 2.13× faster |
| Output reuse: multiply | 512 × 3, float64 | 640.0 | 300.0 | 2.13× faster |
| copy | 1,024 elements | 507.5 | 237.5 | 2.14× faster |
| integer maximum | 3 elements, int64 | 248.7 | 116.1 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 350.0 | 2.14× faster |
| Output reuse: exp | 512 × 3, float64 | 3,240.0 | 1,510.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,400.0 | 3,900.0 | 2.15× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 3,800.0 | 2.16× faster |
| tan | 1,024 elements | 3,703.1 | 1,715.7 | 2.16× faster |
| integer operator.remainder | 3 elements, int64 | 260.3 | 120.4 | 2.16× faster |
| Array method: min | 1,024 elements | 495.0 | 228.8 | 2.16× faster |
| signbit | 3 elements | 264.0 | 122.0 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 650.0 | 300.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 650.0 | 300.0 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 300.0 | 2.17× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 650.0 | 300.0 | 2.17× faster |
| Output reuse: divide | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| hypot | 3 elements | 251.8 | 116.2 | 2.17× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 237.7 | 109.6 | 2.17× faster |
| Array method: max | 1,024 elements | 489.0 | 225.0 | 2.17× faster |
| Arguments: transpose axes | 8 × 3, float64 | 370.0 | 170.0 | 2.18× faster |
| Arguments: transpose axes | 512 × 3, float64 | 370.0 | 170.0 | 2.18× faster |
| ones like | 1,024 elements | 956.0 | 439.0 | 2.18× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,050.0 | 1,400.0 | 2.18× faster |
| exp | 1,024 elements | 2,293.5 | 1,052.5 | 2.18× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,895.0 | 1,325.0 | 2.18× faster |
| integer minimum | 3 elements, int64 | 250.1 | 114.2 | 2.19× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,950.0 | 890.0 | 2.19× faster |
| operator.left shift | 1,024 elements | 513.6 | 234.4 | 2.19× faster |
| copysign | 3 elements | 276.5 | 126.0 | 2.19× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 330.0 | 150.0 | 2.20× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 330.0 | 150.0 | 2.20× faster |
| isinf | 3 elements | 258.5 | 117.5 | 2.20× faster |
| expm1 | 1,024 elements | 3,005.5 | 1,364.5 | 2.20× faster |
| sin | 3 elements | 237.5 | 107.8 | 2.20× faster |
| maximum | 3 elements | 254.1 | 115.3 | 2.20× faster |
| integer positive | 1,024 elements, int64 | 409.1 | 185.6 | 2.20× faster |
| result type | 1,024 elements | 143.5 | 65.0 | 2.21× faster |
| integer absolute | 1,024 elements, int64 | 415.6 | 188.2 | 2.21× faster |
| operator.xor | 3 elements | 260.7 | 118.0 | 2.21× faster |
| squeeze | 1 × 16 × 64 | 241.0 | 109.0 | 2.21× faster |
| integer operator.bitwise and | 3 elements, int64 | 261.6 | 118.2 | 2.21× faster |
| integer abs | 1,024 elements, int64 | 417.3 | 188.4 | 2.21× faster |
| result type | 3 elements | 143.4 | 64.7 | 2.22× faster |
| integer operator.bitwise or | 3 elements, int64 | 262.0 | 118.1 | 2.22× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,440.0 | 2,000.0 | 2.22× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 450.0 | 2.22× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,000.0 | 450.0 | 2.22× faster |
| Output reuse: add | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| Output reuse: subtract | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| Output reuse: multiply | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| minimum | 3 elements | 254.1 | 114.1 | 2.23× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 980.0 | 440.0 | 2.23× faster |
| isnan | 3 elements | 262.0 | 117.5 | 2.23× faster |
| not equal | 1,024 elements | 587.6 | 263.4 | 2.23× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,700.0 | 2.24× faster |
| ceil | 1,024 elements | 406.9 | 181.7 | 2.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,250.0 | 2.24× faster |
| arccos | 3 elements | 236.1 | 105.4 | 2.24× faster |
| where(condition): 1d | 512 elements | 1,165.0 | 520.0 | 2.24× faster |
| isfinite | 3 elements | 260.0 | 116.0 | 2.24× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,010.0 | 450.0 | 2.24× faster |
| floor | 1,024 elements | 408.5 | 181.7 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 899.9 | 400.0 | 2.25× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 800.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| where(condition): 1d | 8 elements | 270.0 | 120.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 450.0 | 200.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 450.0 | 200.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| Arguments: tobytes order | 8 × 3, float64 | 270.0 | 120.0 | 2.25× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,200.0 | 2,310.0 | 2.25× faster |
| bool | scalar 3 | 178.0 | 79.0 | 2.25× faster |
| copy | 3 elements | 329.0 | 146.0 | 2.25× faster |
| Output reuse: cos | 512 × 3, float64 | 4,180.0 | 1,850.0 | 2.26× faster |
| integer negative | 1,024 elements, int64 | 416.4 | 183.9 | 2.26× faster |
| arctan | 1,024 elements | 3,583.5 | 1,579.5 | 2.27× faster |
| integer operator.equal | 3 elements, int64 | 262.3 | 115.6 | 2.27× faster |
| concatenate | 1,024 elements | 846.0 | 372.5 | 2.27× faster |
| integer operator.less equal | 3 elements, int64 | 262.6 | 115.6 | 2.27× faster |
| bitwise invert | 1,024 elements | 414.4 | 182.2 | 2.27× faster |
| concatenate | 3 elements | 418.5 | 184.0 | 2.27× faster |
| where(condition): 2d | 8 × 2 | 455.0 | 200.0 | 2.27× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,450.0 | 2.28× faster |
| bitwise not | 1,024 elements | 414.9 | 182.3 | 2.28× faster |
| cos | 3 elements | 230.8 | 101.4 | 2.28× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 5,400.0 | 2.28× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| Output reuse: fmax | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| Output reuse: fmin | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| invert | 1,024 elements | 417.6 | 182.9 | 2.28× faster |
| integer operator.less | 3 elements, int64 | 264.9 | 115.9 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 700.0 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 700.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 700.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 700.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 700.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,600.0 | 700.0 | 2.29× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 640.0 | 280.0 | 2.29× faster |
| integer operator.greater equal | 3 elements, int64 | 264.3 | 115.6 | 2.29× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,030.0 | 450.0 | 2.29× faster |
| Arguments: interp period | 512 elements | 10,720.0 | 4,680.0 | 2.29× faster |
| integer operator.not equal | 3 elements, int64 | 264.7 | 115.5 | 2.29× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,350.0 | 2.30× faster |
| tan | 3 elements | 237.0 | 103.1 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| bool | scalar 1,024 | 182.0 | 79.0 | 2.30× faster |
| integer negative | 3 elements, int64 | 229.3 | 99.5 | 2.30× faster |
| bitwise invert | 3 elements | 228.7 | 99.2 | 2.31× faster |
| integer positive | 3 elements, int64 | 229.8 | 99.6 | 2.31× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,300.0 | 2.31× faster |
| cos | 1,024 elements | 2,835.3 | 1,228.6 | 2.31× faster |
| positive | 3 elements | 231.5 | 100.2 | 2.31× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 370.0 | 160.0 | 2.31× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,500.0 | 6,700.0 | 2.31× faster |
| integer operator.greater | 3 elements, int64 | 267.3 | 115.4 | 2.32× faster |
| invert | 3 elements | 229.8 | 99.2 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,300.0 | 6,600.0 | 2.32× faster |
| integer absolute | 3 elements, int64 | 232.1 | 99.7 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,900.0 | 6,400.0 | 2.33× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,600.0 | 6,700.0 | 2.33× faster |
| bitwise not | 3 elements | 231.6 | 99.3 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 699.9 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 699.9 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 900.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 300.0 | 2.33× faster |
| integer abs | 3 elements, int64 | 231.0 | 98.9 | 2.34× faster |
| linspace: retstep=True | 512 samples | 3,060.0 | 1,310.0 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 14,950.0 | 6,400.0 | 2.34× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,550.0 | 6,650.0 | 2.34× faster |
| around.decimals | 1,024 elements | 2,084.0 | 891.0 | 2.34× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,500.0 | 2,350.0 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,000.0 | 6,400.0 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,000.0 | 6,400.0 | 2.34× faster |
| Output reuse: remainder | 8 × 3, float64 | 610.0 | 260.0 | 2.35× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 4,900.0 | 2.35× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,100.0 | 4,300.0 | 2.35× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,000.0 | 5,100.0 | 2.35× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,100.0 | 2.36× faster |
| sign | 3 elements | 235.2 | 99.4 | 2.37× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,530.0 | 5,270.0 | 2.38× faster |
| arccos | 1,024 elements | 4,203.6 | 1,766.1 | 2.38× faster |
| count nonzero | 3 elements | 218.0 | 91.5 | 2.38× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,200.0 | 4,700.0 | 2.38× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,900.0 | 4,150.0 | 2.39× faster |
| operator.divmod | 1,024 elements | 1,927.8 | 806.5 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 2,300.0 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 2,300.0 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,500.0 | 2,300.0 | 2.39× faster |
| indices | 32 × 32 | 2,347.5 | 981.5 | 2.39× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,700.0 | 2,800.0 | 2.39× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,350.0 | 1,400.0 | 2.39× faster |
| integer operator.positive | 1,024 elements, int64 | 427.5 | 178.5 | 2.39× faster |
| prod | 1,024 elements | 2,137.5 | 892.5 | 2.39× faster |
| Array method: all | 1,024 elements | 1,131.5 | 472.4 | 2.40× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,300.0 | 4,300.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 750.0 | 2.40× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,650.0 | 1,100.0 | 2.41× faster |
| Output reuse: sum | 512 × 3, float64 | 4,050.0 | 1,680.0 | 2.41× faster |
| less equal | 1,024 elements | 584.6 | 242.2 | 2.41× faster |
| less | 1,024 elements | 585.0 | 242.1 | 2.42× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,600.0 | 4,800.0 | 2.42× faster |
| integer operator.absolute | 1,024 elements, int64 | 433.8 | 179.1 | 2.42× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 4,000.0 | 2.43× faster |
| round.decimals | 1,024 elements | 2,106.0 | 868.0 | 2.43× faster |
| greater equal | 1,024 elements | 588.2 | 242.4 | 2.43× faster |
| integer operator.negative | 1,024 elements, int64 | 430.0 | 177.1 | 2.43× faster |
| equal | 1,024 elements | 586.0 | 241.3 | 2.43× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,400.0 | 2.43× faster |
| Output reuse: left shift | 512 × 3, int64 | 680.0 | 280.0 | 2.43× faster |
| Output reuse: right shift | 512 × 3, int64 | 680.0 | 280.0 | 2.43× faster |
| greater | 1,024 elements | 587.9 | 242.0 | 2.43× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,150.0 | 2.43× faster |
| Output reuse: copysign | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| isclose | 1,024 elements | 10,457.5 | 4,290.0 | 2.44× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,950.0 | 799.9 | 2.44× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,170.0 | 2,530.0 | 2.44× faster |
| linspace: dtype=bool | 512 samples | 3,710.0 | 1,520.0 | 2.44× faster |
| arcsin | 1,024 elements | 4,214.0 | 1,724.5 | 2.44× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 900.0 | 2.44× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 450.0 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,500.0 | 4,700.0 | 2.45× faster |
| Arguments: index range | 512 × 3, float64 | 17,140.0 | 7,000.0 | 2.45× faster |
| power | 1,024 elements | 6,836.3 | 2,786.6 | 2.45× faster |
| unravel index | 3 elements | 500.5 | 204.0 | 2.45× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| pow | 1,024 elements | 6,829.3 | 2,781.4 | 2.46× faster |
| arange | 1,024 elements | 448.5 | 182.4 | 2.46× faster |
| reshape | 1,024 elements | 447.0 | 181.5 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,100.0 | 4,500.0 | 2.47× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 570.0 | 230.0 | 2.48× faster |
| integer divmod | 1,024 elements, int64 | 1,908.9 | 770.2 | 2.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,700.0 | 2,700.0 | 2.48× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 670.0 | 270.0 | 2.48× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 670.0 | 270.0 | 2.48× faster |
| sqrt | 3 elements | 224.0 | 90.1 | 2.49× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,020.0 | 410.0 | 2.49× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,290.0 | 920.0 | 2.49× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 999.9 | 400.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 500.0 | 200.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| in-place power | 1,024 elements | 750.0 | 300.0 | 2.50× faster |
| in-place bitwise xor | 3 elements | 500.0 | 200.0 | 2.50× faster |
| remainder | 1,024 elements | 7,492.5 | 2,995.7 | 2.50× faster |
| mod | 1,024 elements | 7,487.3 | 2,981.0 | 2.51× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 680.0 | 270.0 | 2.52× faster |
| integer operator.invert | 1,024 elements, int64 | 431.1 | 171.1 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,100.0 | 4,400.0 | 2.52× faster |
| power | 3 elements | 269.1 | 106.6 | 2.52× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,550.0 | 1,010.0 | 2.52× faster |
| pow | 3 elements | 269.1 | 106.5 | 2.53× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 750.0 | 2.53× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,900.0 | 750.0 | 2.53× faster |
| where | 1,024 elements | 1,100.1 | 433.9 | 2.54× faster |
| normalize | 1,024 elements | 1,872.8 | 738.2 | 2.54× faster |
| absolute | 3 elements | 238.3 | 93.9 | 2.54× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,400.0 | 3,700.0 | 2.54× faster |
| column stack | 1,024 elements | 2,241.5 | 881.5 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 3D vector absolute value | pre-existing rows | 238.4 | 93.6 | 2.55× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 899.9 | 2.56× faster |
| atleast 1d | 3 elements | 228.0 | 89.0 | 2.56× faster |
| Output reuse: maximum | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 3,550.0 | 2.56× faster |
| take | 1,024 elements | 2,446.0 | 954.0 | 2.56× faster |
| abs | 3 elements | 239.0 | 92.8 | 2.58× faster |
| atleast 1d | 1,024 elements | 228.0 | 88.5 | 2.58× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,450.0 | 2,500.0 | 2.58× faster |
| linspace: dtype=int64 | 512 samples | 4,025.0 | 1,560.0 | 2.58× faster |
| negative | 3 elements | 234.5 | 90.6 | 2.59× faster |
| integer operator.negative | 3 elements, int64 | 241.0 | 93.1 | 2.59× faster |
| transpose | 16 × 64 | 278.5 | 107.5 | 2.59× faster |
| add | 3 elements | 249.7 | 96.3 | 2.59× faster |
| Output reuse: sin | 512 × 3, float64 | 4,540.0 | 1,750.0 | 2.59× faster |
| integer power | 1,024 elements, int64 | 1,290.2 | 497.3 | 2.59× faster |
| 2D vector absolute value | pre-existing rows | 237.7 | 91.6 | 2.59× faster |
| reshape | 3 elements | 447.0 | 172.0 | 2.60× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 296.5 | 114.0 | 2.60× faster |
| integer true divide | 1,024 elements, int64 | 1,675.1 | 641.9 | 2.61× faster |
| integer divide | 1,024 elements, int64 | 1,682.0 | 641.7 | 2.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,200.0 | 2.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,200.0 | 2.62× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,050.0 | 400.0 | 2.62× faster |
| transpose | 1 × 3 | 284.0 | 108.0 | 2.63× faster |
| integer pow | 1,024 elements, int64 | 1,298.7 | 492.6 | 2.64× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,250.0 | 2.64× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,250.0 | 2.64× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,400.0 | 2.64× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,400.0 | 2.64× faster |
| integer operator.positive | 3 elements, int64 | 241.9 | 91.5 | 2.64× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,350.0 | 2,400.0 | 2.65× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,350.0 | 2,400.0 | 2.65× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,350.0 | 2,400.0 | 2.65× faster |
| sign | 1,024 elements | 946.1 | 357.5 | 2.65× faster |
| intp | scalar 3 | 198.5 | 75.0 | 2.65× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,250.0 | 4,250.0 | 2.65× faster |
| integer operator.invert | 3 elements, int64 | 243.0 | 91.8 | 2.65× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 5,550.0 | 2.65× faster |
| Arguments: reshape copy | 512 × 3, float64 | 980.0 | 370.0 | 2.65× faster |
| 3D vector unary plus | pre-existing rows | 242.2 | 91.4 | 2.65× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,250.0 | 1,225.0 | 2.65× faster |
| ceil | 3 elements | 232.6 | 87.6 | 2.66× faster |
| Arguments: tobytes order | 512 × 3, float64 | 985.0 | 370.0 | 2.66× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 799.9 | 300.0 | 2.67× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 799.9 | 300.0 | 2.67× faster |
| variable-count repeat | 8 elements, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| variable-count repeat | 8 elements, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| Output reuse: minimum | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 560.0 | 210.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 299.9 | 2.67× faster |
| intp | scalar 1,024 | 199.0 | 74.5 | 2.67× faster |
| integer floor divide | 1,024 elements, int64 | 1,403.8 | 524.4 | 2.68× faster |
| floor | 3 elements | 234.1 | 87.3 | 2.68× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,160.0 | 2,670.0 | 2.68× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,900.0 | 2,200.0 | 2.68× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,900.0 | 2,200.0 | 2.68× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,900.0 | 2,200.0 | 2.68× faster |
| 2D vector unary plus | pre-existing rows | 245.6 | 91.5 | 2.68× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,150.0 | 800.0 | 2.69× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,050.0 | 5,600.0 | 2.69× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,300.0 | 2.69× faster |
| Array method: max | 3 elements | 371.5 | 137.8 | 2.70× faster |
| logical not | 3 elements | 233.6 | 86.6 | 2.70× faster |
| integer mod | 1,024 elements, int64 | 1,389.1 | 514.6 | 2.70× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| nonzero | 3 elements | 394.5 | 146.0 | 2.70× faster |
| subtract | 3 elements | 248.9 | 92.1 | 2.70× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,950.0 | 2,200.0 | 2.70× faster |
| integer operator.power | 1,024 elements, int64 | 1,303.6 | 481.3 | 2.71× faster |
| integer operator.absolute | 3 elements, int64 | 244.0 | 90.0 | 2.71× faster |
| operator.floordiv | 1,024 elements | 1,416.7 | 522.4 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| multiply | 3 elements | 250.1 | 92.0 | 2.72× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,800.0 | 2,500.0 | 2.72× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,800.0 | 2,500.0 | 2.72× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,200.0 | 2.73× faster |
| Array method: min | 3 elements | 376.0 | 137.8 | 2.73× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,150.0 | 2,250.0 | 2.73× faster |
| Output reuse: greater | 8 × 3, float64 | 410.0 | 150.0 | 2.73× faster |
| Output reuse: greater equal | 8 × 3, float64 | 410.0 | 150.0 | 2.73× faster |
| integer remainder | 1,024 elements, int64 | 1,390.0 | 507.7 | 2.74× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 4,050.0 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,650.0 | 5,700.0 | 2.75× faster |
| frombuffer.offset | 1,024 elements | 335.0 | 122.0 | 2.75× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 800.0 | 2.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 550.0 | 200.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 800.0 | 2.75× faster |
| in-place bitwise or | 3 elements | 550.0 | 200.0 | 2.75× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 440.0 | 160.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,700.0 | 5,700.0 | 2.75× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 3,300.0 | 2.76× faster |
| int64 | scalar 3 | 207.0 | 75.0 | 2.76× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,700.0 | 2.76× faster |
| arange | 3 elements | 261.5 | 94.4 | 2.77× faster |
| sum method: out | 8 × 4 × 3, float64 | 970.0 | 350.0 | 2.77× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,100.0 | 2,200.0 | 2.77× faster |
| int64 | scalar 1,024 | 208.0 | 75.0 | 2.77× faster |
| allclose | 1,024 elements | 11,650.5 | 4,199.5 | 2.77× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 2,450.0 | 2.78× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| Array method: prod | 3 elements | 447.5 | 161.0 | 2.78× faster |
| diagonal | 1 × 3 | 481.0 | 172.5 | 2.79× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,350.0 | 4,070.0 | 2.79× faster |
| frombuffer.offset | 3 elements | 337.5 | 121.0 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,900.0 | 5,700.0 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,900.0 | 5,700.0 | 2.79× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,698.3 | 608.6 | 2.79× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,404.2 | 502.6 | 2.79× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,150.0 | 2,200.0 | 2.80× faster |
| sinh | 1,024 elements | 5,100.0 | 1,824.0 | 2.80× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,600.0 | 2,000.0 | 2.80× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,250.0 | 2.80× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 250.0 | 2.80× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,100.0 | 3,250.0 | 2.80× faster |
| Output reuse: equal | 8 × 3, float64 | 420.0 | 150.0 | 2.80× faster |
| Output reuse: not equal | 8 × 3, float64 | 420.0 | 150.0 | 2.80× faster |
| linspace: endpoint=False | 512 samples | 2,820.0 | 1,005.0 | 2.81× faster |
| 2D vector addition | indexed row, tuple as right operand | 508.2 | 181.0 | 2.81× faster |
| Output reuse: var | 512 × 3, float64 | 13,040.0 | 4,640.0 | 2.81× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 930.0 | 330.0 | 2.82× faster |
| divmod | 3 elements | 563.3 | 199.7 | 2.82× faster |
| Array method: sum | 1,024 elements | 579.3 | 205.3 | 2.82× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 506.1 | 179.3 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 507.0 | 179.5 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,400.0 | 5,450.0 | 2.83× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,080.0 | 1,090.0 | 2.83× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,750.0 | 3,800.0 | 2.83× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,300.0 | 5,400.0 | 2.83× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,800.0 | 2,400.0 | 2.83× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 850.0 | 300.0 | 2.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 850.0 | 300.0 | 2.83× faster |
| where(condition): 2d | 512 × 2 | 4,250.0 | 1,500.0 | 2.83× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 850.0 | 300.0 | 2.83× faster |
| Output reuse: round | 512 × 3, float64 | 850.0 | 300.0 | 2.83× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,560.0 | 550.0 | 2.84× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,800.0 | 3,100.0 | 2.84× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 5,000.0 | 2.84× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 740.0 | 260.0 | 2.85× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,950.0 | 4,900.0 | 2.85× faster |
| array equiv | 3 elements | 1,052.5 | 369.5 | 2.85× faster |
| empty like | 1,024 elements | 329.0 | 115.5 | 2.85× faster |
| diagonal | 32 × 32 | 491.5 | 172.5 | 2.85× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,400.0 | 5,400.0 | 2.85× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,750.0 | 2.85× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 999.9 | 350.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,000.0 | 350.0 | 2.86× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,380.0 | 830.0 | 2.87× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 502.4 | 175.1 | 2.87× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,450.0 | 1,200.0 | 2.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 800.0 | 2.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 799.9 | 2.88× faster |
| unravel index | 1,024 elements | 1,974.5 | 685.5 | 2.88× faster |
| fliplr | 3 elements | 262.5 | 91.0 | 2.88× faster |
| matmul | 1,024 elements | 901.1 | 312.1 | 2.89× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| log2 | 1,024 elements | 3,116.0 | 1,076.5 | 2.89× faster |
| atleast 2d | 1,024 elements | 401.0 | 138.5 | 2.90× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,490.0 | 1,550.0 | 2.90× faster |
| Output reuse: log | 512 × 3, float64 | 4,520.0 | 1,560.0 | 2.90× faster |
| log | 1,024 elements | 3,121.0 | 1,075.0 | 2.90× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,400.0 | 5,300.0 | 2.91× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 507.4 | 173.9 | 2.92× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 529.3 | 181.4 | 2.92× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,550.0 | 1,900.0 | 2.92× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| Output reuse: less | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| Output reuse: less equal | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| linalg.norm | 1,024 elements | 1,197.9 | 408.8 | 2.93× faster |
| outer | 1,024 elements | 7,231.0 | 2,466.0 | 2.93× faster |
| 3D vector addition | indexed row, tuple as right operand | 533.2 | 181.8 | 2.93× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 531.9 | 181.3 | 2.93× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 1,700.0 | 2.94× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,060.0 | 2,400.0 | 2.94× faster |
| Arguments: var correction | 512 × 3, float64 | 13,220.0 | 4,490.0 | 2.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,650.0 | 900.0 | 2.94× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,502.5 | 3,904.0 | 2.95× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,280.0 | 4,505.0 | 2.95× faster |
| diag | 32 elements | 957.0 | 324.5 | 2.95× faster |
| 2D vector addition | indexed row, tuple as left operand | 511.1 | 173.1 | 2.95× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,500.0 | 2,200.0 | 2.95× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,215.0 | 4,470.0 | 2.96× faster |
| 3D vector negation | pre-existing rows | 248.1 | 83.8 | 2.96× faster |
| log1p | 1,024 elements | 4,853.5 | 1,637.0 | 2.96× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 499.1 | 168.3 | 2.97× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,000.0 | 2.97× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,050.0 | 1,700.0 | 2.97× faster |
| Arguments: index range | 8 × 3, float64 | 1,250.0 | 420.0 | 2.98× faster |
| squeeze | 1 × 3 | 250.0 | 84.0 | 2.98× faster |
| Output reuse: logical not | 512 × 3, float64 | 835.0 | 280.0 | 2.98× faster |
| fliplr | 1,024 elements | 271.5 | 91.0 | 2.98× faster |
| atleast 2d | 3 elements | 404.5 | 135.5 | 2.99× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 506.9 | 169.6 | 2.99× faster |
| clip | 1,024 elements | 1,911.8 | 639.1 | 2.99× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 899.9 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 899.9 | 300.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 500.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 500.0 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 100.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 100.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 100.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 100.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,600.1 | 2,200.0 | 3.00× faster |
| 2D vector negation | pre-existing rows | 249.8 | 83.1 | 3.01× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,060.0 | 1,350.0 | 3.01× faster |
| Array method: astype | 1,024 elements | 626.7 | 208.3 | 3.01× faster |
| 3D vector addition | indexed row, tuple as left operand | 527.0 | 174.9 | 3.01× faster |
| logical or | 1,024 elements | 997.8 | 331.1 | 3.01× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,015.0 | 1,330.0 | 3.02× faster |
| integer divide | 3 elements, int64 | 522.6 | 173.0 | 3.02× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 535.6 | 177.3 | 3.02× faster |
| integer true divide | 3 elements, int64 | 523.8 | 173.3 | 3.02× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 519.0 | 171.7 | 3.02× faster |
| arctan2 | 1,024 elements | 8,656.9 | 2,860.3 | 3.03× faster |
| Output reuse: std | 512 × 3, float64 | 13,605.0 | 4,480.0 | 3.04× faster |
| array equal | 3 elements | 901.0 | 296.5 | 3.04× faster |
| 3D vector addition | pre-existing rows | 262.6 | 86.4 | 3.04× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,050.0 | 1,000.0 | 3.05× faster |
| squared distance | 1,024 elements | 1,338.1 | 438.5 | 3.05× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,275.0 | 745.0 | 3.05× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,230.0 | 730.0 | 3.05× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 535.1 | 175.0 | 3.06× faster |
| Arguments: reshape copy | 8 × 3, float64 | 705.0 | 230.0 | 3.07× faster |
| Output reuse: hypot | 8 × 3, float64 | 460.0 | 150.0 | 3.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,150.0 | 700.0 | 3.07× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,600.0 | 4,100.0 | 3.07× faster |
| Output reuse: clip | 8 × 3, float64 | 1,260.0 | 410.0 | 3.07× faster |
| Output reuse: positive | 512 × 3, float64 | 800.0 | 260.0 | 3.08× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 417.6 | 135.7 | 3.08× faster |
| Array method: any | 3 elements | 727.0 | 236.0 | 3.08× faster |
| 2D vector addition | pre-existing rows | 261.9 | 85.0 | 3.08× faster |
| 2D vector subtraction | existing row, tuple as right operand | 417.8 | 135.2 | 3.09× faster |
| array equiv | 1,024 elements | 1,466.5 | 474.0 | 3.09× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,700.0 | 4,100.0 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,325.0 | 750.0 | 3.10× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,900.0 | 1,900.0 | 3.11× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,900.0 | 1,900.0 | 3.11× faster |
| random.rand | 1,024 elements | 3,784.0 | 1,217.5 | 3.11× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| logical xor | 1,024 elements | 910.4 | 292.5 | 3.11× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 532.2 | 170.7 | 3.12× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,300.0 | 4,250.0 | 3.13× faster |
| 3D vector subtraction | pre-existing rows | 259.9 | 83.0 | 3.13× faster |
| 2D vector addition | existing row, tuple as right operand | 424.3 | 135.5 | 3.13× faster |
| Output reuse: right shift | 8 × 3, int64 | 455.0 | 145.0 | 3.14× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,230.0 | 710.0 | 3.14× faster |
| eye | 32 × 32 | 999.0 | 318.0 | 3.14× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,200.0 | 4,200.0 | 3.14× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,825.0 | 580.0 | 3.15× faster |
| Arguments: take clip | 8 × 3, float64 | 710.0 | 225.0 | 3.16× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,680.0 | 1,480.0 | 3.16× faster |
| variable-count repeat | 8 elements, int64, reversed | 950.0 | 300.0 | 3.17× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,200.0 | 3.17× faster |
| flip | 3 elements | 358.0 | 113.0 | 3.17× faster |
| vstack | 1,024 elements | 1,929.5 | 609.0 | 3.17× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,840.0 | 580.0 | 3.17× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,525.0 | 480.0 | 3.18× faster |
| 2D vector subtraction | existing row, tuple as left operand | 413.7 | 130.2 | 3.18× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 415.3 | 130.7 | 3.18× faster |
| sort | 3 elements, non-monotonic | 601.0 | 189.0 | 3.18× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,770.0 | 4,330.0 | 3.18× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,560.0 | 490.0 | 3.18× faster |
| diag | 3 elements | 741.0 | 232.5 | 3.19× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,775.0 | 4,320.0 | 3.19× faster |
| array equal | 1,024 elements | 1,299.0 | 406.5 | 3.20× faster |
| 2D vector subtraction | pre-existing rows | 260.5 | 81.5 | 3.20× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 750.0 | 3.20× faster |
| Arguments: std correction | 512 × 3, float64 | 13,835.0 | 4,320.0 | 3.20× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,090.0 | 340.0 | 3.21× faster |
| random.rand | 3 elements | 396.0 | 123.5 | 3.21× faster |
| 3D vector component-wise multiplication | pre-existing rows | 262.9 | 81.9 | 3.21× faster |
| Arguments: fromiter count | 512 Python integers | 7,030.0 | 2,190.0 | 3.21× faster |
| 3D vector subtraction | existing row, tuple as right operand | 440.5 | 137.2 | 3.21× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 450.0 | 140.0 | 3.21× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 450.0 | 140.0 | 3.21× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 450.0 | 140.0 | 3.21× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 443.5 | 137.6 | 3.22× faster |
| determinant | 32 × 32 | 6,312.9 | 1,958.6 | 3.22× faster |
| 2D vector addition | existing row, tuple as left operand | 418.4 | 129.1 | 3.24× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,300.0 | 400.0 | 3.25× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,600.0 | 800.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 650.0 | 200.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 650.0 | 200.0 | 3.25× faster |
| 2D vector component-wise multiplication | pre-existing rows | 261.8 | 80.5 | 3.25× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,425.0 | 1,360.0 | 3.25× faster |
| column stack | 3 elements | 1,276.5 | 392.0 | 3.26× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,345.0 | 720.0 | 3.26× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 950.0 | 3.26× faster |
| 3D vector addition | existing row, tuple as right operand | 448.1 | 137.2 | 3.27× faster |
| flip | 1,024 elements | 368.0 | 112.5 | 3.27× faster |
| matmul | 3 elements | 470.1 | 143.5 | 3.28× faster |
| trace | 32 × 32 | 710.0 | 216.5 | 3.28× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 700.0 | 3.29× faster |
| Arguments: index tuple | 512 × 3, float64 | 920.0 | 280.0 | 3.29× faster |
| Output reuse: left shift | 8 × 3, int64 | 460.0 | 140.0 | 3.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,600.0 | 1,700.0 | 3.29× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,000.0 | 3.30× faster |
| Arguments: searchsorted right | 8 elements | 660.0 | 200.0 | 3.30× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 413.1 | 125.1 | 3.30× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,200.0 | 6,100.0 | 3.31× faster |
| inner | 1,024 elements | 938.0 | 283.0 | 3.31× faster |
| operator.matmul | 1,024 elements | 932.0 | 280.5 | 3.32× faster |
| fromiter | 1,024 elements | 13,602.5 | 4,092.0 | 3.32× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 417.5 | 125.4 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 150.0 | 3.33× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,070.0 | 2,120.0 | 3.33× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 444.0 | 132.9 | 3.34× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,850.0 | 850.0 | 3.35× faster |
| cumprod | 1,024 elements | 4,251.0 | 1,267.1 | 3.35× faster |
| Arguments: index tuple | 8 × 3, float64 | 940.0 | 280.0 | 3.36× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,100.0 | 3,900.0 | 3.36× faster |
| 3D vector subtraction | existing row, tuple as left operand | 447.2 | 133.1 | 3.36× faster |
| Arguments: take wrap | 8 × 3, float64 | 740.0 | 220.0 | 3.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 950.0 | 3.37× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,800.0 | 3,800.0 | 3.37× faster |
| linalg.det | 32 × 32 | 6,581.9 | 1,952.9 | 3.37× faster |
| random.uniform | 1,024 elements | 4,559.5 | 1,352.5 | 3.37× faster |
| vstack | 3 elements | 1,375.0 | 407.5 | 3.37× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,350.0 | 400.0 | 3.38× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 799.9 | 3.38× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,690.0 | 500.0 | 3.38× faster |
| count nonzero | 1,024 elements | 578.5 | 171.0 | 3.38× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,235.0 | 365.0 | 3.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 650.0 | 3.38× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 5,900.0 | 3.39× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,900.0 | 3,800.0 | 3.39× faster |
| repeat | 1,024 elements | 1,741.5 | 513.0 | 3.39× faster |
| dot | 1,024 elements | 815.6 | 239.9 | 3.40× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 850.0 | 250.0 | 3.40× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 1,000.0 | 3.40× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| Arguments: unique equal nan | 512 elements | 7,720.0 | 2,270.0 | 3.40× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,100.0 | 3,850.0 | 3.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| Output reuse: mean | 512 × 3, float64 | 5,230.0 | 1,530.0 | 3.42× faster |
| positive | 1,024 elements | 635.5 | 185.8 | 3.42× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,000.0 | 3,800.0 | 3.42× faster |
| 3D vector addition | existing row, tuple as left operand | 449.7 | 131.0 | 3.43× faster |
| eye | 2 × 2 | 741.5 | 216.0 | 3.43× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 437.5 | 127.4 | 3.43× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,890.0 | 550.0 | 3.44× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 899.9 | 3.44× faster |
| diff | 3 elements | 1,285.0 | 371.5 | 3.46× faster |
| Output reuse: argmin | 8 × 3, float64 | 640.0 | 185.0 | 3.46× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,850.0 | 1,400.0 | 3.46× faster |
| meshgrid | two 32-element vectors | 6,931.5 | 1,997.5 | 3.47× faster |
| vecdot | 3 elements | 437.5 | 126.0 | 3.47× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,200.0 | 3,800.0 | 3.47× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 444.3 | 127.1 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,600.0 | 1,600.0 | 3.50× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise and | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place left shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place right shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,225.0 | 1,205.0 | 3.51× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,500.0 | 3,850.0 | 3.51× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,350.0 | 3,800.0 | 3.51× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,725.0 | 490.0 | 3.52× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,400.0 | 3,800.0 | 3.53× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 2,600.0 | 3.54× faster |
| sin | 1,024 elements | 4,111.7 | 1,161.7 | 3.54× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,280.0 | 360.0 | 3.56× faster |
| Arguments: astype dtype | 512 × 3, float64 | 890.0 | 250.0 | 3.56× faster |
| Output reuse: prod | 512 × 3, float64 | 3,860.0 | 1,080.0 | 3.57× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,550.0 | 2,950.0 | 3.58× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,300.0 | 2,600.0 | 3.58× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,600.0 | 3,800.0 | 3.58× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,010.0 | 1,120.0 | 3.58× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,740.0 | 485.0 | 3.59× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,650.0 | 3,800.0 | 3.59× faster |
| stack | 1,024 elements | 1,869.5 | 520.2 | 3.59× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,300.0 | 3,700.0 | 3.59× faster |
| trace | 1 × 3 | 701.5 | 195.0 | 3.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,000.0 | 3.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,000.0 | 3.60× faster |
| diff | 1,024 elements | 1,555.5 | 432.0 | 3.60× faster |
| isneginf | 1,024 elements | 1,256.0 | 348.0 | 3.61× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,450.0 | 400.0 | 3.62× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,310.0 | 360.0 | 3.64× faster |
| all | 1,024 elements | 1,559.7 | 428.6 | 3.64× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 258.5 | 71.0 | 3.64× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 435.5 | 119.5 | 3.64× faster |
| cross | 1,024 × 3 | 16,268.0 | 4,455.4 | 3.65× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 600.0 | 3.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 600.0 | 3.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 600.0 | 3.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 600.0 | 3.67× faster |
| take | 3 elements | 621.0 | 169.0 | 3.67× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,815.0 | 2,670.0 | 3.68× faster |
| distance | 1,024 elements | 1,761.1 | 478.6 | 3.68× faster |
| squared length | 1,024 elements | 847.2 | 230.2 | 3.68× faster |
| arcsinh | 1,024 elements | 6,714.0 | 1,822.5 | 3.68× faster |
| Array protocol: iter | 1,024 int64 elements | 19,295.0 | 5,233.9 | 3.69× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 590.0 | 160.0 | 3.69× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,692.0 | 5,305.8 | 3.71× faster |
| Output reuse: argmax | 8 × 3, float64 | 670.0 | 180.0 | 3.72× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 2,600.0 | 3.73× faster |
| integer operator.matmul | 3 elements, int64 | 461.9 | 123.8 | 3.73× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,650.0 | 2,850.0 | 3.74× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 750.0 | 200.0 | 3.75× faster |
| in-place bitwise xor | 1,024 elements | 750.0 | 200.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 399.9 | 3.75× faster |
| ravel multi index | 3 elements | 642.5 | 171.0 | 3.76× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,500.0 | 930.0 | 3.76× faster |
| Array protocol: iter | 3 int64 elements | 390.0 | 103.6 | 3.76× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,130.0 | 300.0 | 3.77× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,365.8 | 362.4 | 3.77× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 1,300.0 | 3.77× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 900.0 | 3.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 900.0 | 3.78× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,850.0 | 2,600.0 | 3.79× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,570.0 | 1,470.0 | 3.79× faster |
| integer operator.true divide | 3 elements, int64 | 536.0 | 141.2 | 3.80× faster |
| rollaxis | 1 × 3 | 515.5 | 135.5 | 3.80× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 820.0 | 215.0 | 3.81× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,890.0 | 495.0 | 3.82× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,700.0 | 1,230.0 | 3.82× faster |
| Arguments: take clip | 512 × 3, float64 | 3,710.0 | 970.0 | 3.82× faster |
| rollaxis | 16 × 64 | 518.5 | 135.5 | 3.83× faster |
| flatnonzero | 3 elements | 771.5 | 201.5 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,465.0 | 1,680.0 | 3.85× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,310.0 | 340.0 | 3.85× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,700.0 | 699.9 | 3.86× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,125.0 | 290.0 | 3.88× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 850.0 | 3.88× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 900.0 | 3.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 900.0 | 3.89× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 760.0 | 195.0 | 3.90× faster |
| Arguments: full like shape | 8 × 3, float64 | 820.0 | 210.0 | 3.90× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 1,100.0 | 3.91× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 860.0 | 220.0 | 3.91× faster |
| Array protocol: repr | 1,024 int64 elements | 15,639.0 | 4,000.2 | 3.91× faster |
| Output reuse: stack | 8 × 3, float64 | 1,610.0 | 410.0 | 3.93× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,150.0 | 800.0 | 3.94× faster |
| argmax | 1,024 elements | 1,198.0 | 304.0 | 3.94× faster |
| identity | 32 × 32 | 1,353.5 | 343.0 | 3.95× faster |
| Arguments: ones like shape | 8 × 3, float64 | 830.0 | 210.0 | 3.95× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,660.0 | 420.0 | 3.95× faster |
| sin out | 512 elements | 2,730.0 | 690.0 | 3.96× faster |
| moveaxis | 1 × 3 | 1,678.0 | 421.0 | 3.99× faster |
| searchsorted | 3 elements | 590.5 | 148.0 | 3.99× faster |
| full like | 3 elements | 621.0 | 155.5 | 3.99× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 350.0 | 4.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 550.0 | 4.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 900.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 200.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 200.0 | 4.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 450.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 800.0 | 200.0 | 4.00× faster |
| unique: return index | 512 elements | 13,120.0 | 3,270.0 | 4.01× faster |
| around | 1,024 elements | 846.5 | 210.5 | 4.02× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 885.0 | 220.0 | 4.02× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,405.0 | 1,340.0 | 4.03× faster |
| moveaxis | 16 × 64 | 1,707.5 | 422.5 | 4.04× faster |
| broadcast arrays | 3 elements | 850.0 | 210.0 | 4.05× faster |
| broadcast arrays | 1,024 elements | 850.5 | 210.0 | 4.05× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,585.0 | 390.0 | 4.06× faster |
| degrees | 1,024 elements | 1,197.9 | 293.5 | 4.08× faster |
| interp.unordered | 3 elements | 641.0 | 157.0 | 4.08× faster |
| where | 3 elements | 491.1 | 120.2 | 4.09× faster |
| rad2deg | 1,024 elements | 1,204.9 | 293.7 | 4.10× faster |
| ix  | 1,024 elements | 1,483.6 | 361.6 | 4.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 900.0 | 4.11× faster |
| broadcast shapes | 1,024 elements | 798.5 | 194.0 | 4.12× faster |
| broadcast shapes | 3 elements | 799.0 | 194.0 | 4.12× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,520.0 | 1,340.0 | 4.12× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,650.0 | 400.0 | 4.12× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,650.0 | 400.0 | 4.12× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 750.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 600.0 | 4.17× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,130.0 | 270.0 | 4.19× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,750.0 | 650.0 | 4.23× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.0 | 500.0 | 4.24× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,550.0 | 600.0 | 4.25× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,550.0 | 600.0 | 4.25× faster |
| hypot | 1,024 elements | 3,033.8 | 713.2 | 4.25× faster |
| cumsum | 1,024 elements | 4,276.5 | 1,004.0 | 4.26× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,790.0 | 420.0 | 4.26× faster |
| identity | 2 × 2 | 1,036.5 | 243.0 | 4.27× faster |
| vecdot | 1,024 elements | 886.0 | 207.5 | 4.27× faster |
| stack | 3 elements | 1,341.6 | 314.0 | 4.27× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,180.0 | 510.0 | 4.27× faster |
| ix  | 3 elements | 1,485.2 | 347.1 | 4.28× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,700.0 | 3,200.0 | 4.28× faster |
| interp.unordered | 1,024 elements | 45,631.0 | 10,656.0 | 4.28× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,640.0 | 380.0 | 4.32× faster |
| Array method: sum | 3 elements | 374.9 | 86.8 | 4.32× faster |
| full | 3 elements | 494.5 | 114.0 | 4.34× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,650.0 | 380.0 | 4.34× faster |
| Array protocol: contains | 1,024 int64 elements | 1,128.3 | 259.3 | 4.35× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,050.0 | 700.0 | 4.36× faster |
| ptp | 1,024 elements | 1,592.5 | 365.0 | 4.36× faster |
| round | 1,024 elements | 801.1 | 183.6 | 4.36× faster |
| log10 | 1,024 elements | 4,705.5 | 1,076.5 | 4.37× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,750.0 | 400.0 | 4.38× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,830.0 | 1,560.0 | 4.38× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,360.0 | 310.0 | 4.39× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,110.0 | 480.0 | 4.40× faster |
| hstack | 1,024 elements | 1,430.5 | 325.4 | 4.40× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 750.0 | 4.40× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| repeat | 3 elements | 581.0 | 132.0 | 4.40× faster |
| interp | 3 elements | 663.5 | 150.5 | 4.41× faster |
| Output reuse: round | 8 × 3, float64 | 640.0 | 145.0 | 4.41× faster |
| inner | 3 elements | 501.5 | 113.5 | 4.42× faster |
| Array method: mean | 1,024 elements | 1,575.5 | 356.5 | 4.42× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,550.0 | 350.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,745.0 | 390.0 | 4.47× faster |
| operator.matmul | 3 elements | 493.0 | 110.0 | 4.48× faster |
| 2D vector cross product | pre-existing rows | 314.3 | 70.1 | 4.48× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,045.0 | 6,910.0 | 4.49× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 3,000.0 | 4.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 900.0 | 200.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 800.0 | 4.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 800.0 | 4.50× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,630.0 | 360.0 | 4.53× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,185.0 | 480.0 | 4.55× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,100.0 | 900.0 | 4.56× faster |
| Array method: all | 3 elements | 641.8 | 140.8 | 4.56× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,395.0 | 6,845.0 | 4.59× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,560.0 | 340.0 | 4.59× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 500.0 | 4.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 800.0 | 4.62× faster |
| isposinf | 1,024 elements | 1,615.0 | 347.5 | 4.65× faster |
| nansum | 1,024 elements, finite/NaN | 4,397.5 | 943.0 | 4.66× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,565.0 | 550.0 | 4.66× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 600.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| zeros like: dtype=int | 512 elements | 890.0 | 190.0 | 4.68× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,805.0 | 5,920.0 | 4.70× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,590.0 | 550.0 | 4.71× faster |
| ravel multi index | 1,024 elements | 3,658.5 | 772.0 | 4.74× faster |
| Output reuse: amax | 8 × 3, float64 | 1,280.0 | 270.0 | 4.74× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,890.0 | 2,080.0 | 4.75× faster |
| fabs | 1,024 elements | 1,534.5 | 318.5 | 4.82× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,890.0 | 2,050.0 | 4.82× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,450.0 | 300.0 | 4.83× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,485.0 | 5,890.0 | 4.84× faster |
| expand dims | 3 elements | 1,028.5 | 211.5 | 4.86× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,190.0 | 450.0 | 4.87× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,560.0 | 320.0 | 4.88× faster |
| Output reuse: amin | 8 × 3, float64 | 1,275.0 | 260.0 | 4.90× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,400.0 | 1,100.0 | 4.91× faster |
| expand dims | 1,024 elements | 1,044.5 | 212.0 | 4.93× faster |
| zeros like: dtype=bool | 8 elements | 740.0 | 150.0 | 4.93× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,480.0 | 300.0 | 4.93× faster |
| zeros like: dtype=float | 512 elements | 890.0 | 180.0 | 4.94× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,750.0 | 960.0 | 4.95× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,885.0 | 580.0 | 4.97× faster |
| zeros like | 1,024 elements | 857.5 | 172.1 | 4.98× faster |
| array | 1,024 elements | 21,006.5 | 4,211.0 | 4.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,500.0 | 500.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,500.0 | 1,100.0 | 5.00× faster |
| in-place floor divide | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place mod | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place left shift | 3 elements | 500.0 | 100.0 | 5.00× faster |
| argmin | 3 elements | 664.0 | 132.0 | 5.03× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,200.0 | 5,000.0 | 5.04× faster |
| broadcast to | 3 elements | 1,464.5 | 290.5 | 5.04× faster |
| Output reuse: stack | 512 × 3, float64 | 4,490.0 | 890.0 | 5.04× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,230.0 | 5,000.0 | 5.05× faster |
| amin | 1,024 elements | 971.2 | 191.4 | 5.07× faster |
| meshgrid | two 3-element vectors | 6,306.0 | 1,236.0 | 5.10× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 900.0 | 5.11× faster |
| sum | 1,024 elements | 1,083.3 | 211.8 | 5.11× faster |
| broadcast to | 1,024 elements | 1,493.0 | 290.5 | 5.14× faster |
| Array method: any | 1,024 elements | 1,210.5 | 235.5 | 5.14× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,700.0 | 5.15× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,700.0 | 5.15× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,700.0 | 5.15× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,350.0 | 650.0 | 5.15× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| amax | 1,024 elements | 968.4 | 187.2 | 5.17× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,485.0 | 1,060.0 | 5.17× faster |
| nonzero | 1,024 elements | 2,970.5 | 572.5 | 5.19× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,000.0 | 5.20× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 1,000.0 | 5.20× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,000.0 | 5.20× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,795.0 | 4,960.0 | 5.20× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,890.0 | 4,965.0 | 5.21× faster |
| argsort | 3 elements, non-monotonic | 775.0 | 148.5 | 5.22× faster |
| Output reuse: logical and | 8 × 3, float64 | 940.0 | 180.0 | 5.22× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,720.0 | 710.0 | 5.24× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,250.0 | 999.9 | 5.25× faster |
| around | 3 elements | 664.5 | 126.5 | 5.25× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,375.0 | 640.0 | 5.27× faster |
| flatnonzero | 1,024 elements | 3,322.0 | 629.5 | 5.28× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,300.0 | 2,700.0 | 5.30× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,650.0 | 5,030.0 | 5.30× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,680.0 | 5,030.0 | 5.30× faster |
| argmax | 3 elements | 679.0 | 127.5 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 600.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,600.0 | 300.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,600.0 | 300.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,600.0 | 300.0 | 5.33× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.1 | 2,700.0 | 5.33× faster |
| zeros like: dtype=int | 8 elements | 750.0 | 140.0 | 5.36× faster |
| zeros like: dtype=float | 8 elements | 750.0 | 140.0 | 5.36× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,510.0 | 840.0 | 5.37× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,700.0 | 5.37× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,700.0 | 5.37× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 2,600.0 | 5.38× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,670.0 | 310.0 | 5.39× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,890.0 | 4,990.0 | 5.39× faster |
| dot | 3 elements | 386.1 | 71.6 | 5.39× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 3D vector dot product | pre-existing rows | 385.4 | 71.3 | 5.41× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,600.0 | 2,700.0 | 5.41× faster |
| array split | 1,024 elements | 3,805.5 | 703.0 | 5.41× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,055.0 | 4,980.0 | 5.43× faster |
| interp | 1,024 elements | 4,783.0 | 877.0 | 5.45× faster |
| 2D vector dot product | pre-existing rows | 385.8 | 70.7 | 5.46× faster |
| zeros like: dtype=bool | 512 elements | 820.0 | 150.0 | 5.47× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,360.0 | 430.0 | 5.49× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,200.0 | 400.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 600.0 | 5.50× faster |
| split | 1,024 elements | 4,255.0 | 768.0 | 5.54× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 15,000.0 | 2,700.0 | 5.56× faster |
| split | 3 elements | 3,673.5 | 657.0 | 5.59× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,600.0 | 1,000.0 | 5.60× faster |
| argwhere | 1,024 elements | 3,945.4 | 704.0 | 5.60× faster |
| array split | 3 elements | 3,264.0 | 581.5 | 5.61× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,070.0 | 190.0 | 5.63× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 550.0 | 5.64× faster |
| Array method: mean | 3 elements | 1,328.0 | 235.5 | 5.64× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,865.0 | 330.0 | 5.65× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,700.0 | 2,600.0 | 5.65× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 900.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| radians | 1,024 elements | 1,191.7 | 208.5 | 5.72× faster |
| Output reuse: radians | 512 × 3, float64 | 1,660.0 | 290.0 | 5.72× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,450.0 | 600.0 | 5.75× faster |
| deg2rad | 1,024 elements | 1,202.1 | 208.4 | 5.77× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,885.0 | 500.0 | 5.77× faster |
| Output reuse: logical xor | 8 × 3, float64 | 925.0 | 160.0 | 5.78× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,605.0 | 450.0 | 5.79× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 550.0 | 5.82× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| Output reuse: logical or | 8 × 3, float64 | 940.0 | 160.0 | 5.88× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 15,600.0 | 2,650.0 | 5.89× faster |
| Output reuse: sum | 8 × 3, float64 | 1,180.0 | 200.0 | 5.90× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,250.0 | 550.0 | 5.91× faster |
| argmin | 1,024 elements | 1,196.0 | 202.0 | 5.92× faster |
| bincount | 1,024 elements | 1,560.5 | 261.5 | 5.97× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,270.0 | 380.0 | 5.97× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 850.0 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 600.0 | 6.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 1,000.0 | 6.00× faster |
| in-place bitwise and | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place right shift | 3 elements | 600.0 | 100.0 | 6.00× faster |
| Output reuse: prod | 8 × 3, float64 | 1,140.0 | 190.0 | 6.00× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,240.0 | 370.0 | 6.05× faster |
| searchsorted | 1,024 elements | 9,647.0 | 1,590.5 | 6.07× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,280.0 | 540.0 | 6.07× faster |
| ones like | 3 elements | 748.0 | 123.0 | 6.08× faster |
| round | 3 elements | 600.7 | 98.5 | 6.10× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,965.0 | 3,420.0 | 6.13× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,530.0 | 410.0 | 6.17× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,050.0 | 170.0 | 6.18× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,490.0 | 240.0 | 6.21× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,500.0 | 400.0 | 6.25× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,150.0 | 500.0 | 6.30× faster |
| Output reuse: all | 8 × 3, float64 | 1,200.0 | 190.0 | 6.32× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| Output reuse: any | 8 × 3, float64 | 1,210.0 | 190.0 | 6.37× faster |
| Arguments: unique options | 512 elements | 20,730.0 | 3,250.0 | 6.38× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,800.0 | 280.0 | 6.43× faster |
| unique: return index | 8 elements | 2,735.0 | 425.0 | 6.44× faster |
| ones | 3 elements | 530.9 | 81.9 | 6.48× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,900.0 | 600.0 | 6.50× faster |
| random.randint | 1,024 elements | 8,205.0 | 1,261.0 | 6.51× faster |
| Output reuse: take | 8 × 3, float64 | 1,010.0 | 155.0 | 6.52× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 500.0 | 6.60× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,490.0 | 2,340.0 | 6.62× faster |
| Arguments: interp period | 8 elements | 5,900.0 | 885.0 | 6.67× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 700.0 | 6.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 550.0 | 6.73× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,705.0 | 400.0 | 6.76× faster |
| 3D vector squared length | pre-existing rows | 422.3 | 62.4 | 6.77× faster |
| diagflat | 32 elements | 2,540.5 | 373.5 | 6.80× faster |
| squared length | 3 elements | 425.3 | 62.2 | 6.84× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,750.0 | 400.0 | 6.88× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,634.0 | 1,980.5 | 6.88× faster |
| cumsum | 3 elements | 881.0 | 127.5 | 6.91× faster |
| mean | 1,024 elements | 1,815.0 | 262.0 | 6.93× faster |
| 2D vector squared length | pre-existing rows | 422.1 | 60.9 | 6.93× faster |
| tile | 1,024 elements | 2,178.5 | 314.0 | 6.94× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,800.0 | 1,700.0 | 6.94× faster |
| random.uniform | 3 elements | 1,065.5 | 153.5 | 6.94× faster |
| ptp | 3 elements | 1,343.0 | 193.0 | 6.96× faster |
| Output reuse: isneginf | 8 × 3, float64 | 870.0 | 125.0 | 6.96× faster |
| prod | 3 elements | 889.0 | 127.5 | 6.97× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 600.0 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,900.0 | 700.0 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 600.0 | 7.00× faster |
| outer | 3 elements | 1,203.0 | 170.5 | 7.06× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,300.0 | 320.0 | 7.19× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 500.0 | 7.20× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,160.0 | 160.0 | 7.25× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 300.0 | 7.33× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,150.0 | 700.0 | 7.36× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 700.0 | 7.43× faster |
| zeros like | 3 elements | 683.5 | 92.0 | 7.43× faster |
| isneginf | 3 elements | 850.0 | 113.5 | 7.49× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,050.0 | 140.0 | 7.50× faster |
| var | 1,024 elements | 5,493.0 | 729.5 | 7.53× faster |
| Arguments: index memoryview | 8 × 3, float64 | 980.0 | 130.0 | 7.54× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,565.0 | 340.0 | 7.54× faster |
| interp.periodic | 3 elements | 5,612.0 | 740.0 | 7.58× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 250.0 | 7.60× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,705.0 | 1,660.0 | 7.65× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,230.0 | 160.0 | 7.69× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,465.0 | 1,620.0 | 7.69× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,405.0 | 1,610.0 | 7.70× faster |
| std | 1,024 elements | 5,840.5 | 756.0 | 7.73× faster |
| any | 3 elements | 1,185.5 | 153.0 | 7.75× faster |
| linspace: dtype=float64 | 8 samples | 2,790.0 | 360.0 | 7.75× faster |
| hstack | 3 elements | 968.8 | 124.9 | 7.76× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,560.0 | 330.0 | 7.76× faster |
| linspace: dtype=int64 | 8 samples | 3,220.0 | 415.0 | 7.76× faster |
| clip | 3 elements | 1,169.7 | 150.1 | 7.79× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,915.0 | 370.0 | 7.88× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,900.0 | 1,500.0 | 7.93× faster |
| diagflat | 3 elements | 2,274.5 | 286.5 | 7.94× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 250.0 | 8.00× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,225.0 | 150.0 | 8.17× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,065.0 | 130.0 | 8.19× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 450.0 | 8.22× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,730.0 | 210.0 | 8.24× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,730.0 | 210.0 | 8.24× faster |
| Output reuse: take | 512 × 3, float64 | 3,460.0 | 420.0 | 8.24× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,320.0 | 160.0 | 8.25× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,120.0 | 255.0 | 8.31× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 300.0 | 8.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 300.0 | 8.33× faster |
| indices | 2 × 2 | 1,510.0 | 181.0 | 8.34× faster |
| cumprod | 3 elements | 792.5 | 94.8 | 8.36× faster |
| amin | 3 elements | 850.9 | 99.8 | 8.53× faster |
| amax | 3 elements | 847.4 | 98.7 | 8.59× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 300.0 | 8.67× faster |
| linspace: dtype=bool | 8 samples | 3,000.0 | 345.0 | 8.70× faster |
| squared distance | 3 elements | 664.6 | 76.2 | 8.72× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,500.0 | 400.0 | 8.75× faster |
| 3D vector squared distance | pre-existing rows | 666.9 | 76.1 | 8.76× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,210.0 | 250.0 | 8.84× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,220.0 | 250.0 | 8.88× faster |
| linspace: endpoint=False | 8 samples | 2,405.0 | 270.0 | 8.91× faster |
| Output reuse: any | 512 × 3, float64 | 4,310.0 | 480.0 | 8.98× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,185.0 | 1,465.0 | 9.00× faster |
| linspace: retstep=True | 8 samples | 2,590.0 | 285.0 | 9.09× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| isposinf | 3 elements | 1,039.5 | 113.5 | 9.16× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,450.0 | 700.0 | 9.21× faster |
| 2D vector squared distance | pre-existing rows | 673.6 | 72.9 | 9.24× faster |
| linspace | 1,024 elements | 3,144.8 | 338.9 | 9.28× faster |
| roll | 1,024 elements | 3,861.0 | 414.5 | 9.31× faster |
| sum | 3 elements | 878.0 | 93.1 | 9.43× faster |
| 3D vector distance | pre-existing rows | 1,064.2 | 111.7 | 9.53× faster |
| distance | 3 elements | 1,063.7 | 111.4 | 9.55× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,700.0 | 700.0 | 9.57× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,700.0 | 700.0 | 9.57× faster |
| Output reuse: all | 512 × 3, float64 | 4,600.0 | 480.0 | 9.58× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,275.0 | 340.0 | 9.63× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,740.0 | 180.0 | 9.67× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 700.0 | 9.71× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,800.0 | 700.0 | 9.71× faster |
| 2D vector distance | pre-existing rows | 1,068.1 | 109.1 | 9.79× faster |
| linalg.norm | 3 elements | 768.9 | 77.7 | 9.90× faster |
| 3D vector length (norm) | pre-existing rows | 770.4 | 77.6 | 9.93× faster |
| 2D vector length (norm) | pre-existing rows | 772.4 | 75.9 | 10.18× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,850.0 | 180.0 | 10.28× faster |
| nansum | 3 elements, finite/NaN | 2,218.0 | 215.0 | 10.32× faster |
| determinant | 3 × 3 | 1,388.0 | 133.2 | 10.42× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 200.0 | 10.50× faster |
| any | 1,024 elements | 1,631.0 | 153.0 | 10.66× faster |
| linalg.det | 3 × 3 | 1,432.1 | 133.3 | 10.74× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 250.0 | 10.80× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,530.0 | 140.0 | 10.93× faster |
| mean | 3 elements | 1,567.0 | 143.0 | 10.96× faster |
| all | 3 elements | 1,070.4 | 97.3 | 11.00× faster |
| Output reuse: mean | 8 × 3, float64 | 2,210.0 | 200.0 | 11.05× faster |
| random.randint | 3 elements | 2,375.0 | 213.5 | 11.12× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,870.0 | 670.0 | 11.75× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,370.0 | 1,120.0 | 11.94× faster |
| Output reuse: var | 8 × 3, float64 | 5,160.0 | 430.0 | 12.00× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,450.0 | 450.0 | 12.11× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,100.0 | 500.0 | 12.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,100.0 | 500.0 | 12.20× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,100.0 | 500.0 | 12.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,100.0 | 500.0 | 12.20× faster |
| unique: return counts | 8 elements | 4,850.0 | 390.0 | 12.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 200.0 | 12.50× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,625.0 | 2,100.0 | 12.68× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,635.0 | 2,100.0 | 12.68× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,910.0 | 150.0 | 12.73× faster |
| tile | 3 elements | 1,667.0 | 130.5 | 12.77× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,400.0 | 500.0 | 12.80× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,650.0 | 205.0 | 12.93× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,500.0 | 500.0 | 13.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 500.0 | 13.00× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,040.0 | 2,075.0 | 13.03× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,050.0 | 2,060.0 | 13.13× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,600.0 | 500.0 | 13.20× faster |
| Output reuse: std | 8 × 3, float64 | 5,440.0 | 410.0 | 13.27× faster |
| 3D vector normalization | pre-existing rows | 1,222.5 | 90.9 | 13.45× faster |
| normalize | 3 elements | 1,190.6 | 88.4 | 13.47× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,170.0 | 900.0 | 13.52× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,150.0 | 450.0 | 13.67× faster |
| argwhere | 3 elements | 1,326.5 | 96.5 | 13.75× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 400.0 | 13.75× faster |
| nanmin | 3 elements, finite/NaN | 1,670.5 | 120.5 | 13.86× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,550.0 | 400.0 | 13.88× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,360.0 | 595.0 | 14.05× faster |
| nanmax | 3 elements, finite/NaN | 1,658.5 | 118.0 | 14.06× faster |
| 2D vector normalization | pre-existing rows | 1,220.1 | 85.9 | 14.20× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,700.0 | 400.0 | 14.25× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,450.0 | 450.0 | 14.33× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,320.0 | 500.0 | 14.64× faster |
| roll | 3 elements | 3,481.5 | 237.5 | 14.66× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,500.0 | 170.0 | 14.71× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,900.0 | 400.0 | 14.75× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 400.0 | 14.75× faster |
| Array protocol: contains | 3 int64 elements | 879.1 | 59.2 | 14.85× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,635.0 | 1,970.0 | 15.04× faster |
| linspace | 3 elements | 2,429.9 | 159.2 | 15.26× faster |
| random.seed | seed value | 1,430.5 | 93.0 | 15.38× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,020.0 | 1,590.0 | 15.74× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,885.0 | 1,580.0 | 15.75× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,295.0 | 1,920.0 | 15.78× faster |
| Arguments: unique equal nan | 8 elements | 4,740.0 | 300.0 | 15.80× faster |
| Arguments: unique options | 8 elements | 8,320.0 | 515.0 | 16.16× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,280.0 | 450.0 | 16.18× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,540.0 | 1,560.0 | 16.37× faster |
| Arguments: var correction | 8 × 3, float64 | 5,260.0 | 320.0 | 16.44× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,455.0 | 330.0 | 16.53× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,760.0 | 1,550.0 | 16.62× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,215.0 | 310.0 | 16.82× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,180.0 | 1,970.0 | 16.84× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,590.0 | 1,930.0 | 17.40× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,565.0 | 300.0 | 18.55× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,670.0 | 300.0 | 18.90× faster |
| Arguments: std correction | 8 × 3, float64 | 5,565.0 | 290.0 | 19.19× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,030.0 | 830.0 | 21.72× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,305.0 | 650.0 | 26.62× faster |
| unique | 3 elements | 5,000.0 | 179.9 | 27.79× faster |
| unique | 1,024 elements | 12,279.0 | 415.0 | 29.59× faster |
| unique: axis=0, return index | 8 × 2 | 14,050.0 | 440.0 | 31.93× faster |
| isclose | 3 elements | 7,960.0 | 248.5 | 32.03× faster |
| std | 3 elements | 4,944.5 | 150.0 | 32.96× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 186,465.0 | 5,240.0 | 35.58× faster |
| unique: axis=0, return counts | 512 × 2 | 135,610.0 | 3,785.0 | 35.83× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,470.0 | 520.0 | 37.44× faster |
| var | 3 elements | 4,591.0 | 122.5 | 37.48× faster |
| unique: axis=0, return counts | 8 × 2 | 16,005.0 | 405.0 | 39.52× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 152,555.0 | 3,770.0 | 40.47× faster |
| unique: axis=0, return index | 512 × 2 | 144,985.0 | 3,450.0 | 42.02× faster |
| allclose | 3 elements | 8,989.5 | 169.0 | 53.19× faster |
| 3D vector cross product | pre-existing rows | 9,766.5 | 93.4 | 104.57× faster |
| cross | 3 elements | 9,797.5 | 93.6 | 104.67× faster |
| Array protocol: repr | 3 int64 elements | 11,156.5 | 81.8 | 136.39× faster |
| coplanar | 4 points | 12,203.0 | 64.5 | 189.19× faster |
| coplanar | 1,024 points | 737,855.5 | 1,270.5 | 580.76× faster |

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

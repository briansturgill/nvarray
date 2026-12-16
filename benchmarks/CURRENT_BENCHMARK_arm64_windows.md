# nvarray full benchmark (arm64, windows)

**2026-12-16 06:21 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1988/1997**
Median nvarray vs NumPy: **2.87× faster** · Average nvarray vs NumPy: **4.62× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 77.0 | 83.0 | 1.08× slower |
| asarray **NumPy wins** | 3 elements | 77.0 | 81.5 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 76.5 | 79.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 77.0 | 80.0 | 1.04× slower |
| Array method: tobytes **NumPy wins** | 3 elements | 81.5 | 82.6 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 51.1 | 51.3 | 1.00× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.2 | 51.3 | 1.00× slower |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: array copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Array method: tobytes | 1,024 elements | 197.6 | 197.0 | 1.00× faster |
| Array method: tolist | 3 elements | 101.5 | 92.9 | 1.09× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Arguments: array copy | 8 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,370.2 | 1,229.3 | 1.11× faster |
| Array method: reshape | 1,024 elements | 136.7 | 120.8 | 1.13× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 49,856.5 | 43,631.5 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 207.0 | 179.7 | 1.15× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 55,014.0 | 47,723.0 | 1.15× faster |
| Array method: transpose | 1,024 elements | 169.5 | 145.0 | 1.17× faster |
| Array method: tolist | 1,024 elements | 11,857.0 | 10,089.0 | 1.18× faster |
| Array method: transpose | 3 elements | 172.0 | 144.5 | 1.19× faster |
| Output reuse: isfinite | 512 × 3, float64 | 420.0 | 350.0 | 1.20× faster |
| Arguments: asarray copy | 512 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Array method: tolist.rows | 3 × 3 float64 | 156.0 | 126.0 | 1.24× faster |
| Array method: reshape | 3 elements | 136.6 | 109.8 | 1.24× faster |
| Output reuse: isinf | 512 × 3, float64 | 440.0 | 350.0 | 1.26× faster |
| Array method: ravel | 1,024 elements | 97.7 | 76.3 | 1.28× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,577.8 | 1,229.1 | 1.28× faster |
| Array method: ravel | 3 elements | 97.7 | 76.1 | 1.28× faster |
| Output reuse: isnan | 512 × 3, float64 | 440.0 | 340.0 | 1.29× faster |
| float64 | scalar 3 | 102.5 | 78.5 | 1.31× faster |
| float64 | scalar 1,024 | 103.5 | 79.0 | 1.31× faster |
| Output reuse: sqrt | 512 × 3, float64 | 770.0 | 580.0 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 120.0 | 90.0 | 1.33× faster |
| zeros | 1,024 elements | 229.4 | 169.5 | 1.35× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 50,833.5 | 37,353.5 | 1.36× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 112.0 | 82.0 | 1.37× faster |
| iterable | 3 elements | 108.0 | 78.0 | 1.38× faster |
| iterable | 1,024 elements | 108.0 | 78.0 | 1.38× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,800.0 | 4,150.0 | 1.40× faster |
| isnan | 1,024 elements | 426.5 | 302.0 | 1.41× faster |
| isinf | 1,024 elements | 430.5 | 302.0 | 1.43× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 46,514.0 | 32,241.0 | 1.44× faster |
| Arguments: bincount weights | 512 elements | 1,070.0 | 740.0 | 1.45× faster |
| nvarray | 1,024 elements | 229.6 | 158.1 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| integer not equal | 1,024 elements, int64 | 455.5 | 312.6 | 1.46× faster |
| mod | 3 elements | 271.4 | 184.2 | 1.47× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,810.0 | 3,940.0 | 1.47× faster |
| remainder | 3 elements | 272.1 | 184.4 | 1.48× faster |
| divide | 3 elements | 243.0 | 163.4 | 1.49× faster |
| true divide | 3 elements | 242.9 | 163.1 | 1.49× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 800.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 270.0 | 180.0 | 1.50× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.0 | 180.0 | 1.50× faster |
| Output reuse: trunc | 512 × 3, float64 | 450.0 | 300.0 | 1.50× faster |
| zeros | 3 elements | 119.6 | 79.3 | 1.51× faster |
| trunc | 3 elements | 255.0 | 168.0 | 1.52× faster |
| nvarray | 3 elements | 119.2 | 78.1 | 1.53× faster |
| fmin | 1,024 elements | 530.5 | 346.5 | 1.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,500.0 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,500.0 | 1.53× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,236.9 | 1,456.3 | 1.54× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 1,300.0 | 1.54× faster |
| empty | 3 elements | 120.0 | 77.8 | 1.54× faster |
| fmin.different | 1,024 elements | 497.5 | 322.5 | 1.54× faster |
| interp.periodic | 1,024 elements | 25,321.0 | 16,374.5 | 1.55× faster |
| integer less equal | 1,024 elements, int64 | 426.8 | 275.4 | 1.55× faster |
| integer equal | 1,024 elements, int64 | 429.0 | 276.3 | 1.55× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,350.0 | 1.56× faster |
| integer less | 1,024 elements, int64 | 428.2 | 274.3 | 1.56× faster |
| Output reuse: square | 8 × 3, float64 | 250.0 | 160.0 | 1.56× faster |
| integer greater equal | 1,024 elements, int64 | 430.2 | 274.8 | 1.57× faster |
| integer greater | 1,024 elements, int64 | 429.2 | 273.7 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 1,400.0 | 1.57× faster |
| fmax | 1,024 elements | 548.5 | 348.5 | 1.57× faster |
| sqrt | 1,024 elements | 612.8 | 388.7 | 1.58× faster |
| negative | 1,024 elements | 407.4 | 258.4 | 1.58× faster |
| pow | 1,024 elements | 6,829.6 | 4,307.2 | 1.59× faster |
| power | 1,024 elements | 6,828.2 | 4,304.0 | 1.59× faster |
| abs | 1,024 elements | 410.1 | 258.3 | 1.59× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,765.3 | 2,362.0 | 1.59× faster |
| integer operator.not equal | 1,024 elements, int64 | 473.2 | 296.6 | 1.60× faster |
| absolute | 1,024 elements | 414.6 | 259.2 | 1.60× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 500.0 | 1.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 499.9 | 1.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| square | 3 elements | 255.5 | 158.0 | 1.62× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,655.0 | 9,670.0 | 1.62× faster |
| Output reuse: signbit | 512 × 3, float64 | 390.0 | 240.0 | 1.62× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,855.0 | 9,750.0 | 1.63× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,350.0 | 1.63× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,720.0 | 9,600.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| integer add | 3 elements, int64 | 247.8 | 150.5 | 1.65× faster |
| floor divide | 3 elements | 272.4 | 165.4 | 1.65× faster |
| sin out | 8 elements | 280.0 | 170.0 | 1.65× faster |
| fabs | 3 elements | 250.0 | 151.0 | 1.66× faster |
| Arguments: empty like shape | 512 × 3, float64 | 290.0 | 175.0 | 1.66× faster |
| ndim | 3 elements | 152.5 | 92.0 | 1.66× faster |
| logical not | 1,024 elements | 661.7 | 397.8 | 1.66× faster |
| integer minimum | 1,024 elements, int64 | 505.8 | 303.6 | 1.67× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,000.0 | 1,200.0 | 1.67× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: trunc | 8 × 3, float64 | 250.0 | 150.0 | 1.67× faster |
| Output reuse: rint | 512 × 3, float64 | 450.0 | 270.0 | 1.67× faster |
| Output reuse: square | 512 × 3, float64 | 450.0 | 270.0 | 1.67× faster |
| ndim | 1,024 elements | 152.5 | 91.5 | 1.67× faster |
| trunc | 1,024 elements | 437.0 | 260.5 | 1.68× faster |
| integer maximum | 1,024 elements, int64 | 508.5 | 302.2 | 1.68× faster |
| Arguments: searchsorted right | 512 elements | 640.0 | 380.0 | 1.68× faster |
| empty | 1,024 elements | 141.4 | 83.8 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| integer multiply | 3 elements, int64 | 247.9 | 146.2 | 1.70× faster |
| integer operator.greater | 1,024 elements, int64 | 443.5 | 261.2 | 1.70× faster |
| Output reuse: maximum | 512 × 3, float64 | 900.0 | 530.0 | 1.70× faster |
| Output reuse: minimum | 512 × 3, float64 | 900.0 | 530.0 | 1.70× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 850.0 | 500.0 | 1.70× faster |
| Output reuse: clip | 512 × 3, float64 | 2,230.0 | 1,310.0 | 1.70× faster |
| integer subtract | 3 elements, int64 | 247.1 | 145.1 | 1.70× faster |
| integer operator.less equal | 1,024 elements, int64 | 444.4 | 260.9 | 1.70× faster |
| sqrt out | 512 elements | 460.0 | 270.0 | 1.70× faster |
| integer operator.equal | 1,024 elements, int64 | 447.2 | 262.2 | 1.71× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,700.0 | 1.71× faster |
| Output reuse: exp | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,050.0 | 1,200.0 | 1.71× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 350.0 | 1.71× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| Arguments: fromiter count | 8 Python integers | 480.0 | 280.0 | 1.71× faster |
| integer operator.less | 1,024 elements, int64 | 448.7 | 261.4 | 1.72× faster |
| Array protocol: unpickle | 3 int64 elements | 1,908.3 | 1,106.9 | 1.72× faster |
| integer operator.greater equal | 1,024 elements, int64 | 448.6 | 260.1 | 1.72× faster |
| ones | 1,024 elements | 711.4 | 411.7 | 1.73× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,300.0 | 750.0 | 1.73× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,510.0 | 870.0 | 1.74× faster |
| frombuffer.writable | 3 elements | 165.0 | 95.0 | 1.74× faster |
| Output reuse: divide | 512 × 3, float64 | 680.0 | 390.0 | 1.74× faster |
| array | 3 elements | 219.6 | 125.6 | 1.75× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| fmin | 3 elements | 280.0 | 160.0 | 1.75× faster |
| integer subtract | 1,024 elements, int64 | 465.3 | 264.9 | 1.76× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,400.0 | 1.76× faster |
| frombuffer.writable | 1,024 elements | 166.5 | 94.5 | 1.76× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,340.0 | 760.0 | 1.76× faster |
| var | 1,024 elements | 5,587.5 | 3,164.5 | 1.77× faster |
| integer pow | 3 elements, int64 | 246.8 | 139.6 | 1.77× faster |
| Output reuse: amax | 512 × 3, float64 | 9,300.0 | 5,260.0 | 1.77× faster |
| add | 1,024 elements | 479.5 | 271.2 | 1.77× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 5,200.0 | 1.77× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,150.0 | 650.0 | 1.77× faster |
| left shift | 3 elements | 250.0 | 140.8 | 1.78× faster |
| integer power | 3 elements, int64 | 246.4 | 138.6 | 1.78× faster |
| integer floor divide | 3 elements, int64 | 247.7 | 139.2 | 1.78× faster |
| Output reuse: tan | 512 × 3, float64 | 4,560.0 | 2,560.0 | 1.78× faster |
| fmax | 3 elements | 288.5 | 161.5 | 1.79× faster |
| empty like | 3 elements | 206.5 | 115.5 | 1.79× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,600.0 | 7,600.0 | 1.79× faster |
| right shift | 3 elements | 250.5 | 139.4 | 1.80× faster |
| floor divide | 1,024 elements | 7,481.3 | 4,163.2 | 1.80× faster |
| 3D vector component-wise division | pre-existing rows | 256.6 | 142.6 | 1.80× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,500.0 | 7,500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 500.0 | 1.80× faster |
| Output reuse: radians | 8 × 3, float64 | 270.0 | 150.0 | 1.80× faster |
| Output reuse: abs | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| Output reuse: floor | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| Output reuse: ceil | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| subtract | 1,024 elements | 478.0 | 264.5 | 1.81× faster |
| fromiter | 3 elements | 378.5 | 209.0 | 1.81× faster |
| Array method: copy | 3 elements | 163.6 | 90.3 | 1.81× faster |
| Array method: flatten | 3 elements | 164.3 | 90.6 | 1.81× faster |
| var | 3 elements | 4,648.0 | 2,553.0 | 1.82× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,300.0 | 7,300.0 | 1.82× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,700.0 | 1.82× faster |
| Output reuse: log | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: log2 | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| arcsinh | 3 elements | 266.5 | 146.0 | 1.83× faster |
| Output reuse: divmod | 8 × 3, float64 | 895.0 | 490.0 | 1.83× faster |
| bitwise or | 1,024 elements | 464.7 | 254.2 | 1.83× faster |
| bitwise xor | 1,024 elements | 465.7 | 254.2 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: expm1 | 8 × 3, float64 | 330.0 | 180.0 | 1.83× faster |
| size | 1,024 elements | 180.0 | 98.0 | 1.84× faster |
| size | 3 elements | 181.0 | 98.5 | 1.84× faster |
| multiply | 1,024 elements | 485.0 | 263.9 | 1.84× faster |
| 2D vector component-wise division | pre-existing rows | 256.3 | 139.4 | 1.84× faster |
| isfinite | 1,024 elements | 419.5 | 228.0 | 1.84× faster |
| exp | 3 elements | 247.5 | 134.5 | 1.84× faster |
| bitwise and | 1,024 elements | 470.0 | 254.7 | 1.85× faster |
| bitwise and | 3 elements | 248.4 | 134.5 | 1.85× faster |
| arcsin | 3 elements | 259.5 | 140.5 | 1.85× faster |
| Array method: prod | 1,024 elements | 1,704.0 | 922.5 | 1.85× faster |
| square | 1,024 elements | 439.5 | 237.5 | 1.85× faster |
| nanmax | 1,024 elements, finite/NaN | 1,707.5 | 922.5 | 1.85× faster |
| rint | 3 elements | 249.0 | 134.5 | 1.85× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,400.0 | 1.86× faster |
| copysign | 1,024 elements | 722.0 | 388.5 | 1.86× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,200.0 | 7,100.0 | 1.86× faster |
| where(condition): 1d | 8 elements | 270.0 | 145.0 | 1.86× faster |
| arctan | 3 elements | 262.0 | 140.5 | 1.86× faster |
| where(condition): 2d | 8 × 2 | 430.0 | 230.0 | 1.87× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,200.0 | 1.88× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 750.0 | 400.0 | 1.88× faster |
| Output reuse: negative | 512 × 3, float64 | 450.0 | 240.0 | 1.88× faster |
| Output reuse: equal | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| Output reuse: not equal | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| Output reuse: less equal | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| Output reuse: greater | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| Output reuse: amin | 512 × 3, float64 | 9,310.0 | 4,950.0 | 1.88× faster |
| Array method: copy | 1,024 elements | 335.7 | 178.4 | 1.88× faster |
| integer mod | 3 elements, int64 | 247.9 | 131.6 | 1.88× faster |
| not equal | 1,024 elements | 586.6 | 311.2 | 1.88× faster |
| unique: return counts | 512 elements | 7,220.0 | 3,830.0 | 1.89× faster |
| integer remainder | 3 elements, int64 | 248.1 | 131.6 | 1.89× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 900.0 | 1.89× faster |
| Output reuse: arctan | 8 × 3, float64 | 340.0 | 180.0 | 1.89× faster |
| bitwise or | 3 elements | 250.1 | 132.3 | 1.89× faster |
| sinh | 3 elements | 269.5 | 142.5 | 1.89× faster |
| full | 1,024 elements | 665.0 | 351.5 | 1.89× faster |
| bitwise xor | 3 elements | 251.5 | 132.9 | 1.89× faster |
| integer equal | 3 elements, int64 | 248.1 | 131.1 | 1.89× faster |
| Arguments: bincount weights | 8 elements | 360.0 | 190.0 | 1.89× faster |
| Output reuse: arcsin | 8 × 3, float64 | 360.0 | 190.0 | 1.89× faster |
| Output reuse: sinh | 8 × 3, float64 | 360.0 | 190.0 | 1.89× faster |
| frombuffer | 3 elements | 165.0 | 87.0 | 1.90× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,290.0 | 4,370.0 | 1.90× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 950.0 | 499.9 | 1.90× faster |
| frombuffer | 1,024 elements | 165.5 | 87.0 | 1.90× faster |
| Output reuse: less | 512 × 3, float64 | 780.0 | 410.0 | 1.90× faster |
| Output reuse: greater equal | 512 × 3, float64 | 780.0 | 410.0 | 1.90× faster |
| divide | 1,024 elements | 480.5 | 252.5 | 1.90× faster |
| radians | 3 elements | 227.8 | 119.6 | 1.90× faster |
| Output reuse: floor divide | 8 × 3, float64 | 600.0 | 315.0 | 1.90× faster |
| nanmin | 1,024 elements, finite/NaN | 1,759.5 | 923.0 | 1.91× faster |
| fmin.different | 3 elements | 256.5 | 134.5 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| true divide | 1,024 elements | 482.0 | 251.6 | 1.92× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| integer less equal | 3 elements, int64 | 248.2 | 129.4 | 1.92× faster |
| log10 | 3 elements | 260.0 | 135.5 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,500.0 | 780.0 | 1.92× faster |
| divmod | 1,024 elements | 7,900.4 | 4,101.5 | 1.93× faster |
| integer operator.subtract | 1,024 elements, int64 | 477.3 | 247.6 | 1.93× faster |
| integer less | 3 elements, int64 | 248.9 | 129.1 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,400.0 | 2,800.0 | 1.93× faster |
| Output reuse: power | 512 × 3, float64 | 10,140.0 | 5,250.0 | 1.93× faster |
| logical xor | 3 elements | 251.1 | 130.0 | 1.93× faster |
| integer greater equal | 3 elements, int64 | 249.6 | 129.1 | 1.93× faster |
| expm1 | 3 elements | 262.0 | 135.5 | 1.93× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 900.0 | 465.0 | 1.94× faster |
| deg2rad | 3 elements | 229.8 | 118.7 | 1.94× faster |
| integer not equal | 3 elements, int64 | 251.1 | 129.6 | 1.94× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 310.0 | 160.0 | 1.94× faster |
| log1p | 3 elements | 264.5 | 136.5 | 1.94× faster |
| rint | 1,024 elements | 434.5 | 224.0 | 1.94× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 330.0 | 170.0 | 1.94× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,400.0 | 6,900.0 | 1.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,750.0 | 1.94× faster |
| Output reuse: log1p | 8 × 3, float64 | 370.0 | 190.0 | 1.95× faster |
| integer greater | 3 elements, int64 | 251.9 | 129.3 | 1.95× faster |
| degrees | 3 elements | 227.0 | 116.5 | 1.95× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 585.0 | 300.0 | 1.95× faster |
| not equal | 3 elements | 255.3 | 130.9 | 1.95× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 472.0 | 241.3 | 1.96× faster |
| equal | 3 elements | 259.2 | 132.5 | 1.96× faster |
| integer operator.add | 3 elements, int64 | 261.6 | 133.7 | 1.96× faster |
| isscalar | 3 elements | 432.5 | 221.0 | 1.96× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,350.0 | 1,200.0 | 1.96× faster |
| Array method: flatten | 1,024 elements | 351.5 | 179.4 | 1.96× faster |
| squeeze | 1 × 16 × 64 | 247.0 | 126.0 | 1.96× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,550.0 | 1,300.0 | 1.96× faster |
| operator.divmod | 3 elements | 555.8 | 283.3 | 1.96× faster |
| less | 3 elements | 257.4 | 131.2 | 1.96× faster |
| log2 | 3 elements | 261.0 | 133.0 | 1.96× faster |
| signbit | 1,024 elements | 402.5 | 205.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,400.0 | 2,750.0 | 1.96× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 1,400.0 | 1.96× faster |
| minimum | 1,024 elements | 485.0 | 246.9 | 1.96× faster |
| rad2deg | 3 elements | 229.3 | 116.7 | 1.96× faster |
| Array protocol: pickle | 3 int64 elements | 3,096.3 | 1,575.3 | 1.97× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,900.0 | 6,550.0 | 1.97× faster |
| maximum | 1,024 elements | 488.9 | 248.2 | 1.97× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,100.0 | 6,650.0 | 1.97× faster |
| bincount | 3 elements | 260.0 | 131.5 | 1.98× faster |
| arctan2 | 3 elements | 267.6 | 135.2 | 1.98× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 475.3 | 240.1 | 1.98× faster |
| greater | 3 elements | 259.2 | 130.9 | 1.98× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,100.0 | 5,100.0 | 1.98× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,600.0 | 5,350.0 | 1.98× faster |
| isscalar | 1,024 elements | 435.0 | 219.5 | 1.98× faster |
| integer multiply | 1,024 elements, int64 | 761.4 | 384.1 | 1.98× faster |
| Array method: astype | 3 elements | 202.4 | 102.0 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,500.0 | 6,800.0 | 1.99× faster |
| right shift | 1,024 elements | 518.9 | 260.6 | 1.99× faster |
| less equal | 3 elements | 260.8 | 130.9 | 1.99× faster |
| logical or | 3 elements | 259.6 | 130.2 | 1.99× faster |
| log | 3 elements | 255.5 | 128.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,400.0 | 2,700.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,400.0 | 2,700.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,200.0 | 5,100.0 | 2.00× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 5,000.0 | 2.00× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,600.0 | 5,300.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| sqrt out | 8 elements | 240.0 | 120.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 150.0 | 2.00× faster |
| Output reuse: copysign | 512 × 3, float64 | 950.0 | 475.0 | 2.00× faster |
| Output reuse: invert | 512 × 3, int64 | 460.0 | 230.0 | 2.00× faster |
| signbit | 3 elements | 252.0 | 126.0 | 2.00× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,700.1 | 3,350.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 800.0 | 399.9 | 2.00× faster |
| operator.xor | 1,024 elements | 479.8 | 239.8 | 2.00× faster |
| full like | 1,024 elements | 813.0 | 406.0 | 2.00× faster |
| greater equal | 3 elements | 261.3 | 130.3 | 2.01× faster |
| logical and | 1,024 elements | 1,011.9 | 504.2 | 2.01× faster |
| integer operator.subtract | 3 elements, int64 | 259.2 | 128.7 | 2.01× faster |
| round.decimals | 3 elements | 1,461.0 | 724.0 | 2.02× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 4,950.0 | 2.02× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,700.0 | 4,800.0 | 2.02× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,500.0 | 4,700.0 | 2.02× faster |
| integer divmod | 3 elements, int64 | 540.7 | 266.4 | 2.03× faster |
| isinf | 3 elements | 255.0 | 125.5 | 2.03× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,100.0 | 3,000.0 | 2.03× faster |
| integer operator.multiply | 3 elements, int64 | 259.1 | 127.3 | 2.04× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,650.0 | 1,300.0 | 2.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 4,100.0 | 2.05× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 330.0 | 160.0 | 2.06× faster |
| isnan | 3 elements | 262.0 | 126.5 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| Output reuse: vecdot | 8 × 3, float64 | 580.0 | 280.0 | 2.07× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 4,000.0 | 2.08× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| operator.left shift | 3 elements | 261.1 | 125.6 | 2.08× faster |
| isfinite | 3 elements | 262.0 | 126.0 | 2.08× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,155.0 | 3,920.0 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| left shift | 1,024 elements | 503.6 | 241.6 | 2.08× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,490.0 | 2,630.0 | 2.09× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 815.0 | 390.0 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,100.0 | 2.09× faster |
| Arguments: astype dtype | 8 × 3, float64 | 230.0 | 110.0 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,400.0 | 2.09× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,005.0 | 480.0 | 2.09× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,050.0 | 2.10× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,050.0 | 2.10× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 3,100.0 | 2.10× faster |
| operator.floordiv | 3 elements | 260.0 | 124.0 | 2.10× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,160.0 | 1,030.0 | 2.10× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,550.0 | 5,500.0 | 2.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 3,900.0 | 2.10× faster |
| linspace: dtype=float64 | 512 samples | 3,275.0 | 1,555.0 | 2.11× faster |
| Output reuse: sign | 512 × 3, float64 | 990.0 | 470.0 | 2.11× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,360.0 | 1,595.0 | 2.11× faster |
| operator.right shift | 3 elements | 261.5 | 124.1 | 2.11× faster |
| integer operator.power | 3 elements, int64 | 259.2 | 122.9 | 2.11× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,835.0 | 870.0 | 2.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.0 | 270.0 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,700.0 | 2.12× faster |
| Output reuse: log10 | 8 × 3, float64 | 360.0 | 170.0 | 2.12× faster |
| operator.right shift | 1,024 elements | 534.0 | 252.1 | 2.12× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,230.0 | 580.0 | 2.12× faster |
| integer operator.multiply | 1,024 elements, int64 | 774.4 | 364.9 | 2.12× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,550.0 | 1,200.0 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 850.0 | 400.0 | 2.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 850.0 | 400.0 | 2.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 850.0 | 400.0 | 2.12× faster |
| Output reuse: ceil | 8 × 3, float64 | 255.0 | 120.0 | 2.12× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 155.0 | 2.13× faster |
| equal | 1,024 elements | 589.5 | 276.6 | 2.13× faster |
| Output reuse: fmax | 512 × 3, float64 | 810.0 | 380.0 | 2.13× faster |
| Output reuse: fmin | 512 × 3, float64 | 810.0 | 380.0 | 2.13× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,510.0 | 5,865.0 | 2.13× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,780.0 | 5,990.0 | 2.13× faster |
| less equal | 1,024 elements | 586.0 | 274.5 | 2.13× faster |
| less | 1,024 elements | 585.9 | 274.2 | 2.14× faster |
| shape | 1,024 elements | 168.0 | 78.5 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| Output reuse: cos | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| hypot | 3 elements | 252.2 | 117.5 | 2.15× faster |
| shape | 3 elements | 168.5 | 78.5 | 2.15× faster |
| integer minimum | 3 elements, int64 | 248.3 | 115.3 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,300.0 | 2.15× faster |
| greater equal | 1,024 elements | 595.0 | 276.0 | 2.16× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 820.0 | 380.0 | 2.16× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| tan | 1,024 elements | 3,700.5 | 1,714.8 | 2.16× faster |
| Output reuse: sign | 8 × 3, float64 | 270.0 | 125.0 | 2.16× faster |
| expm1 | 1,024 elements | 2,960.0 | 1,369.5 | 2.16× faster |
| ones like | 1,024 elements | 949.0 | 439.0 | 2.16× faster |
| greater | 1,024 elements | 591.1 | 273.0 | 2.17× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 300.0 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| Output reuse: abs | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| Output reuse: logical not | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| Output reuse: exp | 512 × 3, float64 | 3,230.0 | 1,490.0 | 2.17× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,910.0 | 880.0 | 2.17× faster |
| copy | 1,024 elements | 506.0 | 233.0 | 2.17× faster |
| integer maximum | 3 elements, int64 | 248.1 | 114.2 | 2.17× faster |
| Array method: min | 1,024 elements | 490.2 | 225.5 | 2.17× faster |
| integer operator.bitwise and | 3 elements, int64 | 259.2 | 119.1 | 2.18× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,500.0 | 3,900.0 | 2.18× faster |
| exp | 1,024 elements | 2,294.5 | 1,052.0 | 2.18× faster |
| operator.xor | 3 elements | 261.8 | 120.0 | 2.18× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 615.0 | 280.0 | 2.20× faster |
| around.decimals | 3 elements | 1,464.0 | 666.0 | 2.20× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: arccos | 8 × 3, float64 | 330.0 | 150.0 | 2.20× faster |
| Output reuse: power | 8 × 3, float64 | 550.0 | 250.0 | 2.20× faster |
| copysign | 3 elements | 275.0 | 125.0 | 2.20× faster |
| result type | 3 elements | 143.1 | 65.0 | 2.20× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,885.0 | 1,310.0 | 2.20× faster |
| logical and | 3 elements | 266.1 | 120.8 | 2.20× faster |
| integer operator.remainder | 3 elements, int64 | 261.1 | 118.5 | 2.20× faster |
| operator.left shift | 1,024 elements | 514.0 | 233.1 | 2.21× faster |
| integer operator.bitwise or | 3 elements, int64 | 261.4 | 118.3 | 2.21× faster |
| where(condition): 1d | 512 elements | 1,150.0 | 520.0 | 2.21× faster |
| result type | 1,024 elements | 143.1 | 64.7 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| Output reuse: add | 512 × 3, float64 | 620.0 | 280.0 | 2.21× faster |
| maximum | 3 elements | 253.4 | 114.2 | 2.22× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 450.0 | 2.22× faster |
| minimum | 3 elements | 254.2 | 114.2 | 2.23× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,430.0 | 1,990.0 | 2.23× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,250.0 | 2.24× faster |
| integer add | 1,024 elements, int64 | 472.8 | 210.8 | 2.24× faster |
| Array method: max | 1,024 elements | 500.4 | 223.0 | 2.24× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 800.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| Arguments: transpose axes | 8 × 3, float64 | 360.0 | 160.0 | 2.25× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 160.0 | 2.25× faster |
| arccos | 3 elements | 237.4 | 105.3 | 2.25× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,015.0 | 450.0 | 2.26× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 970.0 | 430.0 | 2.26× faster |
| transpose | 1 × 3 | 282.0 | 125.0 | 2.26× faster |
| ceil | 1,024 elements | 406.0 | 179.9 | 2.26× faster |
| Arguments: tobytes order | 8 × 3, float64 | 260.0 | 115.0 | 2.26× faster |
| integer operator.equal | 3 elements, int64 | 261.3 | 115.5 | 2.26× faster |
| concatenate | 3 elements | 418.0 | 184.5 | 2.27× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,190.0 | 2,290.0 | 2.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 750.0 | 2.27× faster |
| arctan | 1,024 elements | 3,586.0 | 1,579.0 | 2.27× faster |
| integer operator.less | 3 elements, int64 | 263.4 | 115.9 | 2.27× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,100.0 | 2.27× faster |
| Output reuse: negative | 8 × 3, float64 | 250.0 | 110.0 | 2.27× faster |
| Output reuse: floor | 8 × 3, float64 | 250.0 | 110.0 | 2.27× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 110.0 | 2.27× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 110.0 | 2.27× faster |
| transpose | 16 × 64 | 283.0 | 124.5 | 2.27× faster |
| integer operator.greater | 3 elements, int64 | 265.3 | 116.6 | 2.28× faster |
| integer negative | 1,024 elements, int64 | 413.3 | 181.5 | 2.28× faster |
| integer operator.less equal | 3 elements, int64 | 263.5 | 115.7 | 2.28× faster |
| tan | 3 elements | 235.9 | 103.4 | 2.28× faster |
| sin | 3 elements | 236.5 | 103.6 | 2.28× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 248.6 | 108.9 | 2.28× faster |
| integer operator.not equal | 3 elements, int64 | 264.3 | 115.7 | 2.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,400.0 | 2,800.0 | 2.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 350.0 | 2.29× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 350.0 | 2.29× faster |
| Output reuse: sin | 8 × 3, float64 | 320.0 | 140.0 | 2.29× faster |
| floor | 1,024 elements | 412.3 | 180.0 | 2.29× faster |
| Output reuse: cos | 512 × 3, float64 | 4,170.0 | 1,820.0 | 2.29× faster |
| integer positive | 3 elements, int64 | 231.0 | 100.8 | 2.29× faster |
| cos | 3 elements | 230.8 | 100.7 | 2.29× faster |
| logical not | 3 elements | 230.0 | 100.3 | 2.29× faster |
| positive | 3 elements | 231.7 | 101.0 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,700.0 | 2.29× faster |
| integer positive | 1,024 elements, int64 | 420.7 | 183.3 | 2.30× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,010.0 | 440.0 | 2.30× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,010.0 | 440.0 | 2.30× faster |
| Output reuse: subtract | 512 × 3, float64 | 620.0 | 270.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| concatenate | 1,024 elements | 855.0 | 371.0 | 2.30× faster |
| integer operator.greater equal | 3 elements, int64 | 267.2 | 115.9 | 2.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,300.0 | 2.31× faster |
| invert | 1,024 elements | 415.4 | 180.0 | 2.31× faster |
| cos | 1,024 elements | 2,825.9 | 1,224.5 | 2.31× faster |
| Arguments: interp period | 512 elements | 10,755.0 | 4,660.0 | 2.31× faster |
| integer absolute | 1,024 elements, int64 | 425.6 | 184.4 | 2.31× faster |
| bitwise not | 1,024 elements | 415.8 | 180.0 | 2.31× faster |
| bitwise invert | 1,024 elements | 417.1 | 180.1 | 2.32× faster |
| integer negative | 3 elements, int64 | 232.2 | 99.8 | 2.33× faster |
| copy | 3 elements | 319.0 | 137.0 | 2.33× faster |
| integer abs | 1,024 elements, int64 | 429.7 | 184.3 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 700.0 | 300.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 300.0 | 2.33× faster |
| bitwise invert | 3 elements | 230.3 | 98.7 | 2.33× faster |
| in-place bitwise and | 1,024 elements | 700.0 | 300.0 | 2.33× faster |
| Output reuse: fabs | 8 × 3, float64 | 280.0 | 120.0 | 2.33× faster |
| Output reuse: multiply | 512 × 3, float64 | 630.0 | 270.0 | 2.33× faster |
| invert | 3 elements | 230.0 | 98.1 | 2.34× faster |
| linspace: retstep=True | 512 samples | 3,050.0 | 1,300.0 | 2.35× faster |
| integer operator.add | 1,024 elements, int64 | 475.6 | 201.9 | 2.36× faster |
| bitwise not | 3 elements | 233.0 | 98.9 | 2.36× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,700.0 | 2.36× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 1,650.0 | 2.36× faster |
| Output reuse: positive | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| Output reuse: isnan | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| Output reuse: isinf | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| Output reuse: isfinite | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| Output reuse: divide | 8 × 3, float64 | 390.0 | 165.0 | 2.36× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 5,200.0 | 2.37× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,600.0 | 4,900.0 | 2.37× faster |
| count nonzero | 3 elements | 219.0 | 92.5 | 2.37× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,400.0 | 6,500.0 | 2.37× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 5,100.0 | 2.37× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 950.0 | 400.0 | 2.38× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| prod | 1,024 elements | 2,136.0 | 897.0 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,500.0 | 6,500.0 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,500.0 | 6,500.0 | 2.38× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,520.0 | 5,250.0 | 2.38× faster |
| sign | 3 elements | 234.8 | 98.4 | 2.39× faster |
| sqrt | 3 elements | 223.7 | 93.6 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 2,300.0 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,500.0 | 2,300.0 | 2.39× faster |
| bool | scalar 3 | 182.0 | 76.0 | 2.39× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 250.0 | 2.40× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 250.0 | 2.40× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 250.0 | 2.40× faster |
| reshape | 1,024 elements | 444.0 | 185.0 | 2.40× faster |
| around.decimals | 1,024 elements | 2,128.0 | 886.5 | 2.40× faster |
| arccos | 1,024 elements | 4,251.8 | 1,762.2 | 2.41× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,550.0 | 2,300.0 | 2.41× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,550.0 | 2,300.0 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,900.0 | 4,100.0 | 2.41× faster |
| indices | 32 × 32 | 2,358.0 | 976.5 | 2.41× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| operator.divmod | 1,024 elements | 1,906.0 | 787.9 | 2.42× faster |
| bool | scalar 1,024 | 184.0 | 76.0 | 2.42× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,500.0 | 6,400.0 | 2.42× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| Array method: all | 1,024 elements | 1,134.6 | 466.9 | 2.43× faster |
| Output reuse: sum | 512 × 3, float64 | 4,060.0 | 1,670.0 | 2.43× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,200.0 | 6,250.0 | 2.43× faster |
| Arguments: tobytes order | 512 × 3, float64 | 900.0 | 370.0 | 2.43× faster |
| arange | 1,024 elements | 447.9 | 184.0 | 2.43× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,100.0 | 6,200.0 | 2.44× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,100.0 | 6,200.0 | 2.44× faster |
| integer operator.negative | 1,024 elements, int64 | 424.2 | 174.1 | 2.44× faster |
| Output reuse: add | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: subtract | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,000.0 | 6,150.0 | 2.44× faster |
| integer absolute | 3 elements, int64 | 236.2 | 96.8 | 2.44× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,350.0 | 2,600.0 | 2.44× faster |
| arcsin | 1,024 elements | 4,218.0 | 1,723.5 | 2.45× faster |
| integer operator.positive | 1,024 elements, int64 | 430.9 | 176.0 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,300.0 | 4,200.0 | 2.45× faster |
| Arguments: index range | 512 × 3, float64 | 17,120.0 | 6,980.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| unravel index | 3 elements | 498.5 | 203.0 | 2.46× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,230.0 | 1,315.0 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,550.0 | 4,700.0 | 2.46× faster |
| fliplr | 1,024 elements | 269.5 | 109.5 | 2.46× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,010.0 | 410.0 | 2.46× faster |
| integer abs | 3 elements, int64 | 238.4 | 96.7 | 2.47× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 370.0 | 150.0 | 2.47× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,170.0 | 2,500.0 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,600.0 | 4,700.0 | 2.47× faster |
| Output reuse: fmax | 8 × 3, float64 | 395.0 | 160.0 | 2.47× faster |
| integer operator.absolute | 1,024 elements, int64 | 437.3 | 177.0 | 2.47× faster |
| fliplr | 3 elements | 269.5 | 109.0 | 2.47× faster |
| linspace: dtype=bool | 512 samples | 3,710.0 | 1,500.0 | 2.47× faster |
| round.decimals | 1,024 elements | 2,197.0 | 886.0 | 2.48× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 3,900.0 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,200.0 | 4,100.0 | 2.49× faster |
| isclose | 1,024 elements | 10,685.0 | 4,293.0 | 2.49× faster |
| where | 1,024 elements | 1,105.0 | 443.3 | 2.49× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 500.0 | 200.0 | 2.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,250.0 | 900.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise and | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place left shift | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| mod | 1,024 elements | 7,507.1 | 2,992.9 | 2.51× faster |
| integer divmod | 1,024 elements, int64 | 1,898.3 | 756.4 | 2.51× faster |
| Output reuse: multiply | 8 × 3, float64 | 390.0 | 155.0 | 2.52× faster |
| power | 3 elements | 271.0 | 107.5 | 2.52× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,295.0 | 910.0 | 2.52× faster |
| remainder | 1,024 elements | 7,483.6 | 2,965.2 | 2.52× faster |
| normalize | 1,024 elements | 1,864.2 | 738.2 | 2.53× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 3,600.0 | 2.53× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 750.0 | 2.53× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,150.0 | 4,400.0 | 2.53× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,300.0 | 2.54× faster |
| Output reuse: right shift | 512 × 3, int64 | 660.0 | 260.0 | 2.54× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,400.0 | 3,700.0 | 2.54× faster |
| pow | 3 elements | 270.6 | 106.5 | 2.54× faster |
| integer operator.invert | 1,024 elements, int64 | 429.4 | 168.4 | 2.55× faster |
| take | 1,024 elements | 2,455.5 | 962.0 | 2.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,250.0 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,400.0 | 4,450.0 | 2.56× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,050.0 | 1,190.0 | 2.56× faster |
| abs | 3 elements | 234.8 | 91.5 | 2.57× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 565.0 | 220.0 | 2.57× faster |
| atleast 1d | 3 elements | 227.5 | 88.5 | 2.57× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| column stack | 1,024 elements | 2,277.5 | 884.5 | 2.57× faster |
| Output reuse: left shift | 512 × 3, int64 | 670.0 | 260.0 | 2.58× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,550.0 | 599.9 | 2.58× faster |
| nonzero | 3 elements | 381.5 | 147.5 | 2.59× faster |
| absolute | 3 elements | 237.1 | 91.6 | 2.59× faster |
| 3D vector absolute value | pre-existing rows | 236.9 | 91.5 | 2.59× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,540.0 | 980.0 | 2.59× faster |
| negative | 3 elements | 233.3 | 89.8 | 2.60× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,000.0 | 2.60× faster |
| Output reuse: fmin | 8 × 3, float64 | 390.0 | 150.0 | 2.60× faster |
| Output reuse: copysign | 8 × 3, float64 | 390.0 | 150.0 | 2.60× faster |
| atleast 1d | 1,024 elements | 229.0 | 88.0 | 2.60× faster |
| add | 3 elements | 248.3 | 95.4 | 2.60× faster |
| Output reuse: remainder | 8 × 3, float64 | 600.0 | 230.0 | 2.61× faster |
| 2D vector absolute value | pre-existing rows | 236.7 | 90.6 | 2.61× faster |
| logical or | 1,024 elements | 1,003.9 | 383.9 | 2.62× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,200.0 | 2.62× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 5,700.0 | 2.63× faster |
| linspace: dtype=int64 | 512 samples | 4,080.0 | 1,550.0 | 2.63× faster |
| logical xor | 1,024 elements | 911.4 | 345.9 | 2.63× faster |
| atleast 2d | 1,024 elements | 397.0 | 150.5 | 2.64× faster |
| atleast 2d | 3 elements | 401.0 | 152.0 | 2.64× faster |
| reshape | 3 elements | 443.5 | 168.0 | 2.64× faster |
| int64 | scalar 1,024 | 198.0 | 75.0 | 2.64× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 302.5 | 114.5 | 2.64× faster |
| Output reuse: sin | 512 × 3, float64 | 4,550.0 | 1,720.0 | 2.65× faster |
| int64 | scalar 3 | 198.5 | 75.0 | 2.65× faster |
| integer true divide | 1,024 elements, int64 | 1,668.8 | 629.8 | 2.65× faster |
| integer power | 1,024 elements, int64 | 1,294.3 | 486.8 | 2.66× faster |
| integer pow | 1,024 elements, int64 | 1,295.6 | 486.0 | 2.67× faster |
| 2D vector addition | indexed row, tuple as right operand | 511.1 | 191.7 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 799.9 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 799.9 | 300.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| intp | scalar 1,024 | 199.0 | 74.5 | 2.67× faster |
| integer divide | 1,024 elements, int64 | 1,681.1 | 629.3 | 2.67× faster |
| ceil | 3 elements | 229.9 | 86.0 | 2.67× faster |
| Array method: prod | 3 elements | 441.5 | 165.0 | 2.68× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 670.0 | 250.0 | 2.68× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 670.0 | 250.0 | 2.68× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 513.5 | 191.5 | 2.68× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,160.0 | 2,670.0 | 2.68× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 509.3 | 189.9 | 2.68× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,000.0 | 4,100.0 | 2.68× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,150.0 | 800.0 | 2.69× faster |
| arange | 3 elements | 261.6 | 97.3 | 2.69× faster |
| floor | 3 elements | 231.4 | 85.7 | 2.70× faster |
| sinh | 1,024 elements | 4,926.5 | 1,822.0 | 2.70× faster |
| subtract | 3 elements | 247.8 | 91.5 | 2.71× faster |
| integer floor divide | 1,024 elements, int64 | 1,395.9 | 514.7 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,250.0 | 2.72× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 680.0 | 250.0 | 2.72× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 2,350.0 | 2.72× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,550.0 | 2,400.0 | 2.73× faster |
| Array method: min | 3 elements | 376.2 | 137.8 | 2.73× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,750.0 | 5,400.0 | 2.73× faster |
| integer operator.invert | 3 elements, int64 | 245.1 | 89.4 | 2.74× faster |
| 3D vector unary plus | pre-existing rows | 242.0 | 88.2 | 2.74× faster |
| frombuffer.offset | 3 elements | 331.0 | 120.5 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,650.0 | 600.0 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,650.0 | 600.0 | 2.75× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 800.0 | 2.75× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| integer operator.negative | 3 elements, int64 | 246.4 | 89.6 | 2.75× faster |
| integer operator.power | 1,024 elements, int64 | 1,301.5 | 472.2 | 2.76× faster |
| 3D vector addition | indexed row, tuple as right operand | 533.2 | 193.3 | 2.76× faster |
| operator.floordiv | 1,024 elements | 1,406.9 | 509.7 | 2.76× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,200.0 | 4,050.0 | 2.77× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,686.7 | 609.7 | 2.77× faster |
| multiply | 3 elements | 252.4 | 91.2 | 2.77× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,350.0 | 4,100.0 | 2.77× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 534.3 | 192.8 | 2.77× faster |
| integer mod | 1,024 elements, int64 | 1,397.0 | 503.5 | 2.77× faster |
| 2D vector unary plus | pre-existing rows | 244.4 | 88.0 | 2.78× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| Array method: max | 3 elements | 378.4 | 136.2 | 2.78× faster |
| frombuffer.offset | 1,024 elements | 335.5 | 120.5 | 2.78× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,300.0 | 2.79× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,300.0 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,900.0 | 5,700.0 | 2.79× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 533.3 | 191.1 | 2.79× faster |
| integer operator.positive | 3 elements, int64 | 245.9 | 88.1 | 2.79× faster |
| integer remainder | 1,024 elements, int64 | 1,398.0 | 500.5 | 2.79× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 516.4 | 184.8 | 2.79× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 517.2 | 184.9 | 2.80× faster |
| intp | scalar 3 | 208.5 | 74.5 | 2.80× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 506.9 | 181.1 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,700.0 | 5,600.0 | 2.80× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,450.0 | 2,300.0 | 2.80× faster |
| Array method: sum | 1,024 elements | 573.3 | 204.4 | 2.80× faster |
| flip | 3 elements | 352.5 | 125.5 | 2.81× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,900.0 | 2,100.0 | 2.81× faster |
| allclose | 1,024 elements | 11,875.0 | 4,220.5 | 2.81× faster |
| Arguments: reshape copy | 512 × 3, float64 | 985.0 | 350.0 | 2.81× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,800.0 | 2.82× faster |
| sign | 1,024 elements | 942.3 | 334.2 | 2.82× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 505.4 | 179.2 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,800.0 | 5,600.0 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,800.0 | 5,600.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 850.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 850.0 | 2.82× faster |
| 2D vector addition | indexed row, tuple as left operand | 515.7 | 182.5 | 2.83× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,300.0 | 2.83× faster |
| where(condition): 2d | 512 × 2 | 4,245.0 | 1,500.0 | 2.83× faster |
| variable-count repeat | 8 elements, int64, contiguous | 850.0 | 300.0 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 850.0 | 300.0 | 2.83× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 850.0 | 300.0 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 850.0 | 300.0 | 2.83× faster |
| flip | 1,024 elements | 353.0 | 124.5 | 2.84× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 5,000.0 | 2.84× faster |
| Output reuse: var | 512 × 3, float64 | 13,180.0 | 4,640.0 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,350.0 | 5,400.0 | 2.84× faster |
| squeeze | 1 × 3 | 248.0 | 87.0 | 2.85× faster |
| sum method: out | 8 × 4 × 3, float64 | 970.0 | 340.0 | 2.85× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,340.0 | 820.0 | 2.85× faster |
| integer operator.absolute | 3 elements, int64 | 249.2 | 87.3 | 2.85× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| Output reuse: maximum | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Output reuse: greater equal | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| diag | 32 elements | 960.0 | 336.0 | 2.86× faster |
| unravel index | 1,024 elements | 1,961.0 | 684.5 | 2.86× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,500.0 | 5,400.0 | 2.87× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,100.0 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| matmul | 1,024 elements | 895.6 | 311.3 | 2.88× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 4,900.0 | 2.88× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,400.0 | 5,350.0 | 2.88× faster |
| linspace: endpoint=False | 512 samples | 2,850.0 | 990.0 | 2.88× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 720.0 | 250.0 | 2.88× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,050.0 | 2,100.0 | 2.88× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 535.3 | 185.5 | 2.89× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 900.0 | 2.89× faster |
| log2 | 1,024 elements | 3,120.0 | 1,079.5 | 2.89× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 3,700.0 | 2.89× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 541.0 | 187.0 | 2.89× faster |
| log | 1,024 elements | 3,137.5 | 1,083.5 | 2.90× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 420.0 | 145.0 | 2.90× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,500.0 | 5,350.0 | 2.90× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,406.1 | 485.3 | 2.90× faster |
| outer | 1,024 elements | 7,128.0 | 2,458.5 | 2.90× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 529.0 | 182.3 | 2.90× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,000.0 | 3,100.0 | 2.90× faster |
| linalg.norm | 1,024 elements | 1,197.0 | 411.8 | 2.91× faster |
| empty like | 1,024 elements | 329.0 | 113.0 | 2.91× faster |
| 3D vector addition | indexed row, tuple as left operand | 538.4 | 184.6 | 2.92× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,000.0 | 2,050.0 | 2.93× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,000.0 | 2,050.0 | 2.93× faster |
| Output reuse: minimum | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,441.0 | 3,902.5 | 2.93× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,490.0 | 1,530.0 | 2.93× faster |
| array equiv | 1,024 elements | 1,483.5 | 505.5 | 2.93× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 850.0 | 2.94× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 560.0 | 190.0 | 2.95× faster |
| divmod | 3 elements | 587.6 | 199.3 | 2.95× faster |
| array equiv | 3 elements | 1,063.5 | 360.5 | 2.95× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,050.0 | 2.95× faster |
| Output reuse: log | 512 × 3, float64 | 4,520.0 | 1,530.0 | 2.95× faster |
| diagonal | 1 × 3 | 452.5 | 153.0 | 2.96× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 537.1 | 181.4 | 2.96× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,540.0 | 520.0 | 2.96× faster |
| array equal | 3 elements | 888.0 | 299.5 | 2.96× faster |
| log1p | 1,024 elements | 4,855.5 | 1,636.0 | 2.97× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,800.0 | 4,300.0 | 2.98× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,550.0 | 2,200.0 | 2.98× faster |
| array equal | 1,024 elements | 1,319.0 | 443.0 | 2.98× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,250.0 | 4,450.0 | 2.98× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,060.0 | 2,370.0 | 2.98× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,350.0 | 4,480.0 | 2.98× faster |
| Arguments: var correction | 512 × 3, float64 | 13,330.0 | 4,470.0 | 2.98× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,420.0 | 1,480.0 | 2.99× faster |
| 2D vector subtraction | existing row, tuple as right operand | 414.7 | 138.5 | 2.99× faster |
| variable-count repeat | 8 elements, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 500.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 200.0 | 3.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 200.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 200.0 | 3.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 200.0 | 3.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 100.0 | 3.00× faster |
| in-place power | 3 elements | 300.0 | 100.0 | 3.00× faster |
| Arguments: reshape copy | 8 × 3, float64 | 690.0 | 230.0 | 3.00× faster |
| Arguments: index range | 8 × 3, float64 | 1,230.0 | 410.0 | 3.00× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 930.0 | 310.0 | 3.00× faster |
| Output reuse: round | 512 × 3, float64 | 840.0 | 280.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.1 | 2,300.0 | 3.00× faster |
| diagonal | 32 × 32 | 460.5 | 153.0 | 3.01× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,020.0 | 1,335.0 | 3.01× faster |
| 2D vector addition | existing row, tuple as right operand | 424.0 | 140.8 | 3.01× faster |
| 3D vector negation | pre-existing rows | 248.8 | 82.5 | 3.02× faster |
| 2D vector negation | pre-existing rows | 247.4 | 81.7 | 3.03× faster |
| arctan2 | 1,024 elements | 8,658.2 | 2,854.8 | 3.03× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,300.0 | 3.04× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,100.0 | 4,300.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,800.0 | 1,900.0 | 3.05× faster |
| 3D vector addition | pre-existing rows | 261.7 | 85.7 | 3.05× faster |
| Array method: astype | 1,024 elements | 631.5 | 206.6 | 3.06× faster |
| clip | 1,024 elements | 1,958.5 | 638.0 | 3.07× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,150.0 | 3.07× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 423.1 | 137.7 | 3.07× faster |
| sort | 3 elements, non-monotonic | 562.5 | 183.0 | 3.07× faster |
| Output reuse: equal | 8 × 3, float64 | 400.0 | 130.0 | 3.08× faster |
| Output reuse: not equal | 8 × 3, float64 | 400.0 | 130.0 | 3.08× faster |
| Output reuse: less equal | 8 × 3, float64 | 400.0 | 130.0 | 3.08× faster |
| Output reuse: greater | 8 × 3, float64 | 400.0 | 130.0 | 3.08× faster |
| squared distance | 1,024 elements | 1,346.7 | 437.4 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D vector addition | pre-existing rows | 260.7 | 84.3 | 3.09× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,320.0 | 750.0 | 3.09× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,100.0 | 3.10× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,700.0 | 4,100.0 | 3.10× faster |
| Output reuse: std | 512 × 3, float64 | 13,790.0 | 4,450.0 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,800.0 | 580.0 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,900.0 | 1,900.0 | 3.11× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,750.0 | 4,100.0 | 3.11× faster |
| random.rand | 1,024 elements | 3,786.5 | 1,216.5 | 3.11× faster |
| vstack | 1,024 elements | 1,913.5 | 614.5 | 3.11× faster |
| isneginf | 1,024 elements | 1,280.0 | 411.0 | 3.11× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,550.0 | 2,100.0 | 3.12× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,310.0 | 740.0 | 3.12× faster |
| 2D vector addition | existing row, tuple as left operand | 414.2 | 132.6 | 3.12× faster |
| eye | 32 × 32 | 1,000.0 | 320.0 | 3.12× faster |
| 2D vector subtraction | existing row, tuple as left operand | 417.7 | 133.4 | 3.13× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,065.0 | 340.0 | 3.13× faster |
| 3D vector addition | existing row, tuple as right operand | 447.9 | 142.6 | 3.14× faster |
| Output reuse: clip | 8 × 3, float64 | 1,225.0 | 390.0 | 3.14× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,200.0 | 4,200.0 | 3.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 700.0 | 3.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 699.9 | 3.14× faster |
| 3D vector subtraction | pre-existing rows | 260.4 | 82.8 | 3.14× faster |
| trace | 32 × 32 | 715.0 | 227.0 | 3.15× faster |
| Output reuse: less | 8 × 3, float64 | 410.0 | 130.0 | 3.15× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 1,900.0 | 3.16× faster |
| diag | 3 elements | 731.5 | 231.5 | 3.16× faster |
| Array method: any | 3 elements | 746.0 | 236.0 | 3.16× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 710.0 | 3.17× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 441.5 | 139.2 | 3.17× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,190.0 | 690.0 | 3.17× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,810.0 | 570.0 | 3.18× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,260.0 | 710.0 | 3.18× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 423.0 | 132.8 | 3.19× faster |
| 3D vector subtraction | existing row, tuple as right operand | 449.5 | 141.1 | 3.19× faster |
| column stack | 3 elements | 1,283.5 | 402.0 | 3.19× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 250.0 | 3.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 250.0 | 3.20× faster |
| 3D vector component-wise multiplication | pre-existing rows | 261.4 | 81.6 | 3.20× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 409.4 | 127.3 | 3.22× faster |
| Arguments: fromiter count | 512 Python integers | 7,020.0 | 2,180.0 | 3.22× faster |
| Arguments: std correction | 512 × 3, float64 | 13,880.0 | 4,305.0 | 3.22× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,875.0 | 4,300.0 | 3.23× faster |
| Output reuse: logical not | 512 × 3, float64 | 840.0 | 260.0 | 3.23× faster |
| 2D vector subtraction | pre-existing rows | 263.0 | 81.4 | 3.23× faster |
| matmul | 3 elements | 466.0 | 144.1 | 3.23× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 435.8 | 134.7 | 3.24× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 1,050.0 | 3.24× faster |
| 2D vector component-wise multiplication | pre-existing rows | 259.7 | 80.2 | 3.24× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 200.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 650.0 | 200.0 | 3.25× faster |
| 3D vector addition | existing row, tuple as left operand | 437.4 | 134.2 | 3.26× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 422.6 | 129.5 | 3.26× faster |
| rollaxis | 16 × 64 | 512.5 | 157.0 | 3.26× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,570.0 | 480.0 | 3.27× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,105.0 | 4,310.0 | 3.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,100.0 | 3.27× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,540.0 | 470.0 | 3.28× faster |
| Arguments: index tuple | 8 × 3, float64 | 920.0 | 280.0 | 3.29× faster |
| eye | 2 × 2 | 710.0 | 216.0 | 3.29× faster |
| 3D vector subtraction | existing row, tuple as left operand | 445.5 | 135.4 | 3.29× faster |
| linalg.det | 32 × 32 | 6,390.4 | 1,941.4 | 3.29× faster |
| determinant | 32 × 32 | 6,389.5 | 1,936.8 | 3.30× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,200.0 | 4,000.0 | 3.30× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,900.0 | 3,900.0 | 3.31× faster |
| vstack | 3 elements | 1,357.0 | 409.5 | 3.31× faster |
| random.rand | 3 elements | 406.0 | 122.5 | 3.31× faster |
| Arguments: searchsorted right | 8 elements | 630.0 | 190.0 | 3.32× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 436.2 | 131.3 | 3.32× faster |
| integer divide | 3 elements, int64 | 529.0 | 159.2 | 3.32× faster |
| fromiter | 1,024 elements | 13,609.0 | 4,094.5 | 3.32× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 6,100.0 | 3.33× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,990.0 | 2,100.0 | 3.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 450.0 | 3.33× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| Output reuse: positive | 512 × 3, float64 | 800.0 | 240.0 | 3.33× faster |
| integer true divide | 3 elements, int64 | 530.8 | 159.1 | 3.34× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,050.0 | 6,000.0 | 3.34× faster |
| operator.matmul | 1,024 elements | 930.0 | 278.0 | 3.35× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,350.0 | 1,000.0 | 3.35× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 435.8 | 129.6 | 3.36× faster |
| cumprod | 1,024 elements | 4,269.1 | 1,266.3 | 3.37× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| count nonzero | 1,024 elements | 582.5 | 172.5 | 3.38× faster |
| Arguments: take clip | 8 × 3, float64 | 710.0 | 210.0 | 3.38× faster |
| repeat | 1,024 elements | 1,728.5 | 511.0 | 3.38× faster |
| dot | 1,024 elements | 818.0 | 240.8 | 3.40× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| trace | 1 × 3 | 708.5 | 208.0 | 3.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| Arguments: unique equal nan | 512 elements | 7,730.0 | 2,260.0 | 3.42× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,200.0 | 3,850.0 | 3.43× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 700.0 | 3.43× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,235.0 | 360.0 | 3.43× faster |
| random.uniform | 1,024 elements | 4,636.5 | 1,351.5 | 3.43× faster |
| positive | 1,024 elements | 630.0 | 183.1 | 3.44× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| rollaxis | 1 × 3 | 517.0 | 150.0 | 3.45× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,450.0 | 1,000.0 | 3.45× faster |
| Output reuse: mean | 512 × 3, float64 | 5,250.0 | 1,520.0 | 3.45× faster |
| Output reuse: hypot | 8 × 3, float64 | 450.0 | 130.0 | 3.46× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 450.0 | 130.0 | 3.46× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,950.0 | 850.0 | 3.47× faster |
| diff | 3 elements | 1,264.0 | 362.5 | 3.49× faster |
| diff | 1,024 elements | 1,552.5 | 444.5 | 3.49× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise xor | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place left shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place right shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 480.0 | 3.50× faster |
| Arguments: index tuple | 512 × 3, float64 | 950.0 | 270.0 | 3.52× faster |
| inner | 1,024 elements | 963.5 | 273.5 | 3.52× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,230.0 | 1,200.0 | 3.52× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,270.0 | 360.0 | 3.53× faster |
| sin | 1,024 elements | 4,095.9 | 1,159.0 | 3.53× faster |
| vecdot | 3 elements | 436.5 | 123.5 | 3.53× faster |
| cross | 1,024 × 3 | 16,788.0 | 4,744.4 | 3.54× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,930.0 | 540.0 | 3.57× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,940.0 | 1,100.0 | 3.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,000.0 | 3.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,000.0 | 3.60× faster |
| Output reuse: right shift | 8 × 3, int64 | 450.0 | 125.0 | 3.60× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 2,550.0 | 3.61× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 2,600.0 | 3.62× faster |
| meshgrid | two 32-element vectors | 7,002.0 | 1,936.5 | 3.62× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,450.0 | 400.0 | 3.62× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 1,100.0 | 3.64× faster |
| all | 1,024 elements | 1,556.7 | 427.7 | 3.64× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,500.0 | 960.0 | 3.65× faster |
| Arguments: take wrap | 8 × 3, float64 | 730.0 | 200.0 | 3.65× faster |
| ravel multi index | 3 elements | 622.0 | 170.0 | 3.66× faster |
| Output reuse: prod | 512 × 3, float64 | 3,880.0 | 1,060.0 | 3.66× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,760.0 | 480.0 | 3.67× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,760.0 | 480.0 | 3.67× faster |
| arcsinh | 1,024 elements | 6,713.0 | 1,826.5 | 3.68× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 460.0 | 125.0 | 3.68× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,950.0 | 800.0 | 3.69× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,900.0 | 1,600.0 | 3.69× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,900.0 | 1,600.0 | 3.69× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,810.0 | 2,660.0 | 3.69× faster |
| squared length | 1,024 elements | 853.1 | 231.3 | 3.69× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,636.0 | 5,311.6 | 3.70× faster |
| Array protocol: iter | 3 int64 elements | 388.7 | 105.1 | 3.70× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,550.0 | 2,850.0 | 3.70× faster |
| Array protocol: iter | 1,024 int64 elements | 19,391.0 | 5,237.2 | 3.70× faster |
| broadcast arrays | 1,024 elements | 820.5 | 221.5 | 3.70× faster |
| Arguments: astype dtype | 512 × 3, float64 | 890.0 | 240.0 | 3.71× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,600.0 | 700.0 | 3.71× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,344.2 | 360.9 | 3.72× faster |
| distance | 1,024 elements | 1,785.4 | 477.8 | 3.74× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,500.0 | 2,800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 750.0 | 200.0 | 3.75× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 450.0 | 120.0 | 3.75× faster |
| Output reuse: left shift | 8 × 3, int64 | 450.0 | 120.0 | 3.75× faster |
| take | 3 elements | 622.5 | 165.5 | 3.76× faster |
| Output reuse: argmin | 8 × 3, float64 | 640.0 | 170.0 | 3.76× faster |
| stack | 1,024 elements | 1,879.1 | 498.7 | 3.77× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 446.2 | 117.8 | 3.79× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 269.0 | 71.0 | 3.79× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,510.0 | 1,450.0 | 3.80× faster |
| Output reuse: argmax | 8 × 3, float64 | 665.0 | 175.0 | 3.80× faster |
| flatnonzero | 3 elements | 748.5 | 196.5 | 3.81× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,365.0 | 1,670.0 | 3.81× faster |
| moveaxis | 1 × 3 | 1,721.5 | 451.5 | 3.81× faster |
| moveaxis | 16 × 64 | 1,715.0 | 449.5 | 3.82× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,100.0 | 3.82× faster |
| integer operator.matmul | 3 elements, int64 | 471.2 | 123.3 | 3.82× faster |
| integer operator.true divide | 3 elements, int64 | 539.4 | 141.0 | 3.83× faster |
| broadcast arrays | 3 elements | 827.5 | 216.0 | 3.83× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,270.0 | 330.0 | 3.85× faster |
| isposinf | 1,024 elements | 1,599.5 | 415.5 | 3.85× faster |
| Array protocol: repr | 1,024 int64 elements | 15,780.0 | 4,091.8 | 3.86× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 700.0 | 3.86× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,660.0 | 430.0 | 3.86× faster |
| rad2deg | 1,024 elements | 1,196.7 | 309.9 | 3.86× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,550.0 | 400.0 | 3.88× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 2,500.0 | 3.88× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,320.0 | 340.0 | 3.88× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 900.0 | 3.89× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 900.0 | 3.89× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 900.0 | 3.89× faster |
| Arguments: take clip | 512 × 3, float64 | 3,700.0 | 950.0 | 3.89× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,870.0 | 480.0 | 3.90× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,150.0 | 550.0 | 3.91× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 860.0 | 220.0 | 3.91× faster |
| degrees | 1,024 elements | 1,196.7 | 306.0 | 3.91× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,350.0 | 600.0 | 3.92× faster |
| identity | 32 × 32 | 1,343.5 | 342.5 | 3.92× faster |
| argmax | 1,024 elements | 1,200.5 | 306.0 | 3.92× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,150.0 | 800.0 | 3.94× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,850.0 | 2,500.0 | 3.94× faster |
| Output reuse: stack | 8 × 3, float64 | 1,620.0 | 410.0 | 3.95× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,620.0 | 410.0 | 3.95× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 870.0 | 220.0 | 3.95× faster |
| interp.unordered | 3 elements | 641.5 | 160.5 | 4.00× faster |
| ix  | 1,024 elements | 1,453.1 | 363.4 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 350.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 200.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 200.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 200.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 350.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 800.0 | 200.0 | 4.00× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 800.0 | 200.0 | 4.00× faster |
| full like | 3 elements | 621.0 | 155.0 | 4.01× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,330.0 | 1,320.0 | 4.04× faster |
| Arguments: full like shape | 8 × 3, float64 | 810.0 | 200.0 | 4.05× faster |
| unique: return index | 512 elements | 13,215.0 | 3,255.0 | 4.06× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,050.0 | 750.0 | 4.07× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,415.0 | 1,330.0 | 4.07× faster |
| around | 1,024 elements | 876.0 | 215.0 | 4.07× faster |
| interp.unordered | 1,024 elements | 43,142.0 | 10,585.5 | 4.08× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 775.0 | 190.0 | 4.08× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,580.0 | 385.0 | 4.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 900.0 | 4.11× faster |
| broadcast shapes | 3 elements | 804.0 | 195.5 | 4.11× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 850.0 | 4.12× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 750.0 | 4.13× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,100.0 | 750.0 | 4.13× faster |
| sin out | 512 elements | 2,730.0 | 660.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,450.0 | 350.0 | 4.14× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,160.0 | 280.0 | 4.14× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,160.0 | 280.0 | 4.14× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 580.0 | 140.0 | 4.14× faster |
| full | 3 elements | 479.0 | 115.5 | 4.15× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 600.0 | 4.17× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| interp | 3 elements | 662.5 | 159.0 | 4.17× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,800.0 | 3,300.0 | 4.18× faster |
| ix  | 3 elements | 1,474.8 | 351.5 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| Arguments: ones like shape | 8 × 3, float64 | 840.0 | 200.0 | 4.20× faster |
| where | 3 elements | 494.5 | 117.7 | 4.20× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| broadcast shapes | 1,024 elements | 822.0 | 195.0 | 4.22× faster |
| ptp | 1,024 elements | 1,534.5 | 364.0 | 4.22× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,100.0 | 260.0 | 4.23× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,780.0 | 420.0 | 4.24× faster |
| hypot | 1,024 elements | 3,027.3 | 713.6 | 4.24× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 850.0 | 200.0 | 4.25× faster |
| cumsum | 1,024 elements | 4,265.5 | 1,001.5 | 4.26× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 750.0 | 4.27× faster |
| vecdot | 1,024 elements | 885.5 | 207.5 | 4.27× faster |
| identity | 2 × 2 | 1,028.0 | 240.5 | 4.27× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| repeat | 3 elements | 567.5 | 132.0 | 4.30× faster |
| Array method: sum | 3 elements | 371.6 | 86.3 | 4.31× faster |
| searchsorted | 3 elements | 589.5 | 136.5 | 4.32× faster |
| stack | 3 elements | 1,344.0 | 311.2 | 4.32× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,170.0 | 500.0 | 4.34× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 850.0 | 4.35× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| expand dims | 3 elements | 1,047.5 | 240.0 | 4.36× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,750.0 | 400.0 | 4.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| log10 | 1,024 elements | 4,710.0 | 1,073.5 | 4.39× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,110.0 | 480.0 | 4.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,200.0 | 500.0 | 4.40× faster |
| Array protocol: contains | 1,024 int64 elements | 1,146.8 | 260.1 | 4.41× faster |
| Array method: mean | 1,024 elements | 1,577.0 | 356.5 | 4.42× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D vector cross product | pre-existing rows | 312.9 | 70.3 | 4.45× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,830.0 | 1,530.0 | 4.46× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,040.0 | 6,950.0 | 4.47× faster |
| round | 1,024 elements | 814.2 | 182.0 | 4.47× faster |
| argmin | 3 elements | 661.5 | 147.5 | 4.48× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,750.0 | 390.0 | 4.49× faster |
| expand dims | 1,024 elements | 1,054.5 | 234.5 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,350.0 | 300.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,350.0 | 300.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,350.0 | 300.0 | 4.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 600.0 | 4.50× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 3,000.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 400.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 900.0 | 200.0 | 4.50× faster |
| operator.matmul | 3 elements | 489.0 | 108.5 | 4.51× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,080.0 | 460.0 | 4.52× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,520.0 | 6,895.0 | 4.57× faster |
| nansum | 1,024 elements, finite/NaN | 4,367.0 | 945.5 | 4.62× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,800.0 | 6,005.0 | 4.63× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,760.0 | 380.0 | 4.63× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,670.0 | 360.0 | 4.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,405.0 | 300.0 | 4.68× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,580.0 | 550.0 | 4.69× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,550.0 | 330.0 | 4.70× faster |
| Array method: all | 3 elements | 645.1 | 136.9 | 4.71× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 550.0 | 4.73× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 550.0 | 4.73× faster |
| hstack | 1,024 elements | 1,470.2 | 310.2 | 4.74× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,570.0 | 540.0 | 4.76× faster |
| ravel multi index | 1,024 elements | 3,660.0 | 767.0 | 4.77× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,150.0 | 450.0 | 4.78× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 500.0 | 4.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 500.0 | 4.80× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,565.0 | 5,940.0 | 4.81× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,920.0 | 2,060.0 | 4.82× faster |
| fabs | 1,024 elements | 1,527.0 | 317.0 | 4.82× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,640.0 | 340.0 | 4.82× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| std | 1,024 elements | 5,953.0 | 1,231.0 | 4.84× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,890.0 | 2,045.0 | 4.84× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,190.0 | 450.0 | 4.87× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,400.0 | 1,100.0 | 4.91× faster |
| argmax | 3 elements | 666.0 | 135.5 | 4.92× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,200.0 | 850.0 | 4.94× faster |
| broadcast to | 3 elements | 1,452.5 | 291.5 | 4.98× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,000.0 | 200.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,000.0 | 200.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,500.0 | 1,100.0 | 5.00× faster |
| in-place floor divide | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place mod | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place right shift | 3 elements | 500.0 | 100.0 | 5.00× faster |
| inner | 3 elements | 528.0 | 105.5 | 5.00× faster |
| broadcast to | 1,024 elements | 1,460.0 | 290.5 | 5.03× faster |
| Output reuse: stack | 512 × 3, float64 | 4,480.0 | 890.0 | 5.03× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,460.0 | 290.0 | 5.03× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,195.0 | 5,000.0 | 5.04× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,180.0 | 4,990.0 | 5.05× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,465.0 | 290.0 | 5.05× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,750.0 | 940.0 | 5.05× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,575.0 | 310.0 | 5.08× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,050.0 | 600.0 | 5.08× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,050.0 | 600.0 | 5.08× faster |
| sum | 1,024 elements | 1,082.1 | 211.9 | 5.11× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,800.0 | 2,700.0 | 5.11× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,800.0 | 2,700.0 | 5.11× faster |
| argsort | 3 elements, non-monotonic | 765.5 | 149.5 | 5.12× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,920.0 | 570.0 | 5.12× faster |
| zeros like | 1,024 elements | 854.0 | 166.3 | 5.14× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,700.0 | 5.15× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,700.0 | 5.15× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 600.0 | 5.17× faster |
| nonzero | 1,024 elements | 2,958.5 | 570.0 | 5.19× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| Output reuse: amax | 8 × 3, float64 | 1,300.0 | 250.0 | 5.20× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,610.0 | 1,460.0 | 5.21× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,100.0 | 2,700.0 | 5.22× faster |
| zeros like: dtype=int | 512 elements | 890.0 | 170.0 | 5.24× faster |
| zeros like: dtype=float | 512 elements | 890.0 | 170.0 | 5.24× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,500.0 | 1,050.0 | 5.24× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,100.0 | 400.0 | 5.25× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,100.0 | 400.0 | 5.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,150.0 | 600.0 | 5.25× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,200.0 | 800.0 | 5.25× faster |
| Output reuse: round | 8 × 3, float64 | 630.0 | 120.0 | 5.25× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,085.0 | 4,950.0 | 5.27× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,120.0 | 4,955.0 | 5.27× faster |
| amax | 1,024 elements | 971.1 | 184.2 | 5.27× faster |
| amin | 1,024 elements | 971.5 | 184.2 | 5.27× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,330.0 | 630.0 | 5.29× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,565.0 | 5,025.0 | 5.29× faster |
| meshgrid | two 3-element vectors | 6,358.0 | 1,202.0 | 5.29× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,335.0 | 630.0 | 5.29× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,800.0 | 2,600.0 | 5.31× faster |
| array | 1,024 elements | 21,003.5 | 3,940.7 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,600.0 | 300.0 | 5.33× faster |
| array split | 3 elements | 3,261.5 | 611.5 | 5.33× faster |
| dot | 3 elements | 388.3 | 72.8 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,735.0 | 5,010.0 | 5.34× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,450.0 | 2,700.0 | 5.35× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,450.0 | 2,700.0 | 5.35× faster |
| Array method: any | 1,024 elements | 1,255.0 | 234.0 | 5.36× faster |
| 2D vector dot product | pre-existing rows | 385.6 | 71.8 | 5.37× faster |
| around | 3 elements | 671.5 | 125.0 | 5.37× faster |
| flatnonzero | 1,024 elements | 3,353.5 | 622.0 | 5.39× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| array split | 1,024 elements | 3,852.5 | 712.5 | 5.41× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,500.0 | 830.0 | 5.42× faster |
| 3D vector dot product | pre-existing rows | 397.0 | 73.2 | 5.42× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,755.0 | 690.0 | 5.44× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,105.0 | 4,980.0 | 5.44× faster |
| interp | 1,024 elements | 4,787.5 | 879.5 | 5.44× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,115.0 | 4,970.0 | 5.46× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 950.0 | 5.47× faster |
| split | 1,024 elements | 4,276.0 | 779.0 | 5.49× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,500.0 | 1,000.0 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 600.0 | 5.50× faster |
| split | 3 elements | 3,660.0 | 661.0 | 5.54× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 2,600.0 | 5.54× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 900.0 | 5.56× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,600.0 | 5.58× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,600.0 | 5.58× faster |
| argwhere | 1,024 elements | 3,950.1 | 701.9 | 5.63× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,365.0 | 420.0 | 5.63× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,695.0 | 300.0 | 5.65× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,700.0 | 2,600.0 | 5.65× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 900.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| argmin | 1,024 elements | 1,188.5 | 209.0 | 5.69× faster |
| zeros like: dtype=int | 8 elements | 740.0 | 130.0 | 5.69× faster |
| zeros like: dtype=bool | 8 elements | 740.0 | 130.0 | 5.69× faster |
| Output reuse: amin | 8 × 3, float64 | 1,310.0 | 230.0 | 5.70× faster |
| deg2rad | 1,024 elements | 1,195.3 | 209.4 | 5.71× faster |
| radians | 1,024 elements | 1,195.4 | 209.1 | 5.72× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,320.0 | 580.0 | 5.72× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,890.0 | 330.0 | 5.73× faster |
| Array method: mean | 3 elements | 1,342.0 | 233.5 | 5.75× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,875.0 | 500.0 | 5.75× faster |
| bincount | 1,024 elements | 1,535.0 | 263.5 | 5.83× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,250.0 | 900.0 | 5.83× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,250.0 | 900.0 | 5.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 600.0 | 5.83× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 900.0 | 5.89× faster |
| Output reuse: radians | 512 × 3, float64 | 1,650.0 | 280.0 | 5.89× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 600.0 | 6.00× faster |
| zeros like: dtype=bool | 512 elements | 810.0 | 135.0 | 6.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,800.0 | 300.0 | 6.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 1,000.0 | 6.00× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,970.0 | 1,315.0 | 6.06× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,610.0 | 430.0 | 6.07× faster |
| Output reuse: logical xor | 8 × 3, float64 | 915.0 | 150.0 | 6.10× faster |
| searchsorted | 1,024 elements | 9,646.5 | 1,580.5 | 6.10× faster |
| Output reuse: logical and | 8 × 3, float64 | 920.0 | 150.0 | 6.13× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,915.0 | 3,400.0 | 6.15× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 600.0 | 6.17× faster |
| round | 3 elements | 605.2 | 97.8 | 6.19× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,550.0 | 410.0 | 6.22× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,240.0 | 360.0 | 6.22× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,120.0 | 180.0 | 6.22× faster |
| zeros like: dtype=float | 8 elements | 750.0 | 120.0 | 6.25× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,500.0 | 400.0 | 6.25× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,440.0 | 230.0 | 6.26× faster |
| ones like | 3 elements | 748.5 | 119.5 | 6.26× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,260.0 | 360.0 | 6.28× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,650.0 | 1,215.0 | 6.30× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,150.0 | 500.0 | 6.30× faster |
| ones | 3 elements | 525.4 | 82.8 | 6.35× faster |
| Arguments: unique options | 512 elements | 20,815.0 | 3,265.0 | 6.38× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| random.randint | 1,024 elements | 8,087.0 | 1,258.5 | 6.43× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,030.0 | 160.0 | 6.44× faster |
| unique: return index | 8 elements | 2,665.0 | 410.0 | 6.50× faster |
| Output reuse: prod | 8 × 3, float64 | 1,170.0 | 180.0 | 6.50× faster |
| Arguments: interp period | 8 elements | 5,815.0 | 890.0 | 6.53× faster |
| Output reuse: logical or | 8 × 3, float64 | 920.0 | 140.0 | 6.57× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 500.0 | 6.60× faster |
| squared length | 3 elements | 420.4 | 63.4 | 6.63× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,650.0 | 700.0 | 6.64× faster |
| 3D vector squared length | pre-existing rows | 423.9 | 63.3 | 6.70× faster |
| prod | 3 elements | 881.0 | 131.5 | 6.70× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 700.0 | 6.71× faster |
| Output reuse: sum | 8 × 3, float64 | 1,210.0 | 180.0 | 6.72× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| diagflat | 32 elements | 2,541.0 | 375.0 | 6.78× faster |
| 2D vector squared length | pre-existing rows | 423.3 | 62.0 | 6.83× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,695.0 | 2,280.0 | 6.88× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,790.0 | 260.0 | 6.88× faster |
| Output reuse: take | 8 × 3, float64 | 1,000.0 | 145.0 | 6.90× faster |
| mean | 1,024 elements | 1,830.5 | 265.0 | 6.91× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,677.0 | 1,979.0 | 6.91× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,710.0 | 390.0 | 6.95× faster |
| cumsum | 3 elements | 876.5 | 126.0 | 6.96× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 600.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 600.0 | 7.00× faster |
| ptp | 3 elements | 1,358.0 | 194.0 | 7.00× faster |
| isneginf | 3 elements | 835.5 | 118.5 | 7.05× faster |
| random.uniform | 3 elements | 1,071.5 | 150.0 | 7.14× faster |
| tile | 1,024 elements | 2,224.0 | 311.0 | 7.15× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,150.0 | 300.0 | 7.17× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 500.0 | 7.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,600.0 | 500.0 | 7.20× faster |
| Output reuse: all | 8 × 3, float64 | 1,225.0 | 170.0 | 7.21× faster |
| outer | 3 elements | 1,235.5 | 169.0 | 7.31× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,100.0 | 150.0 | 7.33× faster |
| interp.periodic | 3 elements | 5,626.0 | 765.0 | 7.35× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,800.0 | 1,600.0 | 7.38× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,850.0 | 1,600.0 | 7.41× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 700.0 | 7.43× faster |
| Arguments: index memoryview | 8 × 3, float64 | 970.0 | 130.0 | 7.46× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,280.0 | 305.0 | 7.48× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,215.0 | 160.0 | 7.59× faster |
| zeros like | 3 elements | 682.5 | 89.8 | 7.60× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,775.0 | 1,670.0 | 7.65× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,430.0 | 1,610.0 | 7.72× faster |
| Output reuse: isneginf | 8 × 3, float64 | 850.0 | 110.0 | 7.73× faster |
| any | 3 elements | 1,164.0 | 150.5 | 7.73× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| Output reuse: any | 8 × 3, float64 | 1,240.0 | 160.0 | 7.75× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,415.0 | 1,600.0 | 7.76× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,020.0 | 130.0 | 7.85× faster |
| hstack | 3 elements | 969.0 | 123.3 | 7.86× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,620.0 | 330.0 | 7.94× faster |
| clip | 3 elements | 1,188.4 | 149.3 | 7.96× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,570.0 | 320.0 | 8.03× faster |
| diagflat | 3 elements | 2,233.0 | 278.0 | 8.03× faster |
| linspace: dtype=int64 | 8 samples | 3,220.0 | 400.0 | 8.05× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,900.0 | 360.0 | 8.06× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,300.0 | 160.0 | 8.12× faster |
| isposinf | 3 elements | 1,008.5 | 124.0 | 8.13× faster |
| linspace: dtype=float64 | 8 samples | 2,780.0 | 340.0 | 8.18× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 300.0 | 8.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 300.0 | 8.33× faster |
| Output reuse: take | 512 × 3, float64 | 3,440.0 | 410.0 | 8.39× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,180.0 | 140.0 | 8.43× faster |
| cumprod | 3 elements | 816.3 | 96.8 | 8.43× faster |
| indices | 2 × 2 | 1,515.0 | 178.0 | 8.51× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,150.0 | 600.0 | 8.58× faster |
| amin | 3 elements | 846.8 | 98.3 | 8.61× faster |
| amax | 3 elements | 851.7 | 98.5 | 8.65× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,500.0 | 400.0 | 8.75× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,750.0 | 200.0 | 8.75× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,110.0 | 240.0 | 8.79× faster |
| 3D vector squared distance | pre-existing rows | 668.5 | 75.0 | 8.91× faster |
| linspace: dtype=bool | 8 samples | 2,960.0 | 330.0 | 8.97× faster |
| squared distance | 3 elements | 677.0 | 75.3 | 8.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,800.0 | 200.0 | 9.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,650.0 | 400.0 | 9.12× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,205.0 | 240.0 | 9.19× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,750.0 | 190.0 | 9.21× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,450.0 | 700.0 | 9.21× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 700.0 | 9.29× faster |
| 2D vector squared distance | pre-existing rows | 670.2 | 72.0 | 9.31× faster |
| linspace: retstep=True | 8 samples | 2,610.0 | 280.0 | 9.32× faster |
| distance | 3 elements | 1,061.2 | 113.8 | 9.33× faster |
| roll | 1,024 elements | 3,882.5 | 416.0 | 9.33× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,550.0 | 700.0 | 9.36× faster |
| linspace | 1,024 elements | 3,157.1 | 336.6 | 9.38× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,275.0 | 1,410.0 | 9.41× faster |
| Output reuse: any | 512 × 3, float64 | 4,340.0 | 460.0 | 9.43× faster |
| sum | 3 elements | 882.4 | 93.3 | 9.46× faster |
| 3D vector distance | pre-existing rows | 1,071.6 | 113.0 | 9.48× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 200.0 | 9.50× faster |
| linspace: endpoint=False | 8 samples | 2,390.0 | 250.0 | 9.56× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,200.0 | 230.0 | 9.57× faster |
| 2D vector distance | pre-existing rows | 1,064.9 | 111.2 | 9.58× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,070.0 | 110.0 | 9.73× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| 3D vector length (norm) | pre-existing rows | 770.3 | 77.7 | 9.91× faster |
| linalg.norm | 3 elements | 773.8 | 77.4 | 10.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 250.0 | 10.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 700.0 | 10.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 200.0 | 10.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.1 | 700.0 | 10.00× faster |
| Output reuse: all | 512 × 3, float64 | 4,630.0 | 460.0 | 10.07× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,350.0 | 330.0 | 10.15× faster |
| 2D vector length (norm) | pre-existing rows | 768.9 | 75.3 | 10.21× faster |
| determinant | 3 × 3 | 1,385.9 | 134.5 | 10.30× faster |
| nansum | 3 elements, finite/NaN | 2,202.5 | 212.5 | 10.36× faster |
| linalg.det | 3 × 3 | 1,408.8 | 134.1 | 10.51× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,910.0 | 740.0 | 10.69× faster |
| mean | 3 elements | 1,578.0 | 145.0 | 10.88× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,750.0 | 160.0 | 10.94× faster |
| all | 3 elements | 1,068.9 | 97.3 | 10.99× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 200.0 | 11.00× faster |
| any | 1,024 elements | 1,646.5 | 149.5 | 11.01× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,890.0 | 170.0 | 11.12× faster |
| random.randint | 3 elements | 2,348.5 | 210.5 | 11.16× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 600.0 | 11.50× faster |
| Output reuse: mean | 8 × 3, float64 | 2,230.0 | 190.0 | 11.74× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,530.0 | 130.0 | 11.77× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,150.0 | 500.0 | 12.30× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,340.0 | 1,080.0 | 12.35× faster |
| Output reuse: var | 8 × 3, float64 | 5,240.0 | 420.0 | 12.48× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 200.0 | 12.50× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,900.0 | 150.0 | 12.67× faster |
| unique: return counts | 8 elements | 4,830.0 | 380.0 | 12.71× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 500.0 | 12.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 500.0 | 12.80× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,685.0 | 2,080.0 | 12.83× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,700.0 | 2,080.0 | 12.84× faster |
| tile | 3 elements | 1,698.5 | 131.5 | 12.92× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 500.0 | 13.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 500.0 | 13.00× faster |
| nanmax | 3 elements, finite/NaN | 1,583.5 | 121.5 | 13.03× faster |
| nanmin | 3 elements, finite/NaN | 1,596.0 | 122.0 | 13.08× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,090.0 | 2,060.0 | 13.15× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,770.0 | 890.0 | 13.22× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,115.0 | 2,050.0 | 13.23× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,350.0 | 400.0 | 13.38× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,700.0 | 500.0 | 13.40× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,400.0 | 400.0 | 13.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 200.0 | 13.50× faster |
| normalize | 3 elements | 1,190.4 | 87.0 | 13.68× faster |
| Output reuse: std | 8 × 3, float64 | 5,515.0 | 400.0 | 13.79× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 500.0 | 13.80× faster |
| 3D vector normalization | pre-existing rows | 1,209.4 | 87.4 | 13.84× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,630.0 | 190.0 | 13.84× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,950.0 | 500.0 | 13.90× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,000.0 | 500.0 | 14.00× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,295.0 | 590.0 | 14.06× faster |
| 2D vector normalization | pre-existing rows | 1,214.6 | 85.4 | 14.22× faster |
| argwhere | 3 elements | 1,350.3 | 94.7 | 14.26× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,850.0 | 400.0 | 14.62× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 400.0 | 14.75× faster |
| roll | 3 elements | 3,515.0 | 238.0 | 14.77× faster |
| Array protocol: contains | 3 int64 elements | 883.6 | 59.6 | 14.83× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 399.9 | 15.00× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,050.0 | 400.0 | 15.12× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,600.0 | 1,950.0 | 15.18× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,330.0 | 480.0 | 15.27× faster |
| random.seed | seed value | 1,423.5 | 93.0 | 15.31× faster |
| linspace | 3 elements | 2,445.1 | 157.0 | 15.57× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,855.0 | 1,580.0 | 15.73× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,310.0 | 1,910.0 | 15.87× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,045.0 | 1,570.0 | 15.95× faster |
| Arguments: unique options | 8 elements | 8,295.0 | 510.0 | 16.26× faster |
| Arguments: unique equal nan | 8 elements | 4,710.0 | 285.0 | 16.53× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,525.0 | 1,535.0 | 16.63× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,495.0 | 150.0 | 16.63× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,750.0 | 1,530.0 | 16.83× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,330.0 | 430.0 | 17.05× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,165.0 | 1,945.0 | 17.05× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,460.0 | 320.0 | 17.06× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 350.0 | 17.14× faster |
| Arguments: var correction | 8 × 3, float64 | 5,330.0 | 310.0 | 17.19× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,615.0 | 1,920.0 | 17.51× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,310.0 | 280.0 | 18.96× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,695.0 | 300.0 | 18.98× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,595.0 | 290.0 | 19.29× faster |
| Arguments: std correction | 8 × 3, float64 | 5,620.0 | 290.0 | 19.38× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,110.0 | 820.0 | 22.09× faster |
| std | 3 elements | 4,992.0 | 197.5 | 25.28× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,305.0 | 640.0 | 27.04× faster |
| unique | 1,024 elements | 12,320.5 | 432.3 | 28.50× faster |
| isclose | 3 elements | 8,022.0 | 247.5 | 32.41× faster |
| unique | 3 elements | 6,200.0 | 185.9 | 33.35× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 186,065.0 | 5,220.0 | 35.64× faster |
| unique: axis=0, return counts | 512 × 2 | 135,600.0 | 3,785.0 | 35.83× faster |
| unique: axis=0, return index | 8 × 2 | 13,905.0 | 380.0 | 36.59× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,610.0 | 510.0 | 38.45× faster |
| unique: axis=0, return counts | 8 × 2 | 15,925.0 | 405.0 | 39.32× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 152,635.0 | 3,750.0 | 40.70× faster |
| unique: axis=0, return index | 512 × 2 | 144,945.0 | 3,460.0 | 41.89× faster |
| allclose | 3 elements | 9,131.5 | 170.0 | 53.71× faster |
| 3D vector cross product | pre-existing rows | 9,776.0 | 92.5 | 105.69× faster |
| cross | 3 elements | 9,902.5 | 92.3 | 107.29× faster |
| Array protocol: repr | 3 int64 elements | 11,226.0 | 81.9 | 137.07× faster |
| coplanar | 4 points | 12,141.5 | 63.5 | 191.20× faster |
| coplanar | 1,024 points | 778,023.5 | 986.0 | 789.07× faster |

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

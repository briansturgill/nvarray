# nvarray full benchmark (arm64, windows)

**2026-12-16 11:25 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1987/1997**
Median nvarray vs NumPy: **2.98× faster** · Average nvarray vs NumPy: **4.76× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: invert **NumPy wins** | 512 × 3, int64 | 460.0 | 1,405.0 | 3.05× slower |
| bitwise invert **NumPy wins** | 1,024 elements | 436.8 | 894.9 | 2.05× slower |
| integer operator.invert **NumPy wins** | 1,024 elements, int64 | 445.4 | 911.5 | 2.05× slower |
| bitwise not **NumPy wins** | 1,024 elements | 438.1 | 895.2 | 2.04× slower |
| invert **NumPy wins** | 1,024 elements | 440.8 | 892.8 | 2.03× slower |
| asarray **NumPy wins** | 1,024 elements | 78.5 | 82.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 76.5 | 79.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 77.0 | 80.0 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 78.5 | 81.5 | 1.04× slower |
| Arguments: array copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Array protocol: len | 3 int64 elements | 51.2 | 51.1 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 51.6 | 51.2 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 197.8 | 192.3 | 1.03× faster |
| Array method: tobytes | 3 elements | 81.3 | 77.3 | 1.05× faster |
| Arguments: array copy | 8 × 3, float64 | 100.0 | 95.0 | 1.05× faster |
| Array method: tolist | 3 elements | 100.5 | 92.8 | 1.08× faster |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 55,447.0 | 48,973.0 | 1.13× faster |
| Array method: reshape | 1,024 elements | 137.4 | 120.9 | 1.14× faster |
| Array method: tolist | 1,024 elements | 11,664.5 | 10,163.5 | 1.15× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 49,842.0 | 43,424.0 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 206.7 | 178.0 | 1.16× faster |
| integer maximum | 1,024 elements, int64 | 535.6 | 456.1 | 1.17× faster |
| Array method: transpose | 1,024 elements | 171.5 | 146.0 | 1.17× faster |
| Output reuse: isfinite | 512 × 3, float64 | 420.0 | 350.0 | 1.20× faster |
| Array method: transpose | 3 elements | 176.0 | 144.5 | 1.22× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,438.9 | 1,169.6 | 1.23× faster |
| Array method: reshape | 3 elements | 136.6 | 110.8 | 1.23× faster |
| Array method: tolist.rows | 3 × 3 float64 | 155.5 | 125.5 | 1.24× faster |
| Output reuse: isnan | 512 × 3, float64 | 440.0 | 345.0 | 1.28× faster |
| Arguments: astype copy | 8 × 3, float64 | 115.0 | 90.0 | 1.28× faster |
| Array method: ravel | 3 elements | 98.0 | 76.2 | 1.29× faster |
| Array method: ravel | 1,024 elements | 98.4 | 76.1 | 1.29× faster |
| Output reuse: isinf | 512 × 3, float64 | 440.0 | 340.0 | 1.29× faster |
| float64 | scalar 3 | 102.5 | 78.5 | 1.31× faster |
| float64 | scalar 1,024 | 104.0 | 78.5 | 1.32× faster |
| Output reuse: sqrt | 512 × 3, float64 | 780.0 | 580.0 | 1.34× faster |
| iterable | 3 elements | 108.0 | 79.5 | 1.36× faster |
| iterable | 1,024 elements | 108.0 | 79.5 | 1.36× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 110.5 | 81.0 | 1.36× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 50,939.5 | 37,312.0 | 1.37× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,643.7 | 1,167.3 | 1.41× faster |
| zeros | 1,024 elements | 230.2 | 162.5 | 1.42× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 46,908.0 | 32,570.5 | 1.44× faster |
| nvarray | 3 elements | 119.7 | 82.5 | 1.45× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,840.0 | 3,960.0 | 1.47× faster |
| zeros | 3 elements | 119.7 | 81.0 | 1.48× faster |
| divide | 3 elements | 245.5 | 166.1 | 1.48× faster |
| true divide | 3 elements | 246.3 | 166.6 | 1.48× faster |
| nvarray | 1,024 elements | 229.6 | 155.0 | 1.48× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,870.0 | 3,960.0 | 1.48× faster |
| mod | 3 elements | 274.2 | 183.6 | 1.49× faster |
| remainder | 3 elements | 275.7 | 183.9 | 1.50× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 800.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| empty | 3 elements | 120.0 | 79.9 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 260.0 | 170.0 | 1.53× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,255.9 | 1,469.3 | 1.54× faster |
| integer add | 1,024 elements, int64 | 481.7 | 313.1 | 1.54× faster |
| interp.periodic | 1,024 elements | 25,376.0 | 16,438.5 | 1.54× faster |
| trunc | 3 elements | 251.0 | 161.0 | 1.56× faster |
| Output reuse: square | 8 × 3, float64 | 250.0 | 160.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,100.0 | 700.0 | 1.57× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,839.5 | 2,408.0 | 1.59× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| Output reuse: square | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| ndim | 3 elements | 152.0 | 94.5 | 1.61× faster |
| ndim | 1,024 elements | 152.5 | 94.5 | 1.61× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,905.0 | 9,770.0 | 1.63× faster |
| sqrt | 1,024 elements | 635.7 | 388.2 | 1.64× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,865.0 | 9,670.0 | 1.64× faster |
| integer operator.add | 1,024 elements, int64 | 498.4 | 303.7 | 1.64× faster |
| Output reuse: rint | 512 × 3, float64 | 445.0 | 270.0 | 1.65× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 16,100.0 | 9,745.0 | 1.65× faster |
| negative | 1,024 elements | 429.7 | 258.1 | 1.66× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| Output reuse: clip | 512 × 3, float64 | 2,240.0 | 1,340.0 | 1.67× faster |
| absolute | 1,024 elements | 434.3 | 259.6 | 1.67× faster |
| integer add | 3 elements, int64 | 250.3 | 149.6 | 1.67× faster |
| fabs | 3 elements | 251.0 | 150.0 | 1.67× faster |
| abs | 1,024 elements | 435.6 | 259.0 | 1.68× faster |
| floor divide | 3 elements | 276.1 | 163.6 | 1.69× faster |
| empty | 1,024 elements | 141.3 | 83.7 | 1.69× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,100.0 | 650.0 | 1.69× faster |
| integer subtract | 3 elements, int64 | 248.4 | 146.7 | 1.69× faster |
| Output reuse: maximum | 512 × 3, float64 | 900.0 | 530.0 | 1.70× faster |
| sqrt out | 512 elements | 460.0 | 270.0 | 1.70× faster |
| sin out | 8 elements | 290.0 | 170.0 | 1.71× faster |
| Arguments: empty like shape | 512 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| ones | 1,024 elements | 712.0 | 417.1 | 1.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,200.0 | 700.0 | 1.71× faster |
| Output reuse: minimum | 512 × 3, float64 | 910.0 | 530.0 | 1.72× faster |
| Output reuse: divide | 512 × 3, float64 | 670.0 | 390.0 | 1.72× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,310.0 | 760.0 | 1.72× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 5,300.0 | 1.74× faster |
| integer multiply | 3 elements, int64 | 253.1 | 145.4 | 1.74× faster |
| integer minimum | 1,024 elements, int64 | 531.2 | 305.1 | 1.74× faster |
| empty like | 3 elements | 206.5 | 118.0 | 1.75× faster |
| integer floor divide | 3 elements, int64 | 249.1 | 141.7 | 1.76× faster |
| Output reuse: amax | 512 × 3, float64 | 9,270.0 | 5,270.0 | 1.76× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,400.0 | 1.76× faster |
| frombuffer.writable | 3 elements | 158.5 | 90.0 | 1.76× faster |
| Output reuse: exp | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| square | 3 elements | 252.5 | 143.0 | 1.77× faster |
| logical not | 1,024 elements | 681.3 | 385.0 | 1.77× faster |
| Arguments: searchsorted right | 512 elements | 655.0 | 370.0 | 1.77× faster |
| Output reuse: log | 8 × 3, float64 | 310.0 | 175.0 | 1.77× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,530.0 | 860.0 | 1.78× faster |
| array | 3 elements | 219.6 | 123.4 | 1.78× faster |
| Output reuse: divmod | 8 × 3, float64 | 890.0 | 500.0 | 1.78× faster |
| left shift | 3 elements | 252.0 | 141.3 | 1.78× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 330.0 | 185.0 | 1.78× faster |
| arcsinh | 3 elements | 270.5 | 151.5 | 1.79× faster |
| Array protocol: unpickle | 3 int64 elements | 1,968.5 | 1,102.4 | 1.79× faster |
| fromiter | 3 elements | 377.5 | 211.0 | 1.79× faster |
| Output reuse: tan | 512 × 3, float64 | 4,570.0 | 2,550.0 | 1.79× faster |
| Output reuse: degrees | 8 × 3, float64 | 260.0 | 145.0 | 1.79× faster |
| Arguments: fromiter count | 8 Python integers | 485.0 | 270.0 | 1.80× faster |
| integer pow | 3 elements, int64 | 250.2 | 139.2 | 1.80× faster |
| right shift | 3 elements | 253.0 | 140.7 | 1.80× faster |
| 3D vector component-wise division | pre-existing rows | 260.8 | 145.0 | 1.80× faster |
| integer power | 3 elements, int64 | 249.4 | 138.6 | 1.80× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 899.9 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 500.0 | 1.80× faster |
| Output reuse: sinh | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| Output reuse: radians | 8 × 3, float64 | 270.0 | 150.0 | 1.80× faster |
| Output reuse: abs | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| Output reuse: floor | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| Output reuse: ceil | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 499.9 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 499.9 | 1.80× faster |
| integer not equal | 1,024 elements, int64 | 476.1 | 263.9 | 1.80× faster |
| Output reuse: expm1 | 8 × 3, float64 | 325.0 | 180.0 | 1.81× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,350.0 | 1,300.0 | 1.81× faster |
| integer subtract | 1,024 elements, int64 | 481.8 | 266.5 | 1.81× faster |
| sinh | 3 elements | 263.5 | 145.5 | 1.81× faster |
| size | 1,024 elements | 180.5 | 99.5 | 1.81× faster |
| 2D vector component-wise division | pre-existing rows | 258.2 | 142.3 | 1.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,000.0 | 1,100.0 | 1.82× faster |
| Output reuse: signbit | 512 × 3, float64 | 400.0 | 220.0 | 1.82× faster |
| size | 3 elements | 182.0 | 100.0 | 1.82× faster |
| Output reuse: log2 | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| arctan | 3 elements | 259.0 | 142.0 | 1.82× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,350.0 | 740.0 | 1.82× faster |
| copysign | 1,024 elements | 711.0 | 389.5 | 1.83× faster |
| floor divide | 1,024 elements | 7,507.5 | 4,104.4 | 1.83× faster |
| integer greater equal | 1,024 elements, int64 | 447.3 | 244.5 | 1.83× faster |
| integer less equal | 1,024 elements, int64 | 448.9 | 245.2 | 1.83× faster |
| Array method: prod | 1,024 elements | 1,686.5 | 920.0 | 1.83× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: arctan | 8 × 3, float64 | 330.0 | 180.0 | 1.83× faster |
| integer equal | 1,024 elements, int64 | 451.2 | 246.1 | 1.83× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 190.0 | 1.84× faster |
| integer greater | 1,024 elements, int64 | 451.9 | 245.1 | 1.84× faster |
| frombuffer.writable | 1,024 elements | 167.0 | 90.5 | 1.85× faster |
| integer less | 1,024 elements, int64 | 452.3 | 245.1 | 1.85× faster |
| Array method: flatten | 3 elements | 165.0 | 89.3 | 1.85× faster |
| Array method: copy | 3 elements | 165.3 | 89.4 | 1.85× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,400.0 | 1.86× faster |
| Output reuse: less | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| logical xor | 3 elements | 251.2 | 135.2 | 1.86× faster |
| expm1 | 3 elements | 256.5 | 138.0 | 1.86× faster |
| bitwise and | 3 elements | 249.9 | 133.7 | 1.87× faster |
| bitwise or | 3 elements | 250.5 | 134.0 | 1.87× faster |
| add | 1,024 elements | 501.8 | 268.3 | 1.87× faster |
| trunc | 1,024 elements | 448.0 | 239.5 | 1.87× faster |
| integer mod | 3 elements, int64 | 250.5 | 133.9 | 1.87× faster |
| integer remainder | 3 elements, int64 | 250.5 | 133.9 | 1.87× faster |
| Output reuse: amin | 512 × 3, float64 | 9,290.0 | 4,960.0 | 1.87× faster |
| Output reuse: trunc | 512 × 3, float64 | 450.0 | 240.0 | 1.88× faster |
| Output reuse: not equal | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| Output reuse: less equal | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| Output reuse: greater | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| Output reuse: greater equal | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| unique: return counts | 512 elements | 7,195.0 | 3,830.0 | 1.88× faster |
| arcsin | 3 elements | 265.0 | 140.5 | 1.89× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 5,300.0 | 1.89× faster |
| integer operator.not equal | 1,024 elements, int64 | 474.5 | 251.3 | 1.89× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,200.0 | 5,400.0 | 1.89× faster |
| log2 | 3 elements | 258.0 | 136.5 | 1.89× faster |
| Output reuse: equal | 512 × 3, float64 | 775.0 | 410.0 | 1.89× faster |
| bitwise and | 1,024 elements | 480.5 | 254.1 | 1.89× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,600.0 | 5,600.0 | 1.89× faster |
| subtract | 1,024 elements | 503.9 | 266.2 | 1.89× faster |
| full | 1,024 elements | 664.0 | 350.5 | 1.89× faster |
| nanmax | 1,024 elements, finite/NaN | 1,777.0 | 935.5 | 1.90× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,500.0 | 5,000.0 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 950.0 | 500.0 | 1.90× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.0 | 300.0 | 1.90× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,650.0 | 5,600.0 | 1.90× faster |
| bitwise xor | 3 elements | 254.0 | 133.5 | 1.90× faster |
| logical or | 3 elements | 254.9 | 133.7 | 1.91× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,300.0 | 5,400.0 | 1.91× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,950.0 | 5,200.0 | 1.91× faster |
| Array method: flatten | 1,024 elements | 336.2 | 175.5 | 1.92× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| Output reuse: negative | 512 × 3, float64 | 460.0 | 240.0 | 1.92× faster |
| nanmin | 1,024 elements, finite/NaN | 1,762.5 | 919.5 | 1.92× faster |
| exp | 3 elements | 254.0 | 132.5 | 1.92× faster |
| isinf | 1,024 elements | 428.5 | 223.5 | 1.92× faster |
| multiply | 1,024 elements | 506.8 | 264.2 | 1.92× faster |
| integer equal | 3 elements, int64 | 254.7 | 132.7 | 1.92× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,600.0 | 5,000.0 | 1.92× faster |
| Output reuse: log1p | 8 × 3, float64 | 365.0 | 190.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| log1p | 3 elements | 266.5 | 138.5 | 1.92× faster |
| bitwise xor | 1,024 elements | 489.2 | 254.1 | 1.93× faster |
| bitwise or | 1,024 elements | 489.5 | 254.0 | 1.93× faster |
| integer not equal | 3 elements, int64 | 251.5 | 130.5 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,400.0 | 1.93× faster |
| integer less equal | 3 elements, int64 | 252.1 | 130.7 | 1.93× faster |
| Output reuse: power | 512 × 3, float64 | 10,130.0 | 5,250.0 | 1.93× faster |
| integer greater | 3 elements, int64 | 253.1 | 131.0 | 1.93× faster |
| arctan2 | 3 elements | 270.2 | 139.8 | 1.93× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 910.0 | 470.0 | 1.94× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| equal | 3 elements | 258.1 | 133.2 | 1.94× faster |
| Array method: astype | 3 elements | 202.9 | 104.6 | 1.94× faster |
| deg2rad | 3 elements | 227.3 | 117.1 | 1.94× faster |
| less | 3 elements | 257.7 | 132.7 | 1.94× faster |
| integer greater equal | 3 elements, int64 | 253.4 | 130.4 | 1.94× faster |
| integer operator.greater equal | 1,024 elements, int64 | 449.0 | 231.0 | 1.94× faster |
| Array method: copy | 1,024 elements | 341.4 | 175.6 | 1.94× faster |
| integer less | 3 elements, int64 | 254.2 | 130.7 | 1.94× faster |
| log | 3 elements | 255.5 | 131.0 | 1.95× faster |
| frombuffer | 3 elements | 165.0 | 84.5 | 1.95× faster |
| log10 | 3 elements | 264.0 | 135.0 | 1.96× faster |
| less equal | 3 elements | 259.1 | 132.4 | 1.96× faster |
| radians | 3 elements | 228.7 | 116.8 | 1.96× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,350.0 | 1,200.0 | 1.96× faster |
| frombuffer | 1,024 elements | 165.5 | 84.5 | 1.96× faster |
| divmod | 1,024 elements | 7,894.9 | 4,030.5 | 1.96× faster |
| integer operator.less equal | 1,024 elements, int64 | 453.1 | 231.3 | 1.96× faster |
| isnan | 1,024 elements | 436.0 | 222.5 | 1.96× faster |
| Output reuse: sign | 512 × 3, float64 | 1,000.0 | 510.0 | 1.96× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,550.0 | 1,300.0 | 1.96× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,530.0 | 780.0 | 1.96× faster |
| isscalar | 3 elements | 441.5 | 225.0 | 1.96× faster |
| not equal | 3 elements | 258.0 | 131.3 | 1.96× faster |
| integer operator.add | 3 elements, int64 | 262.3 | 133.3 | 1.97× faster |
| Output reuse: floor divide | 8 × 3, float64 | 610.0 | 310.0 | 1.97× faster |
| integer operator.equal | 1,024 elements, int64 | 454.6 | 231.0 | 1.97× faster |
| isscalar | 1,024 elements | 436.0 | 221.5 | 1.97× faster |
| integer operator.less | 1,024 elements, int64 | 454.3 | 230.7 | 1.97× faster |
| divide | 1,024 elements | 497.6 | 252.6 | 1.97× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,700.0 | 3,400.0 | 1.97× faster |
| square | 1,024 elements | 439.0 | 222.5 | 1.97× faster |
| integer operator.subtract | 1,024 elements, int64 | 492.4 | 248.1 | 1.98× faster |
| greater | 3 elements | 260.7 | 131.2 | 1.99× faster |
| greater equal | 3 elements | 260.8 | 131.1 | 1.99× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| sqrt out | 8 elements | 240.0 | 120.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 450.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 450.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 200.0 | 2.00× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 850.0 | 2.00× faster |
| in-place power | 3 elements | 300.0 | 150.0 | 2.00× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,000.0 | 500.0 | 2.00× faster |
| Output reuse: log10 | 8 × 3, float64 | 350.0 | 175.0 | 2.00× faster |
| Output reuse: rint | 8 × 3, float64 | 240.0 | 120.0 | 2.00× faster |
| Output reuse: concatenate | 8 × 3, float64 | 540.0 | 270.0 | 2.00× faster |
| Output reuse: copysign | 512 × 3, float64 | 960.0 | 480.0 | 2.00× faster |
| integer operator.greater | 1,024 elements, int64 | 462.9 | 231.2 | 2.00× faster |
| fmin | 1,024 elements | 522.0 | 260.0 | 2.01× faster |
| operator.divmod | 3 elements | 564.4 | 280.9 | 2.01× faster |
| true divide | 1,024 elements | 512.0 | 253.3 | 2.02× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 485.9 | 240.1 | 2.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 4,150.0 | 2.02× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 485.9 | 239.9 | 2.03× faster |
| operator.xor | 1,024 elements | 485.4 | 239.1 | 2.03× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,100.0 | 3,000.0 | 2.03× faster |
| logical and | 1,024 elements | 1,021.1 | 502.0 | 2.03× faster |
| fmax | 1,024 elements | 527.5 | 259.0 | 2.04× faster |
| Output reuse: logical not | 8 × 3, float64 | 265.0 | 130.0 | 2.04× faster |
| minimum | 1,024 elements | 506.1 | 248.2 | 2.04× faster |
| integer operator.subtract | 3 elements, int64 | 261.5 | 128.2 | 2.04× faster |
| full like | 1,024 elements | 802.5 | 393.0 | 2.04× faster |
| Array protocol: pickle | 3 int64 elements | 3,099.5 | 1,516.2 | 2.04× faster |
| maximum | 1,024 elements | 505.4 | 246.5 | 2.05× faster |
| rad2deg | 3 elements | 229.8 | 112.0 | 2.05× faster |
| integer multiply | 1,024 elements, int64 | 788.5 | 383.6 | 2.06× faster |
| Arguments: bincount weights | 512 elements | 1,060.0 | 515.0 | 2.06× faster |
| degrees | 3 elements | 230.5 | 111.8 | 2.06× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 160.0 | 2.06× faster |
| isfinite | 1,024 elements | 420.0 | 203.0 | 2.07× faster |
| operator.floordiv | 3 elements | 262.6 | 126.8 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| integer operator.multiply | 3 elements, int64 | 264.4 | 127.6 | 2.07× faster |
| integer divmod | 3 elements, int64 | 550.7 | 265.5 | 2.07× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 4,000.0 | 2.08× faster |
| operator.left shift | 3 elements | 263.4 | 126.9 | 2.08× faster |
| Output reuse: fmax | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| Output reuse: fmin | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| right shift | 1,024 elements | 541.1 | 260.5 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| Output reuse: positive | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: floor | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,490.0 | 2,635.0 | 2.08× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 815.0 | 390.0 | 2.09× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| Arguments: astype dtype | 8 × 3, float64 | 230.0 | 110.0 | 2.09× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,350.0 | 1,600.0 | 2.09× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 3,100.0 | 2.10× faster |
| operator.right shift | 3 elements | 262.5 | 125.0 | 2.10× faster |
| integer minimum | 3 elements, int64 | 249.7 | 118.9 | 2.10× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,600.0 | 5,500.0 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 950.0 | 450.0 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 950.0 | 450.0 | 2.11× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,350.0 | 2.11× faster |
| fmin.different | 1,024 elements | 494.0 | 233.5 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 850.0 | 400.0 | 2.12× faster |
| logical and | 3 elements | 256.5 | 120.7 | 2.13× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,530.0 | 5,890.0 | 2.13× faster |
| hypot | 3 elements | 253.4 | 119.1 | 2.13× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,815.0 | 6,020.0 | 2.13× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 810.0 | 380.0 | 2.13× faster |
| rint | 3 elements | 248.5 | 116.5 | 2.13× faster |
| integer maximum | 3 elements, int64 | 250.7 | 117.5 | 2.13× faster |
| Array method: min | 1,024 elements | 488.7 | 228.9 | 2.13× faster |
| linspace: dtype=float64 | 512 samples | 3,290.0 | 1,540.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,350.0 | 1,100.0 | 2.14× faster |
| operator.right shift | 1,024 elements | 539.4 | 252.0 | 2.14× faster |
| Output reuse: cos | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| shape | 1,024 elements | 167.5 | 78.0 | 2.15× faster |
| expm1 | 1,024 elements | 2,958.0 | 1,374.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,250.0 | 580.0 | 2.16× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,220.0 | 1,030.0 | 2.16× faster |
| Output reuse: arccos | 8 × 3, float64 | 345.0 | 160.0 | 2.16× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 3,800.0 | 2.16× faster |
| Output reuse: power | 8 × 3, float64 | 540.0 | 250.0 | 2.16× faster |
| copysign | 3 elements | 276.5 | 128.0 | 2.16× faster |
| shape | 3 elements | 168.5 | 78.0 | 2.16× faster |
| integer operator.power | 3 elements, int64 | 263.1 | 121.7 | 2.16× faster |
| signbit | 1,024 elements | 408.0 | 188.5 | 2.16× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 300.0 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 300.0 | 2.17× faster |
| Output reuse: abs | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| Output reuse: negative | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| Output reuse: invert | 8 × 3, int64 | 260.0 | 120.0 | 2.17× faster |
| tan | 1,024 elements | 3,721.3 | 1,716.1 | 2.17× faster |
| Output reuse: exp | 512 × 3, float64 | 3,235.0 | 1,490.0 | 2.17× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 630.0 | 290.0 | 2.17× faster |
| Output reuse: add | 512 × 3, float64 | 630.0 | 290.0 | 2.17× faster |
| left shift | 1,024 elements | 525.3 | 241.7 | 2.17× faster |
| Output reuse: ceil | 8 × 3, float64 | 250.0 | 115.0 | 2.17× faster |
| rint | 1,024 elements | 439.5 | 202.0 | 2.18× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,500.0 | 3,900.0 | 2.18× faster |
| ones like | 1,024 elements | 966.5 | 443.0 | 2.18× faster |
| around.decimals | 3 elements | 1,478.0 | 677.0 | 2.18× faster |
| exp | 1,024 elements | 2,299.0 | 1,050.5 | 2.19× faster |
| result type | 1,024 elements | 143.1 | 65.3 | 2.19× faster |
| integer operator.multiply | 1,024 elements, int64 | 801.0 | 365.5 | 2.19× faster |
| Array method: max | 1,024 elements | 490.5 | 223.7 | 2.19× faster |
| isfinite | 3 elements | 255.5 | 116.5 | 2.19× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,910.0 | 870.0 | 2.20× faster |
| isinf | 3 elements | 252.5 | 115.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| integer operator.remainder | 3 elements, int64 | 263.1 | 119.3 | 2.21× faster |
| result type | 3 elements | 143.4 | 65.0 | 2.21× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,980.0 | 1,350.0 | 2.21× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,200.0 | 2.21× faster |
| integer operator.bitwise or | 3 elements, int64 | 264.9 | 119.9 | 2.21× faster |
| integer operator.bitwise and | 3 elements, int64 | 264.8 | 119.8 | 2.21× faster |
| sin | 3 elements | 235.5 | 106.5 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| minimum | 3 elements | 256.3 | 115.5 | 2.22× faster |
| isnan | 3 elements | 260.0 | 117.0 | 2.22× faster |
| maximum | 3 elements | 255.2 | 114.8 | 2.22× faster |
| arccos | 3 elements | 238.8 | 107.2 | 2.23× faster |
| operator.xor | 3 elements | 265.7 | 119.2 | 2.23× faster |
| count nonzero | 3 elements | 218.5 | 98.0 | 2.23× faster |
| where(condition): 1d | 512 elements | 1,160.0 | 520.0 | 2.23× faster |
| where(condition): 1d | 8 elements | 280.0 | 125.0 | 2.24× faster |
| copy | 1,024 elements | 507.5 | 226.5 | 2.24× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,950.0 | 870.0 | 2.24× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 245.7 | 109.6 | 2.24× faster |
| squeeze | 1 × 16 × 64 | 240.0 | 107.0 | 2.24× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,420.0 | 1,970.0 | 2.24× faster |
| where(condition): 2d | 8 × 2 | 460.0 | 205.0 | 2.24× faster |
| operator.left shift | 1,024 elements | 523.6 | 233.3 | 2.24× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 899.9 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 899.9 | 400.0 | 2.25× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,150.0 | 1,400.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 160.0 | 2.25× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 990.0 | 440.0 | 2.25× faster |
| Output reuse: sign | 8 × 3, float64 | 270.0 | 120.0 | 2.25× faster |
| Output reuse: subtract | 512 × 3, float64 | 630.0 | 280.0 | 2.25× faster |
| variable-count repeat | 8 elements, float64, reversed | 900.0 | 399.9 | 2.25× faster |
| fmin | 3 elements | 285.0 | 126.5 | 2.25× faster |
| concatenate | 3 elements | 414.0 | 183.5 | 2.26× faster |
| Output reuse: vecdot | 8 × 3, float64 | 610.0 | 270.0 | 2.26× faster |
| tan | 3 elements | 238.1 | 105.2 | 2.26× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,850.0 | 1,700.0 | 2.26× faster |
| Output reuse: divide | 8 × 3, float64 | 385.0 | 170.0 | 2.26× faster |
| arctan | 1,024 elements | 3,582.0 | 1,581.5 | 2.26× faster |
| invert | 3 elements | 230.7 | 101.7 | 2.27× faster |
| not equal | 1,024 elements | 597.3 | 263.2 | 2.27× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,190.0 | 2,285.0 | 2.27× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,100.0 | 2.27× faster |
| Output reuse: trunc | 8 × 3, float64 | 250.0 | 110.0 | 2.27× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 110.0 | 2.27× faster |
| bitwise invert | 3 elements | 232.6 | 102.3 | 2.27× faster |
| bitwise not | 3 elements | 232.1 | 101.7 | 2.28× faster |
| integer operator.less equal | 3 elements, int64 | 267.2 | 116.9 | 2.29× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 320.0 | 140.0 | 2.29× faster |
| Output reuse: sin | 8 × 3, float64 | 320.0 | 140.0 | 2.29× faster |
| Output reuse: multiply | 512 × 3, float64 | 640.0 | 280.0 | 2.29× faster |
| fmax | 3 elements | 283.5 | 124.0 | 2.29× faster |
| integer operator.not equal | 3 elements, int64 | 267.3 | 116.8 | 2.29× faster |
| Output reuse: cos | 512 × 3, float64 | 4,170.0 | 1,820.0 | 2.29× faster |
| integer negative | 3 elements, int64 | 229.8 | 100.2 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 1,700.0 | 2.29× faster |
| cos | 3 elements | 236.0 | 102.8 | 2.30× faster |
| concatenate | 1,024 elements | 846.0 | 368.5 | 2.30× faster |
| integer operator.greater equal | 3 elements, int64 | 269.0 | 117.1 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| integer operator.equal | 3 elements, int64 | 268.9 | 116.8 | 2.30× faster |
| integer operator.greater | 3 elements, int64 | 269.7 | 117.0 | 2.31× faster |
| Arguments: interp period | 512 elements | 10,745.0 | 4,660.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,000.0 | 6,500.0 | 2.31× faster |
| copy | 3 elements | 310.5 | 134.5 | 2.31× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 370.0 | 160.0 | 2.31× faster |
| signbit | 3 elements | 262.5 | 113.5 | 2.31× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,200.0 | 4,400.0 | 2.32× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,020.0 | 440.0 | 2.32× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,020.0 | 440.0 | 2.32× faster |
| integer operator.less | 3 elements, int64 | 271.0 | 116.9 | 2.32× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 5,300.0 | 2.32× faster |
| cos | 1,024 elements | 2,852.2 | 1,227.0 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,600.0 | 6,700.0 | 2.33× faster |
| sign | 3 elements | 238.0 | 102.1 | 2.33× faster |
| integer abs | 1,024 elements, int64 | 436.9 | 187.4 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 699.9 | 300.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 699.9 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 980.0 | 420.0 | 2.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 900.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 300.0 | 2.33× faster |
| in-place bitwise or | 1,024 elements | 700.0 | 300.0 | 2.33× faster |
| Output reuse: fabs | 8 × 3, float64 | 280.0 | 120.0 | 2.33× faster |
| integer absolute | 1,024 elements, int64 | 438.6 | 187.6 | 2.34× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,550.0 | 2,800.0 | 2.34× faster |
| integer negative | 1,024 elements, int64 | 429.4 | 183.3 | 2.34× faster |
| integer abs | 3 elements, int64 | 233.5 | 99.6 | 2.34× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,150.0 | 2.35× faster |
| integer absolute | 3 elements, int64 | 233.7 | 99.5 | 2.35× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,350.0 | 1,000.0 | 2.35× faster |
| linspace: retstep=True | 512 samples | 3,055.0 | 1,300.0 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,050.0 | 6,400.0 | 2.35× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,000.0 | 5,100.0 | 2.35× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,550.0 | 6,600.0 | 2.36× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,200.0 | 6,450.0 | 2.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,650.0 | 700.0 | 2.36× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,900.0 | 4,200.0 | 2.36× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 330.0 | 140.0 | 2.36× faster |
| indices | 32 × 32 | 2,308.0 | 977.0 | 2.36× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,600.0 | 6,600.0 | 2.36× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,600.0 | 6,600.0 | 2.36× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,100.0 | 2.36× faster |
| Arguments: tobytes order | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| Output reuse: isnan | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| Output reuse: isinf | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| Output reuse: isfinite | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| bool | scalar 1,024 | 182.0 | 77.0 | 2.36× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,450.0 | 2,300.0 | 2.37× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,200.0 | 4,300.0 | 2.37× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| prod | 1,024 elements | 2,122.0 | 893.0 | 2.38× faster |
| ceil | 1,024 elements | 429.7 | 180.4 | 2.38× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,530.0 | 5,260.0 | 2.38× faster |
| Array method: all | 1,024 elements | 1,129.1 | 473.9 | 2.38× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,200.0 | 4,700.0 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| floor | 1,024 elements | 427.8 | 179.1 | 2.39× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,300.0 | 6,400.0 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,500.0 | 2,300.0 | 2.39× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 4,800.0 | 2.40× faster |
| round.decimals | 3 elements | 1,500.5 | 625.5 | 2.40× faster |
| Arguments: bincount weights | 8 elements | 360.0 | 150.0 | 2.40× faster |
| integer positive | 3 elements, int64 | 229.9 | 95.6 | 2.40× faster |
| positive | 3 elements | 230.2 | 95.6 | 2.41× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,650.0 | 1,100.0 | 2.41× faster |
| around.decimals | 1,024 elements | 2,140.0 | 886.0 | 2.42× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,600.0 | 4,800.0 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,600.0 | 4,800.0 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 775.0 | 320.0 | 2.42× faster |
| bool | scalar 3 | 185.5 | 76.5 | 2.42× faster |
| integer positive | 1,024 elements, int64 | 435.3 | 179.4 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 700.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 850.0 | 350.0 | 2.43× faster |
| Output reuse: sum | 512 × 3, float64 | 4,060.0 | 1,670.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 2,300.0 | 2.43× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,950.0 | 800.0 | 2.44× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: add | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| arcsin | 1,024 elements | 4,221.0 | 1,728.5 | 2.44× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,900.0 | 4,050.0 | 2.44× faster |
| where | 1,024 elements | 1,092.8 | 446.9 | 2.45× faster |
| Arguments: index range | 512 × 3, float64 | 17,090.0 | 6,970.0 | 2.45× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| round.decimals | 1,024 elements | 2,148.5 | 875.0 | 2.46× faster |
| operator.divmod | 1,024 elements | 1,923.7 | 783.2 | 2.46× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,950.0 | 1,200.0 | 2.46× faster |
| integer operator.negative | 1,024 elements, int64 | 435.7 | 177.1 | 2.46× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,400.0 | 2,600.0 | 2.46× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,170.0 | 2,505.0 | 2.46× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,010.0 | 410.0 | 2.46× faster |
| linspace: dtype=bool | 512 samples | 3,720.0 | 1,510.0 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,100.0 | 4,500.0 | 2.47× faster |
| Arguments: transpose axes | 8 × 3, float64 | 370.0 | 150.0 | 2.47× faster |
| integer operator.absolute | 1,024 elements, int64 | 442.4 | 179.1 | 2.47× faster |
| isclose | 1,024 elements | 10,628.0 | 4,302.0 | 2.47× faster |
| power | 1,024 elements | 6,856.2 | 2,773.2 | 2.47× faster |
| pow | 1,024 elements | 6,857.2 | 2,771.9 | 2.47× faster |
| less | 1,024 elements | 596.5 | 241.1 | 2.47× faster |
| arange | 1,024 elements | 446.6 | 180.5 | 2.47× faster |
| reshape | 1,024 elements | 443.0 | 178.5 | 2.48× faster |
| equal | 1,024 elements | 602.8 | 242.2 | 2.49× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,200.0 | 4,500.0 | 2.49× faster |
| greater equal | 1,024 elements | 601.2 | 241.5 | 2.49× faster |
| less equal | 1,024 elements | 601.4 | 241.4 | 2.49× faster |
| greater | 1,024 elements | 601.4 | 241.2 | 2.49× faster |
| absolute | 3 elements | 236.4 | 94.7 | 2.50× faster |
| 3D vector absolute value | pre-existing rows | 236.7 | 94.7 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 2,200.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 500.0 | 200.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| in-place mod | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place left shift | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 550.0 | 220.0 | 2.50× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Output reuse: subtract | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Output reuse: multiply | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Output reuse: remainder | 8 × 3, float64 | 600.0 | 240.0 | 2.50× faster |
| Output reuse: fmax | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Output reuse: fmin | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| sqrt | 3 elements | 227.6 | 90.8 | 2.51× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,310.0 | 920.0 | 2.51× faster |
| integer operator.positive | 1,024 elements, int64 | 434.7 | 173.1 | 2.51× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,350.0 | 2.52× faster |
| abs | 3 elements | 240.7 | 95.3 | 2.53× faster |
| arccos | 1,024 elements | 4,459.6 | 1,765.6 | 2.53× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 3,600.0 | 2.53× faster |
| 2D vector absolute value | pre-existing rows | 237.1 | 93.5 | 2.54× faster |
| Output reuse: left shift | 512 × 3, int64 | 660.0 | 260.0 | 2.54× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,350.0 | 2,500.0 | 2.54× faster |
| column stack | 1,024 elements | 2,202.5 | 867.0 | 2.54× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,400.0 | 3,700.0 | 2.54× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,150.0 | 3,600.0 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| unravel index | 3 elements | 511.5 | 200.5 | 2.55× faster |
| bincount | 3 elements | 269.5 | 105.5 | 2.55× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 900.0 | 2.56× faster |
| remainder | 1,024 elements | 7,522.4 | 2,943.2 | 2.56× faster |
| power | 3 elements | 274.1 | 107.1 | 2.56× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,500.0 | 2.56× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,500.0 | 2.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 2,500.0 | 2.56× faster |
| integer divmod | 1,024 elements, int64 | 1,909.2 | 745.2 | 2.56× faster |
| integer operator.negative | 3 elements, int64 | 241.6 | 94.2 | 2.56× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,900.0 | 2,300.0 | 2.57× faster |
| normalize | 1,024 elements | 1,896.6 | 739.1 | 2.57× faster |
| pow | 3 elements | 275.3 | 107.1 | 2.57× faster |
| atleast 1d | 3 elements | 227.5 | 88.5 | 2.57× faster |
| mod | 1,024 elements | 7,506.0 | 2,919.7 | 2.57× faster |
| variable-count repeat | 8 elements, int64, reversed | 900.0 | 350.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 350.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 350.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 350.0 | 2.57× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 670.0 | 260.0 | 2.58× faster |
| Output reuse: right shift | 512 × 3, int64 | 670.0 | 260.0 | 2.58× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| negative | 3 elements | 235.7 | 91.2 | 2.58× faster |
| add | 3 elements | 252.3 | 97.5 | 2.59× faster |
| transpose | 1 × 3 | 279.5 | 108.0 | 2.59× faster |
| integer operator.invert | 3 elements, int64 | 242.0 | 93.5 | 2.59× faster |
| fmin.different | 3 elements | 256.0 | 98.5 | 2.60× faster |
| atleast 1d | 1,024 elements | 229.0 | 88.0 | 2.60× faster |
| ceil | 3 elements | 233.1 | 89.4 | 2.61× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,000.0 | 2,300.0 | 2.61× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 2,300.0 | 2.61× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,575.0 | 985.0 | 2.61× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 299.5 | 114.5 | 2.62× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,065.0 | 1,170.0 | 2.62× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 670.0 | 255.0 | 2.63× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,500.0 | 2.63× faster |
| Output reuse: sin | 512 × 3, float64 | 4,530.0 | 1,720.0 | 2.63× faster |
| transpose | 16 × 64 | 284.5 | 108.0 | 2.63× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,230.0 | 1,225.0 | 2.64× faster |
| linspace: dtype=int64 | 512 samples | 4,090.0 | 1,550.0 | 2.64× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 660.0 | 250.0 | 2.64× faster |
| Array method: min | 3 elements | 380.3 | 143.7 | 2.65× faster |
| int64 | scalar 3 | 198.5 | 75.0 | 2.65× faster |
| intp | scalar 3 | 197.5 | 74.5 | 2.65× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,100.0 | 2,300.0 | 2.65× faster |
| Arguments: reshape copy | 512 × 3, float64 | 970.0 | 365.0 | 2.66× faster |
| logical not | 3 elements | 234.8 | 88.3 | 2.66× faster |
| integer operator.absolute | 3 elements, int64 | 244.6 | 91.8 | 2.66× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 799.9 | 300.0 | 2.67× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 799.9 | 300.0 | 2.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 799.9 | 300.0 | 2.67× faster |
| variable-count repeat | 8 elements, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| variable-count repeat | 8 elements, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 800.0 | 299.9 | 2.67× faster |
| floor | 3 elements | 234.5 | 87.9 | 2.67× faster |
| subtract | 3 elements | 251.6 | 94.0 | 2.68× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 5,600.0 | 2.68× faster |
| Array method: prod | 3 elements | 436.5 | 162.5 | 2.69× faster |
| frombuffer.offset | 1,024 elements | 332.0 | 123.5 | 2.69× faster |
| Output reuse: copysign | 8 × 3, float64 | 390.0 | 145.0 | 2.69× faster |
| arange | 3 elements | 258.6 | 96.1 | 2.69× faster |
| integer pow | 1,024 elements, int64 | 1,311.3 | 487.1 | 2.69× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,300.0 | 2.70× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,300.0 | 2.70× faster |
| multiply | 3 elements | 250.6 | 92.9 | 2.70× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,150.0 | 2,650.0 | 2.70× faster |
| integer power | 1,024 elements, int64 | 1,310.8 | 485.5 | 2.70× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| sinh | 1,024 elements | 4,922.5 | 1,821.5 | 2.70× faster |
| Arguments: tobytes order | 512 × 3, float64 | 975.0 | 360.0 | 2.71× faster |
| log2 | 1,024 elements | 3,124.0 | 1,152.0 | 2.71× faster |
| Array method: max | 3 elements | 377.7 | 139.2 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| integer operator.positive | 3 elements, int64 | 240.9 | 88.7 | 2.72× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 2,500.0 | 2.72× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,800.0 | 2,500.0 | 2.72× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,450.0 | 899.9 | 2.72× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,000.0 | 2,200.0 | 2.73× faster |
| log | 1,024 elements | 3,135.5 | 1,149.0 | 2.73× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,490.0 | 1,640.0 | 2.74× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 5,400.0 | 2.74× faster |
| sum method: out | 8 × 4 × 3, float64 | 960.0 | 350.0 | 2.74× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 800.0 | 2.75× faster |
| int64 | scalar 1,024 | 205.0 | 74.5 | 2.75× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,150.0 | 4,050.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,700.0 | 5,700.0 | 2.75× faster |
| Output reuse: log | 512 × 3, float64 | 4,520.0 | 1,640.0 | 2.76× faster |
| unravel index | 1,024 elements | 1,884.0 | 683.0 | 2.76× faster |
| 3D vector unary plus | pre-existing rows | 245.3 | 88.9 | 2.76× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,500.0 | 2.76× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,500.0 | 2.76× faster |
| 2D vector unary plus | pre-existing rows | 245.9 | 89.0 | 2.76× faster |
| integer floor divide | 1,024 elements, int64 | 1,419.4 | 513.5 | 2.76× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 1,700.0 | 2.76× faster |
| nonzero | 3 elements | 390.0 | 141.0 | 2.77× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,100.0 | 2,200.0 | 2.77× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,100.0 | 2,200.0 | 2.77× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| intp | scalar 1,024 | 207.0 | 74.5 | 2.78× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,340.0 | 4,080.0 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,000.0 | 5,750.0 | 2.78× faster |
| integer operator.power | 1,024 elements, int64 | 1,309.6 | 470.6 | 2.78× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,000.0 | 3,950.0 | 2.78× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,600.0 | 2,000.0 | 2.80× faster |
| frombuffer.offset | 3 elements | 343.0 | 122.5 | 2.80× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,250.0 | 800.0 | 2.81× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,800.0 | 2.82× faster |
| operator.floordiv | 1,024 elements | 1,414.4 | 502.0 | 2.82× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,200.0 | 2,200.0 | 2.82× faster |
| reshape | 3 elements | 473.5 | 168.0 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,800.0 | 5,600.0 | 2.82× faster |
| allclose | 1,024 elements | 11,864.5 | 4,204.5 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,400.0 | 850.0 | 2.82× faster |
| Array method: sum | 1,024 elements | 578.5 | 204.7 | 2.83× faster |
| Output reuse: var | 512 × 3, float64 | 13,165.0 | 4,650.0 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,600.0 | 5,500.0 | 2.84× faster |
| empty like | 1,024 elements | 326.5 | 115.0 | 2.84× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,900.0 | 5,600.0 | 2.84× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 5,000.0 | 2.84× faster |
| integer mod | 1,024 elements, int64 | 1,421.4 | 500.1 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,350.0 | 5,400.0 | 2.84× faster |
| where(condition): 2d | 512 × 2 | 4,270.0 | 1,500.0 | 2.85× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,700.0 | 2,000.0 | 2.85× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,400.0 | 5,400.0 | 2.85× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 507.4 | 177.9 | 2.85× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,408.6 | 493.5 | 2.85× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 513.0 | 179.7 | 2.85× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| Output reuse: maximum | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Output reuse: not equal | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 699.9 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 699.9 | 2.86× faster |
| linspace: endpoint=False | 512 samples | 2,850.0 | 995.0 | 2.86× faster |
| array equiv | 3 elements | 1,044.5 | 364.5 | 2.87× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,600.0 | 2,300.0 | 2.87× faster |
| integer remainder | 1,024 elements, int64 | 1,421.4 | 495.2 | 2.87× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,500.0 | 5,400.0 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,450.0 | 1,200.0 | 2.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| array equal | 3 elements | 888.5 | 309.0 | 2.88× faster |
| 2D vector addition | indexed row, tuple as right operand | 517.7 | 179.9 | 2.88× faster |
| sign | 1,024 elements | 962.8 | 333.7 | 2.89× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,000.0 | 4,500.0 | 2.89× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 900.0 | 2.89× faster |
| Output reuse: minimum | 8 × 3, float64 | 405.0 | 140.0 | 2.89× faster |
| fliplr | 1,024 elements | 262.0 | 90.5 | 2.90× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,800.0 | 2,000.0 | 2.90× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,380.0 | 820.0 | 2.90× faster |
| fliplr | 3 elements | 263.0 | 90.5 | 2.91× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 4,800.0 | 2.92× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 3,700.0 | 2.92× faster |
| divmod | 3 elements | 582.7 | 199.5 | 2.92× faster |
| matmul | 1,024 elements | 904.7 | 309.7 | 2.92× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,300.0 | 4,550.0 | 2.92× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,850.0 | 2,000.0 | 2.92× faster |
| atleast 2d | 3 elements | 390.5 | 133.5 | 2.93× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 509.1 | 173.7 | 2.93× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 533.6 | 182.0 | 2.93× faster |
| 3D vector addition | indexed row, tuple as right operand | 532.6 | 181.6 | 2.93× faster |
| 3D vector negation | pre-existing rows | 251.1 | 85.5 | 2.94× faster |
| Arguments: index range | 8 × 3, float64 | 1,235.0 | 420.0 | 2.94× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 509.3 | 172.8 | 2.95× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 560.0 | 190.0 | 2.95× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,344.5 | 3,848.0 | 2.95× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,500.0 | 2,200.0 | 2.95× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,300.0 | 4,500.0 | 2.96× faster |
| linalg.norm | 1,024 elements | 1,213.0 | 410.4 | 2.96× faster |
| log1p | 1,024 elements | 4,846.5 | 1,638.5 | 2.96× faster |
| diag | 32 elements | 963.5 | 325.5 | 2.96× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,180.0 | 4,450.0 | 2.96× faster |
| Array method: astype | 1,024 elements | 618.6 | 208.8 | 2.96× faster |
| 3D vector addition | pre-existing rows | 264.2 | 88.7 | 2.98× faster |
| Arguments: var correction | 512 × 3, float64 | 13,345.0 | 4,480.0 | 2.98× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,065.0 | 2,370.0 | 2.98× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,450.0 | 4,500.0 | 2.99× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 505.6 | 168.7 | 3.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 899.9 | 300.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| Arguments: reshape copy | 8 × 3, float64 | 690.0 | 230.0 | 3.00× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 930.0 | 310.0 | 3.00× faster |
| Output reuse: logical not | 512 × 3, float64 | 840.0 | 280.0 | 3.00× faster |
| atleast 2d | 1,024 elements | 399.0 | 133.0 | 3.00× faster |
| squeeze | 1 × 3 | 246.0 | 82.0 | 3.00× faster |
| outer | 1,024 elements | 7,355.0 | 2,450.5 | 3.00× faster |
| random.rand | 1,024 elements | 3,777.5 | 1,256.5 | 3.01× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,250.0 | 4,400.0 | 3.01× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,245.0 | 745.0 | 3.01× faster |
| Array method: any | 3 elements | 729.0 | 241.5 | 3.02× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,050.0 | 1,340.0 | 3.02× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,650.0 | 2,200.0 | 3.02× faster |
| 2D vector negation | pre-existing rows | 256.4 | 84.8 | 3.02× faster |
| 2D vector addition | pre-existing rows | 262.8 | 86.9 | 3.02× faster |
| 2D vector addition | indexed row, tuple as left operand | 520.9 | 172.1 | 3.03× faster |
| logical or | 1,024 elements | 1,016.2 | 335.6 | 3.03× faster |
| clip | 1,024 elements | 1,929.4 | 637.0 | 3.03× faster |
| Output reuse: cumprod | 512 × 3, float64 | 3,990.0 | 1,315.0 | 3.03× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 547.4 | 180.2 | 3.04× faster |
| arctan2 | 1,024 elements | 8,680.6 | 2,855.4 | 3.04× faster |
| Output reuse: std | 512 × 3, float64 | 13,820.0 | 4,540.0 | 3.04× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 510.1 | 167.2 | 3.05× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,600.0 | 4,450.0 | 3.06× faster |
| squared distance | 1,024 elements | 1,349.3 | 439.0 | 3.07× faster |
| Output reuse: equal | 8 × 3, float64 | 400.0 | 130.0 | 3.08× faster |
| Output reuse: less | 8 × 3, float64 | 400.0 | 130.0 | 3.08× faster |
| Output reuse: less equal | 8 × 3, float64 | 400.0 | 130.0 | 3.08× faster |
| Output reuse: greater equal | 8 × 3, float64 | 400.0 | 130.0 | 3.08× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 541.0 | 175.8 | 3.08× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 770.0 | 250.0 | 3.08× faster |
| sort | 3 elements, non-monotonic | 565.5 | 183.5 | 3.08× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,800.0 | 4,150.0 | 3.08× faster |
| flip | 3 elements | 341.5 | 110.5 | 3.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 538.4 | 174.0 | 3.09× faster |
| 3D vector addition | indexed row, tuple as left operand | 540.6 | 174.7 | 3.09× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,000.0 | 4,200.0 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| Output reuse: clip | 8 × 3, float64 | 1,240.0 | 400.0 | 3.10× faster |
| eye | 32 × 32 | 990.0 | 319.0 | 3.10× faster |
| vstack | 1,024 elements | 1,858.5 | 598.5 | 3.11× faster |
| Output reuse: round | 512 × 3, float64 | 870.0 | 280.0 | 3.11× faster |
| flip | 1,024 elements | 342.0 | 110.0 | 3.11× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,750.0 | 4,100.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,240.0 | 720.0 | 3.11× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 532.6 | 171.0 | 3.11× faster |
| Output reuse: greater | 8 × 3, float64 | 405.0 | 130.0 | 3.12× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,100.0 | 4,200.0 | 3.12× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,100.0 | 4,200.0 | 3.12× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 527.9 | 169.2 | 3.12× faster |
| 3D vector subtraction | pre-existing rows | 263.8 | 84.5 | 3.12× faster |
| 2D vector subtraction | existing row, tuple as right operand | 419.6 | 134.2 | 3.13× faster |
| array equal | 1,024 elements | 1,307.0 | 417.5 | 3.13× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,325.0 | 740.0 | 3.14× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,200.0 | 4,200.0 | 3.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 700.0 | 3.14× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 699.9 | 3.14× faster |
| 3D vector component-wise multiplication | pre-existing rows | 264.5 | 83.7 | 3.16× faster |
| 2D vector subtraction | existing row, tuple as left operand | 415.9 | 131.4 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 950.0 | 300.0 | 3.17× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,650.0 | 520.0 | 3.17× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,400.0 | 1,700.0 | 3.18× faster |
| array equiv | 1,024 elements | 1,515.5 | 477.0 | 3.18× faster |
| 2D vector subtraction | pre-existing rows | 265.0 | 83.3 | 3.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,650.0 | 1,460.0 | 3.18× faster |
| logical xor | 1,024 elements | 927.8 | 290.8 | 3.19× faster |
| 2D vector addition | existing row, tuple as right operand | 432.9 | 135.6 | 3.19× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,820.0 | 570.0 | 3.19× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,070.0 | 335.0 | 3.19× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 250.0 | 3.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 250.0 | 3.20× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 570.0 | 3.21× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 427.8 | 133.2 | 3.21× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,910.0 | 4,330.0 | 3.21× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,500.0 | 4,200.0 | 3.21× faster |
| 2D vector component-wise multiplication | pre-existing rows | 265.1 | 82.4 | 3.22× faster |
| Arguments: fromiter count | 512 Python integers | 7,020.0 | 2,180.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D vector addition | existing row, tuple as left operand | 418.7 | 129.9 | 3.22× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,935.0 | 4,320.0 | 3.23× faster |
| count nonzero | 1,024 elements | 577.5 | 179.0 | 3.23× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,550.0 | 480.0 | 3.23× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,230.0 | 690.0 | 3.23× faster |
| Arguments: std correction | 512 × 3, float64 | 13,940.0 | 4,310.0 | 3.23× faster |
| diag | 3 elements | 741.5 | 229.0 | 3.24× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,000.0 | 1,850.0 | 3.24× faster |
| diagonal | 1 × 3 | 498.0 | 153.0 | 3.25× faster |
| trace | 32 × 32 | 708.5 | 217.5 | 3.26× faster |
| determinant | 32 × 32 | 6,331.8 | 1,943.6 | 3.26× faster |
| 3D vector subtraction | existing row, tuple as right operand | 448.6 | 137.7 | 3.26× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,405.0 | 1,350.0 | 3.26× faster |
| integer divide | 3 elements, int64 | 524.5 | 160.7 | 3.26× faster |
| random.uniform | 1,024 elements | 4,563.5 | 1,398.0 | 3.26× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 414.1 | 126.8 | 3.27× faster |
| repeat | 1,024 elements | 1,666.0 | 509.5 | 3.27× faster |
| 3D vector addition | existing row, tuple as right operand | 448.9 | 137.2 | 3.27× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 6,200.0 | 3.27× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,900.0 | 1,800.0 | 3.28× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 443.0 | 135.1 | 3.28× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 411.7 | 125.4 | 3.28× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 700.0 | 3.29× faster |
| Output reuse: positive | 512 × 3, float64 | 805.0 | 245.0 | 3.29× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,545.0 | 470.0 | 3.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 850.0 | 3.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 850.0 | 3.29× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 427.4 | 129.7 | 3.30× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,000.0 | 3.30× faster |
| random.rand | 3 elements | 400.0 | 121.0 | 3.31× faster |
| diagonal | 32 × 32 | 510.0 | 154.0 | 3.31× faster |
| linalg.det | 32 × 32 | 6,471.9 | 1,954.0 | 3.31× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,650.0 | 800.0 | 3.31× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,650.0 | 1,100.0 | 3.32× faster |
| fromiter | 1,024 elements | 13,614.5 | 4,101.0 | 3.32× faster |
| Arguments: index tuple | 512 × 3, float64 | 930.0 | 280.0 | 3.32× faster |
| column stack | 3 elements | 1,257.5 | 377.5 | 3.33× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,065.0 | 2,120.0 | 3.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 999.9 | 300.0 | 3.33× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| Output reuse: hypot | 8 × 3, float64 | 450.0 | 135.0 | 3.33× faster |
| eye | 2 × 2 | 718.5 | 215.0 | 3.34× faster |
| integer true divide | 3 elements, int64 | 538.8 | 161.0 | 3.35× faster |
| 3D vector subtraction | existing row, tuple as left operand | 448.0 | 133.2 | 3.36× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 950.0 | 3.37× faster |
| Arguments: searchsorted right | 8 elements | 640.0 | 190.0 | 3.37× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.0 | 800.0 | 3.38× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,850.0 | 3,800.0 | 3.38× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,300.0 | 6,000.0 | 3.38× faster |
| inner | 1,024 elements | 951.0 | 281.0 | 3.38× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 650.0 | 3.38× faster |
| operator.matmul | 1,024 elements | 936.0 | 276.0 | 3.39× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 451.7 | 133.1 | 3.39× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,900.0 | 3,800.0 | 3.39× faster |
| cumprod | 1,024 elements | 4,301.6 | 1,267.1 | 3.39× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 1,000.0 | 3.40× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| 3D vector addition | existing row, tuple as left operand | 448.1 | 131.6 | 3.41× faster |
| dot | 1,024 elements | 818.1 | 240.2 | 3.41× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 439.1 | 128.9 | 3.41× faster |
| Arguments: index tuple | 8 × 3, float64 | 920.0 | 270.0 | 3.41× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 850.0 | 3.41× faster |
| vstack | 3 elements | 1,345.5 | 394.0 | 3.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,365.0 | 690.0 | 3.43× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 700.0 | 3.43× faster |
| Output reuse: mean | 512 × 3, float64 | 5,220.0 | 1,520.0 | 3.43× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 800.0 | 3.44× faster |
| matmul | 3 elements | 482.8 | 140.4 | 3.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 899.9 | 3.44× faster |
| Arguments: unique equal nan | 512 elements | 7,705.0 | 2,230.0 | 3.46× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 450.0 | 130.0 | 3.46× faster |
| Output reuse: right shift | 8 × 3, int64 | 450.0 | 130.0 | 3.46× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,250.0 | 360.0 | 3.47× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 442.1 | 127.2 | 3.48× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,600.0 | 1,600.0 | 3.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise xor | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place left shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place right shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| Arguments: take clip | 8 × 3, float64 | 700.0 | 200.0 | 3.50× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,235.0 | 1,210.0 | 3.50× faster |
| Output reuse: left shift | 8 × 3, int64 | 455.0 | 130.0 | 3.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 999.9 | 3.50× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,500.0 | 3,850.0 | 3.51× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,230.0 | 350.0 | 3.51× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,870.0 | 530.0 | 3.53× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,250.0 | 3,750.0 | 3.53× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 1,100.0 | 3.55× faster |
| sin | 1,024 elements | 4,118.2 | 1,160.3 | 3.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,050.0 | 1,700.0 | 3.56× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 445.0 | 125.0 | 3.56× faster |
| Arguments: take wrap | 8 × 3, float64 | 715.0 | 200.0 | 3.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,150.0 | 600.0 | 3.58× faster |
| all | 1,024 elements | 1,563.5 | 435.3 | 3.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,000.0 | 3.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,000.0 | 3.60× faster |
| trace | 1 × 3 | 709.5 | 196.5 | 3.61× faster |
| diff | 1,024 elements | 1,562.0 | 432.0 | 3.62× faster |
| vecdot | 3 elements | 449.0 | 124.0 | 3.62× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,950.0 | 1,090.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,900.0 | 800.0 | 3.62× faster |
| ravel multi index | 3 elements | 615.0 | 169.5 | 3.63× faster |
| positive | 1,024 elements | 653.0 | 179.9 | 3.63× faster |
| Output reuse: prod | 512 × 3, float64 | 3,850.0 | 1,060.0 | 3.63× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,000.0 | 1,100.0 | 3.64× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 259.0 | 71.0 | 3.65× faster |
| meshgrid | two 32-element vectors | 6,992.0 | 1,910.0 | 3.66× faster |
| stack | 1,024 elements | 1,848.0 | 504.6 | 3.66× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 600.0 | 3.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 600.0 | 3.67× faster |
| arcsinh | 1,024 elements | 6,716.0 | 1,829.0 | 3.67× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 2,500.0 | 3.68× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 2,500.0 | 3.68× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 950.0 | 3.68× faster |
| Array protocol: iter | 1,024 int64 elements | 19,313.0 | 5,234.1 | 3.69× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,815.0 | 2,660.0 | 3.69× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,598.0 | 5,305.8 | 3.69× faster |
| take | 3 elements | 617.0 | 167.0 | 3.69× faster |
| diff | 3 elements | 1,286.0 | 347.0 | 3.71× faster |
| Arguments: astype dtype | 512 × 3, float64 | 890.0 | 240.0 | 3.71× faster |
| squared length | 1,024 elements | 855.1 | 230.5 | 3.71× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,560.0 | 955.0 | 3.73× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,500.0 | 2,800.0 | 3.75× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,500.0 | 2,800.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 800.0 | 3.75× faster |
| in-place bitwise and | 1,024 elements | 750.0 | 200.0 | 3.75× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 450.0 | 120.0 | 3.75× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,352.9 | 360.5 | 3.75× faster |
| distance | 1,024 elements | 1,788.2 | 475.5 | 3.76× faster |
| Output reuse: argmin | 8 × 3, float64 | 640.0 | 170.0 | 3.76× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,770.0 | 470.0 | 3.77× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,770.0 | 470.0 | 3.77× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 449.3 | 119.3 | 3.77× faster |
| Array protocol: iter | 3 int64 elements | 388.8 | 103.2 | 3.77× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 1,300.0 | 3.77× faster |
| cross | 1,024 × 3 | 16,873.0 | 4,469.4 | 3.78× faster |
| identity | 32 × 32 | 1,336.5 | 353.5 | 3.78× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 2,600.0 | 3.81× faster |
| integer operator.true divide | 3 elements, int64 | 538.6 | 141.4 | 3.81× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,525.0 | 1,450.0 | 3.81× faster |
| isneginf | 1,024 elements | 1,319.0 | 346.0 | 3.81× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,100.0 | 3.82× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 420.0 | 110.0 | 3.82× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,380.0 | 1,670.0 | 3.82× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,450.0 | 900.0 | 3.83× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 700.0 | 3.86× faster |
| integer operator.matmul | 3 elements, int64 | 470.6 | 122.0 | 3.86× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,670.0 | 1,210.0 | 3.86× faster |
| rollaxis | 1 × 3 | 515.0 | 133.0 | 3.87× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 2,500.0 | 3.88× faster |
| Output reuse: argmax | 8 × 3, float64 | 660.0 | 170.0 | 3.88× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,320.0 | 340.0 | 3.88× faster |
| broadcast arrays | 3 elements | 820.0 | 211.0 | 3.89× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 900.0 | 3.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 900.0 | 3.89× faster |
| Arguments: take clip | 512 × 3, float64 | 3,710.0 | 950.0 | 3.91× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,290.0 | 330.0 | 3.91× faster |
| rollaxis | 16 × 64 | 522.0 | 133.5 | 3.91× faster |
| interp.unordered | 1,024 elements | 41,823.5 | 10,691.0 | 3.91× faster |
| flatnonzero | 3 elements | 755.5 | 193.0 | 3.91× faster |
| argmax | 1,024 elements | 1,180.0 | 300.5 | 3.93× faster |
| Output reuse: stack | 8 × 3, float64 | 1,610.0 | 410.0 | 3.93× faster |
| where | 3 elements | 490.6 | 124.4 | 3.94× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,550.0 | 900.0 | 3.94× faster |
| Array protocol: repr | 1,024 int64 elements | 15,799.0 | 4,001.1 | 3.95× faster |
| broadcast arrays | 1,024 elements | 824.0 | 208.0 | 3.96× faster |
| moveaxis | 16 × 64 | 1,661.5 | 418.5 | 3.97× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,700.0 | 3,450.0 | 3.97× faster |
| interp.unordered | 3 elements | 636.5 | 160.0 | 3.98× faster |
| moveaxis | 1 × 3 | 1,665.5 | 418.5 | 3.98× faster |
| full like | 3 elements | 623.0 | 156.5 | 3.98× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 200.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 200.0 | 4.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 900.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,560.0 | 390.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 350.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,120.0 | 280.0 | 4.00× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 805.0 | 200.0 | 4.03× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,655.0 | 410.0 | 4.04× faster |
| unique: return index | 512 elements | 13,160.0 | 3,255.0 | 4.04× faster |
| Arguments: full like shape | 8 × 3, float64 | 810.0 | 200.0 | 4.05× faster |
| ix  | 1,024 elements | 1,467.9 | 362.2 | 4.05× faster |
| Arguments: ones like shape | 8 × 3, float64 | 815.0 | 200.0 | 4.08× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 1,200.0 | 4.08× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,350.0 | 1,310.0 | 4.08× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 860.0 | 210.0 | 4.10× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,110.0 | 270.0 | 4.11× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 850.0 | 4.12× faster |
| rad2deg | 1,024 elements | 1,221.5 | 296.2 | 4.12× faster |
| log10 | 1,024 elements | 4,716.5 | 1,143.5 | 4.12× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| sin out | 512 elements | 2,730.0 | 660.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| searchsorted | 3 elements | 588.5 | 142.0 | 4.14× faster |
| broadcast shapes | 1,024 elements | 806.5 | 194.0 | 4.16× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 600.0 | 4.17× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 875.0 | 210.0 | 4.17× faster |
| ptp | 1,024 elements | 1,544.5 | 370.5 | 4.17× faster |
| stack | 3 elements | 1,331.9 | 319.0 | 4.18× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,830.0 | 1,635.0 | 4.18× faster |
| around | 1,024 elements | 871.0 | 208.5 | 4.18× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,485.0 | 1,310.0 | 4.19× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| ix  | 3 elements | 1,474.2 | 350.0 | 4.21× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 3,200.0 | 4.22× faster |
| degrees | 1,024 elements | 1,225.3 | 290.2 | 4.22× faster |
| cumsum | 1,024 elements | 4,244.0 | 1,004.0 | 4.23× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 850.0 | 200.0 | 4.25× faster |
| hypot | 1,024 elements | 3,051.2 | 712.9 | 4.28× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,100.0 | 490.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,500.0 | 350.0 | 4.29× faster |
| vecdot | 1,024 elements | 886.0 | 206.0 | 4.30× faster |
| full | 3 elements | 490.5 | 114.0 | 4.30× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,810.0 | 420.0 | 4.31× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,450.0 | 800.0 | 4.31× faster |
| identity | 2 × 2 | 1,052.5 | 243.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 780.0 | 180.0 | 4.33× faster |
| interp | 3 elements | 654.5 | 151.0 | 4.33× faster |
| Array protocol: contains | 1,024 int64 elements | 1,129.0 | 259.5 | 4.35× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 850.0 | 4.35× faster |
| broadcast shapes | 3 elements | 843.0 | 193.5 | 4.36× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,180.0 | 500.0 | 4.36× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,500.0 | 800.0 | 4.38× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,750.0 | 400.0 | 4.38× faster |
| Array method: sum | 3 elements | 378.7 | 86.3 | 4.39× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,610.0 | 365.0 | 4.41× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 380.0 | 4.42× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,550.0 | 350.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| Array method: mean | 1,024 elements | 1,547.0 | 347.5 | 4.45× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 650.0 | 4.46× faster |
| integer true divide | 1,024 elements, int64 | 1,702.4 | 381.1 | 4.47× faster |
| 2D vector cross product | pre-existing rows | 315.6 | 70.5 | 4.48× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,095.0 | 6,940.0 | 4.48× faster |
| Array method: all | 3 elements | 636.9 | 142.1 | 4.48× faster |
| integer divide | 1,024 elements, int64 | 1,706.4 | 379.7 | 4.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 800.0 | 4.50× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 600.0 | 4.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 600.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 800.0 | 4.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 800.0 | 4.50× faster |
| round | 1,024 elements | 825.3 | 182.8 | 4.51× faster |
| repeat | 3 elements | 581.0 | 128.5 | 4.52× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,360.0 | 6,890.0 | 4.55× faster |
| operator.matmul | 3 elements | 490.5 | 107.5 | 4.56× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,600.0 | 350.0 | 4.57× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,750.0 | 600.0 | 4.58× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,110.0 | 460.0 | 4.59× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,750.0 | 380.0 | 4.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 800.0 | 4.62× faster |
| nansum | 1,024 elements, finite/NaN | 4,386.0 | 947.5 | 4.63× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,830.0 | 6,005.0 | 4.63× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,360.0 | 290.0 | 4.69× faster |
| hstack | 1,024 elements | 1,442.9 | 307.6 | 4.69× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,650.0 | 350.0 | 4.71× faster |
| inner | 3 elements | 514.0 | 109.0 | 4.72× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,780.0 | 800.0 | 4.73× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,698.8 | 358.4 | 4.74× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 950.0 | 200.0 | 4.75× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,570.0 | 540.0 | 4.76× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,580.0 | 540.0 | 4.78× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,530.0 | 320.0 | 4.78× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,200.0 | 460.0 | 4.78× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,910.0 | 2,070.0 | 4.79× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 500.0 | 4.80× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,400.0 | 500.0 | 4.80× faster |
| ravel multi index | 1,024 elements | 3,675.0 | 765.5 | 4.80× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,500.0 | 5,910.0 | 4.82× faster |
| isposinf | 1,024 elements | 1,669.5 | 346.0 | 4.83× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,905.0 | 2,050.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,350.0 | 900.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| fabs | 1,024 elements | 1,548.5 | 316.0 | 4.90× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,620.0 | 330.0 | 4.91× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,680.0 | 340.0 | 4.94× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,880.0 | 380.0 | 4.95× faster |
| Output reuse: stack | 512 × 3, float64 | 4,485.0 | 900.0 | 4.98× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,545.0 | 310.0 | 4.98× faster |
| expand dims | 3 elements | 1,017.5 | 204.0 | 4.99× faster |
| expand dims | 1,024 elements | 1,025.0 | 205.5 | 4.99× faster |
| take | 1,024 elements | 2,433.5 | 487.0 | 5.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 600.0 | 5.00× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,200.0 | 440.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,000.0 | 200.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,000.0 | 200.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,000.0 | 200.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,500.0 | 1,100.0 | 5.00× faster |
| in-place floor divide | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place right shift | 3 elements | 500.0 | 100.0 | 5.00× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,160.0 | 5,000.0 | 5.03× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,920.0 | 580.0 | 5.03× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,740.0 | 940.0 | 5.04× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 580.0 | 115.0 | 5.04× faster |
| sum | 1,024 elements | 1,088.4 | 215.7 | 5.05× faster |
| argmin | 3 elements | 657.5 | 130.0 | 5.06× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,250.0 | 4,990.0 | 5.06× faster |
| Array method: any | 1,024 elements | 1,233.5 | 241.5 | 5.11× faster |
| zeros like | 1,024 elements | 861.9 | 168.5 | 5.12× faster |
| Output reuse: amax | 8 × 3, float64 | 1,280.0 | 250.0 | 5.12× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,460.0 | 285.0 | 5.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 700.0 | 5.14× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| around | 3 elements | 659.5 | 128.0 | 5.15× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| zeros like: dtype=int | 512 elements | 880.0 | 170.0 | 5.18× faster |
| zeros like: dtype=float | 512 elements | 880.0 | 170.0 | 5.18× faster |
| nonzero | 1,024 elements | 2,954.0 | 569.5 | 5.19× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 1,000.0 | 5.20× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,000.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| zeros like: dtype=bool | 8 elements | 730.0 | 140.0 | 5.21× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,820.0 | 4,950.0 | 5.22× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,855.0 | 4,950.0 | 5.22× faster |
| argsort | 3 elements, non-monotonic | 766.0 | 146.5 | 5.23× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,150.0 | 600.0 | 5.25× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,200.0 | 800.0 | 5.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,050.0 | 200.0 | 5.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,050.0 | 200.0 | 5.25× faster |
| Output reuse: round | 8 × 3, float64 | 630.0 | 120.0 | 5.25× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,525.0 | 1,050.0 | 5.26× faster |
| argmax | 3 elements | 667.5 | 126.5 | 5.28× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,480.0 | 280.0 | 5.29× faster |
| broadcast to | 3 elements | 1,502.0 | 284.0 | 5.29× faster |
| array | 1,024 elements | 20,985.5 | 3,963.7 | 5.29× faster |
| amax | 1,024 elements | 967.6 | 182.6 | 5.30× faster |
| amin | 1,024 elements | 965.6 | 182.2 | 5.30× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,610.0 | 5,010.0 | 5.31× faster |
| broadcast to | 1,024 elements | 1,499.5 | 282.0 | 5.32× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 600.0 | 5.33× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 600.0 | 5.33× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,600.0 | 5.35× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,600.0 | 5.35× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,745.0 | 5,000.0 | 5.35× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,450.0 | 2,700.0 | 5.35× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,750.0 | 700.0 | 5.36× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,700.0 | 5.37× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,700.0 | 5.37× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,700.0 | 5.37× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,330.0 | 620.0 | 5.37× faster |
| dot | 3 elements | 387.6 | 72.0 | 5.38× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 2,600.0 | 5.38× faster |
| meshgrid | two 3-element vectors | 6,333.5 | 1,176.0 | 5.39× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,345.0 | 620.0 | 5.40× faster |
| flatnonzero | 1,024 elements | 3,343.0 | 619.5 | 5.40× faster |
| Output reuse: amin | 8 × 3, float64 | 1,270.0 | 235.0 | 5.40× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,900.0 | 4,970.0 | 5.41× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,250.0 | 600.0 | 5.42× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,500.0 | 830.0 | 5.42× faster |
| 3D vector dot product | pre-existing rows | 386.1 | 71.2 | 5.42× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,100.0 | 2,600.0 | 5.42× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 1,100.0 | 5.45× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,110.0 | 4,960.0 | 5.47× faster |
| interp | 1,024 elements | 4,789.5 | 875.0 | 5.47× faster |
| 2D vector dot product | pre-existing rows | 386.3 | 70.3 | 5.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,500.0 | 1,000.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,200.0 | 400.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,300.0 | 2,600.0 | 5.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 600.0 | 5.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 600.0 | 5.50× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,655.0 | 300.0 | 5.52× faster |
| array split | 1,024 elements | 3,826.5 | 693.5 | 5.52× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 2,600.0 | 5.54× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 900.0 | 5.56× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,835.0 | 330.0 | 5.56× faster |
| split | 1,024 elements | 4,264.5 | 763.0 | 5.59× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 250.0 | 5.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 250.0 | 5.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 250.0 | 5.60× faster |
| split | 3 elements | 3,683.0 | 652.5 | 5.64× faster |
| array split | 3 elements | 3,273.0 | 579.5 | 5.65× faster |
| Array method: mean | 3 elements | 1,316.5 | 233.0 | 5.65× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,700.0 | 2,600.0 | 5.65× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 900.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,380.0 | 420.0 | 5.67× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,400.0 | 600.0 | 5.67× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,890.0 | 510.0 | 5.67× faster |
| argwhere | 1,024 elements | 3,980.6 | 702.1 | 5.67× faster |
| zeros like: dtype=float | 8 elements | 740.0 | 130.0 | 5.69× faster |
| zeros like: dtype=bool | 512 elements | 805.0 | 140.0 | 5.75× faster |
| zeros like: dtype=int | 8 elements | 750.0 | 130.0 | 5.77× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,450.0 | 250.0 | 5.80× faster |
| searchsorted | 1,024 elements | 9,442.0 | 1,611.5 | 5.86× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 900.0 | 5.89× faster |
| ones like | 3 elements | 746.0 | 126.0 | 5.92× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 15,400.0 | 2,600.0 | 5.92× faster |
| Output reuse: radians | 512 × 3, float64 | 1,660.0 | 280.0 | 5.93× faster |
| round | 3 elements | 598.4 | 100.8 | 5.94× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,070.0 | 180.0 | 5.94× faster |
| radians | 1,024 elements | 1,220.2 | 204.8 | 5.96× faster |
| deg2rad | 1,024 elements | 1,226.3 | 204.7 | 5.99× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,880.0 | 2,650.0 | 5.99× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 600.0 | 6.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,600.0 | 600.0 | 6.00× faster |
| Output reuse: logical and | 8 × 3, float64 | 960.0 | 160.0 | 6.00× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,040.0 | 170.0 | 6.12× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,900.0 | 3,415.0 | 6.12× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,265.0 | 370.0 | 6.12× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,285.0 | 535.0 | 6.14× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,650.0 | 430.0 | 6.16× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,220.0 | 360.0 | 6.17× faster |
| argmin | 1,024 elements | 1,187.0 | 191.5 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| unique: return index | 8 elements | 2,730.0 | 440.0 | 6.20× faster |
| Output reuse: sum | 8 × 3, float64 | 1,180.0 | 190.0 | 6.21× faster |
| ones | 3 elements | 528.2 | 84.6 | 6.24× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,150.0 | 500.0 | 6.30× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,150.0 | 500.0 | 6.30× faster |
| Arguments: unique options | 512 elements | 20,650.0 | 3,270.0 | 6.31× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 300.0 | 6.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 300.0 | 6.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,460.0 | 230.0 | 6.35× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,540.0 | 400.0 | 6.35× faster |
| random.randint | 1,024 elements | 8,153.0 | 1,282.5 | 6.36× faster |
| Arguments: interp period | 8 elements | 5,800.0 | 910.0 | 6.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| bincount | 1,024 elements | 1,537.0 | 237.5 | 6.47× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 700.0 | 6.57× faster |
| Output reuse: prod | 8 × 3, float64 | 1,150.0 | 175.0 | 6.57× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,120.0 | 170.0 | 6.59× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 500.0 | 6.60× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 400.0 | 6.62× faster |
| Output reuse: logical xor | 8 × 3, float64 | 935.0 | 140.0 | 6.68× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 700.0 | 6.71× faster |
| Output reuse: take | 8 × 3, float64 | 1,010.0 | 150.0 | 6.73× faster |
| tile | 1,024 elements | 2,101.5 | 311.5 | 6.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,350.0 | 200.0 | 6.75× faster |
| diagflat | 32 elements | 2,524.5 | 373.5 | 6.76× faster |
| prod | 3 elements | 870.5 | 128.5 | 6.77× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,220.0 | 1,210.0 | 6.79× faster |
| 3D vector squared length | pre-existing rows | 421.9 | 61.9 | 6.82× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,320.0 | 1,220.0 | 6.82× faster |
| mean | 1,024 elements | 1,800.5 | 264.0 | 6.82× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,486.0 | 1,976.0 | 6.82× faster |
| squared length | 3 elements | 423.6 | 61.9 | 6.84× faster |
| Output reuse: logical or | 8 × 3, float64 | 960.0 | 140.0 | 6.86× faster |
| ptp | 3 elements | 1,334.0 | 193.0 | 6.91× faster |
| outer | 3 elements | 1,197.0 | 172.5 | 6.94× faster |
| cumsum | 3 elements | 871.0 | 125.5 | 6.94× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,710.0 | 390.0 | 6.95× faster |
| 2D vector squared length | pre-existing rows | 420.6 | 60.4 | 6.96× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 600.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 600.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| random.uniform | 3 elements | 1,080.0 | 153.0 | 7.06× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,450.0 | 200.0 | 7.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,450.0 | 200.0 | 7.25× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,015.0 | 140.0 | 7.25× faster |
| zeros like | 3 elements | 681.6 | 93.8 | 7.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 700.0 | 7.29× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 300.0 | 7.33× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,100.0 | 150.0 | 7.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 500.0 | 7.40× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 700.0 | 7.43× faster |
| Arguments: index memoryview | 8 × 3, float64 | 970.0 | 130.0 | 7.46× faster |
| Output reuse: any | 8 × 3, float64 | 1,235.0 | 165.0 | 7.48× faster |
| any | 3 elements | 1,153.5 | 154.0 | 7.49× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| Output reuse: all | 8 × 3, float64 | 1,200.0 | 160.0 | 7.50× faster |
| isneginf | 3 elements | 848.0 | 113.0 | 7.50× faster |
| var | 1,024 elements | 5,506.0 | 730.5 | 7.54× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,200.0 | 1,600.0 | 7.62× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,220.0 | 160.0 | 7.62× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,290.0 | 300.0 | 7.63× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,900.0 | 1,550.0 | 7.68× faster |
| interp.periodic | 3 elements | 5,614.0 | 730.5 | 7.69× faster |
| hstack | 3 elements | 971.9 | 125.9 | 7.72× faster |
| std | 1,024 elements | 5,889.5 | 756.5 | 7.79× faster |
| Output reuse: isneginf | 8 × 3, float64 | 860.0 | 110.0 | 7.82× faster |
| clip | 3 elements | 1,172.2 | 149.6 | 7.84× faster |
| diagflat | 3 elements | 2,187.0 | 279.0 | 7.84× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,590.0 | 330.0 | 7.85× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,560.0 | 325.0 | 7.88× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,920.0 | 1,640.0 | 7.88× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,665.0 | 1,590.0 | 7.97× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,885.0 | 360.0 | 8.01× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,620.0 | 1,570.0 | 8.04× faster |
| linspace: dtype=int64 | 8 samples | 3,220.0 | 400.0 | 8.05× faster |
| cumprod | 3 elements | 796.3 | 96.0 | 8.29× faster |
| linspace: dtype=float64 | 8 samples | 2,830.0 | 340.0 | 8.32× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 300.0 | 8.33× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,110.0 | 250.0 | 8.44× faster |
| amax | 3 elements | 843.5 | 99.4 | 8.49× faster |
| amin | 3 elements | 844.0 | 99.4 | 8.49× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,200.0 | 140.0 | 8.57× faster |
| Output reuse: take | 512 × 3, float64 | 3,450.0 | 400.0 | 8.62× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,300.0 | 150.0 | 8.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 300.0 | 8.67× faster |
| indices | 2 × 2 | 1,541.0 | 177.5 | 8.68× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,740.0 | 200.0 | 8.70× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,740.0 | 200.0 | 8.70× faster |
| 3D vector squared distance | pre-existing rows | 664.6 | 75.1 | 8.85× faster |
| squared distance | 3 elements | 668.0 | 74.9 | 8.92× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 200.0 | 9.00× faster |
| linspace: dtype=bool | 8 samples | 2,980.0 | 330.0 | 9.03× faster |
| sum | 3 elements | 874.9 | 96.4 | 9.08× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,270.0 | 1,450.0 | 9.15× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,850.0 | 200.0 | 9.25× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 700.0 | 9.29× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 700.0 | 9.29× faster |
| Output reuse: any | 512 × 3, float64 | 4,320.0 | 465.0 | 9.29× faster |
| roll | 1,024 elements | 3,822.5 | 411.0 | 9.30× faster |
| 2D vector squared distance | pre-existing rows | 670.5 | 71.8 | 9.34× faster |
| linspace | 1,024 elements | 3,194.4 | 337.4 | 9.47× faster |
| distance | 3 elements | 1,076.1 | 113.1 | 9.51× faster |
| linspace: endpoint=False | 8 samples | 2,440.0 | 255.0 | 9.57× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,215.0 | 230.0 | 9.63× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 110.0 | 9.64× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,220.0 | 230.0 | 9.65× faster |
| linspace: retstep=True | 8 samples | 2,615.0 | 270.0 | 9.69× faster |
| 3D vector distance | pre-existing rows | 1,108.7 | 112.8 | 9.83× faster |
| 2D vector distance | pre-existing rows | 1,085.4 | 110.2 | 9.85× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 700.0 | 9.86× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 699.9 | 9.86× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,275.0 | 330.0 | 9.92× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,950.0 | 700.0 | 9.93× faster |
| linalg.norm | 3 elements | 772.6 | 77.8 | 9.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 200.0 | 10.00× faster |
| Output reuse: all | 512 × 3, float64 | 4,600.0 | 460.0 | 10.00× faster |
| isposinf | 3 elements | 1,345.0 | 134.5 | 10.00× faster |
| 3D vector length (norm) | pre-existing rows | 775.3 | 77.4 | 10.02× faster |
| all | 3 elements | 1,051.2 | 103.9 | 10.12× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,740.0 | 170.0 | 10.24× faster |
| 2D vector length (norm) | pre-existing rows | 773.6 | 75.5 | 10.25× faster |
| nansum | 3 elements, finite/NaN | 2,233.5 | 216.0 | 10.34× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,760.0 | 170.0 | 10.35× faster |
| determinant | 3 × 3 | 1,392.0 | 133.5 | 10.43× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 200.0 | 10.50× faster |
| any | 1,024 elements | 1,629.5 | 155.0 | 10.51× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 300.0 | 10.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 300.0 | 10.67× faster |
| linalg.det | 3 × 3 | 1,420.6 | 133.0 | 10.68× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 300.0 | 11.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 300.0 | 11.00× faster |
| mean | 3 elements | 1,580.5 | 143.5 | 11.01× faster |
| random.randint | 3 elements | 2,374.5 | 213.0 | 11.15× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,830.0 | 160.0 | 11.44× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 600.0 | 11.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 200.0 | 11.50× faster |
| Output reuse: mean | 8 × 3, float64 | 2,210.0 | 190.0 | 11.63× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 300.0 | 11.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 300.0 | 11.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 300.0 | 11.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 300.0 | 12.00× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,560.0 | 130.0 | 12.00× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,935.0 | 655.0 | 12.11× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,100.0 | 500.0 | 12.20× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,100.0 | 500.0 | 12.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,100.0 | 500.0 | 12.20× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,360.0 | 1,090.0 | 12.26× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,150.0 | 500.0 | 12.30× faster |
| Output reuse: var | 8 × 3, float64 | 5,200.0 | 420.0 | 12.38× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 200.0 | 12.50× faster |
| tile | 3 elements | 1,655.5 | 132.0 | 12.54× faster |
| unique: return counts | 8 elements | 4,810.0 | 380.0 | 12.66× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,650.0 | 2,085.0 | 12.78× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,400.0 | 500.0 | 12.80× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,725.0 | 2,080.0 | 12.85× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 200.0 | 13.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,500.0 | 500.0 | 13.00× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 200.0 | 13.00× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,800.0 | 900.0 | 13.11× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,065.0 | 2,045.0 | 13.23× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,060.0 | 2,040.0 | 13.26× faster |
| nanmax | 3 elements, finite/NaN | 1,597.0 | 119.5 | 13.36× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,700.0 | 500.0 | 13.40× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,700.0 | 500.0 | 13.40× faster |
| normalize | 3 elements | 1,202.1 | 89.7 | 13.40× faster |
| nanmin | 3 elements, finite/NaN | 1,584.0 | 118.0 | 13.42× faster |
| argwhere | 3 elements | 1,338.9 | 97.8 | 13.69× faster |
| Output reuse: std | 8 × 3, float64 | 5,480.0 | 400.0 | 13.70× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,920.0 | 140.0 | 13.71× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,500.0 | 400.0 | 13.75× faster |
| 3D vector normalization | pre-existing rows | 1,249.0 | 89.5 | 13.96× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,670.0 | 190.0 | 14.05× faster |
| 2D vector normalization | pre-existing rows | 1,240.1 | 87.5 | 14.17× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,700.0 | 400.0 | 14.25× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,800.0 | 400.0 | 14.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 400.0 | 14.75× faster |
| Array protocol: contains | 3 int64 elements | 884.6 | 59.3 | 14.92× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,385.0 | 560.0 | 14.97× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 400.0 | 15.00× faster |
| roll | 3 elements | 3,487.0 | 232.0 | 15.03× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,615.0 | 1,950.0 | 15.19× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,335.0 | 480.0 | 15.28× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,150.0 | 400.0 | 15.37× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,150.0 | 400.0 | 15.37× faster |
| random.seed | seed value | 1,426.0 | 92.5 | 15.42× faster |
| linspace | 3 elements | 2,457.9 | 158.8 | 15.48× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,280.0 | 1,920.0 | 15.77× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,935.0 | 1,580.0 | 15.78× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,070.0 | 1,580.0 | 15.87× faster |
| Arguments: unique options | 8 elements | 8,255.0 | 510.0 | 16.19× faster |
| Arguments: unique equal nan | 8 elements | 4,615.0 | 285.0 | 16.19× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,380.0 | 330.0 | 16.30× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,235.0 | 440.0 | 16.44× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,560.0 | 1,540.0 | 16.60× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,520.0 | 150.0 | 16.80× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,745.0 | 1,530.0 | 16.83× faster |
| Arguments: var correction | 8 × 3, float64 | 5,250.0 | 310.0 | 16.94× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,220.0 | 1,950.0 | 17.04× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,550.0 | 1,930.0 | 17.38× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,250.0 | 290.0 | 18.10× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 300.0 | 18.67× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,640.0 | 300.0 | 18.80× faster |
| Arguments: std correction | 8 × 3, float64 | 5,580.0 | 290.0 | 19.24× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,580.0 | 280.0 | 19.93× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,055.0 | 820.0 | 22.02× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,395.0 | 640.0 | 27.18× faster |
| unique | 1,024 elements | 12,324.0 | 420.9 | 29.28× faster |
| unique: axis=0, return index | 8 × 2 | 14,145.0 | 450.0 | 31.43× faster |
| isclose | 3 elements | 7,963.0 | 244.0 | 32.64× faster |
| std | 3 elements | 4,973.5 | 151.0 | 32.94× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 186,255.0 | 5,210.0 | 35.75× faster |
| unique: axis=0, return counts | 512 × 2 | 135,875.0 | 3,725.0 | 36.48× faster |
| var | 3 elements | 4,583.5 | 123.0 | 37.26× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,840.0 | 520.0 | 38.15× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 153,305.0 | 3,735.0 | 41.05× faster |
| unique | 3 elements | 7,500.0 | 178.6 | 41.99× faster |
| unique: axis=0, return index | 512 × 2 | 145,605.0 | 3,460.0 | 42.08× faster |
| unique: axis=0, return counts | 8 × 2 | 16,025.0 | 380.0 | 42.17× faster |
| allclose | 3 elements | 9,142.0 | 168.0 | 54.42× faster |
| 3D vector cross product | pre-existing rows | 9,691.0 | 94.9 | 102.12× faster |
| cross | 3 elements | 9,840.0 | 94.7 | 103.91× faster |
| Array protocol: repr | 3 int64 elements | 11,215.0 | 81.7 | 137.27× faster |
| coplanar | 4 points | 12,243.5 | 63.0 | 194.34× faster |
| coplanar | 1,024 points | 757,432.0 | 986.5 | 767.80× faster |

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

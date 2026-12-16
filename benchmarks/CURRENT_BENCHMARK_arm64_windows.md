# nvarray full benchmark (arm64, windows)

**2026-12-16 07:41 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1986/1997**
Median nvarray vs NumPy: **2.96× faster** · Average nvarray vs NumPy: **4.67× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 77.0 | 91.0 | 1.18× slower |
| asarray **NumPy wins** | 3 elements | 77.0 | 89.5 | 1.16× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 76.5 | 85.0 | 1.11× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 76.5 | 85.0 | 1.11× slower |
| Arguments: array copy **NumPy wins** | 512 × 3, float64 | 100.0 | 110.0 | 1.10× slower |
| Arguments: asarray copy **NumPy wins** | 512 × 3, float64 | 100.0 | 105.0 | 1.05× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 51.1 | 51.4 | 1.01× slower |
| Array protocol: len | 1,024 int64 elements | 51.2 | 51.2 | same speed |
| Arguments: array copy | 8 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 110.0 | same speed |
| Array method: tobytes | 1,024 elements | 197.6 | 191.4 | 1.03× faster |
| Array method: tobytes | 3 elements | 81.3 | 76.5 | 1.06× faster |
| Array method: tolist | 3 elements | 100.0 | 92.7 | 1.08× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,032.0 | 44,614.5 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 55,322.5 | 48,920.5 | 1.13× faster |
| Array method: reshape | 1,024 elements | 137.4 | 119.3 | 1.15× faster |
| Array method: tolist | 1,024 elements | 11,695.5 | 10,047.0 | 1.16× faster |
| Array protocol: reversed | 3 int64 elements | 209.5 | 178.5 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,367.6 | 1,160.4 | 1.18× faster |
| Output reuse: isnan | 512 × 3, float64 | 430.0 | 350.0 | 1.23× faster |
| Output reuse: isfinite | 512 × 3, float64 | 420.0 | 340.0 | 1.24× faster |
| Array method: tolist.rows | 3 × 3 float64 | 155.0 | 124.5 | 1.24× faster |
| Array method: transpose | 3 elements | 176.5 | 141.5 | 1.25× faster |
| Output reuse: isinf | 512 × 3, float64 | 440.0 | 350.0 | 1.26× faster |
| Array method: reshape | 3 elements | 136.8 | 108.3 | 1.26× faster |
| Array method: ravel | 1,024 elements | 97.4 | 76.0 | 1.28× faster |
| Array method: ravel | 3 elements | 98.2 | 76.1 | 1.29× faster |
| Array method: transpose | 1,024 elements | 176.0 | 136.0 | 1.29× faster |
| Output reuse: sqrt | 512 × 3, float64 | 770.0 | 580.0 | 1.33× faster |
| float64 | scalar 3 | 105.5 | 79.0 | 1.34× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,556.0 | 1,160.2 | 1.34× faster |
| float64 | scalar 1,024 | 106.0 | 78.5 | 1.35× faster |
| iterable | 3 elements | 107.5 | 79.5 | 1.35× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,338.5 | 37,658.0 | 1.36× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 111.0 | 81.0 | 1.37× faster |
| iterable | 1,024 elements | 108.5 | 79.0 | 1.37× faster |
| Arguments: bincount weights | 512 elements | 1,060.0 | 760.0 | 1.39× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 46,964.0 | 33,566.0 | 1.40× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,860.0 | 4,150.0 | 1.41× faster |
| zeros | 1,024 elements | 229.9 | 162.6 | 1.41× faster |
| Arguments: empty like shape | 8 × 3, float64 | 270.0 | 190.0 | 1.42× faster |
| Output reuse: trunc | 512 × 3, float64 | 450.0 | 315.0 | 1.43× faster |
| Output reuse: square | 8 × 3, float64 | 250.0 | 170.0 | 1.47× faster |
| sin out | 8 elements | 280.0 | 190.0 | 1.47× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,850.0 | 3,950.0 | 1.48× faster |
| nvarray | 1,024 elements | 229.7 | 153.8 | 1.49× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 800.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| in-place power | 3 elements | 300.0 | 200.0 | 1.50× faster |
| fmax | 1,024 elements | 527.0 | 348.5 | 1.51× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,273.6 | 1,503.1 | 1.51× faster |
| fmin.different | 1,024 elements | 493.0 | 325.5 | 1.51× faster |
| fmin | 1,024 elements | 529.5 | 349.5 | 1.52× faster |
| zeros | 3 elements | 119.7 | 79.0 | 1.52× faster |
| Arguments: empty like shape | 512 × 3, float64 | 290.0 | 190.0 | 1.53× faster |
| nvarray | 3 elements | 119.7 | 78.3 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,500.0 | 1.53× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 1,300.0 | 1.54× faster |
| empty | 3 elements | 120.1 | 77.5 | 1.55× faster |
| trunc | 3 elements | 253.5 | 163.0 | 1.56× faster |
| integer operator.add | 1,024 elements, int64 | 473.7 | 303.5 | 1.56× faster |
| Output reuse: trunc | 8 × 3, float64 | 250.0 | 160.0 | 1.56× faster |
| interp.periodic | 1,024 elements | 25,639.0 | 16,398.0 | 1.56× faster |
| integer add | 1,024 elements, int64 | 494.7 | 313.4 | 1.58× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,819.2 | 2,402.8 | 1.59× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| Output reuse: square | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| mod | 3 elements | 296.2 | 183.7 | 1.61× faster |
| remainder | 3 elements | 296.1 | 183.6 | 1.61× faster |
| ndim | 1,024 elements | 152.0 | 93.5 | 1.63× faster |
| Output reuse: rint | 512 × 3, float64 | 440.0 | 270.0 | 1.63× faster |
| true divide | 3 elements | 270.5 | 165.9 | 1.63× faster |
| divide | 3 elements | 270.1 | 165.6 | 1.63× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,655.0 | 9,560.0 | 1.64× faster |
| sqrt out | 512 elements | 460.0 | 280.0 | 1.64× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,705.0 | 9,555.0 | 1.64× faster |
| ndim | 3 elements | 153.0 | 93.0 | 1.65× faster |
| sqrt | 1,024 elements | 638.5 | 387.7 | 1.65× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,905.0 | 9,640.0 | 1.65× faster |
| abs | 1,024 elements | 440.7 | 266.4 | 1.65× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,450.0 | 1.66× faster |
| Output reuse: degrees | 8 × 3, float64 | 265.0 | 160.0 | 1.66× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,000.0 | 1,200.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| absolute | 1,024 elements | 444.4 | 266.5 | 1.67× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,250.0 | 1.68× faster |
| Output reuse: expm1 | 8 × 3, float64 | 320.0 | 190.0 | 1.68× faster |
| negative | 1,024 elements | 437.5 | 259.5 | 1.69× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,600.0 | 1.69× faster |
| Output reuse: radians | 8 × 3, float64 | 270.0 | 160.0 | 1.69× faster |
| Output reuse: log2 | 8 × 3, float64 | 305.0 | 180.0 | 1.69× faster |
| Output reuse: minimum | 512 × 3, float64 | 900.0 | 530.0 | 1.70× faster |
| Output reuse: exp | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| fabs | 3 elements | 255.5 | 149.5 | 1.71× faster |
| trunc | 1,024 elements | 449.0 | 262.0 | 1.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,200.0 | 700.0 | 1.71× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| Output reuse: clip | 512 × 3, float64 | 2,280.0 | 1,330.0 | 1.71× faster |
| Output reuse: maximum | 512 × 3, float64 | 910.0 | 530.0 | 1.72× faster |
| ones | 1,024 elements | 709.3 | 412.9 | 1.72× faster |
| empty | 1,024 elements | 141.6 | 82.4 | 1.72× faster |
| Output reuse: divide | 512 × 3, float64 | 690.0 | 400.0 | 1.72× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 5,300.0 | 1.74× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 330.0 | 190.0 | 1.74× faster |
| Arguments: searchsorted right | 512 elements | 660.0 | 380.0 | 1.74× faster |
| Output reuse: arctan | 8 × 3, float64 | 330.0 | 190.0 | 1.74× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,520.0 | 870.0 | 1.75× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 700.0 | 400.0 | 1.75× faster |
| Output reuse: sinh | 8 × 3, float64 | 350.0 | 200.0 | 1.75× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,400.0 | 1.76× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,320.0 | 750.0 | 1.76× faster |
| fmin | 3 elements | 282.0 | 160.0 | 1.76× faster |
| Output reuse: amax | 512 × 3, float64 | 9,280.0 | 5,260.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| Output reuse: floor | 512 × 3, float64 | 450.0 | 255.0 | 1.76× faster |
| isinf | 1,024 elements | 422.5 | 239.0 | 1.77× faster |
| isnan | 1,024 elements | 423.5 | 239.5 | 1.77× faster |
| integer maximum | 1,024 elements, int64 | 536.6 | 303.0 | 1.77× faster |
| Output reuse: log | 8 × 3, float64 | 310.0 | 175.0 | 1.77× faster |
| Output reuse: signbit | 512 × 3, float64 | 390.0 | 220.0 | 1.77× faster |
| empty like | 3 elements | 205.0 | 115.5 | 1.77× faster |
| Array protocol: unpickle | 3 int64 elements | 1,969.5 | 1,108.6 | 1.78× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 450.0 | 1.78× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 450.0 | 1.78× faster |
| Arguments: fromiter count | 8 Python integers | 480.0 | 270.0 | 1.78× faster |
| 3D vector component-wise division | pre-existing rows | 256.8 | 144.4 | 1.78× faster |
| size | 1,024 elements | 180.0 | 101.0 | 1.78× faster |
| Output reuse: tan | 512 × 3, float64 | 4,570.0 | 2,560.0 | 1.79× faster |
| integer minimum | 1,024 elements, int64 | 539.2 | 301.9 | 1.79× faster |
| Output reuse: arcsin | 8 × 3, float64 | 340.0 | 190.0 | 1.79× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,370.0 | 765.0 | 1.79× faster |
| Array method: flatten | 3 elements | 163.7 | 91.3 | 1.79× faster |
| sinh | 3 elements | 254.0 | 141.5 | 1.80× faster |
| Output reuse: divmod | 8 × 3, float64 | 890.0 | 495.0 | 1.80× faster |
| array | 3 elements | 220.2 | 122.4 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| Arguments: bincount weights | 8 elements | 360.0 | 200.0 | 1.80× faster |
| Output reuse: abs | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| size | 3 elements | 180.0 | 100.0 | 1.80× faster |
| square | 3 elements | 255.5 | 141.5 | 1.81× faster |
| Array method: copy | 3 elements | 163.4 | 90.4 | 1.81× faster |
| fmax | 3 elements | 288.5 | 159.5 | 1.81× faster |
| floor divide | 3 elements | 298.0 | 164.3 | 1.81× faster |
| logical not | 1,024 elements | 699.2 | 385.1 | 1.82× faster |
| arcsinh | 3 elements | 263.5 | 145.0 | 1.82× faster |
| integer not equal | 1,024 elements, int64 | 484.9 | 266.5 | 1.82× faster |
| frombuffer.writable | 1,024 elements | 163.0 | 89.5 | 1.82× faster |
| 2D vector component-wise division | pre-existing rows | 257.6 | 141.4 | 1.82× faster |
| integer add | 3 elements, int64 | 273.1 | 149.8 | 1.82× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Array method: prod | 1,024 elements | 1,686.0 | 922.5 | 1.83× faster |
| frombuffer.writable | 3 elements | 164.5 | 90.0 | 1.83× faster |
| floor divide | 1,024 elements | 7,532.3 | 4,120.4 | 1.83× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 550.0 | 300.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| rint | 3 elements | 245.0 | 133.5 | 1.84× faster |
| fromiter | 3 elements | 391.0 | 213.0 | 1.84× faster |
| integer equal | 1,024 elements, int64 | 454.6 | 247.5 | 1.84× faster |
| Output reuse: ceil | 512 × 3, float64 | 460.0 | 250.0 | 1.84× faster |
| copysign | 1,024 elements | 714.5 | 388.0 | 1.84× faster |
| integer less equal | 1,024 elements, int64 | 456.3 | 247.4 | 1.84× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| sqrt out | 8 elements | 240.0 | 130.0 | 1.85× faster |
| integer less | 1,024 elements, int64 | 456.6 | 246.7 | 1.85× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 1,350.0 | 1.85× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,400.0 | 1.86× faster |
| Output reuse: not equal | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| Output reuse: less | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| Output reuse: greater | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| Output reuse: greater equal | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| integer greater equal | 1,024 elements, int64 | 460.8 | 246.8 | 1.87× faster |
| integer greater | 1,024 elements, int64 | 462.7 | 247.8 | 1.87× faster |
| Output reuse: amin | 512 × 3, float64 | 9,290.0 | 4,960.0 | 1.87× faster |
| Array method: copy | 1,024 elements | 333.7 | 178.1 | 1.87× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,600.0 | 1.88× faster |
| Output reuse: floor divide | 8 × 3, float64 | 600.0 | 320.0 | 1.88× faster |
| integer operator.not equal | 1,024 elements, int64 | 480.0 | 255.8 | 1.88× faster |
| Output reuse: equal | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| Output reuse: less equal | 512 × 3, float64 | 790.0 | 420.0 | 1.88× faster |
| arcsin | 3 elements | 260.0 | 138.0 | 1.88× faster |
| integer subtract | 1,024 elements, int64 | 498.6 | 264.4 | 1.89× faster |
| add | 1,024 elements | 510.0 | 270.2 | 1.89× faster |
| unique: return counts | 512 elements | 7,250.0 | 3,840.0 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 850.0 | 450.0 | 1.89× faster |
| Output reuse: log1p | 8 × 3, float64 | 360.0 | 190.0 | 1.89× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,840.0 | 970.0 | 1.90× faster |
| integer operator.greater equal | 1,024 elements, int64 | 445.9 | 234.6 | 1.90× faster |
| arctan | 3 elements | 268.0 | 141.0 | 1.90× faster |
| Output reuse: sign | 512 × 3, float64 | 990.0 | 520.0 | 1.90× faster |
| integer operator.equal | 1,024 elements, int64 | 446.5 | 234.2 | 1.91× faster |
| integer operator.greater | 1,024 elements, int64 | 444.9 | 233.3 | 1.91× faster |
| integer multiply | 3 elements, int64 | 275.2 | 144.2 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 745.0 | 390.0 | 1.91× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,150.0 | 1.91× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,380.0 | 4,380.0 | 1.91× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| Output reuse: invert | 512 × 3, int64 | 460.0 | 240.0 | 1.92× faster |
| integer operator.less equal | 1,024 elements, int64 | 450.5 | 234.7 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: abs | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| integer operator.less | 1,024 elements, int64 | 450.5 | 234.1 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,350.0 | 1.93× faster |
| multiply | 1,024 elements | 507.6 | 263.3 | 1.93× faster |
| fmin.different | 3 elements | 256.5 | 133.0 | 1.93× faster |
| Output reuse: power | 512 × 3, float64 | 10,140.0 | 5,255.0 | 1.93× faster |
| subtract | 1,024 elements | 505.6 | 261.9 | 1.93× faster |
| frombuffer | 3 elements | 167.0 | 86.5 | 1.93× faster |
| nanmax | 1,024 elements, finite/NaN | 1,780.5 | 922.0 | 1.93× faster |
| integer subtract | 3 elements, int64 | 276.0 | 142.7 | 1.93× faster |
| frombuffer | 1,024 elements | 166.5 | 86.0 | 1.94× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 910.0 | 470.0 | 1.94× faster |
| Output reuse: negative | 512 × 3, float64 | 465.0 | 240.0 | 1.94× faster |
| expm1 | 3 elements | 261.0 | 134.5 | 1.94× faster |
| left shift | 3 elements | 274.0 | 141.0 | 1.94× faster |
| bitwise or | 1,024 elements | 496.9 | 255.7 | 1.94× faster |
| full | 1,024 elements | 679.5 | 349.5 | 1.94× faster |
| log10 | 3 elements | 265.5 | 136.5 | 1.95× faster |
| bitwise xor | 1,024 elements | 494.6 | 254.0 | 1.95× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,520.0 | 780.0 | 1.95× faster |
| integer operator.add | 3 elements, int64 | 258.7 | 132.5 | 1.95× faster |
| isscalar | 1,024 elements | 436.5 | 223.5 | 1.95× faster |
| bitwise and | 1,024 elements | 497.4 | 254.4 | 1.96× faster |
| Array method: flatten | 1,024 elements | 352.1 | 179.9 | 1.96× faster |
| divmod | 1,024 elements | 7,918.5 | 4,036.4 | 1.96× faster |
| Output reuse: logical not | 8 × 3, float64 | 265.0 | 135.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,500.0 | 2,800.0 | 1.96× faster |
| integer operator.subtract | 1,024 elements, int64 | 487.5 | 248.1 | 1.96× faster |
| integer floor divide | 3 elements, int64 | 275.8 | 140.1 | 1.97× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 3,300.0 | 1.97× faster |
| isscalar | 3 elements | 436.5 | 221.0 | 1.98× faster |
| exp | 3 elements | 256.0 | 129.5 | 1.98× faster |
| Array method: astype | 3 elements | 202.5 | 102.4 | 1.98× faster |
| right shift | 3 elements | 274.7 | 138.8 | 1.98× faster |
| Output reuse: copysign | 512 × 3, float64 | 960.0 | 485.0 | 1.98× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 478.2 | 240.8 | 1.99× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 479.3 | 240.4 | 1.99× faster |
| operator.xor | 1,024 elements | 480.7 | 240.5 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 999.9 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,600.0 | 2,800.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,600.0 | 2,800.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,600.0 | 2,800.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 800.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 250.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 4,200.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 350.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 200.0 | 2.00× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: rint | 8 × 3, float64 | 240.0 | 120.0 | 2.00× faster |
| Output reuse: sign | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| integer power | 3 elements, int64 | 275.8 | 137.4 | 2.01× faster |
| log1p | 3 elements | 272.0 | 135.5 | 2.01× faster |
| log2 | 3 elements | 261.0 | 129.5 | 2.02× faster |
| nanmin | 1,024 elements, finite/NaN | 1,863.0 | 924.0 | 2.02× faster |
| operator.divmod | 3 elements | 565.0 | 280.2 | 2.02× faster |
| integer pow | 3 elements, int64 | 276.0 | 136.7 | 2.02× faster |
| log | 3 elements | 260.5 | 129.0 | 2.02× faster |
| square | 1,024 elements | 448.5 | 222.0 | 2.02× faster |
| rint | 1,024 elements | 437.5 | 216.5 | 2.02× faster |
| logical and | 1,024 elements | 1,028.4 | 506.8 | 2.03× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 610.0 | 300.0 | 2.03× faster |
| true divide | 1,024 elements | 510.4 | 250.9 | 2.03× faster |
| Array protocol: pickle | 3 int64 elements | 3,138.5 | 1,542.5 | 2.03× faster |
| divide | 1,024 elements | 510.6 | 250.5 | 2.04× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,650.0 | 1,300.0 | 2.04× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,300.0 | 5,050.0 | 2.04× faster |
| logical xor | 3 elements | 277.1 | 135.7 | 2.04× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,100.0 | 2.05× faster |
| bincount | 3 elements | 267.0 | 130.5 | 2.05× faster |
| where(condition): 2d | 8 × 2 | 430.0 | 210.0 | 2.05× faster |
| isfinite | 1,024 elements | 415.0 | 202.5 | 2.05× faster |
| full like | 1,024 elements | 799.5 | 390.0 | 2.05× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,500.0 | 2.05× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,700.0 | 5,200.0 | 2.06× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,700.0 | 5,200.0 | 2.06× faster |
| Output reuse: log10 | 8 × 3, float64 | 350.0 | 170.0 | 2.06× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,100.0 | 4,900.0 | 2.06× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 330.0 | 160.0 | 2.06× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 990.0 | 480.0 | 2.06× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 160.0 | 2.06× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,700.0 | 4,700.0 | 2.06× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 320.0 | 155.0 | 2.06× faster |
| integer multiply | 1,024 elements, int64 | 790.9 | 383.0 | 2.07× faster |
| integer operator.multiply | 3 elements, int64 | 260.5 | 125.9 | 2.07× faster |
| Output reuse: vecdot | 8 × 3, float64 | 580.0 | 280.0 | 2.07× faster |
| operator.left shift | 3 elements | 260.1 | 125.5 | 2.07× faster |
| logical or | 3 elements | 280.7 | 135.4 | 2.07× faster |
| bitwise and | 3 elements | 274.3 | 132.3 | 2.07× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 4,000.0 | 2.08× faster |
| integer operator.subtract | 3 elements, int64 | 261.9 | 126.2 | 2.08× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| Output reuse: fmax | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| Output reuse: fmin | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| maximum | 1,024 elements | 515.8 | 248.3 | 2.08× faster |
| round.decimals | 3 elements | 1,454.5 | 699.5 | 2.08× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,200.0 | 4,900.0 | 2.08× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,160.0 | 3,920.0 | 2.08× faster |
| bitwise or | 3 elements | 275.5 | 132.3 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 4,800.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: floor | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: ceil | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| right shift | 1,024 elements | 544.9 | 261.3 | 2.09× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,190.0 | 1,050.0 | 2.09× faster |
| integer less equal | 3 elements, int64 | 275.5 | 131.9 | 2.09× faster |
| minimum | 1,024 elements | 517.8 | 247.9 | 2.09× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 815.0 | 390.0 | 2.09× faster |
| linspace: dtype=float64 | 512 samples | 3,250.0 | 1,555.0 | 2.09× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,100.0 | 2.09× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,500.0 | 2,630.0 | 2.09× faster |
| integer mod | 3 elements, int64 | 275.9 | 131.7 | 2.09× faster |
| shape | 3 elements | 164.5 | 78.5 | 2.10× faster |
| copy | 1,024 elements | 500.0 | 238.5 | 2.10× faster |
| bitwise xor | 3 elements | 275.3 | 131.2 | 2.10× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,300.0 | 3,000.0 | 2.10× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,550.0 | 5,500.0 | 2.10× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,360.0 | 1,600.0 | 2.10× faster |
| operator.right shift | 3 elements | 260.9 | 124.2 | 2.10× faster |
| integer remainder | 3 elements, int64 | 277.2 | 131.9 | 2.10× faster |
| integer greater | 3 elements, int64 | 276.4 | 131.4 | 2.10× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 4,700.0 | 2.11× faster |
| integer equal | 3 elements, int64 | 274.5 | 130.3 | 2.11× faster |
| operator.floordiv | 3 elements | 262.9 | 124.7 | 2.11× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,750.0 | 3,200.0 | 2.11× faster |
| integer operator.multiply | 1,024 elements, int64 | 774.1 | 365.9 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| integer less | 3 elements, int64 | 275.4 | 129.9 | 2.12× faster |
| shape | 1,024 elements | 165.5 | 78.0 | 2.12× faster |
| operator.right shift | 1,024 elements | 535.3 | 252.0 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 800.0 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 850.0 | 400.0 | 2.12× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 800.0 | 2.12× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 160.0 | 2.12× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 799.9 | 2.13× faster |
| integer not equal | 3 elements, int64 | 276.7 | 130.0 | 2.13× faster |
| integer greater equal | 3 elements, int64 | 277.2 | 130.1 | 2.13× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,785.0 | 6,000.0 | 2.13× faster |
| Output reuse: sin | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 620.0 | 290.0 | 2.14× faster |
| signbit | 1,024 elements | 403.0 | 188.5 | 2.14× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,555.0 | 5,870.0 | 2.14× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,220.0 | 570.0 | 2.14× faster |
| not equal | 3 elements | 282.4 | 131.9 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| Output reuse: cos | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| result type | 1,024 elements | 143.2 | 66.8 | 2.14× faster |
| equal | 3 elements | 282.1 | 131.2 | 2.15× faster |
| around.decimals | 3 elements | 1,488.0 | 692.0 | 2.15× faster |
| integer divmod | 3 elements, int64 | 571.5 | 265.5 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| where(condition): 1d | 8 elements | 280.0 | 130.0 | 2.15× faster |
| result type | 3 elements | 143.9 | 66.8 | 2.15× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 3,800.0 | 2.16× faster |
| greater | 3 elements | 284.7 | 131.9 | 2.16× faster |
| copy | 3 elements | 318.5 | 147.5 | 2.16× faster |
| Output reuse: exp | 512 × 3, float64 | 3,240.0 | 1,500.0 | 2.16× faster |
| less equal | 3 elements | 283.7 | 131.3 | 2.16× faster |
| Array method: max | 1,024 elements | 492.5 | 227.9 | 2.16× faster |
| ones like | 1,024 elements | 950.0 | 439.0 | 2.16× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,900.0 | 1,340.0 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 650.0 | 300.0 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 300.0 | 2.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| Output reuse: negative | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| Output reuse: positive | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| Output reuse: isfinite | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| Output reuse: divide | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| Output reuse: invert | 8 × 3, int64 | 260.0 | 120.0 | 2.17× faster |
| integer operator.power | 3 elements, int64 | 262.0 | 120.9 | 2.17× faster |
| Output reuse: add | 512 × 3, float64 | 630.0 | 290.0 | 2.17× faster |
| Output reuse: multiply | 512 × 3, float64 | 630.0 | 290.0 | 2.17× faster |
| less | 3 elements | 283.9 | 130.6 | 2.17× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 370.0 | 170.0 | 2.18× faster |
| where(condition): 1d | 512 elements | 1,155.0 | 530.0 | 2.18× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,500.0 | 3,900.0 | 2.18× faster |
| left shift | 1,024 elements | 527.4 | 241.9 | 2.18× faster |
| deg2rad | 3 elements | 252.7 | 115.9 | 2.18× faster |
| tan | 1,024 elements | 3,743.9 | 1,716.6 | 2.18× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| copysign | 3 elements | 274.0 | 125.5 | 2.18× faster |
| greater equal | 3 elements | 286.0 | 130.8 | 2.19× faster |
| Output reuse: subtract | 512 × 3, float64 | 635.0 | 290.0 | 2.19× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.0 | 260.0 | 2.19× faster |
| exp | 1,024 elements | 2,302.0 | 1,048.0 | 2.20× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 990.0 | 450.0 | 2.20× faster |
| Output reuse: power | 8 × 3, float64 | 550.0 | 250.0 | 2.20× faster |
| integer operator.bitwise and | 3 elements, int64 | 261.5 | 118.8 | 2.20× faster |
| operator.left shift | 1,024 elements | 513.5 | 233.2 | 2.20× faster |
| isinf | 3 elements | 250.0 | 113.5 | 2.20× faster |
| arctan2 | 3 elements | 295.3 | 133.9 | 2.21× faster |
| radians | 3 elements | 254.8 | 115.4 | 2.21× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,200.0 | 2.21× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,200.0 | 2.21× faster |
| Arguments: full like shape | 512 × 3, float64 | 995.0 | 450.0 | 2.21× faster |
| integer operator.remainder | 3 elements, int64 | 261.9 | 118.3 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,950.0 | 880.0 | 2.22× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,370.0 | 1,970.0 | 2.22× faster |
| Array method: min | 1,024 elements | 493.4 | 222.4 | 2.22× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,010.0 | 455.0 | 2.22× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 450.0 | 2.22× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 240.3 | 108.0 | 2.23× faster |
| integer operator.bitwise or | 3 elements, int64 | 262.5 | 117.6 | 2.23× faster |
| integer operator.less equal | 3 elements, int64 | 265.3 | 118.8 | 2.23× faster |
| operator.xor | 3 elements | 262.2 | 117.4 | 2.23× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,700.0 | 2.24× faster |
| Output reuse: add | 8 × 3, float64 | 380.0 | 170.0 | 2.24× faster |
| squeeze | 1 × 16 × 64 | 240.5 | 107.5 | 2.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 800.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 450.0 | 200.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 160.0 | 2.25× faster |
| integer operator.equal | 3 elements, int64 | 263.1 | 116.9 | 2.25× faster |
| arctan | 1,024 elements | 3,577.5 | 1,582.0 | 2.26× faster |
| signbit | 3 elements | 256.0 | 113.0 | 2.27× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,190.0 | 2,290.0 | 2.27× faster |
| isnan | 3 elements | 260.0 | 114.5 | 2.27× faster |
| degrees | 3 elements | 253.0 | 111.4 | 2.27× faster |
| expm1 | 1,024 elements | 3,100.0 | 1,364.5 | 2.27× faster |
| Arguments: astype dtype | 8 × 3, float64 | 250.0 | 110.0 | 2.27× faster |
| Output reuse: isinf | 8 × 3, float64 | 250.0 | 110.0 | 2.27× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 110.0 | 2.27× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 5,400.0 | 2.28× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 980.0 | 430.0 | 2.28× faster |
| integer operator.greater | 3 elements, int64 | 266.8 | 117.0 | 2.28× faster |
| rad2deg | 3 elements | 254.3 | 111.4 | 2.28× faster |
| Arguments: interp period | 512 elements | 10,675.0 | 4,675.0 | 2.28× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 350.0 | 2.29× faster |
| integer operator.not equal | 3 elements, int64 | 267.4 | 116.9 | 2.29× faster |
| Output reuse: cos | 512 × 3, float64 | 4,175.0 | 1,825.0 | 2.29× faster |
| Output reuse: fabs | 8 × 3, float64 | 275.0 | 120.0 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 1,700.0 | 2.29× faster |
| Output reuse: subtract | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| integer operator.less | 3 elements, int64 | 268.8 | 117.1 | 2.30× faster |
| linspace: retstep=True | 512 samples | 3,035.0 | 1,320.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| integer absolute | 1,024 elements, int64 | 444.3 | 192.6 | 2.31× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,850.0 | 800.0 | 2.31× faster |
| integer operator.greater equal | 3 elements, int64 | 269.4 | 116.4 | 2.31× faster |
| integer abs | 1,024 elements, int64 | 447.3 | 193.1 | 2.32× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,250.0 | 1,400.0 | 2.32× faster |
| Output reuse: multiply | 8 × 3, float64 | 395.0 | 170.0 | 2.32× faster |
| isfinite | 3 elements | 264.0 | 113.5 | 2.33× faster |
| cos | 1,024 elements | 2,856.3 | 1,226.8 | 2.33× faster |
| count nonzero | 3 elements | 219.0 | 94.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 699.9 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 900.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 699.9 | 299.9 | 2.33× faster |
| concatenate | 3 elements | 426.0 | 182.0 | 2.34× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,150.0 | 2.35× faster |
| logical and | 3 elements | 281.3 | 119.8 | 2.35× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,500.0 | 6,600.0 | 2.35× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,500.0 | 6,600.0 | 2.35× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,400.0 | 6,550.0 | 2.35× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| bool | scalar 3 | 179.0 | 76.0 | 2.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,650.0 | 700.0 | 2.36× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,400.0 | 2.36× faster |
| Arguments: tobytes order | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| Output reuse: isnan | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| not equal | 1,024 elements | 618.2 | 261.3 | 2.37× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 5,100.0 | 2.37× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,450.0 | 6,500.0 | 2.38× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,540.0 | 5,270.0 | 2.38× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,200.0 | 4,700.0 | 2.38× faster |
| integer negative | 1,024 elements, int64 | 434.4 | 182.2 | 2.38× faster |
| concatenate | 1,024 elements | 882.0 | 369.5 | 2.39× faster |
| integer operator.absolute | 1,024 elements, int64 | 426.3 | 178.4 | 2.39× faster |
| prod | 1,024 elements | 2,134.5 | 892.0 | 2.39× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,200.0 | 6,350.0 | 2.39× faster |
| bool | scalar 1,024 | 184.5 | 77.0 | 2.40× faster |
| indices | 32 × 32 | 2,341.5 | 976.5 | 2.40× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| Arguments: transpose axes | 8 × 3, float64 | 360.0 | 150.0 | 2.40× faster |
| hypot | 3 elements | 279.1 | 116.2 | 2.40× faster |
| Array method: all | 1,024 elements | 1,130.4 | 469.9 | 2.41× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,800.0 | 6,150.0 | 2.41× faster |
| integer maximum | 3 elements, int64 | 275.5 | 114.3 | 2.41× faster |
| integer positive | 1,024 elements, int64 | 441.5 | 183.0 | 2.41× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,200.0 | 6,300.0 | 2.41× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,200.0 | 6,300.0 | 2.41× faster |
| integer operator.negative | 1,024 elements, int64 | 423.0 | 175.3 | 2.41× faster |
| integer minimum | 3 elements, int64 | 275.1 | 113.9 | 2.42× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,600.0 | 4,800.0 | 2.42× faster |
| integer operator.positive | 1,024 elements, int64 | 426.6 | 176.5 | 2.42× faster |
| maximum | 3 elements | 279.6 | 115.4 | 2.42× faster |
| arange | 1,024 elements | 446.6 | 184.2 | 2.42× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,800.0 | 2,800.0 | 2.43× faster |
| bitwise not | 1,024 elements | 442.5 | 182.2 | 2.43× faster |
| ceil | 1,024 elements | 437.8 | 180.2 | 2.43× faster |
| round.decimals | 1,024 elements | 2,085.0 | 857.5 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,600.0 | 2,300.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,600.0 | 2,300.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,600.0 | 2,300.0 | 2.43× faster |
| integer abs | 3 elements, int64 | 257.5 | 105.7 | 2.44× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: fmax | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| invert | 1,024 elements | 444.2 | 182.2 | 2.44× faster |
| bitwise invert | 1,024 elements | 444.3 | 182.2 | 2.44× faster |
| floor | 1,024 elements | 438.9 | 179.8 | 2.44× faster |
| operator.divmod | 1,024 elements | 1,927.7 | 789.5 | 2.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 900.0 | 2.44× faster |
| Output reuse: sum | 512 × 3, float64 | 4,060.0 | 1,660.0 | 2.45× faster |
| minimum | 3 elements | 280.3 | 114.6 | 2.45× faster |
| arcsin | 1,024 elements | 4,212.0 | 1,721.0 | 2.45× faster |
| sin | 3 elements | 263.3 | 107.3 | 2.45× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| Arguments: index range | 512 × 3, float64 | 17,140.0 | 6,970.0 | 2.46× faster |
| where | 1,024 elements | 1,096.1 | 445.6 | 2.46× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 650.0 | 2.46× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| linspace: dtype=bool | 512 samples | 3,720.0 | 1,510.0 | 2.46× faster |
| power | 1,024 elements | 6,860.3 | 2,783.0 | 2.47× faster |
| integer absolute | 3 elements, int64 | 258.6 | 104.9 | 2.47× faster |
| pow | 1,024 elements | 6,862.0 | 2,781.3 | 2.47× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,170.0 | 2,500.0 | 2.47× faster |
| around.decimals | 1,024 elements | 2,129.0 | 862.5 | 2.47× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,400.0 | 3,800.0 | 2.47× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 670.0 | 270.0 | 2.48× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 670.0 | 270.0 | 2.48× faster |
| Output reuse: left shift | 512 × 3, int64 | 670.0 | 270.0 | 2.48× faster |
| Output reuse: right shift | 512 × 3, int64 | 670.0 | 270.0 | 2.48× faster |
| isclose | 1,024 elements | 10,678.0 | 4,293.0 | 2.49× faster |
| cos | 3 elements | 256.7 | 103.2 | 2.49× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,010.0 | 405.0 | 2.49× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 1,100.0 | 2.50× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 400.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 799.9 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 399.9 | 2.50× faster |
| unravel index | 3 elements | 500.5 | 200.0 | 2.50× faster |
| reshape | 1,024 elements | 444.5 | 177.5 | 2.50× faster |
| arccos | 3 elements | 264.2 | 105.1 | 2.51× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,315.0 | 920.0 | 2.52× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,800.0 | 2,300.0 | 2.52× faster |
| less equal | 1,024 elements | 614.5 | 243.4 | 2.52× faster |
| remainder | 1,024 elements | 7,502.3 | 2,969.4 | 2.53× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 3,600.0 | 2.53× faster |
| arccos | 1,024 elements | 4,462.3 | 1,763.8 | 2.53× faster |
| tan | 3 elements | 261.3 | 103.1 | 2.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,650.0 | 650.0 | 2.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,900.0 | 3,900.0 | 2.54× faster |
| Output reuse: remainder | 8 × 3, float64 | 610.0 | 240.0 | 2.54× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,700.0 | 4,600.0 | 2.54× faster |
| bitwise not | 3 elements | 256.2 | 100.7 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,200.0 | 4,400.0 | 2.55× faster |
| invert | 3 elements | 256.5 | 100.7 | 2.55× faster |
| bitwise invert | 3 elements | 257.2 | 100.9 | 2.55× faster |
| mod | 1,024 elements | 7,501.1 | 2,941.5 | 2.55× faster |
| greater | 1,024 elements | 620.0 | 242.9 | 2.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| integer operator.invert | 1,024 elements, int64 | 433.4 | 169.5 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,100.0 | 3,950.0 | 2.56× faster |
| take | 1,024 elements | 2,443.5 | 955.5 | 2.56× faster |
| integer negative | 3 elements, int64 | 256.9 | 100.4 | 2.56× faster |
| atleast 1d | 3 elements | 226.5 | 88.5 | 2.56× faster |
| Output reuse: fmin | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,540.0 | 990.0 | 2.57× faster |
| greater equal | 1,024 elements | 619.4 | 241.4 | 2.57× faster |
| less | 1,024 elements | 619.4 | 241.4 | 2.57× faster |
| Output reuse: copysign | 8 × 3, float64 | 385.0 | 150.0 | 2.57× faster |
| equal | 1,024 elements | 619.9 | 241.4 | 2.57× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,300.0 | 4,400.0 | 2.57× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 900.0 | 350.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 350.0 | 2.57× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,300.0 | 4,000.0 | 2.58× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 670.0 | 260.0 | 2.58× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,600.0 | 4,500.0 | 2.58× faster |
| atleast 1d | 1,024 elements | 227.0 | 88.0 | 2.58× faster |
| normalize | 1,024 elements | 1,898.3 | 735.4 | 2.58× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| int64 | scalar 3 | 198.5 | 76.5 | 2.59× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,750.0 | 2,600.0 | 2.60× faster |
| transpose | 16 × 64 | 283.0 | 109.0 | 2.60× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,500.0 | 2.60× faster |
| transpose | 1 × 3 | 282.5 | 108.5 | 2.60× faster |
| integer divmod | 1,024 elements, int64 | 1,956.5 | 751.4 | 2.60× faster |
| linspace: dtype=int64 | 512 samples | 4,045.0 | 1,550.0 | 2.61× faster |
| positive | 3 elements | 255.3 | 97.8 | 2.61× faster |
| column stack | 1,024 elements | 2,274.0 | 870.5 | 2.61× faster |
| integer positive | 3 elements, int64 | 255.8 | 97.9 | 2.61× faster |
| absolute | 3 elements | 263.9 | 100.7 | 2.62× faster |
| sign | 3 elements | 262.1 | 99.9 | 2.62× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,050.0 | 400.0 | 2.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,050.0 | 400.0 | 2.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| Output reuse: sin | 512 × 3, float64 | 4,560.0 | 1,730.0 | 2.64× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,500.0 | 2.64× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,250.0 | 2.64× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,300.0 | 3,900.0 | 2.64× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,850.0 | 700.0 | 2.64× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,400.0 | 2.64× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,400.0 | 2.64× faster |
| frombuffer.offset | 3 elements | 326.5 | 123.5 | 2.64× faster |
| abs | 3 elements | 266.1 | 100.4 | 2.65× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 610.0 | 230.0 | 2.65× faster |
| nonzero | 3 elements | 374.0 | 141.0 | 2.65× faster |
| 3D vector absolute value | pre-existing rows | 264.2 | 99.6 | 2.65× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,450.0 | 2.65× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 302.5 | 114.0 | 2.65× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,450.0 | 1,300.0 | 2.65× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 425.0 | 160.0 | 2.66× faster |
| variable-count repeat | 8 elements, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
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
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 900.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 900.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| Arguments: tobytes order | 512 × 3, float64 | 960.0 | 360.0 | 2.67× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,230.0 | 1,210.0 | 2.67× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 5,600.0 | 2.68× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,000.0 | 4,100.0 | 2.68× faster |
| integer pow | 1,024 elements, int64 | 1,321.4 | 492.5 | 2.68× faster |
| 2D vector absolute value | pre-existing rows | 267.6 | 99.7 | 2.68× faster |
| arange | 3 elements | 257.3 | 95.8 | 2.69× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,150.0 | 800.0 | 2.69× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,300.0 | 2.69× faster |
| sinh | 1,024 elements | 4,919.5 | 1,827.0 | 2.69× faster |
| Array method: max | 3 elements | 378.2 | 140.4 | 2.69× faster |
| integer operator.negative | 3 elements, int64 | 243.3 | 90.2 | 2.70× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,150.0 | 2,650.0 | 2.70× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,100.0 | 2.71× faster |
| frombuffer.offset | 1,024 elements | 333.0 | 123.0 | 2.71× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,400.0 | 2.71× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,250.0 | 1,200.0 | 2.71× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,250.0 | 1,200.0 | 2.71× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,250.0 | 1,200.0 | 2.71× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,250.0 | 1,200.0 | 2.71× faster |
| sign | 1,024 elements | 971.2 | 358.3 | 2.71× faster |
| integer true divide | 1,024 elements, int64 | 1,708.3 | 629.8 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| int64 | scalar 1,024 | 208.0 | 76.5 | 2.72× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,450.0 | 900.0 | 2.72× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 5,400.0 | 2.72× faster |
| Arguments: reshape copy | 512 × 3, float64 | 980.0 | 360.0 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,800.0 | 5,800.0 | 2.72× faster |
| Array method: prod | 3 elements | 436.0 | 160.0 | 2.72× faster |
| integer divide | 1,024 elements, int64 | 1,713.6 | 628.6 | 2.73× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,200.0 | 2.73× faster |
| integer power | 1,024 elements, int64 | 1,325.7 | 485.4 | 2.73× faster |
| integer operator.invert | 3 elements, int64 | 246.7 | 90.3 | 2.73× faster |
| Array method: min | 3 elements | 379.6 | 138.7 | 2.74× faster |
| 3D vector unary plus | pre-existing rows | 244.4 | 89.2 | 2.74× faster |
| integer operator.positive | 3 elements, int64 | 244.2 | 89.1 | 2.74× faster |
| 2D vector unary plus | pre-existing rows | 244.9 | 89.2 | 2.75× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,400.0 | 5,600.0 | 2.75× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 800.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| in-place bitwise xor | 3 elements | 550.0 | 200.0 | 2.75× faster |
| in-place right shift | 3 elements | 550.0 | 200.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,700.0 | 5,700.0 | 2.75× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 3,300.0 | 2.76× faster |
| reshape | 3 elements | 469.5 | 170.0 | 2.76× faster |
| intp | scalar 3 | 207.5 | 75.0 | 2.77× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| sum method: out | 8 × 4 × 3, float64 | 970.0 | 350.0 | 2.77× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 2,200.0 | 2.77× faster |
| integer operator.absolute | 3 elements, int64 | 247.2 | 89.1 | 2.77× faster |
| integer floor divide | 1,024 elements, int64 | 1,426.7 | 514.1 | 2.78× faster |
| Array method: sum | 1,024 elements | 569.8 | 205.1 | 2.78× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 5,100.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| Output reuse: maximum | 8 × 3, float64 | 390.0 | 140.0 | 2.79× faster |
| Output reuse: minimum | 8 × 3, float64 | 390.0 | 140.0 | 2.79× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,340.0 | 4,070.0 | 2.79× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,699.6 | 609.3 | 2.79× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,950.0 | 5,000.0 | 2.79× faster |
| operator.floordiv | 1,024 elements | 1,412.9 | 506.0 | 2.79× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,750.0 | 1,700.0 | 2.79× faster |
| allclose | 1,024 elements | 11,753.0 | 4,203.5 | 2.80× faster |
| integer operator.power | 1,024 elements, int64 | 1,310.0 | 468.2 | 2.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 250.0 | 2.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 250.0 | 2.80× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 250.0 | 2.80× faster |
| in-place bitwise xor | 1,024 elements | 700.0 | 250.0 | 2.80× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,650.0 | 3,800.0 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,700.0 | 5,600.0 | 2.80× faster |
| linspace: endpoint=False | 512 samples | 2,820.0 | 1,005.0 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,600.0 | 5,550.0 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,500.0 | 5,500.0 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,500.0 | 5,500.0 | 2.82× faster |
| intp | scalar 1,024 | 210.5 | 74.5 | 2.83× faster |
| sqrt | 3 elements | 250.7 | 88.6 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| power | 3 elements | 302.2 | 106.6 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,600.0 | 5,500.0 | 2.84× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,080.0 | 1,085.0 | 2.84× faster |
| pow | 3 elements | 302.6 | 106.5 | 2.84× faster |
| empty like | 1,024 elements | 324.0 | 114.0 | 2.84× faster |
| integer mod | 1,024 elements, int64 | 1,424.9 | 500.8 | 2.85× faster |
| integer remainder | 1,024 elements, int64 | 1,422.3 | 499.3 | 2.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,850.0 | 1,700.0 | 2.85× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 350.0 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 350.0 | 2.86× faster |
| Output reuse: equal | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Output reuse: less | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,150.0 | 3,200.0 | 2.86× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 507.4 | 177.4 | 2.86× faster |
| 2D vector addition | indexed row, tuple as right operand | 515.4 | 179.8 | 2.87× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,100.0 | 2.87× faster |
| fliplr | 1,024 elements | 261.5 | 91.0 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,400.0 | 2.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,400.0 | 2.88× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,450.0 | 1,200.0 | 2.88× faster |
| 3D vector addition | indexed row, tuple as right operand | 522.9 | 181.1 | 2.89× faster |
| Output reuse: var | 512 × 3, float64 | 13,370.0 | 4,630.0 | 2.89× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 514.3 | 178.0 | 2.89× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,370.0 | 820.0 | 2.89× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 3,700.0 | 2.89× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 940.0 | 325.0 | 2.89× faster |
| atleast 2d | 3 elements | 392.0 | 135.5 | 2.89× faster |
| add | 3 elements | 276.3 | 95.4 | 2.90× faster |
| log2 | 1,024 elements | 3,118.0 | 1,075.5 | 2.90× faster |
| negative | 3 elements | 260.7 | 89.9 | 2.90× faster |
| 2D vector addition | indexed row, tuple as left operand | 505.2 | 174.2 | 2.90× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,351.0 | 3,908.5 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 2,100.0 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 2,100.0 | 2.90× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 505.6 | 174.0 | 2.91× faster |
| log | 1,024 elements | 3,131.0 | 1,077.5 | 2.91× faster |
| outer | 1,024 elements | 7,174.0 | 2,462.5 | 2.91× faster |
| unravel index | 1,024 elements | 1,972.0 | 676.5 | 2.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 2,400.0 | 2.92× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,400.0 | 2.92× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,411.7 | 483.3 | 2.92× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 555.0 | 190.0 | 2.92× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,550.0 | 530.0 | 2.92× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 513.5 | 175.0 | 2.93× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,490.0 | 1,530.0 | 2.93× faster |
| atleast 2d | 1,024 elements | 399.5 | 135.5 | 2.95× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,900.0 | 2,000.0 | 2.95× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,400.0 | 4,200.0 | 2.95× faster |
| diag | 32 elements | 964.5 | 326.5 | 2.95× faster |
| Output reuse: log | 512 × 3, float64 | 4,520.0 | 1,530.0 | 2.95× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,550.0 | 1,200.0 | 2.96× faster |
| 3D vector negation | pre-existing rows | 246.5 | 83.3 | 2.96× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 530.8 | 179.1 | 2.96× faster |
| Output reuse: logical not | 512 × 3, float64 | 830.0 | 280.0 | 2.96× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 537.5 | 181.3 | 2.96× faster |
| floor | 3 elements | 257.7 | 86.9 | 2.97× faster |
| Output reuse: round | 512 × 3, float64 | 860.0 | 290.0 | 2.97× faster |
| array equal | 3 elements | 885.5 | 298.5 | 2.97× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,000.0 | 2.97× faster |
| log1p | 1,024 elements | 4,850.5 | 1,635.0 | 2.97× faster |
| divmod | 3 elements | 592.1 | 199.4 | 2.97× faster |
| Arguments: index range | 8 × 3, float64 | 1,250.0 | 420.0 | 2.98× faster |
| ceil | 3 elements | 257.0 | 86.3 | 2.98× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,060.0 | 2,370.0 | 2.98× faster |
| array equiv | 3 elements | 1,045.5 | 350.5 | 2.98× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,270.0 | 760.0 | 2.99× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 507.5 | 169.8 | 2.99× faster |
| fliplr | 3 elements | 270.5 | 90.5 | 2.99× faster |
| linalg.norm | 1,024 elements | 1,215.5 | 406.5 | 2.99× faster |
| where(condition): 2d | 512 × 2 | 4,490.0 | 1,500.0 | 2.99× faster |
| clip | 1,024 elements | 1,921.3 | 640.9 | 3.00× faster |
| matmul | 1,024 elements | 937.8 | 312.8 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 200.0 | 3.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 200.0 | 3.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 900.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 100.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 100.0 | 3.00× faster |
| 2D vector negation | pre-existing rows | 247.8 | 82.5 | 3.00× faster |
| Arguments: var correction | 512 × 3, float64 | 13,485.0 | 4,485.0 | 3.01× faster |
| diagonal | 1 × 3 | 470.0 | 156.0 | 3.01× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 533.5 | 177.0 | 3.01× faster |
| subtract | 3 elements | 275.3 | 91.1 | 3.02× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,650.0 | 2,200.0 | 3.02× faster |
| Output reuse: cumprod | 512 × 3, float64 | 3,990.0 | 1,320.0 | 3.02× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,490.0 | 4,460.0 | 3.02× faster |
| Array method: astype | 1,024 elements | 628.0 | 207.6 | 3.03× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 512.8 | 169.3 | 3.03× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 1,650.0 | 3.03× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 1,650.0 | 3.03× faster |
| multiply | 3 elements | 275.7 | 90.8 | 3.04× faster |
| squeeze | 1 × 3 | 247.5 | 81.5 | 3.04× faster |
| Output reuse: greater | 8 × 3, float64 | 410.0 | 135.0 | 3.04× faster |
| Output reuse: greater equal | 8 × 3, float64 | 410.0 | 135.0 | 3.04× faster |
| arctan2 | 1,024 elements | 8,683.6 | 2,854.9 | 3.04× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,660.0 | 4,490.0 | 3.04× faster |
| logical not | 3 elements | 262.7 | 86.3 | 3.04× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,050.0 | 1,330.0 | 3.05× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,050.0 | 1,000.0 | 3.05× faster |
| 3D vector addition | indexed row, tuple as left operand | 537.0 | 176.0 | 3.05× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 523.9 | 171.2 | 3.06× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 539.1 | 176.1 | 3.06× faster |
| Output reuse: clip | 8 × 3, float64 | 1,240.0 | 405.0 | 3.06× faster |
| 3D vector addition | pre-existing rows | 262.7 | 85.7 | 3.07× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,000.0 | 1,950.0 | 3.08× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 1,950.0 | 3.08× faster |
| Output reuse: less equal | 8 × 3, float64 | 400.0 | 130.0 | 3.08× faster |
| squared distance | 1,024 elements | 1,350.1 | 437.9 | 3.08× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,200.0 | 3.08× faster |
| logical or | 1,024 elements | 1,030.5 | 333.0 | 3.09× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,000.0 | 4,200.0 | 3.10× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,700.0 | 4,100.0 | 3.10× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 531.9 | 171.6 | 3.10× faster |
| 2D vector addition | pre-existing rows | 261.7 | 84.4 | 3.10× faster |
| diagonal | 32 × 32 | 481.5 | 155.0 | 3.11× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,900.0 | 4,150.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| Arguments: reshape copy | 8 × 3, float64 | 685.0 | 220.0 | 3.11× faster |
| 2D vector addition | existing row, tuple as right operand | 421.3 | 135.3 | 3.11× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,810.0 | 580.0 | 3.12× faster |
| random.rand | 1,024 elements | 3,793.5 | 1,215.0 | 3.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,500.0 | 800.0 | 3.12× faster |
| Array method: any | 3 elements | 738.0 | 236.0 | 3.13× faster |
| diag | 3 elements | 729.5 | 233.0 | 3.13× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 350.0 | 3.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 700.0 | 3.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 700.0 | 3.14× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 700.0 | 3.14× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 440.0 | 140.0 | 3.14× faster |
| Output reuse: right shift | 8 × 3, int64 | 440.0 | 140.0 | 3.14× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,070.0 | 340.0 | 3.15× faster |
| eye | 32 × 32 | 1,003.0 | 318.5 | 3.15× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,150.0 | 1,000.0 | 3.15× faster |
| Arguments: searchsorted right | 8 elements | 630.0 | 200.0 | 3.15× faster |
| Output reuse: not equal | 8 × 3, float64 | 410.0 | 130.0 | 3.15× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 580.0 | 3.16× faster |
| Output reuse: std | 512 × 3, float64 | 14,075.0 | 4,460.0 | 3.16× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,000.0 | 1,900.0 | 3.16× faster |
| vstack | 1,024 elements | 1,919.5 | 607.5 | 3.16× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 790.0 | 250.0 | 3.16× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,215.0 | 700.0 | 3.16× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,685.0 | 1,480.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,280.0 | 720.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 950.0 | 300.0 | 3.17× faster |
| flip | 1,024 elements | 356.5 | 112.5 | 3.17× faster |
| array equiv | 1,024 elements | 1,469.5 | 463.5 | 3.17× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 850.0 | 3.18× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,150.0 | 2,250.0 | 3.18× faster |
| 3D vector subtraction | pre-existing rows | 262.0 | 82.4 | 3.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 2,200.0 | 3.18× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 2,200.0 | 3.18× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,355.0 | 740.0 | 3.18× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,560.0 | 490.0 | 3.18× faster |
| 2D vector subtraction | existing row, tuple as right operand | 422.7 | 132.6 | 3.19× faster |
| logical xor | 1,024 elements | 940.6 | 294.2 | 3.20× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 500.0 | 3.20× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 500.0 | 3.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 250.0 | 3.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 250.0 | 3.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 250.0 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 800.0 | 250.0 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 800.0 | 250.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 423.5 | 131.9 | 3.21× faster |
| sort | 3 elements, non-monotonic | 584.5 | 182.0 | 3.21× faster |
| 3D vector component-wise multiplication | pre-existing rows | 261.6 | 81.4 | 3.21× faster |
| Output reuse: hypot | 8 × 3, float64 | 450.0 | 140.0 | 3.21× faster |
| flip | 3 elements | 362.0 | 112.5 | 3.22× faster |
| Arguments: fromiter count | 512 Python integers | 7,015.0 | 2,180.0 | 3.22× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,900.0 | 4,000.0 | 3.23× faster |
| Arguments: take clip | 8 × 3, float64 | 710.0 | 220.0 | 3.23× faster |
| array equal | 1,024 elements | 1,319.0 | 408.5 | 3.23× faster |
| 2D vector subtraction | existing row, tuple as left operand | 419.5 | 129.9 | 3.23× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,050.0 | 3.24× faster |
| 2D vector subtraction | pre-existing rows | 262.2 | 80.8 | 3.25× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,600.0 | 800.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 650.0 | 200.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 650.0 | 200.0 | 3.25× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,020.0 | 4,310.0 | 3.25× faster |
| 2D vector component-wise multiplication | pre-existing rows | 260.7 | 79.8 | 3.27× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,120.0 | 4,315.0 | 3.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 6,200.0 | 3.27× faster |
| trace | 32 × 32 | 711.5 | 217.0 | 3.28× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,400.0 | 1,340.0 | 3.28× faster |
| Arguments: std correction | 512 × 3, float64 | 14,175.0 | 4,310.0 | 3.29× faster |
| 3D vector addition | existing row, tuple as right operand | 451.0 | 137.0 | 3.29× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,700.0 | 3,850.0 | 3.30× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,100.0 | 2,150.0 | 3.30× faster |
| 3D vector subtraction | existing row, tuple as right operand | 446.1 | 135.0 | 3.30× faster |
| fromiter | 1,024 elements | 13,601.0 | 4,100.0 | 3.32× faster |
| determinant | 32 × 32 | 6,448.4 | 1,943.4 | 3.32× faster |
| 2D vector addition | existing row, tuple as left operand | 424.8 | 128.0 | 3.32× faster |
| Arguments: index tuple | 512 × 3, float64 | 930.0 | 280.0 | 3.32× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 412.7 | 124.2 | 3.32× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,300.0 | 4,000.0 | 3.33× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,530.0 | 460.0 | 3.33× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 418.5 | 125.8 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 999.9 | 300.0 | 3.33× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 6,000.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 450.0 | 135.0 | 3.33× faster |
| Output reuse: positive | 512 × 3, float64 | 800.0 | 240.0 | 3.33× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 429.4 | 128.8 | 3.33× faster |
| count nonzero | 1,024 elements | 578.5 | 173.5 | 3.33× faster |
| operator.matmul | 1,024 elements | 927.5 | 278.0 | 3.34× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,010.0 | 2,100.0 | 3.34× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 446.0 | 133.6 | 3.34× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,700.0 | 3,800.0 | 3.34× faster |
| eye | 2 × 2 | 725.5 | 217.0 | 3.34× faster |
| random.rand | 3 elements | 403.0 | 120.0 | 3.36× faster |
| cumprod | 1,024 elements | 4,264.1 | 1,267.7 | 3.36× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 439.6 | 130.5 | 3.37× faster |
| random.uniform | 1,024 elements | 4,560.5 | 1,353.5 | 3.37× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,000.0 | 3,850.0 | 3.38× faster |
| column stack | 3 elements | 1,285.0 | 380.5 | 3.38× faster |
| vstack | 3 elements | 1,355.0 | 401.0 | 3.38× faster |
| 3D vector subtraction | existing row, tuple as left operand | 446.9 | 132.2 | 3.38× faster |
| Arguments: take wrap | 8 × 3, float64 | 710.0 | 210.0 | 3.38× faster |
| vecdot | 3 elements | 443.0 | 131.0 | 3.38× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,370.0 | 700.0 | 3.39× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| Arguments: index tuple | 8 × 3, float64 | 950.0 | 280.0 | 3.39× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,900.0 | 3,800.0 | 3.39× faster |
| dot | 1,024 elements | 814.8 | 240.0 | 3.40× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 1,000.0 | 3.40× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| Arguments: unique equal nan | 512 elements | 7,670.0 | 2,250.0 | 3.41× faster |
| inner | 1,024 elements | 955.5 | 280.0 | 3.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| repeat | 1,024 elements | 1,739.0 | 507.5 | 3.43× faster |
| 3D vector addition | existing row, tuple as left operand | 443.8 | 129.5 | 3.43× faster |
| integer divide | 3 elements, int64 | 547.3 | 159.7 | 3.43× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 700.0 | 3.43× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 490.0 | 3.43× faster |
| linalg.det | 32 × 32 | 6,698.7 | 1,953.1 | 3.43× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,050.0 | 3,800.0 | 3.43× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 434.4 | 126.3 | 3.44× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,450.0 | 1,000.0 | 3.45× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 450.0 | 130.0 | 3.46× faster |
| Output reuse: left shift | 8 × 3, int64 | 450.0 | 130.0 | 3.46× faster |
| matmul | 3 elements | 503.2 | 145.2 | 3.47× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 442.4 | 127.5 | 3.47× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,900.0 | 1,700.0 | 3.47× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,250.0 | 360.0 | 3.47× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,200.0 | 3,800.0 | 3.47× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 950.0 | 3.47× faster |
| integer true divide | 3 elements, int64 | 556.7 | 159.4 | 3.49× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,950.0 | 3,700.0 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,950.0 | 1,700.0 | 3.50× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,300.0 | 3,800.0 | 3.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise and | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place left shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place right shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,265.0 | 360.0 | 3.51× faster |
| Output reuse: mean | 512 × 3, float64 | 5,350.0 | 1,520.0 | 3.52× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,400.0 | 3,800.0 | 3.53× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 850.0 | 3.53× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 2,600.0 | 3.54× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 2,600.0 | 3.54× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,100.0 | 3,700.0 | 3.54× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 1,100.0 | 3.55× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,940.0 | 1,110.0 | 3.55× faster |
| sin | 1,024 elements | 4,120.5 | 1,160.0 | 3.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,270.0 | 1,200.0 | 3.56× faster |
| trace | 1 × 3 | 691.5 | 194.0 | 3.56× faster |
| diff | 1,024 elements | 1,535.0 | 430.0 | 3.57× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,750.0 | 490.0 | 3.57× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,900.0 | 530.0 | 3.58× faster |
| positive | 1,024 elements | 657.6 | 183.2 | 3.59× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 420.7 | 117.2 | 3.59× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,950.0 | 1,100.0 | 3.59× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,950.0 | 1,100.0 | 3.59× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,725.0 | 480.0 | 3.59× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,490.0 | 970.0 | 3.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,000.0 | 3.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 750.0 | 3.60× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 250.0 | 3.60× faster |
| isneginf | 1,024 elements | 1,251.0 | 347.5 | 3.60× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,250.0 | 900.0 | 3.61× faster |
| meshgrid | two 32-element vectors | 6,987.5 | 1,933.0 | 3.61× faster |
| Output reuse: prod | 512 × 3, float64 | 3,840.0 | 1,060.0 | 3.62× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 850.0 | 3.65× faster |
| all | 1,024 elements | 1,570.9 | 429.4 | 3.66× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 600.0 | 3.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 600.0 | 3.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 600.0 | 3.67× faster |
| in-place mod | 3 elements | 550.0 | 150.0 | 3.67× faster |
| stack | 1,024 elements | 1,921.8 | 524.1 | 3.67× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,344.4 | 366.0 | 3.67× faster |
| cross | 1,024 × 3 | 16,585.0 | 4,514.6 | 3.67× faster |
| diff | 3 elements | 1,286.5 | 349.5 | 3.68× faster |
| arcsinh | 1,024 elements | 6,712.5 | 1,823.5 | 3.68× faster |
| Arguments: full like shape | 8 × 3, float64 | 810.0 | 220.0 | 3.68× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,820.0 | 2,660.0 | 3.69× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,642.0 | 5,306.1 | 3.70× faster |
| squared length | 1,024 elements | 852.5 | 230.1 | 3.70× faster |
| Array protocol: iter | 1,024 int64 elements | 19,415.0 | 5,232.8 | 3.71× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,650.0 | 2,600.0 | 3.71× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,600.0 | 700.0 | 3.71× faster |
| Arguments: ones like shape | 8 × 3, float64 | 820.0 | 220.0 | 3.73× faster |
| integer operator.matmul | 3 elements, int64 | 469.3 | 125.8 | 3.73× faster |
| Array protocol: iter | 3 int64 elements | 388.4 | 104.1 | 3.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 750.0 | 3.73× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,500.0 | 2,800.0 | 3.75× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,500.0 | 2,800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 750.0 | 200.0 | 3.75× faster |
| Arguments: astype dtype | 512 × 3, float64 | 920.0 | 245.0 | 3.76× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,315.0 | 350.0 | 3.76× faster |
| where | 3 elements | 493.8 | 131.2 | 3.76× faster |
| Output reuse: argmin | 8 × 3, float64 | 640.0 | 170.0 | 3.76× faster |
| Output reuse: argmax | 8 × 3, float64 | 640.0 | 170.0 | 3.76× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 1,300.0 | 3.77× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 1,300.0 | 3.77× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,530.0 | 1,465.0 | 3.77× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| rollaxis | 1 × 3 | 504.5 | 133.5 | 3.78× faster |
| take | 3 elements | 625.5 | 165.0 | 3.79× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 2,600.0 | 3.81× faster |
| ravel multi index | 3 elements | 645.5 | 169.5 | 3.81× faster |
| distance | 1,024 elements | 1,808.4 | 474.5 | 3.81× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,375.0 | 1,670.0 | 3.82× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| broadcast arrays | 1,024 elements | 830.0 | 216.0 | 3.84× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,690.0 | 1,220.0 | 3.84× faster |
| rollaxis | 16 × 64 | 514.5 | 133.5 | 3.85× faster |
| Arguments: take clip | 512 × 3, float64 | 3,700.0 | 960.0 | 3.85× faster |
| integer operator.true divide | 3 elements, int64 | 543.1 | 140.9 | 3.85× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 810.0 | 210.0 | 3.86× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 273.5 | 70.5 | 3.88× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 900.0 | 3.89× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 900.0 | 3.89× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,870.0 | 480.0 | 3.90× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 780.0 | 200.0 | 3.90× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,295.0 | 330.0 | 3.92× faster |
| identity | 32 × 32 | 1,355.0 | 344.5 | 3.93× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,150.0 | 800.0 | 3.94× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,150.0 | 800.0 | 3.94× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,150.0 | 800.0 | 3.94× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,150.0 | 800.0 | 3.94× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,660.0 | 420.0 | 3.95× faster |
| argmax | 1,024 elements | 1,207.5 | 303.5 | 3.98× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 799.9 | 200.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 350.0 | 4.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 900.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 200.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 250.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 900.0 | 4.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 900.0 | 4.00× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,050.0 | 4.00× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,120.0 | 280.0 | 4.00× faster |
| broadcast arrays | 3 elements | 834.5 | 208.5 | 4.00× faster |
| Array protocol: repr | 1,024 int64 elements | 16,060.0 | 4,000.1 | 4.01× faster |
| interp.unordered | 3 elements | 638.0 | 158.5 | 4.03× faster |
| unique: return index | 512 elements | 13,170.0 | 3,255.0 | 4.05× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 850.0 | 210.0 | 4.05× faster |
| flatnonzero | 3 elements | 771.5 | 190.5 | 4.05× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,580.0 | 390.0 | 4.05× faster |
| broadcast shapes | 1,024 elements | 793.0 | 195.5 | 4.06× faster |
| moveaxis | 1 × 3 | 1,698.5 | 418.5 | 4.06× faster |
| full like | 3 elements | 620.0 | 152.5 | 4.07× faster |
| moveaxis | 16 × 64 | 1,709.0 | 419.5 | 4.07× faster |
| sin out | 512 elements | 2,730.0 | 670.0 | 4.07× faster |
| Output reuse: stack | 8 × 3, float64 | 1,630.0 | 400.0 | 4.08× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,350.0 | 1,310.0 | 4.08× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 860.0 | 210.0 | 4.10× faster |
| around | 1,024 elements | 858.5 | 209.0 | 4.11× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 900.0 | 4.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 900.0 | 4.11× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,500.0 | 850.0 | 4.12× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,455.0 | 1,320.0 | 4.13× faster |
| ix  | 1,024 elements | 1,476.7 | 357.3 | 4.13× faster |
| vecdot | 1,024 elements | 887.5 | 214.5 | 4.14× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 580.0 | 140.0 | 4.14× faster |
| broadcast shapes | 3 elements | 812.0 | 195.0 | 4.16× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 600.0 | 4.17× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,750.0 | 3,300.0 | 4.17× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,135.0 | 270.0 | 4.20× faster |
| cumsum | 1,024 elements | 4,233.0 | 1,005.0 | 4.21× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| rad2deg | 1,024 elements | 1,226.3 | 290.4 | 4.22× faster |
| degrees | 1,024 elements | 1,226.8 | 290.5 | 4.22× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,100.0 | 260.0 | 4.23× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 850.0 | 4.24× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,550.0 | 600.0 | 4.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 750.0 | 4.27× faster |
| searchsorted | 3 elements | 588.5 | 137.5 | 4.28× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,800.0 | 420.0 | 4.29× faster |
| hypot | 1,024 elements | 3,058.6 | 713.2 | 4.29× faster |
| ix  | 3 elements | 1,496.2 | 346.7 | 4.32× faster |
| Array protocol: contains | 1,024 int64 elements | 1,120.2 | 259.1 | 4.32× faster |
| Array method: sum | 3 elements | 374.9 | 86.7 | 4.32× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| ptp | 1,024 elements | 1,592.5 | 367.5 | 4.33× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,125.0 | 490.0 | 4.34× faster |
| stack | 3 elements | 1,369.5 | 315.4 | 4.34× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,220.0 | 510.0 | 4.35× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,050.0 | 700.0 | 4.36× faster |
| log10 | 1,024 elements | 4,708.0 | 1,078.0 | 4.37× faster |
| identity | 2 × 2 | 1,058.0 | 242.0 | 4.37× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,750.0 | 400.0 | 4.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| interp | 3 elements | 663.5 | 151.5 | 4.38× faster |
| full | 3 elements | 497.0 | 113.0 | 4.40× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 500.0 | 4.40× faster |
| operator.matmul | 3 elements | 488.0 | 110.5 | 4.42× faster |
| round | 1,024 elements | 810.5 | 183.3 | 4.42× faster |
| 2D vector cross product | pre-existing rows | 314.0 | 71.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,550.0 | 350.0 | 4.43× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 699.9 | 4.43× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,830.0 | 1,530.0 | 4.46× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,035.0 | 6,920.0 | 4.48× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,750.0 | 390.0 | 4.49× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,750.0 | 390.0 | 4.49× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 3,000.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 400.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,630.0 | 360.0 | 4.53× faster |
| Array method: mean | 1,024 elements | 1,569.0 | 346.5 | 4.53× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,360.0 | 300.0 | 4.53× faster |
| repeat | 3 elements | 576.0 | 127.0 | 4.54× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,150.0 | 470.0 | 4.57× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,440.0 | 6,860.0 | 4.58× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 600.0 | 4.58× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 500.0 | 4.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 800.0 | 4.62× faster |
| isposinf | 1,024 elements | 1,610.5 | 346.5 | 4.65× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,785.0 | 5,950.0 | 4.67× faster |
| nansum | 1,024 elements, finite/NaN | 4,429.5 | 947.0 | 4.68× faster |
| Array method: all | 3 elements | 642.7 | 137.3 | 4.68× faster |
| zeros like: dtype=float | 512 elements | 890.0 | 190.0 | 4.68× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,580.0 | 550.0 | 4.69× faster |
| hstack | 1,024 elements | 1,451.5 | 309.1 | 4.70× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,590.0 | 550.0 | 4.71× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,220.0 | 470.0 | 4.72× faster |
| interp.unordered | 1,024 elements | 50,368.0 | 10,657.5 | 4.73× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 550.0 | 4.73× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,750.0 | 790.0 | 4.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 800.0 | 4.75× faster |
| Output reuse: round | 8 × 3, float64 | 620.0 | 130.0 | 4.77× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,300.0 | 900.0 | 4.78× faster |
| ravel multi index | 1,024 elements | 3,672.0 | 768.5 | 4.78× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,630.0 | 340.0 | 4.79× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,880.0 | 2,060.0 | 4.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,540.0 | 5,900.0 | 4.84× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,890.0 | 2,040.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 350.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 350.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 350.0 | 4.86× faster |
| fabs | 1,024 elements | 1,548.5 | 318.5 | 4.86× faster |
| inner | 3 elements | 515.5 | 105.5 | 4.89× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,640.0 | 335.0 | 4.90× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,570.0 | 320.0 | 4.91× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,210.0 | 450.0 | 4.91× faster |
| zeros like: dtype=int | 512 elements | 885.0 | 180.0 | 4.92× faster |
| Output reuse: stack | 512 × 3, float64 | 4,465.0 | 900.0 | 4.96× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,740.0 | 950.0 | 4.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 600.0 | 5.00× faster |
| zeros like: dtype=bool | 512 elements | 800.0 | 160.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,000.0 | 200.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,000.0 | 200.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,500.0 | 1,100.0 | 5.00× faster |
| in-place left shift | 3 elements | 500.0 | 100.0 | 5.00× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,530.0 | 305.0 | 5.02× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,160.0 | 5,010.0 | 5.02× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,200.0 | 4,995.0 | 5.05× faster |
| broadcast to | 3 elements | 1,462.5 | 289.0 | 5.06× faster |
| expand dims | 3 elements | 1,032.0 | 203.5 | 5.07× faster |
| sum | 1,024 elements | 1,083.1 | 213.4 | 5.08× faster |
| argmin | 3 elements | 662.5 | 130.5 | 5.08× faster |
| Output reuse: amax | 8 × 3, float64 | 1,270.0 | 250.0 | 5.08× faster |
| array | 1,024 elements | 20,980.0 | 4,127.8 | 5.08× faster |
| expand dims | 1,024 elements | 1,042.0 | 204.5 | 5.10× faster |
| Array method: any | 1,024 elements | 1,208.5 | 237.0 | 5.10× faster |
| zeros like | 1,024 elements | 866.5 | 168.6 | 5.14× faster |
| amax | 1,024 elements | 975.0 | 189.4 | 5.15× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,700.0 | 5.15× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,700.0 | 5.15× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,700.0 | 5.15× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,470.0 | 285.0 | 5.16× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,550.0 | 300.0 | 5.17× faster |
| argmax | 3 elements | 677.5 | 131.0 | 5.17× faster |
| broadcast to | 1,024 elements | 1,490.5 | 288.0 | 5.18× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,495.0 | 1,060.0 | 5.18× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 2,700.0 | 5.19× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,810.0 | 4,970.0 | 5.19× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,915.0 | 560.0 | 5.21× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,340.0 | 640.0 | 5.22× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,860.0 | 4,950.0 | 5.22× faster |
| nonzero | 1,024 elements | 2,959.5 | 566.0 | 5.23× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 400.0 | 5.25× faster |
| around | 3 elements | 665.0 | 126.5 | 5.26× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 2,650.0 | 5.28× faster |
| zeros like: dtype=int | 8 elements | 740.0 | 140.0 | 5.29× faster |
| zeros like: dtype=float | 8 elements | 740.0 | 140.0 | 5.29× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,480.0 | 280.0 | 5.29× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,550.0 | 5,020.0 | 5.29× faster |
| Output reuse: amin | 8 × 3, float64 | 1,270.0 | 240.0 | 5.29× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,000.0 | 5.30× faster |
| dot | 3 elements | 381.3 | 71.8 | 5.31× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,705.0 | 5,010.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 2,700.0 | 5.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 600.0 | 5.33× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,360.0 | 630.0 | 5.33× faster |
| amin | 1,024 elements | 980.4 | 183.7 | 5.34× faster |
| 3D vector dot product | pre-existing rows | 384.6 | 72.0 | 5.34× faster |
| zeros like: dtype=bool | 8 elements | 750.0 | 140.0 | 5.36× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,700.0 | 5.37× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,700.0 | 5.37× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.38× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,250.0 | 2,650.0 | 5.38× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| argsort | 3 elements, non-monotonic | 784.0 | 145.0 | 5.41× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,600.0 | 2,700.0 | 5.41× faster |
| array split | 1,024 elements | 3,788.5 | 700.5 | 5.41× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,950.0 | 4,980.0 | 5.41× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,840.0 | 340.0 | 5.41× faster |
| meshgrid | two 3-element vectors | 6,457.0 | 1,191.5 | 5.42× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| flatnonzero | 1,024 elements | 3,349.5 | 617.0 | 5.43× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 1,100.0 | 5.45× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,500.0 | 825.0 | 5.45× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,110.0 | 4,970.0 | 5.45× faster |
| split | 1,024 elements | 4,243.0 | 777.5 | 5.46× faster |
| split | 3 elements | 3,703.0 | 677.5 | 5.47× faster |
| interp | 1,024 elements | 4,790.0 | 876.0 | 5.47× faster |
| 2D vector dot product | pre-existing rows | 385.6 | 70.5 | 5.47× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 600.0 | 5.50× faster |
| in-place floor divide | 3 elements | 550.0 | 100.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 550.0 | 100.0 | 5.50× faster |
| array split | 3 elements | 3,241.0 | 586.5 | 5.53× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,660.0 | 300.0 | 5.53× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 950.0 | 5.58× faster |
| Output reuse: logical and | 8 × 3, float64 | 950.0 | 170.0 | 5.59× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,700.0 | 2,600.0 | 5.65× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| argwhere | 1,024 elements | 3,977.9 | 701.8 | 5.67× faster |
| Output reuse: radians | 512 × 3, float64 | 1,650.0 | 290.0 | 5.69× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,400.0 | 420.0 | 5.71× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,885.0 | 500.0 | 5.77× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 900.0 | 5.78× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 15,100.0 | 2,600.0 | 5.81× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,580.0 | 440.0 | 5.86× faster |
| Array method: mean | 3 elements | 1,349.0 | 230.0 | 5.87× faster |
| bincount | 1,024 elements | 1,539.5 | 261.5 | 5.89× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 900.0 | 5.89× faster |
| searchsorted | 1,024 elements | 9,400.0 | 1,595.5 | 5.89× faster |
| radians | 1,024 elements | 1,223.2 | 205.3 | 5.96× faster |
| deg2rad | 1,024 elements | 1,225.1 | 205.4 | 5.96× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 850.0 | 6.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 600.0 | 6.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,600.0 | 600.0 | 6.00× faster |
| in-place bitwise or | 3 elements | 600.0 | 100.0 | 6.00× faster |
| round | 3 elements | 611.7 | 101.2 | 6.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,650.0 | 600.0 | 6.08× faster |
| argmin | 1,024 elements | 1,182.0 | 194.0 | 6.09× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,100.0 | 180.0 | 6.11× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,040.0 | 170.0 | 6.12× faster |
| Output reuse: sum | 8 × 3, float64 | 1,170.0 | 190.0 | 6.16× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,280.0 | 370.0 | 6.16× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,090.0 | 3,410.0 | 6.18× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,230.0 | 360.0 | 6.19× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Output reuse: logical xor | 8 × 3, float64 | 930.0 | 150.0 | 6.20× faster |
| ones like | 3 elements | 749.5 | 120.5 | 6.22× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,560.0 | 410.0 | 6.24× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,500.0 | 400.0 | 6.25× faster |
| Arguments: unique options | 512 elements | 20,460.0 | 3,250.0 | 6.30× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,150.0 | 500.0 | 6.30× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| Output reuse: logical or | 8 × 3, float64 | 950.0 | 150.0 | 6.33× faster |
| Output reuse: prod | 8 × 3, float64 | 1,140.0 | 180.0 | 6.33× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,460.0 | 230.0 | 6.35× faster |
| Arguments: interp period | 8 elements | 5,875.0 | 925.0 | 6.35× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,315.0 | 520.0 | 6.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| random.randint | 1,024 elements | 8,150.0 | 1,262.0 | 6.46× faster |
| ones | 3 elements | 528.1 | 81.5 | 6.48× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 500.0 | 6.60× faster |
| Output reuse: take | 8 × 3, float64 | 990.0 | 150.0 | 6.60× faster |
| unique: return index | 8 elements | 2,785.0 | 420.0 | 6.63× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,525.0 | 2,340.0 | 6.63× faster |
| diagflat | 32 elements | 2,510.5 | 375.0 | 6.69× faster |
| squared length | 3 elements | 423.3 | 63.2 | 6.70× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 700.0 | 6.71× faster |
| 3D vector squared length | pre-existing rows | 424.4 | 63.1 | 6.73× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 400.0 | 6.75× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,750.0 | 700.0 | 6.79× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,800.0 | 265.0 | 6.79× faster |
| mean | 1,024 elements | 1,792.5 | 262.5 | 6.83× faster |
| 2D vector squared length | pre-existing rows | 422.3 | 61.6 | 6.86× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,100.0 | 160.0 | 6.88× faster |
| ptp | 3 elements | 1,339.5 | 193.5 | 6.92× faster |
| prod | 3 elements | 887.5 | 128.0 | 6.93× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,750.0 | 395.0 | 6.96× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 600.0 | 7.00× faster |
| Output reuse: all | 8 × 3, float64 | 1,190.0 | 170.0 | 7.00× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,875.0 | 1,978.5 | 7.01× faster |
| random.uniform | 3 elements | 1,060.0 | 150.5 | 7.04× faster |
| tile | 1,024 elements | 2,183.5 | 309.0 | 7.07× faster |
| outer | 3 elements | 1,212.0 | 169.5 | 7.15× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,150.0 | 300.0 | 7.17× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,300.0 | 600.0 | 7.17× faster |
| cumsum | 3 elements | 892.5 | 123.0 | 7.26× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 700.0 | 7.29× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 300.0 | 7.33× faster |
| isneginf | 3 elements | 822.0 | 111.5 | 7.37× faster |
| Output reuse: any | 8 × 3, float64 | 1,180.0 | 160.0 | 7.38× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 500.0 | 7.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 500.0 | 7.40× faster |
| zeros like | 3 elements | 684.9 | 92.2 | 7.43× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 700.0 | 7.43× faster |
| interp.periodic | 3 elements | 5,551.0 | 745.5 | 7.45× faster |
| Arguments: index memoryview | 8 × 3, float64 | 970.0 | 130.0 | 7.46× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,320.0 | 310.0 | 7.48× faster |
| var | 1,024 elements | 5,490.0 | 733.0 | 7.49× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,250.0 | 1,600.0 | 7.66× faster |
| clip | 3 elements | 1,169.2 | 152.5 | 7.67× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,695.0 | 1,650.0 | 7.69× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,400.0 | 1,610.0 | 7.70× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,420.0 | 1,610.0 | 7.71× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,235.0 | 160.0 | 7.72× faster |
| Output reuse: isneginf | 8 × 3, float64 | 850.0 | 110.0 | 7.73× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,500.0 | 450.0 | 7.78× faster |
| std | 1,024 elements | 5,888.0 | 756.5 | 7.78× faster |
| any | 3 elements | 1,152.5 | 148.0 | 7.79× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,580.0 | 330.0 | 7.82× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,605.0 | 330.0 | 7.89× faster |
| hstack | 3 elements | 970.0 | 122.5 | 7.92× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,900.0 | 1,500.0 | 7.93× faster |
| linspace: dtype=float64 | 8 samples | 2,780.0 | 350.0 | 7.94× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,905.0 | 365.0 | 7.96× faster |
| linspace: dtype=int64 | 8 samples | 3,190.0 | 400.0 | 7.98× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,050.0 | 130.0 | 8.08× faster |
| diagflat | 3 elements | 2,273.5 | 278.0 | 8.18× faster |
| cumprod | 3 elements | 802.1 | 96.6 | 8.30× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 300.0 | 8.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 300.0 | 8.33× faster |
| amax | 3 elements | 845.3 | 100.4 | 8.42× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,110.0 | 250.0 | 8.44× faster |
| indices | 2 × 2 | 1,512.5 | 178.5 | 8.47× faster |
| linspace: dtype=bool | 8 samples | 2,970.0 | 350.0 | 8.49× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,200.0 | 140.0 | 8.57× faster |
| Output reuse: take | 512 × 3, float64 | 3,435.0 | 400.0 | 8.59× faster |
| amin | 3 elements | 856.8 | 99.4 | 8.62× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,730.0 | 200.0 | 8.65× faster |
| 3D vector squared distance | pre-existing rows | 663.3 | 76.2 | 8.70× faster |
| linspace: endpoint=False | 8 samples | 2,370.0 | 270.0 | 8.78× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,320.0 | 150.0 | 8.80× faster |
| squared distance | 3 elements | 675.7 | 76.2 | 8.87× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 400.0 | 9.00× faster |
| 2D vector squared distance | pre-existing rows | 658.5 | 73.0 | 9.02× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,730.0 | 190.0 | 9.11× faster |
| linspace: retstep=True | 8 samples | 2,560.0 | 280.0 | 9.14× faster |
| sum | 3 elements | 876.0 | 95.5 | 9.17× faster |
| Output reuse: any | 512 × 3, float64 | 4,320.0 | 470.0 | 9.19× faster |
| roll | 1,024 elements | 3,859.5 | 418.0 | 9.23× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,320.0 | 1,440.0 | 9.25× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 700.0 | 9.29× faster |
| isposinf | 3 elements | 1,027.0 | 110.0 | 9.34× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,550.0 | 700.0 | 9.36× faster |
| linspace | 1,024 elements | 3,192.2 | 338.7 | 9.42× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 700.0 | 9.43× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,600.0 | 700.0 | 9.43× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 200.0 | 9.50× faster |
| 3D vector distance | pre-existing rows | 1,070.5 | 112.1 | 9.55× faster |
| distance | 3 elements | 1,078.9 | 112.6 | 9.58× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 110.0 | 9.64× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,235.0 | 230.0 | 9.72× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,240.0 | 230.0 | 9.74× faster |
| 2D vector distance | pre-existing rows | 1,083.8 | 109.9 | 9.86× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,285.0 | 330.0 | 9.95× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 700.0 | 10.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 200.0 | 10.00× faster |
| Output reuse: all | 512 × 3, float64 | 4,605.0 | 460.0 | 10.01× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,050.0 | 699.9 | 10.07× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,830.0 | 180.0 | 10.17× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,730.0 | 170.0 | 10.18× faster |
| linalg.norm | 3 elements | 785.2 | 76.1 | 10.32× faster |
| 3D vector length (norm) | pre-existing rows | 787.5 | 76.2 | 10.33× faster |
| nansum | 3 elements, finite/NaN | 2,230.5 | 215.5 | 10.35× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 250.0 | 10.40× faster |
| determinant | 3 × 3 | 1,402.5 | 134.4 | 10.44× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 200.0 | 10.50× faster |
| 2D vector length (norm) | pre-existing rows | 794.1 | 74.5 | 10.66× faster |
| linalg.det | 3 × 3 | 1,439.8 | 134.4 | 10.71× faster |
| mean | 3 elements | 1,541.0 | 143.5 | 10.74× faster |
| any | 1,024 elements | 1,616.5 | 148.5 | 10.89× faster |
| all | 3 elements | 1,072.5 | 98.3 | 10.91× faster |
| random.randint | 3 elements | 2,363.0 | 211.5 | 11.17× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,750.0 | 600.0 | 11.25× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 600.0 | 11.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 600.0 | 11.67× faster |
| Output reuse: mean | 8 × 3, float64 | 2,230.0 | 190.0 | 11.74× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,545.0 | 130.0 | 11.88× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,890.0 | 650.0 | 12.14× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,360.0 | 1,090.0 | 12.26× faster |
| unique: return counts | 8 elements | 4,875.0 | 390.0 | 12.50× faster |
| Output reuse: var | 8 × 3, float64 | 5,280.0 | 420.0 | 12.57× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,720.0 | 2,105.0 | 12.69× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,660.0 | 2,100.0 | 12.70× faster |
| tile | 3 elements | 1,668.0 | 129.0 | 12.93× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 200.0 | 13.00× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,100.0 | 2,070.0 | 13.09× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,600.0 | 500.0 | 13.20× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,640.0 | 200.0 | 13.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,600.1 | 500.0 | 13.20× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,070.0 | 2,040.0 | 13.27× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,840.0 | 890.0 | 13.30× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,700.0 | 500.0 | 13.40× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 200.0 | 13.50× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,330.0 | 540.0 | 13.57× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,920.0 | 140.0 | 13.71× faster |
| nanmin | 3 elements, finite/NaN | 1,646.0 | 120.0 | 13.72× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,500.0 | 400.0 | 13.75× faster |
| normalize | 3 elements | 1,212.0 | 87.9 | 13.79× faster |
| nanmax | 3 elements, finite/NaN | 1,628.5 | 118.0 | 13.80× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,355.0 | 600.0 | 13.92× faster |
| Output reuse: std | 8 × 3, float64 | 5,580.0 | 400.0 | 13.95× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,000.0 | 500.0 | 14.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 500.0 | 14.00× faster |
| argwhere | 3 elements | 1,337.9 | 95.3 | 14.04× faster |
| 3D vector normalization | pre-existing rows | 1,239.7 | 88.0 | 14.09× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,650.0 | 400.0 | 14.12× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,100.0 | 500.0 | 14.20× faster |
| 2D vector normalization | pre-existing rows | 1,240.5 | 85.9 | 14.44× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,900.0 | 400.0 | 14.75× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 400.0 | 14.75× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,520.0 | 170.0 | 14.82× faster |
| roll | 3 elements | 3,544.5 | 239.0 | 14.83× faster |
| Array protocol: contains | 3 int64 elements | 884.5 | 59.1 | 14.97× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,000.0 | 400.0 | 15.00× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,610.0 | 1,960.0 | 15.11× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,100.0 | 400.0 | 15.25× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 400.0 | 15.25× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 400.0 | 15.25× faster |
| random.seed | seed value | 1,427.5 | 93.0 | 15.35× faster |
| linspace | 3 elements | 2,448.6 | 158.8 | 15.42× faster |
| Arguments: unique equal nan | 8 elements | 4,705.0 | 300.0 | 15.68× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,875.0 | 1,580.0 | 15.74× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,015.0 | 1,580.0 | 15.83× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,315.0 | 1,910.0 | 15.87× faster |
| Arguments: unique options | 8 elements | 8,230.0 | 510.0 | 16.14× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,605.0 | 1,565.0 | 16.36× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,255.0 | 440.0 | 16.49× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,770.0 | 1,545.0 | 16.68× faster |
| Arguments: var correction | 8 × 3, float64 | 5,350.0 | 320.0 | 16.72× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,195.0 | 1,970.0 | 16.85× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,560.0 | 320.0 | 17.38× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,625.0 | 1,920.0 | 17.51× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,335.0 | 290.0 | 18.40× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,670.0 | 290.0 | 19.55× faster |
| Arguments: std correction | 8 × 3, float64 | 5,675.0 | 290.0 | 19.57× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,810.0 | 290.0 | 20.03× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,030.0 | 840.0 | 21.46× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,425.0 | 660.0 | 26.40× faster |
| unique | 3 elements | 5,000.0 | 180.0 | 27.78× faster |
| unique | 1,024 elements | 12,310.5 | 414.5 | 29.70× faster |
| isclose | 3 elements | 7,931.5 | 253.0 | 31.35× faster |
| std | 3 elements | 4,958.0 | 149.5 | 33.16× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 185,795.0 | 5,220.0 | 35.59× faster |
| unique: axis=0, return counts | 512 × 2 | 135,590.0 | 3,785.0 | 35.82× faster |
| unique: axis=0, return index | 8 × 2 | 14,140.0 | 390.0 | 36.26× faster |
| var | 3 elements | 4,609.0 | 125.0 | 36.87× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,590.0 | 520.0 | 37.67× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 152,960.0 | 3,745.0 | 40.84× faster |
| unique: axis=0, return counts | 8 × 2 | 16,035.0 | 390.0 | 41.12× faster |
| unique: axis=0, return index | 512 × 2 | 145,005.0 | 3,460.0 | 41.91× faster |
| allclose | 3 elements | 9,024.0 | 167.0 | 54.04× faster |
| 3D vector cross product | pre-existing rows | 9,889.0 | 92.8 | 106.56× faster |
| cross | 3 elements | 9,893.0 | 92.7 | 106.72× faster |
| Array protocol: repr | 3 int64 elements | 11,522.5 | 81.7 | 141.03× faster |
| coplanar | 4 points | 12,145.0 | 63.5 | 191.26× faster |
| coplanar | 1,024 points | 743,478.0 | 986.0 | 754.03× faster |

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

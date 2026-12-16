# nvarray full benchmark (arm64, windows)

**2026-12-16 07:25 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1989/1997**
Median nvarray vs NumPy: **2.92× faster** · Average nvarray vs NumPy: **4.67× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 77.0 | 87.0 | 1.13× slower |
| asarray **NumPy wins** | 1,024 elements | 77.0 | 86.5 | 1.12× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 76.5 | 84.0 | 1.10× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 76.5 | 84.0 | 1.10× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 51.3 | 52.1 | 1.02× slower |
| Arguments: array copy | 8 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: array copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 51.3 | 51.1 | 1.00× faster |
| Array method: tobytes | 1,024 elements | 198.3 | 192.4 | 1.03× faster |
| Array method: tobytes | 3 elements | 81.3 | 76.5 | 1.06× faster |
| Array method: tolist | 3 elements | 101.1 | 92.9 | 1.09× faster |
| Arguments: asarray copy | 8 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,378.6 | 1,229.1 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 55,356.5 | 48,827.5 | 1.13× faster |
| Array method: transpose | 3 elements | 177.0 | 154.0 | 1.15× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,566.5 | 43,844.5 | 1.15× faster |
| Array method: reshape | 1,024 elements | 137.3 | 119.0 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 205.6 | 177.6 | 1.16× faster |
| Array method: tolist | 1,024 elements | 11,637.5 | 9,986.5 | 1.17× faster |
| Output reuse: isfinite | 512 × 3, float64 | 410.0 | 350.0 | 1.17× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Output reuse: isnan | 512 × 3, float64 | 430.0 | 350.0 | 1.23× faster |
| Output reuse: isinf | 512 × 3, float64 | 430.0 | 350.0 | 1.23× faster |
| Array method: tolist.rows | 3 × 3 float64 | 156.0 | 125.5 | 1.24× faster |
| Array method: transpose | 1,024 elements | 176.0 | 141.5 | 1.24× faster |
| Array method: reshape | 3 elements | 137.2 | 108.0 | 1.27× faster |
| Array method: ravel | 3 elements | 97.5 | 76.2 | 1.28× faster |
| Array method: ravel | 1,024 elements | 97.7 | 76.2 | 1.28× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,590.0 | 1,232.5 | 1.29× faster |
| Output reuse: sqrt | 512 × 3, float64 | 770.0 | 590.0 | 1.31× faster |
| zeros | 1,024 elements | 229.5 | 174.5 | 1.32× faster |
| float64 | scalar 3 | 104.0 | 78.5 | 1.32× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 400.0 | 300.0 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 120.0 | 90.0 | 1.33× faster |
| float64 | scalar 1,024 | 105.0 | 78.5 | 1.34× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,350.0 | 38,000.5 | 1.35× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 112.5 | 81.5 | 1.38× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,795.0 | 4,170.0 | 1.39× faster |
| iterable | 1,024 elements | 110.0 | 78.0 | 1.41× faster |
| Arguments: bincount weights | 512 elements | 1,060.0 | 750.0 | 1.41× faster |
| iterable | 3 elements | 110.5 | 78.0 | 1.42× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 47,427.5 | 33,139.5 | 1.43× faster |
| Output reuse: degrees | 8 × 3, float64 | 260.0 | 180.0 | 1.44× faster |
| nvarray | 1,024 elements | 229.4 | 158.4 | 1.45× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,800.0 | 3,975.0 | 1.46× faster |
| fmin | 1,024 elements | 519.5 | 353.0 | 1.47× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,223.7 | 1,504.4 | 1.48× faster |
| Output reuse: trunc | 512 × 3, float64 | 445.0 | 300.0 | 1.48× faster |
| divide | 3 elements | 243.3 | 163.9 | 1.48× faster |
| remainder | 3 elements | 274.8 | 184.9 | 1.49× faster |
| mod | 3 elements | 275.7 | 185.5 | 1.49× faster |
| true divide | 3 elements | 243.3 | 163.7 | 1.49× faster |
| fmax | 1,024 elements | 523.5 | 349.5 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 270.0 | 180.0 | 1.50× faster |
| fmin.different | 1,024 elements | 489.0 | 325.0 | 1.50× faster |
| zeros | 3 elements | 119.7 | 78.9 | 1.52× faster |
| nvarray | 3 elements | 119.3 | 78.2 | 1.53× faster |
| abs | 1,024 elements | 406.9 | 266.1 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,500.0 | 1.53× faster |
| interp.periodic | 1,024 elements | 25,360.5 | 16,427.0 | 1.54× faster |
| empty | 3 elements | 119.8 | 77.5 | 1.55× faster |
| absolute | 1,024 elements | 412.5 | 266.7 | 1.55× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,250.0 | 800.0 | 1.56× faster |
| trunc | 3 elements | 252.0 | 161.0 | 1.57× faster |
| negative | 1,024 elements | 407.8 | 260.4 | 1.57× faster |
| sqrt | 1,024 elements | 611.7 | 389.8 | 1.57× faster |
| Output reuse: rint | 512 × 3, float64 | 440.0 | 280.0 | 1.57× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,803.9 | 2,396.3 | 1.59× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 800.0 | 500.0 | 1.60× faster |
| sqrt out | 512 elements | 450.0 | 280.0 | 1.61× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,800.0 | 1.61× faster |
| Output reuse: exp | 8 × 3, float64 | 290.0 | 180.0 | 1.61× faster |
| Output reuse: square | 8 × 3, float64 | 250.0 | 155.0 | 1.61× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,650.0 | 9,660.0 | 1.62× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,705.0 | 9,690.0 | 1.62× faster |
| ndim | 1,024 elements | 151.5 | 93.0 | 1.63× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,865.0 | 9,700.0 | 1.64× faster |
| Output reuse: square | 512 × 3, float64 | 450.0 | 275.0 | 1.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,150.0 | 700.0 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,150.0 | 700.0 | 1.64× faster |
| ndim | 3 elements | 152.0 | 92.5 | 1.64× faster |
| sin out | 8 elements | 280.0 | 170.0 | 1.65× faster |
| integer maximum | 1,024 elements, int64 | 501.7 | 302.4 | 1.66× faster |
| integer minimum | 1,024 elements, int64 | 502.5 | 302.8 | 1.66× faster |
| logical not | 1,024 elements | 667.1 | 400.9 | 1.66× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,000.0 | 1,200.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| integer add | 3 elements, int64 | 248.5 | 149.1 | 1.67× faster |
| Output reuse: trunc | 8 × 3, float64 | 250.0 | 150.0 | 1.67× faster |
| Output reuse: minimum | 512 × 3, float64 | 890.0 | 530.0 | 1.68× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,250.0 | 1.68× faster |
| fmin | 3 elements | 279.5 | 165.5 | 1.69× faster |
| Array protocol: unpickle | 3 int64 elements | 1,905.4 | 1,126.9 | 1.69× faster |
| ones | 1,024 elements | 709.6 | 419.6 | 1.69× faster |
| Output reuse: clip | 512 × 3, float64 | 2,250.0 | 1,330.0 | 1.69× faster |
| Output reuse: floor | 512 × 3, float64 | 440.0 | 260.0 | 1.69× faster |
| floor divide | 3 elements | 274.4 | 162.1 | 1.69× faster |
| integer not equal | 1,024 elements, int64 | 453.5 | 267.1 | 1.70× faster |
| trunc | 1,024 elements | 443.0 | 260.0 | 1.70× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,900.0 | 1,700.0 | 1.71× faster |
| empty | 1,024 elements | 141.3 | 82.4 | 1.71× faster |
| fmax | 3 elements | 277.0 | 161.5 | 1.72× faster |
| Output reuse: divide | 512 × 3, float64 | 670.0 | 390.0 | 1.72× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,290.0 | 750.0 | 1.72× faster |
| integer multiply | 3 elements, int64 | 248.9 | 144.1 | 1.73× faster |
| integer subtract | 3 elements, int64 | 247.7 | 143.3 | 1.73× faster |
| Output reuse: ceil | 512 × 3, float64 | 450.0 | 260.0 | 1.73× faster |
| empty like | 3 elements | 205.5 | 118.5 | 1.73× faster |
| integer equal | 1,024 elements, int64 | 428.0 | 246.8 | 1.73× faster |
| Arguments: empty like shape | 512 × 3, float64 | 295.0 | 170.0 | 1.74× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,510.0 | 870.0 | 1.74× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 5,300.0 | 1.74× faster |
| frombuffer.writable | 3 elements | 159.0 | 91.0 | 1.75× faster |
| integer less equal | 1,024 elements, int64 | 430.5 | 246.2 | 1.75× faster |
| left shift | 3 elements | 247.7 | 141.6 | 1.75× faster |
| integer subtract | 1,024 elements, int64 | 463.0 | 264.6 | 1.75× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| Output reuse: maximum | 512 × 3, float64 | 910.0 | 520.0 | 1.75× faster |
| integer less | 1,024 elements, int64 | 430.5 | 245.9 | 1.75× faster |
| frombuffer.writable | 1,024 elements | 158.5 | 90.5 | 1.75× faster |
| isnan | 1,024 elements | 421.0 | 240.0 | 1.75× faster |
| fabs | 3 elements | 258.0 | 147.0 | 1.76× faster |
| integer greater | 1,024 elements, int64 | 431.1 | 245.6 | 1.76× faster |
| square | 3 elements | 252.0 | 143.5 | 1.76× faster |
| Arguments: searchsorted right | 512 elements | 650.0 | 370.0 | 1.76× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,400.0 | 1.76× faster |
| right shift | 3 elements | 248.2 | 141.0 | 1.76× faster |
| Output reuse: amax | 512 × 3, float64 | 9,280.0 | 5,255.0 | 1.77× faster |
| Output reuse: radians | 8 × 3, float64 | 265.0 | 150.0 | 1.77× faster |
| integer greater equal | 1,024 elements, int64 | 433.9 | 245.5 | 1.77× faster |
| Output reuse: signbit | 512 × 3, float64 | 390.0 | 220.0 | 1.77× faster |
| Arguments: fromiter count | 8 Python integers | 480.0 | 270.0 | 1.78× faster |
| Output reuse: expm1 | 8 × 3, float64 | 320.0 | 180.0 | 1.78× faster |
| Output reuse: tan | 512 × 3, float64 | 4,560.0 | 2,560.0 | 1.78× faster |
| isinf | 1,024 elements | 427.5 | 240.0 | 1.78× faster |
| integer floor divide | 3 elements, int64 | 248.6 | 139.5 | 1.78× faster |
| 3D vector component-wise division | pre-existing rows | 257.0 | 143.1 | 1.80× faster |
| Output reuse: divmod | 8 × 3, float64 | 890.0 | 495.0 | 1.80× faster |
| arcsinh | 3 elements | 264.5 | 147.0 | 1.80× faster |
| copysign | 1,024 elements | 700.0 | 389.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 500.0 | 1.80× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,350.0 | 750.0 | 1.80× faster |
| Output reuse: sinh | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| Output reuse: abs | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 499.9 | 1.80× faster |
| array | 3 elements | 219.5 | 121.7 | 1.80× faster |
| integer power | 3 elements, int64 | 248.0 | 137.5 | 1.80× faster |
| add | 1,024 elements | 484.8 | 268.5 | 1.81× faster |
| Array method: prod | 1,024 elements | 1,687.0 | 933.5 | 1.81× faster |
| rint | 3 elements | 250.5 | 138.5 | 1.81× faster |
| bitwise and | 1,024 elements | 463.7 | 256.0 | 1.81× faster |
| Array method: flatten | 3 elements | 164.8 | 90.9 | 1.81× faster |
| Array method: copy | 3 elements | 163.2 | 90.0 | 1.81× faster |
| integer pow | 3 elements, int64 | 248.0 | 136.7 | 1.81× faster |
| Output reuse: arcsin | 8 × 3, float64 | 345.0 | 190.0 | 1.82× faster |
| floor divide | 1,024 elements | 7,480.6 | 4,112.7 | 1.82× faster |
| subtract | 1,024 elements | 479.4 | 262.9 | 1.82× faster |
| Output reuse: log | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: log2 | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| fromiter | 3 elements | 388.5 | 213.0 | 1.82× faster |
| bitwise xor | 1,024 elements | 462.1 | 253.2 | 1.83× faster |
| bitwise or | 1,024 elements | 465.5 | 254.3 | 1.83× faster |
| 2D vector component-wise division | pre-existing rows | 257.2 | 140.5 | 1.83× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 330.0 | 180.0 | 1.83× faster |
| Output reuse: greater equal | 512 × 3, float64 | 770.0 | 420.0 | 1.83× faster |
| multiply | 1,024 elements | 483.0 | 263.2 | 1.84× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,300.0 | 4,520.0 | 1.84× faster |
| integer operator.not equal | 1,024 elements, int64 | 469.1 | 254.0 | 1.85× faster |
| Output reuse: equal | 512 × 3, float64 | 760.0 | 410.0 | 1.85× faster |
| Output reuse: negative | 512 × 3, float64 | 445.0 | 240.0 | 1.85× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,400.0 | 1.86× faster |
| sinh | 3 elements | 267.0 | 143.5 | 1.86× faster |
| bitwise and | 3 elements | 248.0 | 133.0 | 1.86× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 560.0 | 300.0 | 1.87× faster |
| size | 1,024 elements | 183.0 | 98.0 | 1.87× faster |
| Output reuse: less equal | 512 × 3, float64 | 775.0 | 415.0 | 1.87× faster |
| integer mod | 3 elements, int64 | 248.2 | 132.8 | 1.87× faster |
| Output reuse: amin | 512 × 3, float64 | 9,275.0 | 4,960.0 | 1.87× faster |
| bitwise xor | 3 elements | 249.0 | 132.9 | 1.87× faster |
| integer remainder | 3 elements, int64 | 249.2 | 132.8 | 1.88× faster |
| size | 3 elements | 184.0 | 98.0 | 1.88× faster |
| Output reuse: not equal | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| Output reuse: less | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| Output reuse: greater | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| fmin.different | 3 elements | 256.5 | 136.5 | 1.88× faster |
| Array method: copy | 1,024 elements | 339.5 | 180.6 | 1.88× faster |
| unique: return counts | 512 elements | 7,200.0 | 3,830.0 | 1.88× faster |
| arctan | 3 elements | 260.5 | 138.5 | 1.88× faster |
| Output reuse: power | 512 × 3, float64 | 10,120.0 | 5,370.0 | 1.88× faster |
| integer operator.less equal | 1,024 elements, int64 | 442.0 | 234.2 | 1.89× faster |
| Output reuse: arctan | 8 × 3, float64 | 340.0 | 180.0 | 1.89× faster |
| logical xor | 3 elements | 252.4 | 133.5 | 1.89× faster |
| nanmax | 1,024 elements, finite/NaN | 1,744.5 | 921.5 | 1.89× faster |
| Arguments: bincount weights | 8 elements | 360.0 | 190.0 | 1.89× faster |
| Output reuse: log1p | 8 × 3, float64 | 360.0 | 190.0 | 1.89× faster |
| bitwise or | 3 elements | 249.9 | 131.8 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 760.0 | 400.0 | 1.90× faster |
| arcsin | 3 elements | 267.5 | 140.5 | 1.90× faster |
| integer operator.less | 1,024 elements, int64 | 444.8 | 233.6 | 1.90× faster |
| integer not equal | 3 elements, int64 | 250.2 | 131.2 | 1.91× faster |
| expm1 | 3 elements | 258.5 | 135.5 | 1.91× faster |
| integer operator.greater | 1,024 elements, int64 | 444.8 | 233.1 | 1.91× faster |
| integer operator.subtract | 1,024 elements, int64 | 473.0 | 247.8 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| integer operator.equal | 1,024 elements, int64 | 443.6 | 232.2 | 1.91× faster |
| integer operator.greater equal | 1,024 elements, int64 | 443.7 | 232.0 | 1.91× faster |
| full | 1,024 elements | 669.5 | 350.0 | 1.91× faster |
| true divide | 1,024 elements | 479.9 | 250.5 | 1.92× faster |
| divide | 1,024 elements | 479.8 | 250.4 | 1.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,150.0 | 600.0 | 1.92× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| sqrt out | 8 elements | 240.0 | 125.0 | 1.92× faster |
| divmod | 1,024 elements | 7,847.7 | 4,087.3 | 1.92× faster |
| integer equal | 3 elements, int64 | 249.7 | 130.0 | 1.92× faster |
| Array method: flatten | 1,024 elements | 351.7 | 182.9 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| integer less | 3 elements, int64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: abs | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: logical not | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: sign | 512 × 3, float64 | 1,000.0 | 520.0 | 1.92× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,400.0 | 2,800.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,400.0 | 2,800.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,400.0 | 2,800.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,400.0 | 2,800.0 | 1.93× faster |
| frombuffer | 1,024 elements | 167.0 | 86.5 | 1.93× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 890.0 | 460.0 | 1.93× faster |
| Output reuse: floor divide | 8 × 3, float64 | 600.0 | 310.0 | 1.94× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,510.0 | 780.0 | 1.94× faster |
| frombuffer | 3 elements | 166.5 | 86.0 | 1.94× faster |
| isscalar | 1,024 elements | 431.0 | 222.5 | 1.94× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| log10 | 3 elements | 260.0 | 134.0 | 1.94× faster |
| integer greater | 3 elements, int64 | 251.1 | 129.4 | 1.94× faster |
| integer less equal | 3 elements, int64 | 250.4 | 129.0 | 1.94× faster |
| integer greater equal | 3 elements, int64 | 252.2 | 129.5 | 1.95× faster |
| not equal | 3 elements | 257.4 | 131.9 | 1.95× faster |
| isscalar | 3 elements | 437.0 | 223.5 | 1.96× faster |
| radians | 3 elements | 228.1 | 116.6 | 1.96× faster |
| nanmin | 1,024 elements, finite/NaN | 1,807.0 | 923.0 | 1.96× faster |
| log2 | 3 elements | 253.0 | 129.0 | 1.96× faster |
| maximum | 1,024 elements | 484.7 | 247.1 | 1.96× faster |
| log1p | 3 elements | 267.0 | 136.0 | 1.96× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,900.0 | 3,000.0 | 1.97× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 474.3 | 241.0 | 1.97× faster |
| logical or | 3 elements | 256.7 | 130.4 | 1.97× faster |
| square | 1,024 elements | 436.5 | 221.5 | 1.97× faster |
| deg2rad | 3 elements | 231.3 | 117.3 | 1.97× faster |
| operator.xor | 1,024 elements | 476.4 | 241.5 | 1.97× faster |
| arctan2 | 3 elements | 269.7 | 136.7 | 1.97× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 475.5 | 241.0 | 1.97× faster |
| log | 3 elements | 252.0 | 127.5 | 1.98× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,500.0 | 4,800.0 | 1.98× faster |
| Output reuse: copysign | 512 × 3, float64 | 950.0 | 480.0 | 1.98× faster |
| right shift | 1,024 elements | 517.5 | 261.4 | 1.98× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 5,000.0 | 1.98× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 5,050.0 | 1.98× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,100.0 | 5,100.0 | 1.98× faster |
| exp | 3 elements | 255.5 | 129.0 | 1.98× faster |
| equal | 3 elements | 257.5 | 130.0 | 1.98× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,500.0 | 5,300.0 | 1.98× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,600.0 | 5,350.0 | 1.98× faster |
| Array method: astype | 3 elements | 201.3 | 101.5 | 1.98× faster |
| integer multiply | 1,024 elements, int64 | 758.4 | 382.2 | 1.98× faster |
| integer operator.add | 3 elements, int64 | 260.5 | 131.2 | 1.99× faster |
| less | 3 elements | 259.6 | 130.6 | 1.99× faster |
| rint | 1,024 elements | 440.5 | 221.5 | 1.99× faster |
| operator.divmod | 3 elements | 561.9 | 282.5 | 1.99× faster |
| minimum | 1,024 elements | 490.2 | 246.2 | 1.99× faster |
| degrees | 3 elements | 226.9 | 113.7 | 2.00× faster |
| logical and | 1,024 elements | 1,006.8 | 504.3 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,150.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 450.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 250.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 150.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 150.0 | 2.00× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 850.0 | 2.00× faster |
| Output reuse: log10 | 8 × 3, float64 | 360.0 | 180.0 | 2.00× faster |
| Output reuse: ceil | 8 × 3, float64 | 250.0 | 125.0 | 2.00× faster |
| Output reuse: sign | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: invert | 512 × 3, int64 | 460.0 | 230.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 799.9 | 2.00× faster |
| greater | 3 elements | 260.6 | 130.1 | 2.00× faster |
| less equal | 3 elements | 260.1 | 129.8 | 2.00× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,140.0 | 4,060.0 | 2.00× faster |
| rad2deg | 3 elements | 228.3 | 113.7 | 2.01× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,050.0 | 5,000.0 | 2.01× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,450.0 | 4,700.0 | 2.01× faster |
| isfinite | 1,024 elements | 415.0 | 205.0 | 2.02× faster |
| Output reuse: fmax | 512 × 3, float64 | 810.0 | 400.0 | 2.02× faster |
| round.decimals | 3 elements | 1,439.0 | 708.0 | 2.03× faster |
| greater equal | 3 elements | 264.2 | 129.6 | 2.04× faster |
| operator.left shift | 3 elements | 258.7 | 126.3 | 2.05× faster |
| Array protocol: pickle | 3 int64 elements | 3,121.5 | 1,523.7 | 2.05× faster |
| integer operator.subtract | 3 elements, int64 | 259.8 | 126.4 | 2.06× faster |
| full like | 1,024 elements | 806.0 | 392.0 | 2.06× faster |
| around.decimals | 3 elements | 1,448.0 | 704.0 | 2.06× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,500.0 | 1,700.0 | 2.06× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 990.0 | 480.0 | 2.06× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 160.0 | 2.06× faster |
| left shift | 1,024 elements | 500.7 | 242.7 | 2.06× faster |
| bincount | 3 elements | 269.5 | 130.5 | 2.07× faster |
| integer operator.multiply | 3 elements, int64 | 259.4 | 125.4 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,600.0 | 5,600.0 | 2.07× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,500.0 | 4,100.0 | 2.07× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 4,000.0 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| Output reuse: fmin | 512 × 3, float64 | 800.0 | 385.0 | 2.08× faster |
| integer divmod | 3 elements, int64 | 553.8 | 266.2 | 2.08× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,810.0 | 870.0 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: floor | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,230.0 | 590.0 | 2.08× faster |
| operator.floordiv | 3 elements | 261.1 | 125.1 | 2.09× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,490.0 | 2,630.0 | 2.09× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,100.0 | 2.09× faster |
| Arguments: astype dtype | 8 × 3, float64 | 230.0 | 110.0 | 2.09× faster |
| linspace: dtype=float64 | 512 samples | 3,255.0 | 1,555.0 | 2.09× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,050.0 | 2.10× faster |
| shape | 1,024 elements | 164.5 | 78.5 | 2.10× faster |
| operator.right shift | 1,024 elements | 529.3 | 252.4 | 2.10× faster |
| shape | 3 elements | 165.0 | 78.5 | 2.10× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 820.0 | 390.0 | 2.10× faster |
| operator.right shift | 3 elements | 259.9 | 123.6 | 2.10× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| signbit | 1,024 elements | 397.0 | 188.5 | 2.11× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,370.0 | 1,600.0 | 2.11× faster |
| integer operator.multiply | 1,024 elements, int64 | 769.6 | 364.7 | 2.11× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.0 | 270.0 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| integer abs | 1,024 elements, int64 | 410.4 | 193.4 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 800.0 | 2.12× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,800.0 | 3,200.0 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 850.0 | 400.0 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 850.0 | 400.0 | 2.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 850.0 | 400.0 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 850.0 | 400.0 | 2.12× faster |
| Output reuse: negative | 8 × 3, float64 | 255.0 | 120.0 | 2.12× faster |
| Output reuse: positive | 8 × 3, float64 | 255.0 | 120.0 | 2.12× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 160.0 | 2.12× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,785.0 | 6,010.0 | 2.13× faster |
| logical and | 3 elements | 257.0 | 120.7 | 2.13× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,300.0 | 2.13× faster |
| isfinite | 3 elements | 249.5 | 117.0 | 2.13× faster |
| integer operator.power | 3 elements, int64 | 259.7 | 121.7 | 2.13× faster |
| ones like | 1,024 elements | 943.5 | 442.0 | 2.13× faster |
| integer absolute | 1,024 elements, int64 | 413.5 | 193.6 | 2.14× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,200.0 | 1,030.0 | 2.14× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,525.0 | 5,860.0 | 2.14× faster |
| Output reuse: cos | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| copy | 1,024 elements | 505.5 | 235.5 | 2.15× faster |
| Output reuse: vecdot | 8 × 3, float64 | 580.0 | 270.0 | 2.15× faster |
| integer abs | 3 elements, int64 | 229.9 | 106.8 | 2.15× faster |
| expm1 | 1,024 elements | 2,954.5 | 1,372.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,300.0 | 2.15× faster |
| isinf | 3 elements | 250.0 | 116.0 | 2.16× faster |
| tan | 1,024 elements | 3,699.9 | 1,713.8 | 2.16× faster |
| Output reuse: power | 8 × 3, float64 | 540.0 | 250.0 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 650.0 | 300.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 650.0 | 300.0 | 2.17× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 300.0 | 2.17× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 300.0 | 2.17× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 300.0 | 2.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 650.0 | 300.0 | 2.17× faster |
| where(condition): 1d | 8 elements | 260.0 | 120.0 | 2.17× faster |
| Output reuse: exp | 512 × 3, float64 | 3,230.0 | 1,490.0 | 2.17× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 115.0 | 2.17× faster |
| integer add | 1,024 elements, int64 | 461.6 | 212.0 | 2.18× faster |
| result type | 1,024 elements | 143.3 | 65.8 | 2.18× faster |
| result type | 3 elements | 143.1 | 65.7 | 2.18× faster |
| integer minimum | 3 elements, int64 | 248.6 | 114.1 | 2.18× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,500.0 | 3,900.0 | 2.18× faster |
| integer absolute | 3 elements, int64 | 232.6 | 106.7 | 2.18× faster |
| exp | 1,024 elements | 2,290.0 | 1,050.0 | 2.18× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,550.0 | 3,000.0 | 2.18× faster |
| hypot | 3 elements | 253.9 | 116.2 | 2.19× faster |
| integer maximum | 3 elements, int64 | 249.4 | 113.9 | 2.19× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 520.0 | 2.19× faster |
| operator.left shift | 1,024 elements | 514.0 | 234.4 | 2.19× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| concatenate | 3 elements | 410.5 | 186.5 | 2.20× faster |
| integer negative | 1,024 elements, int64 | 402.7 | 182.7 | 2.20× faster |
| Array method: max | 1,024 elements | 491.2 | 222.6 | 2.21× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,200.0 | 2.21× faster |
| integer operator.bitwise and | 3 elements, int64 | 261.6 | 118.4 | 2.21× faster |
| integer operator.bitwise or | 3 elements, int64 | 261.4 | 118.3 | 2.21× faster |
| integer operator.remainder | 3 elements, int64 | 259.7 | 117.5 | 2.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 950.0 | 2.21× faster |
| operator.xor | 3 elements | 261.2 | 118.1 | 2.21× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,925.0 | 870.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| Output reuse: add | 512 × 3, float64 | 620.0 | 280.0 | 2.21× faster |
| Array method: min | 1,024 elements | 497.6 | 224.6 | 2.22× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 3,700.0 | 2.22× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,865.0 | 1,290.0 | 2.22× faster |
| maximum | 3 elements | 254.5 | 114.2 | 2.23× faster |
| minimum | 3 elements | 254.1 | 114.0 | 2.23× faster |
| signbit | 3 elements | 253.0 | 113.5 | 2.23× faster |
| copysign | 3 elements | 279.0 | 125.0 | 2.23× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 985.0 | 440.0 | 2.24× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 240.8 | 107.4 | 2.24× faster |
| squeeze | 1 × 16 × 64 | 239.0 | 106.5 | 2.24× faster |
| integer positive | 1,024 elements, int64 | 409.8 | 182.5 | 2.25× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,425.0 | 1,970.0 | 2.25× faster |
| logical not | 3 elements | 229.8 | 102.3 | 2.25× faster |
| copy | 3 elements | 328.0 | 146.0 | 2.25× faster |
| integer positive | 3 elements, int64 | 228.5 | 101.7 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| Arguments: transpose axes | 8 × 3, float64 | 360.0 | 160.0 | 2.25× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 630.0 | 280.0 | 2.25× faster |
| not equal | 1,024 elements | 590.9 | 262.3 | 2.25× faster |
| count nonzero | 3 elements | 217.5 | 96.5 | 2.25× faster |
| positive | 3 elements | 229.3 | 101.6 | 2.26× faster |
| where(condition): 2d | 8 × 2 | 430.0 | 190.0 | 2.26× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,190.0 | 2,290.0 | 2.27× faster |
| integer operator.equal | 3 elements, int64 | 262.5 | 115.8 | 2.27× faster |
| arctan | 1,024 elements | 3,582.0 | 1,578.0 | 2.27× faster |
| isnan | 3 elements | 259.0 | 114.0 | 2.27× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,100.0 | 2.27× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 110.0 | 2.27× faster |
| Output reuse: cos | 512 × 3, float64 | 4,170.0 | 1,830.0 | 2.28× faster |
| integer operator.not equal | 3 elements, int64 | 263.5 | 115.5 | 2.28× faster |
| bitwise not | 1,024 elements | 413.6 | 181.1 | 2.28× faster |
| invert | 1,024 elements | 413.7 | 181.1 | 2.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 700.0 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 700.0 | 2.29× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,400.0 | 2,800.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 800.0 | 350.0 | 2.29× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 800.0 | 350.0 | 2.29× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 320.0 | 140.0 | 2.29× faster |
| Output reuse: sin | 8 × 3, float64 | 320.0 | 140.0 | 2.29× faster |
| integer operator.less equal | 3 elements, int64 | 263.6 | 115.3 | 2.29× faster |
| integer operator.greater equal | 3 elements, int64 | 264.6 | 115.6 | 2.29× faster |
| 3D vector absolute value | pre-existing rows | 233.6 | 102.0 | 2.29× faster |
| arccos | 3 elements | 237.8 | 103.8 | 2.29× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 2,400.0 | 2.29× faster |
| integer operator.less | 3 elements, int64 | 265.6 | 115.8 | 2.29× faster |
| Output reuse: subtract | 512 × 3, float64 | 620.0 | 270.0 | 2.30× faster |
| Output reuse: multiply | 512 × 3, float64 | 620.0 | 270.0 | 2.30× faster |
| Arguments: interp period | 512 elements | 10,730.0 | 4,670.0 | 2.30× faster |
| invert | 3 elements | 230.4 | 100.2 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 990.0 | 430.0 | 2.30× faster |
| sin | 3 elements | 236.7 | 102.8 | 2.30× faster |
| integer operator.greater | 3 elements, int64 | 266.4 | 115.6 | 2.30× faster |
| integer negative | 3 elements, int64 | 228.9 | 99.3 | 2.31× faster |
| bitwise invert | 1,024 elements | 418.0 | 181.3 | 2.31× faster |
| abs | 3 elements | 235.0 | 101.9 | 2.31× faster |
| ceil | 1,024 elements | 414.3 | 179.6 | 2.31× faster |
| tan | 3 elements | 236.8 | 102.6 | 2.31× faster |
| cos | 3 elements | 232.2 | 100.6 | 2.31× faster |
| cos | 1,024 elements | 2,828.6 | 1,224.7 | 2.31× faster |
| bitwise not | 3 elements | 229.2 | 99.2 | 2.31× faster |
| 2D vector absolute value | pre-existing rows | 235.0 | 101.7 | 2.31× faster |
| absolute | 3 elements | 234.6 | 101.5 | 2.31× faster |
| floor | 1,024 elements | 414.6 | 179.3 | 2.31× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,850.0 | 800.0 | 2.31× faster |
| bitwise invert | 3 elements | 229.2 | 99.0 | 2.32× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,020.0 | 440.0 | 2.32× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,020.0 | 440.0 | 2.32× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 5,300.0 | 2.32× faster |
| linspace: retstep=True | 512 samples | 3,020.0 | 1,300.0 | 2.32× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,950.0 | 1,700.0 | 2.32× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 699.9 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 900.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 700.0 | 300.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 300.0 | 2.33× faster |
| in-place power | 1,024 elements | 700.0 | 300.0 | 2.33× faster |
| Output reuse: fabs | 8 × 3, float64 | 280.0 | 120.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 299.9 | 2.33× faster |
| concatenate | 1,024 elements | 852.0 | 362.5 | 2.35× faster |
| integer operator.add | 1,024 elements, int64 | 474.6 | 201.9 | 2.35× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 330.0 | 140.0 | 2.36× faster |
| integer operator.negative | 1,024 elements, int64 | 414.0 | 175.4 | 2.36× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,700.0 | 2.36× faster |
| Arguments: tobytes order | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| Output reuse: isnan | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| Output reuse: isinf | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| Output reuse: isfinite | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 5,100.0 | 2.37× faster |
| prod | 1,024 elements | 2,124.5 | 895.0 | 2.37× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 950.0 | 400.0 | 2.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| Output reuse: subtract | 8 × 3, float64 | 380.0 | 160.0 | 2.38× faster |
| Output reuse: divide | 8 × 3, float64 | 380.0 | 160.0 | 2.38× faster |
| indices | 32 × 32 | 2,320.0 | 976.5 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,100.0 | 4,250.0 | 2.38× faster |
| bool | scalar 1,024 | 182.0 | 76.5 | 2.38× faster |
| integer operator.positive | 1,024 elements, int64 | 420.8 | 176.7 | 2.38× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,505.0 | 5,250.0 | 2.38× faster |
| sign | 3 elements | 234.4 | 98.4 | 2.38× faster |
| Array method: all | 1,024 elements | 1,135.0 | 476.0 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,500.0 | 6,500.0 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,500.0 | 6,500.0 | 2.38× faster |
| integer operator.absolute | 1,024 elements, int64 | 425.1 | 178.2 | 2.39× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,050.0 | 6,300.0 | 2.39× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.0 | 6,400.0 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 2,300.0 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,500.0 | 2,300.0 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,500.0 | 2,300.0 | 2.39× faster |
| reshape | 1,024 elements | 445.5 | 186.0 | 2.40× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,500.0 | 4,800.0 | 2.40× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 4,800.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 250.0 | 2.40× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,000.0 | 2.40× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 150.0 | 2.40× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,500.0 | 6,450.0 | 2.40× faster |
| bool | scalar 3 | 184.0 | 76.5 | 2.41× faster |
| around.decimals | 1,024 elements | 2,114.5 | 878.5 | 2.41× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 950.0 | 2.42× faster |
| round.decimals | 1,024 elements | 2,106.0 | 869.5 | 2.42× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,300.0 | 2,600.0 | 2.42× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,050.0 | 6,200.0 | 2.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,600.0 | 2.44× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: add | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: multiply | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: fmax | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| less | 1,024 elements | 590.9 | 242.1 | 2.44× faster |
| less equal | 1,024 elements | 589.5 | 241.5 | 2.44× faster |
| arcsin | 1,024 elements | 4,212.0 | 1,725.5 | 2.44× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 14,900.0 | 6,100.0 | 2.44× faster |
| equal | 1,024 elements | 592.1 | 242.0 | 2.45× faster |
| arccos | 1,024 elements | 4,323.7 | 1,763.8 | 2.45× faster |
| Arguments: index range | 512 × 3, float64 | 17,120.0 | 6,980.0 | 2.45× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| greater equal | 1,024 elements | 592.8 | 241.4 | 2.46× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,000.0 | 6,100.0 | 2.46× faster |
| pow | 1,024 elements | 6,827.9 | 2,776.1 | 2.46× faster |
| operator.divmod | 1,024 elements | 1,918.7 | 780.1 | 2.46× faster |
| power | 1,024 elements | 6,827.2 | 2,775.3 | 2.46× faster |
| greater | 1,024 elements | 592.5 | 240.6 | 2.46× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,160.0 | 2,500.0 | 2.46× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,230.0 | 1,310.0 | 2.47× faster |
| linspace: dtype=bool | 512 samples | 3,725.0 | 1,510.0 | 2.47× faster |
| isclose | 1,024 elements | 10,591.5 | 4,293.0 | 2.47× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,000.0 | 405.0 | 2.47× faster |
| arange | 1,024 elements | 447.1 | 181.0 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,900.0 | 4,000.0 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,150.0 | 4,100.0 | 2.48× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 3,900.0 | 2.49× faster |
| Output reuse: sum | 512 × 3, float64 | 4,130.0 | 1,660.0 | 2.49× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,290.0 | 920.0 | 2.49× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,100.0 | 4,450.0 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,600.0 | 4,650.0 | 2.49× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| in-place right shift | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Output reuse: fmin | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 799.9 | 2.50× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,300.0 | 3,700.0 | 2.51× faster |
| integer operator.invert | 1,024 elements, int64 | 426.2 | 169.4 | 2.52× faster |
| atleast 1d | 1,024 elements | 228.0 | 90.5 | 2.52× faster |
| atleast 1d | 3 elements | 228.5 | 90.5 | 2.52× faster |
| integer divmod | 1,024 elements, int64 | 1,919.4 | 760.1 | 2.53× faster |
| normalize | 1,024 elements | 1,868.0 | 738.1 | 2.53× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 750.0 | 2.53× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,510.0 | 990.0 | 2.54× faster |
| Array method: prod | 3 elements | 437.5 | 172.5 | 2.54× faster |
| remainder | 1,024 elements | 7,507.5 | 2,957.8 | 2.54× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,300.0 | 2.54× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 660.0 | 260.0 | 2.54× faster |
| Output reuse: right shift | 512 × 3, int64 | 660.0 | 260.0 | 2.54× faster |
| where | 1,024 elements | 1,101.6 | 433.5 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| mod | 1,024 elements | 7,490.3 | 2,937.0 | 2.55× faster |
| unravel index | 3 elements | 514.5 | 201.5 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,500.0 | 4,500.0 | 2.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| pow | 3 elements | 272.6 | 106.6 | 2.56× faster |
| power | 3 elements | 272.2 | 106.4 | 2.56× faster |
| sqrt | 3 elements | 226.8 | 88.6 | 2.56× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,500.0 | 2.56× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,250.0 | 2.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,050.0 | 800.0 | 2.56× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 3,550.0 | 2.56× faster |
| take | 1,024 elements | 2,452.0 | 956.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,060.0 | 1,190.0 | 2.57× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 670.0 | 260.0 | 2.58× faster |
| Output reuse: left shift | 512 × 3, int64 | 670.0 | 260.0 | 2.58× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| column stack | 1,024 elements | 2,248.5 | 869.5 | 2.59× faster |
| linspace: dtype=int64 | 512 samples | 4,010.0 | 1,550.0 | 2.59× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 660.0 | 255.0 | 2.59× faster |
| reshape | 3 elements | 445.5 | 172.0 | 2.59× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,000.0 | 2.60× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 390.0 | 150.0 | 2.60× faster |
| negative | 3 elements | 235.4 | 90.4 | 2.60× faster |
| Output reuse: remainder | 8 × 3, float64 | 600.0 | 230.0 | 2.61× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 300.0 | 114.5 | 2.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,200.0 | 2.62× faster |
| Output reuse: sin | 512 × 3, float64 | 4,530.0 | 1,720.0 | 2.63× faster |
| integer power | 1,024 elements, int64 | 1,292.5 | 490.3 | 2.64× faster |
| integer pow | 1,024 elements, int64 | 1,294.0 | 490.8 | 2.64× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,150.0 | 2,710.0 | 2.64× faster |
| transpose | 1 × 3 | 285.0 | 108.0 | 2.64× faster |
| transpose | 16 × 64 | 285.0 | 108.0 | 2.64× faster |
| sign | 1,024 elements | 942.8 | 356.6 | 2.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,450.0 | 1,300.0 | 2.65× faster |
| add | 3 elements | 253.0 | 95.3 | 2.65× faster |
| integer operator.invert | 3 elements, int64 | 240.9 | 90.5 | 2.66× faster |
| int64 | scalar 1,024 | 198.5 | 74.5 | 2.66× faster |
| integer true divide | 1,024 elements, int64 | 1,673.3 | 627.6 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 799.9 | 300.0 | 2.67× faster |
| variable-count repeat | 8 elements, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| variable-count repeat | 8 elements, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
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
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 150.0 | 2.67× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 560.0 | 210.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 899.9 | 2.67× faster |
| integer operator.negative | 3 elements, int64 | 242.6 | 90.8 | 2.67× faster |
| integer divide | 1,024 elements, int64 | 1,678.8 | 627.5 | 2.68× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 5,600.0 | 2.68× faster |
| Array method: min | 3 elements | 373.8 | 139.5 | 2.68× faster |
| integer operator.positive | 3 elements, int64 | 237.3 | 88.4 | 2.68× faster |
| subtract | 3 elements | 248.9 | 92.7 | 2.69× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,150.0 | 4,150.0 | 2.69× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,450.0 | 2,400.0 | 2.69× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,450.0 | 2,400.0 | 2.69× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,300.0 | 2.69× faster |
| Arguments: reshape copy | 512 × 3, float64 | 970.0 | 360.0 | 2.69× faster |
| sinh | 1,024 elements | 4,919.0 | 1,825.0 | 2.70× faster |
| integer floor divide | 1,024 elements, int64 | 1,392.0 | 516.2 | 2.70× faster |
| ceil | 3 elements | 231.9 | 85.9 | 2.70× faster |
| multiply | 3 elements | 250.1 | 92.6 | 2.70× faster |
| frombuffer.offset | 1,024 elements | 331.5 | 122.5 | 2.71× faster |
| nonzero | 3 elements | 381.0 | 140.5 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| Arguments: tobytes order | 512 × 3, float64 | 965.0 | 355.0 | 2.72× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,450.0 | 900.0 | 2.72× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 5,400.0 | 2.72× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,350.0 | 2.72× faster |
| arange | 3 elements | 258.9 | 95.0 | 2.73× faster |
| intp | scalar 3 | 204.5 | 75.0 | 2.73× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,200.0 | 2.73× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,050.0 | 4,050.0 | 2.73× faster |
| Array method: max | 3 elements | 376.9 | 138.0 | 2.73× faster |
| floor | 3 elements | 235.2 | 85.8 | 2.74× faster |
| 3D vector unary plus | pre-existing rows | 241.5 | 88.0 | 2.74× faster |
| integer mod | 1,024 elements, int64 | 1,391.2 | 506.6 | 2.75× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,050.0 | 2,200.0 | 2.75× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 800.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: copysign | 8 × 3, float64 | 385.0 | 140.0 | 2.75× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 492.8 | 179.2 | 2.75× faster |
| integer operator.absolute | 3 elements, int64 | 242.2 | 88.0 | 2.75× faster |
| 2D vector unary plus | pre-existing rows | 242.0 | 87.9 | 2.75× faster |
| integer operator.power | 1,024 elements, int64 | 1,299.6 | 472.0 | 2.75× faster |
| frombuffer.offset | 3 elements | 337.5 | 122.5 | 2.76× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,500.0 | 2.76× faster |
| intp | scalar 1,024 | 207.5 | 75.0 | 2.77× faster |
| 2D vector addition | indexed row, tuple as right operand | 493.5 | 178.2 | 2.77× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,687.5 | 609.1 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,800.0 | 5,700.0 | 2.77× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,700.0 | 5,650.0 | 2.78× faster |
| Array method: sum | 1,024 elements | 570.2 | 205.0 | 2.78× faster |
| int64 | scalar 3 | 207.5 | 74.5 | 2.79× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,300.0 | 2.79× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,300.0 | 2.79× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,600.0 | 3,800.0 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,900.0 | 5,700.0 | 2.79× faster |
| integer remainder | 1,024 elements, int64 | 1,392.7 | 499.0 | 2.79× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 250.0 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 250.0 | 2.80× faster |
| in-place bitwise xor | 1,024 elements | 700.0 | 250.0 | 2.80× faster |
| linspace: endpoint=False | 512 samples | 2,815.0 | 1,005.0 | 2.80× faster |
| operator.floordiv | 1,024 elements | 1,406.4 | 502.0 | 2.80× faster |
| allclose | 1,024 elements | 11,795.0 | 4,209.0 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,700.0 | 5,600.0 | 2.80× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,340.0 | 4,040.0 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,300.0 | 5,450.0 | 2.81× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 498.8 | 177.4 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,500.0 | 5,500.0 | 2.82× faster |
| Output reuse: minimum | 8 × 3, float64 | 395.0 | 140.0 | 2.82× faster |
| Output reuse: var | 512 × 3, float64 | 13,065.0 | 4,630.0 | 2.82× faster |
| array equiv | 3 elements | 1,024.5 | 363.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,700.0 | 2.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,300.0 | 5,400.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,300.0 | 5,400.0 | 2.83× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 850.0 | 300.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 850.0 | 300.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 850.0 | 300.0 | 2.83× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 850.0 | 300.0 | 2.83× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,401.0 | 493.9 | 2.84× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,200.0 | 5,000.0 | 2.84× faster |
| where(condition): 2d | 512 × 2 | 4,270.0 | 1,500.0 | 2.85× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,250.0 | 5,000.0 | 2.85× faster |
| sum method: out | 8 × 4 × 3, float64 | 970.0 | 340.0 | 2.85× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,000.0 | 2,100.0 | 2.86× faster |
| empty like | 1,024 elements | 333.5 | 116.5 | 2.86× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,350.0 | 820.0 | 2.87× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,100.0 | 2.87× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,201.5 | 3,897.5 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,400.0 | 2.88× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,450.0 | 1,200.0 | 2.88× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,150.0 | 400.0 | 2.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 920.0 | 320.0 | 2.88× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 720.0 | 250.0 | 2.88× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| Output reuse: maximum | 8 × 3, float64 | 390.0 | 135.0 | 2.89× faster |
| log2 | 1,024 elements | 3,107.0 | 1,075.5 | 2.89× faster |
| atleast 2d | 1,024 elements | 393.0 | 136.0 | 2.89× faster |
| matmul | 1,024 elements | 895.3 | 309.6 | 2.89× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 3,700.0 | 2.89× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 550.0 | 190.0 | 2.89× faster |
| log1p | 1,024 elements | 4,852.5 | 1,673.5 | 2.90× faster |
| atleast 2d | 3 elements | 393.0 | 135.5 | 2.90× faster |
| unravel index | 1,024 elements | 1,968.0 | 678.5 | 2.90× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,065.0 | 2,430.0 | 2.91× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,650.0 | 2.91× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,480.0 | 1,540.0 | 2.91× faster |
| log | 1,024 elements | 3,133.0 | 1,075.0 | 2.91× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,050.0 | 2.92× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 529.1 | 181.3 | 2.92× faster |
| fliplr | 3 elements | 264.5 | 90.5 | 2.92× faster |
| diag | 32 elements | 965.0 | 330.0 | 2.92× faster |
| fliplr | 1,024 elements | 265.0 | 90.5 | 2.93× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 529.0 | 180.3 | 2.93× faster |
| outer | 1,024 elements | 7,183.0 | 2,447.5 | 2.93× faster |
| Output reuse: log | 512 × 3, float64 | 4,515.0 | 1,535.0 | 2.94× faster |
| 2D vector addition | indexed row, tuple as left operand | 510.8 | 173.1 | 2.95× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 501.9 | 170.0 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,200.0 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,200.0 | 2.95× faster |
| 3D vector addition | indexed row, tuple as right operand | 533.2 | 180.4 | 2.96× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 2,300.0 | 2.96× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 512.7 | 173.3 | 2.96× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 511.7 | 172.9 | 2.96× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,185.0 | 4,455.0 | 2.96× faster |
| linalg.norm | 1,024 elements | 1,205.6 | 407.2 | 2.96× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,310.0 | 4,490.0 | 2.96× faster |
| Arguments: var correction | 512 × 3, float64 | 13,315.0 | 4,485.0 | 2.97× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,800.0 | 1,950.0 | 2.97× faster |
| clip | 1,024 elements | 1,899.7 | 637.9 | 2.98× faster |
| array equal | 3 elements | 881.5 | 295.5 | 2.98× faster |
| squeeze | 1 × 3 | 248.0 | 83.0 | 2.99× faster |
| divmod | 3 elements | 592.8 | 198.1 | 2.99× faster |
| variable-count repeat | 8 elements, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 600.0 | 200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 500.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 500.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 500.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,900.0 | 4,300.0 | 3.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 200.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 700.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 100.0 | 3.00× faster |
| in-place power | 3 elements | 300.0 | 100.0 | 3.00× faster |
| Arguments: reshape copy | 8 × 3, float64 | 690.0 | 230.0 | 3.00× faster |
| Output reuse: greater | 8 × 3, float64 | 390.0 | 130.0 | 3.00× faster |
| Output reuse: greater equal | 8 × 3, float64 | 390.0 | 130.0 | 3.00× faster |
| diagonal | 1 × 3 | 468.0 | 156.0 | 3.00× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,005.0 | 1,330.0 | 3.01× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 507.8 | 168.5 | 3.01× faster |
| arctan2 | 1,024 elements | 8,661.2 | 2,871.3 | 3.02× faster |
| 3D vector negation | pre-existing rows | 248.1 | 82.2 | 3.02× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,570.0 | 520.0 | 3.02× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 531.2 | 175.4 | 3.03× faster |
| 2D vector negation | pre-existing rows | 247.3 | 81.6 | 3.03× faster |
| Array method: astype | 1,024 elements | 630.3 | 207.8 | 3.03× faster |
| Output reuse: less equal | 8 × 3, float64 | 395.0 | 130.0 | 3.04× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 520.6 | 171.0 | 3.04× faster |
| squared distance | 1,024 elements | 1,330.5 | 436.7 | 3.05× faster |
| Arguments: index range | 8 × 3, float64 | 1,250.0 | 410.0 | 3.05× faster |
| Output reuse: clip | 8 × 3, float64 | 1,250.0 | 410.0 | 3.05× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 534.0 | 174.9 | 3.05× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 900.0 | 3.06× faster |
| logical or | 1,024 elements | 1,009.2 | 329.8 | 3.06× faster |
| 3D vector addition | indexed row, tuple as left operand | 534.9 | 174.3 | 3.07× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 430.0 | 140.0 | 3.07× faster |
| Output reuse: round | 512 × 3, float64 | 860.0 | 280.0 | 3.07× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,600.0 | 4,100.0 | 3.07× faster |
| Output reuse: logical not | 512 × 3, float64 | 830.0 | 270.0 | 3.07× faster |
| Output reuse: equal | 8 × 3, float64 | 400.0 | 130.0 | 3.08× faster |
| Output reuse: not equal | 8 × 3, float64 | 400.0 | 130.0 | 3.08× faster |
| Output reuse: less | 8 × 3, float64 | 400.0 | 130.0 | 3.08× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,850.0 | 1,900.0 | 3.08× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,800.0 | 4,150.0 | 3.08× faster |
| Output reuse: std | 512 × 3, float64 | 13,770.0 | 4,460.0 | 3.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 550.0 | 3.09× faster |
| 3D vector addition | pre-existing rows | 263.6 | 85.2 | 3.09× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,900.0 | 1,900.0 | 3.11× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,900.0 | 1,900.0 | 3.11× faster |
| 2D vector addition | pre-existing rows | 261.9 | 84.1 | 3.11× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,325.0 | 745.0 | 3.12× faster |
| diagonal | 32 × 32 | 485.5 | 155.5 | 3.12× faster |
| 2D vector subtraction | existing row, tuple as right operand | 414.9 | 132.7 | 3.13× faster |
| diag | 3 elements | 731.5 | 233.5 | 3.13× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 531.0 | 169.3 | 3.14× faster |
| logical xor | 1,024 elements | 915.4 | 291.8 | 3.14× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,200.0 | 4,200.0 | 3.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 700.0 | 3.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 700.0 | 3.14× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 415.4 | 132.1 | 3.14× faster |
| array equiv | 1,024 elements | 1,473.0 | 467.0 | 3.15× faster |
| 2D vector addition | existing row, tuple as right operand | 420.5 | 133.3 | 3.15× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,000.0 | 1,900.0 | 3.16× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 3D vector subtraction | pre-existing rows | 261.2 | 82.4 | 3.17× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,810.0 | 570.0 | 3.18× faster |
| random.rand | 1,024 elements | 3,852.5 | 1,213.0 | 3.18× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,080.0 | 340.0 | 3.18× faster |
| Array method: any | 3 elements | 746.5 | 235.0 | 3.18× faster |
| vstack | 1,024 elements | 1,910.5 | 601.0 | 3.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,730.0 | 4,310.0 | 3.19× faster |
| eye | 32 × 32 | 1,024.5 | 321.5 | 3.19× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,690.0 | 1,470.0 | 3.19× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,235.0 | 700.0 | 3.19× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,820.0 | 570.0 | 3.19× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,270.0 | 710.0 | 3.20× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 250.0 | 3.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 250.0 | 3.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 250.0 | 3.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 250.0 | 3.20× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,000.0 | 3.20× faster |
| Arguments: std correction | 512 × 3, float64 | 13,810.0 | 4,310.0 | 3.20× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,050.0 | 2,200.0 | 3.20× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,280.0 | 710.0 | 3.21× faster |
| array equal | 1,024 elements | 1,297.5 | 404.0 | 3.21× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 414.9 | 128.9 | 3.22× faster |
| flip | 1,024 elements | 359.0 | 111.5 | 3.22× faster |
| Arguments: fromiter count | 512 Python integers | 7,020.0 | 2,180.0 | 3.22× faster |
| eye | 2 × 2 | 708.5 | 220.0 | 3.22× faster |
| 3D vector component-wise multiplication | pre-existing rows | 262.4 | 81.4 | 3.22× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,920.0 | 4,310.0 | 3.23× faster |
| 2D vector subtraction | pre-existing rows | 261.4 | 80.9 | 3.23× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 435.3 | 134.4 | 3.24× faster |
| flip | 3 elements | 363.5 | 112.0 | 3.25× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,385.0 | 1,350.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 650.0 | 200.0 | 3.25× faster |
| Output reuse: positive | 512 × 3, float64 | 780.0 | 240.0 | 3.25× faster |
| 2D vector component-wise multiplication | pre-existing rows | 259.8 | 79.8 | 3.26× faster |
| sort | 3 elements, non-monotonic | 604.0 | 185.5 | 3.26× faster |
| matmul | 3 elements | 459.7 | 141.0 | 3.26× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,500.0 | 460.0 | 3.26× faster |
| random.rand | 3 elements | 399.0 | 122.0 | 3.27× faster |
| 3D vector addition | existing row, tuple as right operand | 442.0 | 134.9 | 3.28× faster |
| Arguments: take clip | 8 × 3, float64 | 690.0 | 210.0 | 3.29× faster |
| count nonzero | 1,024 elements | 577.5 | 175.5 | 3.29× faster |
| determinant | 32 × 32 | 6,305.7 | 1,915.1 | 3.29× faster |
| 3D vector subtraction | existing row, tuple as right operand | 444.9 | 135.0 | 3.30× faster |
| linalg.det | 32 × 32 | 6,329.1 | 1,920.3 | 3.30× faster |
| 2D vector addition | existing row, tuple as left operand | 420.4 | 127.5 | 3.30× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 6,150.0 | 3.30× faster |
| trace | 32 × 32 | 715.5 | 216.5 | 3.30× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,900.0 | 3,900.0 | 3.31× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,900.0 | 3,900.0 | 3.31× faster |
| fromiter | 1,024 elements | 13,605.0 | 4,104.0 | 3.32× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 19,900.0 | 6,000.0 | 3.32× faster |
| 2D vector subtraction | existing row, tuple as left operand | 427.9 | 128.8 | 3.32× faster |
| integer divide | 3 elements, int64 | 527.0 | 158.6 | 3.32× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 416.1 | 125.0 | 3.33× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,565.0 | 470.0 | 3.33× faster |
| column stack | 3 elements | 1,257.5 | 377.5 | 3.33× faster |
| integer true divide | 3 elements, int64 | 528.4 | 158.6 | 3.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| cumprod | 1,024 elements | 4,239.2 | 1,271.4 | 3.33× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,015.0 | 2,100.0 | 3.34× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 414.7 | 124.0 | 3.34× faster |
| operator.matmul | 1,024 elements | 936.0 | 279.0 | 3.35× faster |
| repeat | 1,024 elements | 1,704.5 | 508.0 | 3.36× faster |
| Arguments: index tuple | 8 × 3, float64 | 940.0 | 280.0 | 3.36× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,450.0 | 4,000.0 | 3.36× faster |
| Arguments: searchsorted right | 8 elements | 640.0 | 190.0 | 3.37× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,360.0 | 700.0 | 3.37× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 442.7 | 131.1 | 3.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 650.0 | 3.38× faster |
| Output reuse: hypot | 8 × 3, float64 | 440.0 | 130.0 | 3.38× faster |
| Output reuse: left shift | 8 × 3, int64 | 440.0 | 130.0 | 3.38× faster |
| vstack | 3 elements | 1,358.0 | 401.0 | 3.39× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| 3D vector addition | existing row, tuple as left operand | 437.3 | 129.0 | 3.39× faster |
| 3D vector subtraction | existing row, tuple as left operand | 443.8 | 130.9 | 3.39× faster |
| dot | 1,024 elements | 814.5 | 239.9 | 3.40× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 1,000.0 | 3.40× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| Arguments: unique equal nan | 512 elements | 7,690.0 | 2,260.0 | 3.40× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,260.0 | 370.0 | 3.41× faster |
| Arguments: index tuple | 512 × 3, float64 | 920.0 | 270.0 | 3.41× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,950.0 | 3,800.0 | 3.41× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 445.0 | 130.0 | 3.42× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 434.8 | 126.9 | 3.43× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,200.0 | 3,850.0 | 3.43× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 700.0 | 3.43× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,235.0 | 360.0 | 3.43× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,050.0 | 3,800.0 | 3.43× faster |
| random.uniform | 1,024 elements | 4,653.0 | 1,351.5 | 3.44× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,100.0 | 3,800.0 | 3.45× faster |
| positive | 1,024 elements | 631.4 | 182.9 | 3.45× faster |
| Output reuse: mean | 512 × 3, float64 | 5,240.0 | 1,515.0 | 3.46× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 450.0 | 130.0 | 3.46× faster |
| Output reuse: right shift | 8 × 3, int64 | 450.0 | 130.0 | 3.46× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,200.0 | 3,800.0 | 3.47× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,670.0 | 480.0 | 3.48× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,400.0 | 3,850.0 | 3.48× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 440.8 | 126.1 | 3.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 699.9 | 200.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,650.0 | 3,900.0 | 3.50× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,300.0 | 3,800.0 | 3.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise and | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place left shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place right shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,620.0 | 1,320.0 | 3.50× faster |
| inner | 1,024 elements | 961.5 | 274.5 | 3.50× faster |
| cross | 1,024 × 3 | 16,661.0 | 4,732.6 | 3.52× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,230.0 | 1,200.0 | 3.52× faster |
| rollaxis | 1 × 3 | 515.0 | 145.5 | 3.54× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| Arguments: take wrap | 8 × 3, float64 | 710.0 | 200.0 | 3.55× faster |
| sin | 1,024 elements | 4,114.8 | 1,157.7 | 3.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| diff | 1,024 elements | 1,561.0 | 439.0 | 3.56× faster |
| Arguments: astype dtype | 512 × 3, float64 | 890.0 | 250.0 | 3.56× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,890.0 | 530.0 | 3.57× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,400.0 | 3,750.0 | 3.57× faster |
| vecdot | 3 elements | 445.0 | 124.5 | 3.57× faster |
| Output reuse: prod | 512 × 3, float64 | 3,825.0 | 1,070.0 | 3.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,150.0 | 600.0 | 3.58× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,950.0 | 1,100.0 | 3.59× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,950.0 | 1,100.0 | 3.59× faster |
| diff | 3 elements | 1,282.0 | 357.0 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,750.0 | 1,600.0 | 3.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 750.0 | 3.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,000.0 | 3.60× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,460.0 | 960.0 | 3.60× faster |
| trace | 1 × 3 | 706.5 | 196.0 | 3.60× faster |
| all | 1,024 elements | 1,552.4 | 429.7 | 3.61× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,500.0 | 2,900.0 | 3.62× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,500.0 | 2,900.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,800.0 | 1,600.0 | 3.62× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 2,500.0 | 3.64× faster |
| isneginf | 1,024 elements | 1,280.5 | 351.5 | 3.64× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 434.5 | 118.9 | 3.65× faster |
| arcsinh | 1,024 elements | 6,705.5 | 1,829.0 | 3.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 600.0 | 3.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 600.0 | 3.67× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 2,500.0 | 3.68× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 460.0 | 125.0 | 3.68× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 950.0 | 3.68× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,950.0 | 800.0 | 3.69× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,950.0 | 800.0 | 3.69× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,810.0 | 2,660.0 | 3.69× faster |
| squared length | 1,024 elements | 848.5 | 229.9 | 3.69× faster |
| Array protocol: iter | 1,024 int64 elements | 19,357.0 | 5,233.6 | 3.70× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,745.0 | 470.0 | 3.71× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,744.0 | 5,307.4 | 3.72× faster |
| rollaxis | 16 × 64 | 506.0 | 136.0 | 3.72× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,750.0 | 470.0 | 3.72× faster |
| take | 3 elements | 626.0 | 168.0 | 3.73× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,344.3 | 360.5 | 3.73× faster |
| stack | 1,024 elements | 1,883.6 | 504.8 | 3.73× faster |
| distance | 1,024 elements | 1,788.3 | 477.7 | 3.74× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 750.0 | 200.0 | 3.75× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 1,300.0 | 3.77× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 1,300.0 | 3.77× faster |
| ravel multi index | 3 elements | 647.5 | 171.5 | 3.78× faster |
| meshgrid | two 32-element vectors | 6,981.5 | 1,848.5 | 3.78× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 900.0 | 3.78× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 950.0 | 3.79× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,290.0 | 340.0 | 3.79× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,510.0 | 1,450.0 | 3.80× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 2,550.0 | 3.80× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 2,600.0 | 3.81× faster |
| integer operator.matmul | 3 elements, int64 | 465.8 | 122.3 | 3.81× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,050.0 | 800.0 | 3.81× faster |
| integer operator.true divide | 3 elements, int64 | 538.2 | 140.8 | 3.82× faster |
| Output reuse: argmin | 8 × 3, float64 | 650.0 | 170.0 | 3.82× faster |
| Output reuse: argmax | 8 × 3, float64 | 650.0 | 170.0 | 3.82× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,450.0 | 900.0 | 3.83× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,680.0 | 1,220.0 | 3.84× faster |
| Array protocol: iter | 3 int64 elements | 396.9 | 103.3 | 3.84× faster |
| Arguments: take clip | 512 × 3, float64 | 3,690.0 | 960.0 | 3.84× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,385.0 | 1,660.0 | 3.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,700.0 | 700.0 | 3.86× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 274.0 | 71.0 | 3.86× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,250.0 | 1,100.0 | 3.86× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,300.0 | 335.0 | 3.88× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 900.0 | 3.89× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,110.0 | 285.0 | 3.89× faster |
| broadcast arrays | 1,024 elements | 826.5 | 211.0 | 3.92× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,870.0 | 475.0 | 3.94× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,150.0 | 800.0 | 3.94× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,150.0 | 800.0 | 3.94× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,150.0 | 800.0 | 3.94× faster |
| identity | 32 × 32 | 1,356.5 | 343.5 | 3.95× faster |
| rad2deg | 1,024 elements | 1,194.8 | 302.3 | 3.95× faster |
| Array protocol: repr | 1,024 int64 elements | 15,839.0 | 3,998.9 | 3.96× faster |
| degrees | 1,024 elements | 1,197.1 | 302.2 | 3.96× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 799.9 | 200.0 | 4.00× faster |
| in-place bitwise or | 1,024 elements | 799.9 | 200.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 350.0 | 4.00× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 900.0 | 4.00× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 850.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 200.0 | 4.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,580.0 | 395.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 350.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 900.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 800.0 | 200.0 | 4.00× faster |
| full like | 3 elements | 617.5 | 154.0 | 4.01× faster |
| argmax | 1,024 elements | 1,215.5 | 303.0 | 4.01× faster |
| unique: return index | 512 elements | 13,120.0 | 3,265.0 | 4.02× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,650.0 | 410.0 | 4.02× faster |
| broadcast arrays | 3 elements | 839.5 | 208.5 | 4.03× faster |
| where | 3 elements | 482.4 | 119.6 | 4.03× faster |
| interp.unordered | 3 elements | 642.0 | 159.0 | 4.04× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,355.0 | 1,325.0 | 4.04× faster |
| moveaxis | 1 × 3 | 1,707.0 | 422.0 | 4.05× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 810.0 | 200.0 | 4.05× faster |
| Arguments: full like shape | 8 × 3, float64 | 810.0 | 200.0 | 4.05× faster |
| Output reuse: stack | 8 × 3, float64 | 1,620.0 | 400.0 | 4.05× faster |
| flatnonzero | 3 elements | 785.0 | 193.5 | 4.06× faster |
| ix  | 1,024 elements | 1,472.6 | 362.3 | 4.06× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 570.0 | 140.0 | 4.07× faster |
| moveaxis | 16 × 64 | 1,720.0 | 421.5 | 4.08× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 860.0 | 210.0 | 4.10× faster |
| broadcast shapes | 1,024 elements | 801.5 | 195.5 | 4.10× faster |
| Arguments: ones like shape | 8 × 3, float64 | 820.0 | 200.0 | 4.10× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,110.0 | 270.0 | 4.11× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 850.0 | 4.12× faster |
| sin out | 512 elements | 2,720.0 | 660.0 | 4.12× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,650.0 | 400.0 | 4.12× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| broadcast shapes | 3 elements | 804.5 | 195.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| around | 1,024 elements | 864.0 | 208.5 | 4.14× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,490.0 | 1,320.0 | 4.16× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 600.0 | 4.17× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,750.0 | 900.0 | 4.17× faster |
| hypot | 1,024 elements | 3,027.8 | 724.2 | 4.18× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,800.0 | 3,300.0 | 4.18× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 880.0 | 210.0 | 4.19× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| ix  | 3 elements | 1,459.7 | 347.1 | 4.21× faster |
| vecdot | 1,024 elements | 880.5 | 209.0 | 4.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 900.0 | 4.22× faster |
| cumsum | 1,024 elements | 4,245.0 | 1,003.0 | 4.23× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| ptp | 1,024 elements | 1,553.5 | 365.0 | 4.26× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 750.0 | 4.27× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 770.0 | 180.0 | 4.28× faster |
| stack | 3 elements | 1,351.2 | 315.5 | 4.28× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| full | 3 elements | 483.5 | 112.5 | 4.30× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,120.0 | 260.0 | 4.31× faster |
| searchsorted | 3 elements | 594.5 | 138.0 | 4.31× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,790.0 | 415.0 | 4.31× faster |
| Array method: sum | 3 elements | 373.4 | 86.3 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,600.0 | 600.0 | 4.33× faster |
| identity | 2 × 2 | 1,054.0 | 243.0 | 4.34× faster |
| interp | 3 elements | 653.5 | 150.0 | 4.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,050.0 | 700.0 | 4.36× faster |
| Array protocol: contains | 1,024 int64 elements | 1,131.1 | 259.5 | 4.36× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 550.0 | 4.36× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| log10 | 1,024 elements | 4,703.5 | 1,074.5 | 4.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 500.0 | 4.40× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 3,050.0 | 4.43× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,125.0 | 480.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,550.0 | 800.0 | 4.44× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,620.0 | 365.0 | 4.44× faster |
| interp.unordered | 1,024 elements | 47,639.5 | 10,711.5 | 4.45× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,820.0 | 1,530.0 | 4.46× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,040.0 | 6,960.0 | 4.46× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,230.0 | 500.0 | 4.46× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,350.0 | 300.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 400.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 900.0 | 200.0 | 4.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 800.0 | 4.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 800.0 | 4.50× faster |
| Array method: mean | 1,024 elements | 1,550.5 | 344.5 | 4.50× faster |
| 2D vector cross product | pre-existing rows | 315.6 | 70.1 | 4.50× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,760.0 | 390.0 | 4.51× faster |
| operator.matmul | 3 elements | 493.0 | 109.0 | 4.52× faster |
| round | 1,024 elements | 822.1 | 180.9 | 4.54× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,495.0 | 6,900.0 | 4.56× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,740.0 | 380.0 | 4.58× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,110.0 | 460.0 | 4.59× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 500.0 | 4.60× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 650.0 | 4.62× faster |
| hstack | 1,024 elements | 1,431.0 | 309.5 | 4.62× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,855.0 | 6,005.0 | 4.64× faster |
| nansum | 1,024 elements, finite/NaN | 4,405.5 | 948.5 | 4.64× faster |
| isposinf | 1,024 elements | 1,626.5 | 350.0 | 4.65× faster |
| Array method: all | 3 elements | 638.0 | 137.0 | 4.66× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 600.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,570.0 | 545.0 | 4.72× faster |
| repeat | 3 elements | 604.0 | 127.5 | 4.74× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,565.0 | 540.0 | 4.75× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,380.0 | 290.0 | 4.76× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 650.0 | 4.77× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,500.0 | 5,950.0 | 4.79× faster |
| ravel multi index | 1,024 elements | 3,690.5 | 770.0 | 4.79× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 500.0 | 4.80× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,210.0 | 460.0 | 4.80× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,900.0 | 2,060.0 | 4.81× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,550.0 | 320.0 | 4.84× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,650.0 | 340.0 | 4.85× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,875.0 | 2,030.0 | 4.86× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,610.0 | 330.0 | 4.88× faster |
| fabs | 1,024 elements | 1,534.0 | 314.0 | 4.89× faster |
| inner | 3 elements | 525.0 | 107.0 | 4.91× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,450.0 | 1,100.0 | 4.95× faster |
| Output reuse: stack | 512 × 3, float64 | 4,460.0 | 900.0 | 4.96× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,740.0 | 950.0 | 4.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,500.0 | 300.0 | 5.00× faster |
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
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,000.0 | 200.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,000.0 | 200.0 | 5.00× faster |
| in-place floor divide | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place mod | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place left shift | 3 elements | 500.0 | 100.0 | 5.00× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,210.0 | 440.0 | 5.02× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,220.0 | 5,000.0 | 5.04× faster |
| broadcast to | 1,024 elements | 1,481.0 | 293.5 | 5.05× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,740.0 | 740.0 | 5.05× faster |
| expand dims | 1,024 elements | 1,046.5 | 207.0 | 5.06× faster |
| sum | 1,024 elements | 1,076.0 | 212.0 | 5.08× faster |
| broadcast to | 3 elements | 1,472.5 | 289.5 | 5.09× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,385.0 | 4,990.0 | 5.09× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,550.0 | 500.0 | 5.10× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,910.0 | 570.0 | 5.11× faster |
| zeros like | 1,024 elements | 857.6 | 167.9 | 5.11× faster |
| zeros like: dtype=int | 512 elements | 870.0 | 170.0 | 5.12× faster |
| Output reuse: round | 8 × 3, float64 | 640.0 | 125.0 | 5.12× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,400.0 | 1,050.0 | 5.14× faster |
| Output reuse: amax | 8 × 3, float64 | 1,290.0 | 250.0 | 5.16× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,550.0 | 300.0 | 5.17× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,450.0 | 280.0 | 5.18× faster |
| expand dims | 3 elements | 1,071.5 | 206.5 | 5.19× faster |
| argmin | 3 elements | 678.0 | 130.5 | 5.20× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,875.0 | 4,970.0 | 5.21× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,460.0 | 280.0 | 5.21× faster |
| nonzero | 1,024 elements | 2,957.5 | 566.0 | 5.23× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,875.0 | 4,950.0 | 5.23× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,400.0 | 650.0 | 5.23× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,500.0 | 1,050.0 | 5.24× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,100.0 | 400.0 | 5.25× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,200.0 | 800.0 | 5.25× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 600.0 | 5.25× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,950.0 | 2,650.0 | 5.26× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,515.0 | 5,020.0 | 5.28× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| around | 3 elements | 674.5 | 127.5 | 5.29× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,335.0 | 630.0 | 5.29× faster |
| amin | 1,024 elements | 975.0 | 184.1 | 5.30× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,340.0 | 630.0 | 5.30× faster |
| meshgrid | two 3-element vectors | 6,289.5 | 1,185.5 | 5.31× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,800.0 | 2,600.0 | 5.31× faster |
| amax | 1,024 elements | 965.8 | 181.9 | 5.31× faster |
| array | 1,024 elements | 20,992.5 | 3,952.1 | 5.31× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,850.0 | 2,600.0 | 5.33× faster |
| Array method: any | 1,024 elements | 1,247.5 | 234.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| zeros like: dtype=float | 512 elements | 880.0 | 165.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,600.0 | 300.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,600.0 | 300.0 | 5.33× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,925.0 | 5,020.0 | 5.36× faster |
| argsort | 3 elements, non-monotonic | 784.0 | 146.0 | 5.37× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,700.0 | 5.37× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,150.0 | 400.0 | 5.38× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,300.0 | 800.0 | 5.38× faster |
| Output reuse: amin | 8 × 3, float64 | 1,290.0 | 240.0 | 5.38× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 2,600.0 | 5.38× faster |
| argmax | 3 elements | 690.5 | 128.0 | 5.39× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,900.0 | 4,980.0 | 5.40× faster |
| dot | 3 elements | 389.2 | 71.8 | 5.42× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,100.0 | 2,600.0 | 5.42× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,075.0 | 4,970.0 | 5.45× faster |
| interp | 1,024 elements | 4,780.5 | 877.5 | 5.45× faster |
| flatnonzero | 1,024 elements | 3,369.5 | 618.0 | 5.45× faster |
| split | 3 elements | 3,639.0 | 667.0 | 5.46× faster |
| 3D vector dot product | pre-existing rows | 390.9 | 71.6 | 5.46× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 14,200.0 | 2,600.0 | 5.46× faster |
| Array method: mean | 3 elements | 1,330.5 | 243.5 | 5.46× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 950.0 | 5.47× faster |
| zeros like: dtype=bool | 8 elements | 740.0 | 135.0 | 5.48× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,500.0 | 820.0 | 5.49× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,500.0 | 1,000.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 600.0 | 5.50× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,350.1 | 2,600.0 | 5.52× faster |
| array split | 3 elements | 3,245.5 | 586.5 | 5.53× faster |
| array split | 1,024 elements | 3,880.5 | 698.5 | 5.56× faster |
| 2D vector dot product | pre-existing rows | 390.4 | 70.2 | 5.56× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,600.0 | 5.58× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,600.0 | 5.58× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,600.0 | 5.58× faster |
| split | 1,024 elements | 4,308.5 | 764.5 | 5.64× faster |
| argwhere | 1,024 elements | 3,952.8 | 701.3 | 5.64× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,700.0 | 2,600.0 | 5.65× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,640.0 | 290.0 | 5.66× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 900.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 900.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,380.0 | 420.0 | 5.67× faster |
| Output reuse: radians | 512 × 3, float64 | 1,650.0 | 290.0 | 5.69× faster |
| zeros like: dtype=float | 8 elements | 740.0 | 130.0 | 5.69× faster |
| deg2rad | 1,024 elements | 1,195.9 | 206.8 | 5.78× faster |
| zeros like: dtype=bool | 512 elements | 810.0 | 140.0 | 5.79× faster |
| radians | 1,024 elements | 1,195.5 | 206.3 | 5.79× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,855.0 | 320.0 | 5.80× faster |
| Output reuse: logical and | 8 × 3, float64 | 930.0 | 160.0 | 5.81× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| searchsorted | 1,024 elements | 9,536.0 | 1,633.0 | 5.84× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,865.0 | 490.0 | 5.85× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 850.0 | 5.88× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 900.0 | 5.89× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 900.0 | 5.89× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 1,000.0 | 5.90× faster |
| bincount | 1,024 elements | 1,540.5 | 260.5 | 5.91× faster |
| zeros like: dtype=int | 8 elements | 740.0 | 125.0 | 5.92× faster |
| ones | 3 elements | 523.5 | 88.4 | 5.92× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,560.0 | 430.0 | 5.95× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 450.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 600.0 | 6.00× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,250.0 | 370.0 | 6.08× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,290.0 | 540.0 | 6.09× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,850.0 | 3,410.0 | 6.11× faster |
| argmin | 1,024 elements | 1,206.5 | 196.5 | 6.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 600.0 | 6.17× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,050.0 | 170.0 | 6.18× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,230.0 | 360.0 | 6.19× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Output reuse: sum | 8 × 3, float64 | 1,180.0 | 190.0 | 6.21× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,530.0 | 405.0 | 6.25× faster |
| ones like | 3 elements | 753.5 | 120.5 | 6.25× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| Output reuse: prod | 8 × 3, float64 | 1,140.0 | 180.0 | 6.33× faster |
| Arguments: unique options | 512 elements | 20,605.0 | 3,250.0 | 6.34× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,080.0 | 170.0 | 6.35× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,550.0 | 400.0 | 6.38× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 250.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| random.randint | 1,024 elements | 8,122.5 | 1,262.5 | 6.43× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,480.0 | 230.0 | 6.43× faster |
| round | 3 elements | 624.4 | 96.6 | 6.46× faster |
| Arguments: interp period | 8 elements | 5,845.0 | 900.0 | 6.49× faster |
| Output reuse: logical xor | 8 × 3, float64 | 915.0 | 140.0 | 6.54× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 700.0 | 6.57× faster |
| Output reuse: logical or | 8 × 3, float64 | 920.0 | 140.0 | 6.57× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,535.0 | 2,360.0 | 6.58× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 500.0 | 6.60× faster |
| Output reuse: take | 8 × 3, float64 | 990.0 | 150.0 | 6.60× faster |
| unique: return index | 8 elements | 2,720.0 | 410.0 | 6.63× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,000.0 | 300.0 | 6.67× faster |
| prod | 3 elements | 872.0 | 130.5 | 6.68× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 700.0 | 6.71× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,780.0 | 265.0 | 6.72× faster |
| mean | 1,024 elements | 1,798.0 | 266.5 | 6.75× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 400.0 | 6.75× faster |
| ptp | 3 elements | 1,306.0 | 193.0 | 6.77× faster |
| squared length | 3 elements | 420.3 | 61.9 | 6.79× faster |
| diagflat | 32 elements | 2,540.5 | 374.0 | 6.79× faster |
| Output reuse: all | 8 × 3, float64 | 1,190.0 | 175.0 | 6.80× faster |
| 3D vector squared length | pre-existing rows | 423.0 | 61.9 | 6.83× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 450.0 | 6.89× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,696.0 | 1,981.0 | 6.91× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,700.0 | 390.0 | 6.92× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 600.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 600.0 | 7.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 200.0 | 7.00× faster |
| 2D vector squared length | pre-existing rows | 423.1 | 60.4 | 7.00× faster |
| cumsum | 3 elements | 866.5 | 123.5 | 7.02× faster |
| outer | 3 elements | 1,213.5 | 172.0 | 7.06× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,130.0 | 160.0 | 7.06× faster |
| tile | 1,024 elements | 2,190.5 | 308.5 | 7.10× faster |
| Output reuse: any | 8 × 3, float64 | 1,210.0 | 170.0 | 7.12× faster |
| random.uniform | 3 elements | 1,100.0 | 154.5 | 7.12× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,030.0 | 140.0 | 7.36× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 500.0 | 7.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 500.0 | 7.40× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 700.0 | 7.43× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 700.0 | 7.43× faster |
| any | 3 elements | 1,144.5 | 154.0 | 7.43× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,900.0 | 1,600.0 | 7.44× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| isneginf | 3 elements | 872.0 | 115.5 | 7.55× faster |
| var | 1,024 elements | 5,544.5 | 731.0 | 7.58× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,150.0 | 1,600.0 | 7.59× faster |
| zeros like | 3 elements | 682.7 | 89.7 | 7.61× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,290.0 | 300.0 | 7.63× faster |
| Output reuse: isneginf | 8 × 3, float64 | 840.0 | 110.0 | 7.64× faster |
| interp.periodic | 3 elements | 5,693.0 | 744.5 | 7.65× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,230.0 | 160.0 | 7.69× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,550.0 | 330.0 | 7.73× faster |
| clip | 3 elements | 1,171.9 | 151.4 | 7.74× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,390.0 | 1,600.0 | 7.74× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,715.0 | 1,640.0 | 7.75× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,560.0 | 330.0 | 7.76× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,445.0 | 1,600.0 | 7.78× faster |
| std | 1,024 elements | 5,925.0 | 760.5 | 7.79× faster |
| Arguments: index memoryview | 8 × 3, float64 | 980.0 | 125.0 | 7.84× faster |
| hstack | 3 elements | 965.3 | 123.0 | 7.85× faster |
| linspace: dtype=float64 | 8 samples | 2,780.0 | 350.0 | 7.94× faster |
| linspace: dtype=int64 | 8 samples | 3,195.0 | 400.0 | 7.99× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 450.0 | 8.00× faster |
| diagflat | 3 elements | 2,226.5 | 278.0 | 8.01× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,915.0 | 360.0 | 8.10× faster |
| cumprod | 3 elements | 802.8 | 97.0 | 8.28× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 300.0 | 8.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 300.0 | 8.33× faster |
| indices | 2 × 2 | 1,501.5 | 178.0 | 8.44× faster |
| amax | 3 elements | 844.7 | 99.1 | 8.52× faster |
| amin | 3 elements | 852.7 | 99.5 | 8.57× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,720.0 | 200.0 | 8.60× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,110.0 | 245.0 | 8.61× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,210.0 | 140.0 | 8.64× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,730.0 | 200.0 | 8.65× faster |
| Output reuse: take | 512 × 3, float64 | 3,460.0 | 400.0 | 8.65× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,310.0 | 150.0 | 8.73× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,500.0 | 400.0 | 8.75× faster |
| linspace: dtype=bool | 8 samples | 2,970.0 | 335.0 | 8.87× faster |
| squared distance | 3 elements | 665.0 | 75.0 | 8.87× faster |
| 3D vector squared distance | pre-existing rows | 668.4 | 75.2 | 8.89× faster |
| roll | 1,024 elements | 3,857.0 | 424.0 | 9.10× faster |
| linspace: retstep=True | 8 samples | 2,575.0 | 280.0 | 9.20× faster |
| linspace: endpoint=False | 8 samples | 2,400.0 | 260.0 | 9.23× faster |
| sum | 3 elements | 862.2 | 93.3 | 9.24× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,850.0 | 200.0 | 9.25× faster |
| 2D vector squared distance | pre-existing rows | 666.6 | 72.0 | 9.26× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 700.0 | 9.29× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 700.0 | 9.29× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 700.0 | 9.29× faster |
| linspace | 1,024 elements | 3,165.6 | 338.9 | 9.34× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,550.0 | 700.0 | 9.36× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,305.0 | 1,420.0 | 9.37× faster |
| Output reuse: any | 512 × 3, float64 | 4,335.0 | 460.0 | 9.42× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,180.0 | 230.0 | 9.48× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,185.0 | 230.0 | 9.50× faster |
| distance | 3 elements | 1,070.8 | 112.5 | 9.52× faster |
| 3D vector distance | pre-existing rows | 1,069.9 | 112.1 | 9.54× faster |
| isposinf | 3 elements | 1,083.5 | 113.0 | 9.59× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 110.0 | 9.64× faster |
| 2D vector distance | pre-existing rows | 1,062.2 | 109.2 | 9.73× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 700.0 | 9.86× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 700.0 | 9.86× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 250.0 | 10.00× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,300.0 | 330.0 | 10.00× faster |
| Output reuse: all | 512 × 3, float64 | 4,600.0 | 460.0 | 10.00× faster |
| 3D vector length (norm) | pre-existing rows | 769.4 | 76.3 | 10.08× faster |
| linalg.norm | 3 elements | 770.3 | 76.3 | 10.10× faster |
| nansum | 3 elements, finite/NaN | 2,233.0 | 220.0 | 10.15× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,730.0 | 170.0 | 10.18× faster |
| determinant | 3 × 3 | 1,383.5 | 134.0 | 10.32× faster |
| 2D vector length (norm) | pre-existing rows | 771.9 | 74.6 | 10.35× faster |
| any | 1,024 elements | 1,605.0 | 154.5 | 10.39× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 200.0 | 10.50× faster |
| linalg.det | 3 × 3 | 1,416.4 | 133.7 | 10.59× faster |
| mean | 3 elements | 1,546.0 | 145.5 | 10.63× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,150.0 | 200.0 | 10.75× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,000.0 | 740.0 | 10.81× faster |
| all | 3 elements | 1,065.3 | 97.7 | 10.90× faster |
| random.randint | 3 elements | 2,375.0 | 214.5 | 11.07× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,870.0 | 165.0 | 11.33× faster |
| Output reuse: mean | 8 × 3, float64 | 2,210.0 | 190.0 | 11.63× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,550.0 | 130.0 | 11.92× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,350.0 | 1,100.0 | 12.14× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,710.0 | 2,110.0 | 12.66× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,685.0 | 2,100.0 | 12.71× faster |
| Output reuse: var | 8 × 3, float64 | 5,210.0 | 410.0 | 12.71× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,550.0 | 200.0 | 12.75× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 500.0 | 12.80× faster |
| unique: return counts | 8 elements | 4,870.0 | 380.0 | 12.82× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,450.0 | 500.0 | 12.90× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 500.0 | 13.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 500.0 | 13.00× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 200.0 | 13.00× faster |
| tile | 3 elements | 1,687.0 | 129.0 | 13.08× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,075.0 | 2,060.0 | 13.14× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.1 | 500.0 | 13.20× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,105.0 | 2,050.0 | 13.22× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,790.0 | 880.0 | 13.40× faster |
| nanmin | 3 elements, finite/NaN | 1,649.0 | 123.0 | 13.41× faster |
| normalize | 3 elements | 1,186.9 | 88.2 | 13.46× faster |
| nanmax | 3 elements, finite/NaN | 1,625.0 | 120.5 | 13.49× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,890.0 | 140.0 | 13.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 500.0 | 13.60× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,850.0 | 500.0 | 13.70× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,500.0 | 400.0 | 13.75× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,500.0 | 400.0 | 13.75× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 500.0 | 13.80× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,630.0 | 190.0 | 13.84× faster |
| Output reuse: std | 8 × 3, float64 | 5,470.0 | 390.0 | 14.03× faster |
| 3D vector normalization | pre-existing rows | 1,235.8 | 88.0 | 14.04× faster |
| argwhere | 3 elements | 1,323.0 | 94.2 | 14.04× faster |
| 2D vector normalization | pre-existing rows | 1,233.3 | 85.7 | 14.39× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,800.0 | 400.0 | 14.50× faster |
| roll | 3 elements | 3,516.5 | 239.0 | 14.71× faster |
| Array protocol: contains | 3 int64 elements | 875.3 | 59.4 | 14.74× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,900.0 | 400.0 | 14.75× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 400.0 | 15.00× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,220.0 | 545.0 | 15.08× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,630.0 | 1,960.0 | 15.12× faster |
| linspace | 3 elements | 2,435.0 | 160.7 | 15.15× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,100.0 | 400.0 | 15.25× faster |
| random.seed | seed value | 1,428.5 | 92.5 | 15.44× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,290.0 | 470.0 | 15.51× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,250.0 | 400.0 | 15.62× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,850.0 | 1,580.0 | 15.73× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,290.0 | 1,910.0 | 15.86× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,050.0 | 1,570.0 | 15.96× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 350.0 | 16.29× faster |
| Arguments: unique options | 8 elements | 8,245.0 | 500.0 | 16.49× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,550.0 | 1,540.0 | 16.59× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,500.0 | 150.0 | 16.67× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,725.0 | 1,540.0 | 16.70× faster |
| Arguments: unique equal nan | 8 elements | 4,720.0 | 280.0 | 16.86× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,205.0 | 1,965.0 | 16.90× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,410.0 | 320.0 | 16.91× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,290.0 | 430.0 | 16.95× faster |
| Arguments: var correction | 8 × 3, float64 | 5,280.0 | 310.0 | 17.03× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,615.0 | 1,910.0 | 17.60× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,235.0 | 280.0 | 18.70× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,550.0 | 290.0 | 19.14× faster |
| Arguments: std correction | 8 × 3, float64 | 5,590.0 | 290.0 | 19.28× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,675.0 | 290.0 | 19.57× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,020.0 | 820.0 | 21.98× faster |
| unique | 3 elements | 4,800.0 | 180.3 | 26.62× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,265.0 | 630.0 | 27.40× faster |
| unique | 1,024 elements | 12,296.0 | 414.4 | 29.67× faster |
| isclose | 3 elements | 8,098.5 | 251.5 | 32.20× faster |
| std | 3 elements | 5,006.5 | 152.0 | 32.94× faster |
| unique: axis=0, return index | 8 × 2 | 14,000.0 | 420.0 | 33.33× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 185,880.0 | 5,200.0 | 35.75× faster |
| unique: axis=0, return counts | 512 × 2 | 135,740.0 | 3,760.0 | 36.10× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,485.0 | 530.0 | 36.76× faster |
| var | 3 elements | 4,603.5 | 122.0 | 37.73× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 152,310.0 | 3,755.0 | 40.56× faster |
| unique: axis=0, return counts | 8 × 2 | 16,090.0 | 390.0 | 41.26× faster |
| unique: axis=0, return index | 512 × 2 | 144,965.0 | 3,430.0 | 42.26× faster |
| allclose | 3 elements | 9,045.5 | 168.0 | 53.84× faster |
| 3D vector cross product | pre-existing rows | 9,754.0 | 93.1 | 104.77× faster |
| cross | 3 elements | 9,766.0 | 92.4 | 105.69× faster |
| Array protocol: repr | 3 int64 elements | 11,234.0 | 81.8 | 137.33× faster |
| coplanar | 4 points | 12,282.5 | 63.5 | 193.43× faster |
| coplanar | 1,024 points | 768,854.0 | 987.0 | 778.98× faster |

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
